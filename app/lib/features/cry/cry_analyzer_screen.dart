import 'dart:async';
import 'dart:io';

import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/api/api_client.dart';
import '../../core/services/cry_analysis_service.dart';
import '../../core/theme/designer_tokens.dart';
import '../../l10n/generated/app_localizations.dart';
import '../auth/baby_provider.dart';
import '../../shared/widgets/custome_app_bar.dart';

class CryResult {
  final String key;
  final String label;
  final String emoji;
  final String reason;
  final List<String> steps;
  final double confidence;
  final String? source;
  final DateTime analyzedAt;
  final String? secondKey;
  final double? secondConfidence;
  final bool redFlag;
  final String? id;

  const CryResult({
    required this.key,
    required this.label,
    required this.emoji,
    required this.reason,
    required this.steps,
    required this.confidence,
    this.source,
    required this.analyzedAt,
    this.secondKey,
    this.secondConfidence,
    this.redFlag = false,
    this.id,
  });

  factory CryResult.fromJson(Map<String, dynamic> j) {
    final rawSteps = j['steps'] ?? j['actionSteps'] ?? [];
    final List<String> steps = rawSteps is List
        ? rawSteps.map((s) => s.toString()).toList()
        : <String>[];
    return CryResult(
      key: j['key'] ?? j['type'] ?? 'unknown',
      label: j['label'] ?? j['type'] ?? 'Unknown',
      emoji: j['emoji'] ?? '👶',
      reason: j['reason'] ?? j['message'] ?? '',
      steps: steps,
      confidence: (j['confidence'] as num?)?.toDouble() ?? 0.5,
      source: j['source']?.toString(),
      secondKey: j['secondKey']?.toString(),
      secondConfidence: (j['secondConfidence'] as num?)?.toDouble(),
      redFlag: j['redFlag'] == true,
      id: (j['_id'] ?? j['id'])?.toString(),
      analyzedAt: j['createdAt'] != null
          ? DateTime.tryParse(j['createdAt'].toString()) ?? DateTime.now()
          : DateTime.now(),
    );
  }
}

enum _RecordingPhase { idle, recording, analyzing, result, error }

class _CryState {
  final _RecordingPhase phase;
  final CryResult? result;
  final List<CryResult> history;
  final String? errorMessage;
  final double audioLevel;
  final int? usageRemaining;
  final bool permissionDenied;
  final bool dailyCapReached;

  const _CryState({
    this.phase = _RecordingPhase.idle,
    this.result,
    this.history = const [],
    this.errorMessage,
    this.audioLevel = 0.0,
    this.usageRemaining,
    this.permissionDenied = false,
    this.dailyCapReached = false,
  });

  _CryState copyWith({
    _RecordingPhase? phase,
    CryResult? result,
    List<CryResult>? history,
    String? errorMessage,
    double? audioLevel,
    int? usageRemaining,
    bool? permissionDenied,
    bool? dailyCapReached,
    bool clearResult = false,
    bool clearError = false,
  }) =>
      _CryState(
        phase: phase ?? this.phase,
        result: clearResult ? null : (result ?? this.result),
        history: history ?? this.history,
        errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
        audioLevel: audioLevel ?? this.audioLevel,
        usageRemaining: usageRemaining ?? this.usageRemaining,
        permissionDenied: permissionDenied ?? this.permissionDenied,
        dailyCapReached: clearError ? false : (dailyCapReached ?? this.dailyCapReached),
      );
}

const kCryRecentLimit = 4;

const kCryMaxRecordSeconds = 8;

const _kSilencePeakDb = 32.0;

double _levelFromDb(double db) => ((db - 20.0) / 50.0).clamp(0.0, 1.0);

class _CryNotifier extends StateNotifier<_CryState> {
  final FlutterSoundRecorder _recorder = FlutterSoundRecorder();
  final ApiClient _api = ApiClient();
  final CryAnalysisService _service = CryAnalysisService();

  final Future<Map<String, int?>> Function() _contextBuilder;

  Timer? _autoStopTimer;
  StreamSubscription<RecordingDisposition>? _progressSub;
  String? _recordingPath;
  bool _recorderOpen = false;
  double _peakDb = 0.0;
  int? _recStartMs;
  int _attempt = 0;
  CancelToken? _analyzeCancelToken;
  bool _starting = false;
  bool _stopping = false;

  _CryNotifier({required Future<Map<String, int?>> Function() contextBuilder})
      : _contextBuilder = contextBuilder,
        super(const _CryState()) {
    _loadHistory();
    _sweepOrphanedRecordings();
  }

  Future<void> _sweepOrphanedRecordings() async {
    try {
      final dir = await getTemporaryDirectory();
      if (!await dir.exists()) return;
      await for (final e in dir.list()) {
        final name = e.path.split(Platform.pathSeparator).last;
        if (e is File && name.startsWith('cry_') && name.endsWith('.wav')) {
          if (e.path == _recordingPath) continue;
          try {
            await e.delete();
          } catch (_) {}
        }
      }
    } catch (_) {}
  }

  Future<void> _loadHistory() async {
    try {
      final res =
          await _api.get('/api/cry', params: {'limit': '$kCryRecentLimit'});
      final raw = res is Map
          ? (res['logs'] ?? res['analyses'] ?? res['history'] ?? [])
          : (res is List ? res : []);
      if (raw is List) {
        final history = raw
            .whereType<Map>()
            .map((e) => CryResult.fromJson(Map<String, dynamic>.from(e)))
            .toList();
        if (mounted) state = state.copyWith(history: history);
      }
    } catch (_) {}
  }

  Future<void> startRecording() async {
    if (_starting || state.phase == _RecordingPhase.recording) return;
    _starting = true;
    try {
      final status = await Permission.microphone.request();
      if (!status.isGranted) {
        if (!mounted) return;
        state = state.copyWith(
          phase: _RecordingPhase.error,
          errorMessage: status.isPermanentlyDenied
              ? 'micPermissionOff'
              : 'micPermissionRequired',
          permissionDenied: status.isPermanentlyDenied,
        );
        return;
      }

      if (!_recorderOpen) {
        await _recorder.openRecorder();
        await _recorder
            .setSubscriptionDuration(const Duration(milliseconds: 80));
        _recorderOpen = true;
      }

      final dir = await getTemporaryDirectory();
      _recordingPath =
          '${dir.path}/cry_${DateTime.now().millisecondsSinceEpoch}.wav';

      await _recorder.startRecorder(
        toFile: _recordingPath,
        codec: Codec.pcm16WAV,
        sampleRate: 16000,
        numChannels: 1,
      );

      _peakDb = 0.0;
      _recStartMs = DateTime.now().millisecondsSinceEpoch;

      if (!mounted) return;
      state = state.copyWith(
        phase: _RecordingPhase.recording,
        clearResult: true,
        clearError: true,
        audioLevel: 0.0,
        permissionDenied: false,
      );

      await _progressSub?.cancel();
      _progressSub = _recorder.onProgress?.listen((event) {
        final db = event.decibels ?? 0.0;
        if (db > _peakDb) _peakDb = db;
        if (mounted) state = state.copyWith(audioLevel: _levelFromDb(db));
      });

      _autoStopTimer?.cancel();
      _autoStopTimer = Timer(const Duration(seconds: kCryMaxRecordSeconds), () {
        if (mounted && state.phase == _RecordingPhase.recording) {
          stopAndAnalyze();
        }
      });
    } catch (e) {
      if (!mounted) return;
      state = state.copyWith(
        phase: _RecordingPhase.error,
        errorMessage: 'couldNotStartRecording',
      );
    } finally {
      _starting = false;
    }
  }

  Future<void> stopAndAnalyze() async {
    if (_stopping) return;
    _stopping = true;
    _autoStopTimer?.cancel();
    final myAttempt = ++_attempt;

    String? filePath;
    try {
      final path = await _recorder.stopRecorder();
      filePath = path ?? _recordingPath;
      final durationMs = _recStartMs != null
          ? DateTime.now().millisecondsSinceEpoch - _recStartMs!
          : null;

      if (!mounted) return;

      if (durationMs != null && durationMs < 2000) {
        state = state.copyWith(
          phase: _RecordingPhase.error,
          errorMessage: 'recordingTooShort',
        );
        return;
      }
      if (_peakDb < _kSilencePeakDb) {
        state = state.copyWith(
          phase: _RecordingPhase.error,
          errorMessage: 'noCryHeard',
        );
        return;
      }

      state = state.copyWith(phase: _RecordingPhase.analyzing, audioLevel: 0.0);

      if (filePath == null) {
        throw CryAnalysisException('cryAnalyzerNoRecordingFoundError');
      }

      final token = CancelToken();
      _analyzeCancelToken = token;
      final context = await _contextBuilder();
      if (!mounted || myAttempt != _attempt || token.isCancelled) return;
      final c = await _service.analyze(
        filePath,
        context: context,
        durationMs: durationMs,
        cancelToken: token,
      );

      if (!mounted || myAttempt != _attempt) return;

      final result = CryResult(
        key: c.key,
        label: c.label,
        emoji: c.emoji,
        reason: c.reason,
        steps: c.steps,
        confidence: c.confidence,
        source: c.source,
        secondKey: c.secondKey,
        secondConfidence: c.secondConfidence,
        redFlag: c.redFlag,
        id: c.id,
        analyzedAt: DateTime.now(),
      );

      final newHistory =
          [result, ...state.history].take(kCryRecentLimit).toList();

      state = state.copyWith(
        phase: _RecordingPhase.result,
        result: result,
        history: newHistory,
        usageRemaining: c.usageRemaining,
      );
    } on CryAnalysisException catch (e) {
      if (!mounted || myAttempt != _attempt) return;
      state = state.copyWith(
        phase: _RecordingPhase.error,
        errorMessage: e.message,
        dailyCapReached: e.isDailyCap,
      );
    } catch (e) {
      if (!mounted || myAttempt != _attempt) return;
      state = state.copyWith(
        phase: _RecordingPhase.error,
        errorMessage: 'cryAnalysisFailedGeneric',
        dailyCapReached: false,
      );
    } finally {
      final p = filePath ?? _recordingPath;
      if (p != null) {
        try {
          final f = File(p);
          if (await f.exists()) await f.delete();
        } catch (_) {}
      }
      _recordingPath = null;
      _stopping = false;
    }
  }

  Future<void> sendFeedback(bool helpful, {String? correctedLabel}) async {
    final id = state.result?.id;
    if (id == null || id.isEmpty) return;
    try {
      await _service.sendFeedback(id,
          helpful: helpful, correctedLabel: correctedLabel);
    } catch (_) {}
  }

  void reset() {
    _autoStopTimer?.cancel();
    _attempt++;
    _analyzeCancelToken?.cancel();
    _analyzeCancelToken = null;
    state = state.copyWith(
      phase: _RecordingPhase.idle,
      clearResult: true,
      clearError: true,
      audioLevel: 0.0,
      permissionDenied: false,
    );
  }

  @override
  void dispose() {
    _autoStopTimer?.cancel();
    _progressSub?.cancel();
    _analyzeCancelToken?.cancel();

    final orphan = _recordingPath;
    _recordingPath = null;
    if (_recorderOpen) {
      _recorder
          .closeRecorder()
          .whenComplete(() => _deleteQuietly(orphan))
          .catchError((_) => _deleteQuietly(orphan));
    } else {
      _deleteQuietly(orphan);
    }
    super.dispose();
  }

  static Future<void> _deleteQuietly(String? path) async {
    if (path == null) return;
    try {
      final f = File(path);
      if (await f.exists()) await f.delete();
    } catch (_) {}
  }
}

String localizedCryLabel(AppLocalizations l10n, String key, String fallback) {
  switch (key) {
    case 'hungry':
      return l10n.cryLabelHungry;
    case 'sleepy':
      return l10n.cryLabelSleepy;
    case 'pain_discomfort':
      return l10n.cryLabelPainDiscomfort;
    case 'attention':
      return l10n.cryLabelAttention;
    case 'uncertain':
      return l10n.cryLabelUncertain;
    case 'discomfort':
    case 'burp':
    case 'colic':
    case 'pain':
    case 'teething':
    case 'illness':
      return l10n.cryLabelPainDiscomfort;
    case 'overstimulated':
      return l10n.cryLabelAttention;
    default:
      return fallback;
  }
}

List<String> localizedCrySteps(AppLocalizations l10n, String key) {
  switch (key) {
    case 'hungry':
      return [l10n.cryStepsHungry1, l10n.cryStepsHungry2, l10n.cryStepsHungry3];
    case 'sleepy':
      return [l10n.cryStepsSleepy1, l10n.cryStepsSleepy2, l10n.cryStepsSleepy3];
    case 'pain_discomfort':
    case 'discomfort':
    case 'burp':
    case 'colic':
    case 'pain':
    case 'teething':
    case 'illness':
      return [l10n.cryStepsPain1, l10n.cryStepsPain2, l10n.cryStepsPain3];
    case 'attention':
    case 'overstimulated':
      return [l10n.cryStepsAttention1, l10n.cryStepsAttention2, l10n.cryStepsAttention3];
    default:
      return [l10n.cryStepsUncertain1, l10n.cryStepsUncertain2, l10n.cryStepsUncertain3];
  }
}

final _fedOverrideProvider = StateProvider.autoDispose<int?>((ref) => null);

final _cryProvider = StateNotifierProvider.autoDispose<_CryNotifier, _CryState>(
  (ref) {
    return _CryNotifier(contextBuilder: () async {
      final baby = ref.read(babyProvider);
      final fedOverride = ref.read(_fedOverrideProvider);
      final tracker = await _readTrackerContext();
      return {
        'babyAgeDays': baby?.ageInDays,
        'minsSinceFeed': fedOverride ?? tracker['minsSinceFeed'],
        'minsSinceSleep': tracker['minsSinceSleep'],
        'minsSinceDiaper': tracker['minsSinceDiaper'],
      };
    });
  },
);

Future<Map<String, int?>> _readTrackerContext() async {
  int? feedTs;
  int? sleepEndTs;
  int? diaperTs;
  try {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('obaby:tracker');
    if (raw != null) {
      for (final e in (jsonDecode(raw) as List)) {
        if (e is! Map) continue;
        final type = (e['type'] ?? '').toString();
        final ts = (e['ts'] as num?)?.toInt();
        if (ts == null) continue;
        if (type.startsWith('feed') || type == 'breastfeed') {
          if (feedTs == null || ts > feedTs) feedTs = ts;
        } else if (type == 'sleep') {
          final payload = e['payload'];
          final durMin = payload is Map
              ? (payload['durationMinutes'] as num?)?.toInt() ?? 0
              : 0;
          final end = ts + durMin * 60000;
          if (sleepEndTs == null || end > sleepEndTs) sleepEndTs = end;
        } else if (type == 'diaper') {
          if (diaperTs == null || ts > diaperTs) diaperTs = ts;
        }
      }
    }
  } catch (_) {}
  final now = DateTime.now().millisecondsSinceEpoch;
  int? mins(int? ts) {
    if (ts == null) return null;
    final m = ((now - ts) / 60000).round();
    return (m >= 0 && m <= 1440) ? m : null;
  }

  return {
    'minsSinceFeed': mins(feedTs),
    'minsSinceSleep': mins(sleepEndTs),
    'minsSinceDiaper': mins(diaperTs),
  };
}

class CryAnalyzerScreen extends ConsumerStatefulWidget {
  const CryAnalyzerScreen({super.key});

  @override
  ConsumerState<CryAnalyzerScreen> createState() => _CryAnalyzerScreenState();
}

class _CryAnalyzerScreenState extends ConsumerState<CryAnalyzerScreen> {
  String? _selectedFed;
  final List<String> _fedOptions = ['?', '30m', '1h', '2h', '3h'];

  static const _kConsentKey = 'obaby:ai_consent_given';

  String _localizeCryErrorCode(AppLocalizations l10n, String? code) {
    switch (code) {
      case 'micPermissionOff':
        return l10n.cryAnalyzerMicPermissionOffError;
      case 'micPermissionRequired':
        return l10n.cryAnalyzerMicPermissionRequiredError;
      case 'couldNotStartRecording':
        return l10n.cryAnalyzerCouldNotStartRecordingError;
      case 'recordingTooShort':
        return l10n.cryAnalyzerRecordingTooShortError;
      case 'noCryHeard':
        return l10n.cryAnalyzerNoCryHeardError;
      case 'cryAnalysisFailedGeneric':
        return l10n.cryAnalyzerAnalysisFailedError;
      case 'cryAnalyzerNoRecordingFoundError':
        return l10n.cryAnalyzerNoRecordingFoundError;
      case 'cryAnalyzerEmptyResponseError':
        return l10n.cryAnalyzerEmptyResponseError;
      case 'cryAnalyzerDailyLimitError':
        return l10n.cryAnalyzerDailyLimitError;
      case 'cryAnalyzerNotLoggedInError':
        return l10n.cryAnalyzerNotLoggedInError;
      case 'cryAnalyzerServiceUpgradingError':
        return l10n.cryAnalyzerServiceUpgradingError;
      case 'cryAnalyzerNetworkError':
        return l10n.cryAnalyzerNetworkError;
      case 'cryAnalyzerClipTooLargeError':
        return l10n.cryAnalyzerClipTooLargeError;
      case 'cryAnalyzerServiceUnavailableError':
        return l10n.cryAnalyzerServiceUnavailableError;
      case null:
        return l10n.cryAnalyzerGenericError;
      default:
        return code;
    }
  }

  Future<void> _startWithConsent(_CryNotifier notifier) async {
    final prefs = await SharedPreferences.getInstance();
    final given = prefs.getBool(_kConsentKey) ?? false;

    if (given) {
      await notifier.startRecording();
      return;
    }

    if (!mounted) return;
    final accepted = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        contentPadding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.mic_rounded,
                size: 48, color: Theme.of(ctx).colorScheme.primary),
            const SizedBox(height: 16),
            Text(AppLocalizations.of(ctx).cryAnalyzerConsentTitle,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
            const SizedBox(height: 12),
            Text(
              AppLocalizations.of(ctx).cryAnalyzerConsentBody,
              style: const TextStyle(fontSize: 13.5, height: 1.45),
            ),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(AppLocalizations.of(ctx).cryAnalyzerConsentCancelButton)),
          ElevatedButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(AppLocalizations.of(ctx).cryAnalyzerConsentContinueButton)),
        ],
      ),
    );

    if (accepted == true) {
      await prefs.setBool(_kConsentKey, true);
      await notifier.startRecording();
    }
  }

  Future<void> _quickLogFromResult(String type, String label) async {
    final ts = DateTime.now().millisecondsSinceEpoch;
    var savedLocally = false;
    try {
      final prefs = await SharedPreferences.getInstance();
      const key = 'obaby:tracker';
      final raw = prefs.getString(key);
      final list = raw != null ? (jsonDecode(raw) as List) : <dynamic>[];
      list.insert(0, {
        'id': '$ts',
        'ts': ts,
        'type': type,
        'label': label,
        'note': 'After cry analysis',
        'payload': const <String, dynamic>{},
      });
      await prefs.setString(key, jsonEncode(list));
      savedLocally = true;
    } catch (_) {}
    try {
      await ApiClient().post('/api/tracker', data: {
        'type': type,
        'label': label,
        'emoji': '',
        'payload': {'note': 'After cry analysis'},
        'ts': ts,
      });
    } catch (_) {}
    if (!mounted) return;
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        content: Text(savedLocally
            ? l10n.cryAnalyzerFeedLoggedConfirmation
            : l10n.cryAnalyzerQuickLogFailedError),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final state = ref.watch(_cryProvider);
    final notifier = ref.read(_cryProvider.notifier);

    final isListening = state.phase == _RecordingPhase.recording;
    final isAnalyzing = state.phase == _RecordingPhase.analyzing;
    final hasResult =
        state.phase == _RecordingPhase.result && state.result != null;
    final isIdle = state.phase == _RecordingPhase.idle ||
        state.phase == _RecordingPhase.error;

    final l10n = AppLocalizations.of(context);
    return CustomAppBar(
      title: l10n.toolCryAnalyzerTitle,
      subtitle: l10n.cryAnalyzerAppBarSubtitle,
      onBack: () => context.pop(),
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            children: [
              const SizedBox(height: 10),
              _OrbArea(
                phase: state.phase,
                onTap: () {
                  if (isListening) {
                    notifier.stopAndAnalyze();
                  } else if (isIdle) {
                    _startWithConsent(notifier);
                  }
                },
              ),
              const SizedBox(height: 20),
              if (isListening)
                _ProgressMeter(screenWidth: MediaQuery.of(context).size.width),
              if (isAnalyzing) ...[
                const _AnalyzingDots(),
                const SizedBox(height: 16),
                TextButton(
                  onPressed: () => notifier.reset(),
                  child: Text(
                    l10n.trackerCancelButton,
                    style: TextStyle(
                      color: scheme.onSurfaceVariant,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
              if (hasResult)
                _ResultCard(
                  result: state.result!,
                  usageRemaining: state.usageRemaining,
                  onListenAgain: () => notifier.startRecording(),
                  onDone: () => notifier.reset(),
                  onFeedback: (helpful) => notifier.sendFeedback(helpful),
                  onLogFeed: () => _quickLogFromResult(
                      'feed_bottle', l10n.homeQuickLogFeedTitle),
                  onOpenTracker: () => context.push('/tracker'),
                ),
              if (state.phase == _RecordingPhase.error)
                _ErrorCard(
                  message: _localizeCryErrorCode(l10n, state.errorMessage),
                  onRetry: notifier.reset,
                  showSettings: state.permissionDenied,
                  showRetry: !state.dailyCapReached,
                ),
              if (isIdle && !hasResult) ...[
                _FedPillRow(
                  options: _fedOptions,
                  selected: _selectedFed,
                  onSelect: (v) {
                    setState(() => _selectedFed = v);
                    const mins = {
                      '?': null,
                      '30m': 30,
                      '1h': 60,
                      '2h': 120,
                      '3h': 180,
                    };
                    ref.read(_fedOverrideProvider.notifier).state = mins[v];
                  },
                ),
                const SizedBox(height: 16),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28.0),
                  child: Row(
                    children: [
                      Image.asset(
                        'assets/images/cry_baby.png',
                        height: 150,
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                      ),SizedBox(width: 10,),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(right: 16.0),
                          child: Text(
                            l10n.cryAnalyzerHelpTagline,
                            textAlign: TextAlign.start,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              height: 1.3,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Container(
                  padding: const EdgeInsets.all(10),
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: td(const Color(0xFFFCFAF8), const Color(0xFF2A211B)),
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(color: td(const Color(0xFFECE2D8), const Color(0xFF3E332A))),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(.04),
                        blurRadius: 24,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: _buildFeatureCard(
                          icon: Icons.lock_outline_rounded,
                          title: l10n.cryAnalyzerFeaturePrivateTitle,
                          subtitle: l10n.cryAnalyzerFeaturePrivateSubtitle,
                        ),
                      ),
                      Expanded(
                        child: _buildFeatureCard(
                          icon: Icons.verified_user_outlined,
                          title: l10n.cryAnalyzerFeatureTrustedTitle,
                          subtitle: l10n.cryAnalyzerFeatureTrustedSubtitle,
                          end: true,
                        ),
                      ),
                    ],
                  ),
                ),

                if (state.usageRemaining != null && !hasResult) ...[
                  const SizedBox(height: 12),
                  Text(
                    l10n.cryAnalyzerAnalysesLeftToday(state.usageRemaining!),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],

                if (state.history.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        l10n.cryAnalyzerRecentAnalysesHeading,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: scheme.onSurface,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  ...state.history.map((h) => _HistoryTile(result: h)),
                ],

              ],
              const SizedBox(height: 80),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFeatureCard({
    required IconData icon,
    required String title,
    required String subtitle,
    bool end=false
  }) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding:  EdgeInsets.only(right:end?0:10),
      decoration: BoxDecoration(
        border:end?Border(): Border(
          right: BorderSide(
            color: Colors.grey.withOpacity(.3)
          )
        )
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 35,
            color: td(const Color(0xFF8A6247), const Color(0xFFC9AE97)),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: td(const Color(0xFF111111), const Color(0xFFF2E9DF)),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 12,
              color: td(const Color(0xFF666666), const Color(0xFFB4A79A)),
              height: 1.3,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _OrbArea extends StatefulWidget {
  final _RecordingPhase phase;
  final VoidCallback onTap;

  const _OrbArea({required this.phase, required this.onTap});

  @override
  State<_OrbArea> createState() => _OrbAreaState();
}

class _OrbAreaState extends State<_OrbArea> with TickerProviderStateMixin {
  late AnimationController _ring1Ctrl, _ring2Ctrl, _haloCtrl, _breathCtrl;
  late Animation<double> _ring1Scale,
      _ring1Opacity,
      _ring2Scale,
      _ring2Opacity,
      _haloScale,
      _haloOpacity,
      _breathScale;

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _applyPhase(widget.phase);
  }

  void _setupAnimations() {
    _ring1Ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 2400));
    _ring2Ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 2400));
    _haloCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1800));
    _breathCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 2800))
      ..repeat(reverse: true);

    _ring1Scale = Tween(begin: 1.0, end: 1.9).animate(_ring1Ctrl);
    _ring1Opacity = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 0.5), weight: 30),
      TweenSequenceItem(tween: Tween(begin: 0.5, end: 0.0), weight: 70),
    ]).animate(_ring1Ctrl);

    _ring2Scale = Tween(begin: 1.0, end: 1.9).animate(_ring2Ctrl);
    _ring2Opacity = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 0.5), weight: 30),
      TweenSequenceItem(tween: Tween(begin: 0.5, end: 0.0), weight: 70),
    ]).animate(_ring2Ctrl);

    _haloScale = Tween(begin: 1.0, end: 1.12).animate(_haloCtrl);
    _haloOpacity = Tween(begin: 0.3, end: 0.55).animate(_haloCtrl);

    _breathScale = Tween(begin: 1.0, end: 1.02).animate(_breathCtrl);
  }

  void _applyPhase(_RecordingPhase phase) {
    if (phase == _RecordingPhase.recording) {
      _ring1Ctrl.repeat();
      Future.delayed(
          const Duration(milliseconds: 800), () => _ring2Ctrl.repeat());
      _haloCtrl.repeat(reverse: true);
      _breathCtrl.duration = const Duration(milliseconds: 1600);
      _breathScale = Tween(begin: 1.0, end: 1.06).animate(_breathCtrl);
      _breathCtrl.repeat(reverse: true);
    } else {
      _ring1Ctrl.stop();
      _ring1Ctrl.reset();
      _ring2Ctrl.stop();
      _ring2Ctrl.reset();
      _haloCtrl.stop();
      _haloCtrl.reset();
      _breathCtrl.duration = const Duration(milliseconds: 2800);
      _breathScale = Tween(begin: 1.0, end: 1.02).animate(_breathCtrl);
      _breathCtrl.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(covariant _OrbArea oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.phase != oldWidget.phase) _applyPhase(widget.phase);
  }

  @override
  void dispose() {
    _ring1Ctrl.dispose();
    _ring2Ctrl.dispose();
    _haloCtrl.dispose();
    _breathCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isListening = widget.phase == _RecordingPhase.recording;
    final isAnalyzing = widget.phase == _RecordingPhase.analyzing;

    final outerSize = MediaQuery.of(context).size.width * 0.65;
    final innerSize = outerSize * 0.78;

    return SizedBox(
      width: outerSize,
      height: outerSize,
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (isListening) ...[
            AnimatedBuilder(
              animation: _ring1Ctrl,
              builder: (_, __) => Transform.scale(
                scale: _ring1Scale.value,
                child: Container(
                  width: 240,
                  height: 240,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                        color: scheme.primary.withOpacity(_ring1Opacity.value),
                        width: 4),
                  ),
                ),
              ),
            ),
            AnimatedBuilder(
              animation: _ring2Ctrl,
              builder: (_, __) => Transform.scale(
                scale: _ring2Scale.value,
                child: Container(
                  width: 240,
                  height: 240,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                        color: scheme.primary.withOpacity(_ring2Opacity.value),
                        width: 4),
                  ),
                ),
              ),
            ),
            AnimatedBuilder(
              animation: _haloCtrl,
              builder: (_, __) => Transform.scale(
                scale: _haloScale.value,
                child: Container(
                  width: 270,
                  height: 270,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: scheme.primary.withOpacity(_haloOpacity.value),
                  ),
                ),
              ),
            ),
          ],
          AnimatedBuilder(
            animation: _breathCtrl,
            builder: (_, child) =>
                Transform.scale(scale: _breathScale.value, child: child),
            child: GestureDetector(
              onTap: isAnalyzing ? null : widget.onTap,
              child: Container(
                width: innerSize,
                height: innerSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFC9936A),
                  boxShadow: [
                    BoxShadow(
                        color: td(const Color(0xFFE9D3BF), const Color(0xFF3E3123)),
                        blurRadius: 40,
                        spreadRadius: 4,
                        offset: const Offset(0, 12))
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      isAnalyzing ? Icons.sync_rounded : Icons.mic_rounded,
                      color: Colors.white,
                      size: isAnalyzing ? 56 : 64,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      isListening
                          ? AppLocalizations.of(context).trackerTapToStop
                          : isAnalyzing
                              ? AppLocalizations.of(context).cryAnalyzerAnalyzingEllipsis
                              : AppLocalizations.of(context).cryAnalyzerTapToRecord,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProgressMeter extends StatefulWidget {
  final double screenWidth;
  const _ProgressMeter({required this.screenWidth});

  @override
  State<_ProgressMeter> createState() => _ProgressMeterState();
}

class _ProgressMeterState extends State<_ProgressMeter>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this,
        duration: const Duration(seconds: kCryMaxRecordSeconds))
      ..forward();
    _anim = Tween(begin: 0.0, end: 1.0).animate(_ctrl);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AnimatedBuilder(
      animation: _anim,
      builder: (_, __) {
        final elapsed =
            (_anim.value * kCryMaxRecordSeconds).toStringAsFixed(1);
        return Padding(
          padding: EdgeInsets.symmetric(
              horizontal: (widget.screenWidth - widget.screenWidth * 0.7) / 2),
          child: Column(
            children: [
              Container(
                height: 6,
                width: widget.screenWidth * 0.7,
                decoration: BoxDecoration(
                  color: scheme.outlineVariant.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(3),
                ),
                child: FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: _anim.value,
                  child: Container(
                    decoration: BoxDecoration(
                        color: scheme.primary,
                        borderRadius: BorderRadius.circular(3)),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                  AppLocalizations.of(context)
                      .cryAnalyzerElapsedOfMaxSeconds(elapsed, kCryMaxRecordSeconds),
                  style:
                      TextStyle(fontSize: 13, color: scheme.onSurfaceVariant)),
            ],
          ),
        );
      },
    );
  }
}

class _AnalyzingDots extends StatefulWidget {
  const _AnalyzingDots();
  @override
  State<_AnalyzingDots> createState() => _AnalyzingDotsState();
}

class _AnalyzingDotsState extends State<_AnalyzingDots>
    with TickerProviderStateMixin {
  late List<AnimationController> _ctrls;
  late List<Animation<double>> _scales;

  @override
  void initState() {
    super.initState();
    _ctrls = List.generate(
        3,
        (_) => AnimationController(
            vsync: this, duration: const Duration(milliseconds: 600)));
    _scales = _ctrls
        .map((c) => Tween(begin: 1.0, end: 1.7)
            .animate(CurvedAnimation(parent: c, curve: Curves.easeInOut)))
        .toList();
    for (int i = 0; i < 3; i++) {
      Future.delayed(Duration(milliseconds: i * 180),
          () => _ctrls[i].repeat(reverse: true));
    }
  }

  @override
  void dispose() {
    for (var c in _ctrls) c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
          3,
          (i) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: AnimatedBuilder(
                  animation: _ctrls[i],
                  builder: (_, __) => Transform.scale(
                    scale: _scales[i].value,
                    child: Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle, color: scheme.primary)),
                  ),
                ),
              )),
    );
  }
}

class _ResultCard extends StatefulWidget {
  final CryResult result;
  final int? usageRemaining;
  final VoidCallback onListenAgain;
  final VoidCallback onDone;
  final ValueChanged<bool> onFeedback;
  final VoidCallback onLogFeed;
  final VoidCallback onOpenTracker;

  const _ResultCard({
    required this.result,
    required this.usageRemaining,
    required this.onListenAgain,
    required this.onDone,
    required this.onFeedback,
    required this.onLogFeed,
    required this.onOpenTracker,
  });

  @override
  State<_ResultCard> createState() => _ResultCardState();
}

class _ResultCardState extends State<_ResultCard> {
  bool? _feedbackGiven;

  Future<void> _callForHelp() async {
    bool ok = false;
    for (final raw in const ['tel:', 'telprompt:', 'mobilephone-favorites:']) {
      try {
        final uri = Uri.parse(raw);
        if (await canLaunchUrl(uri)) {
          ok = await launchUrl(uri);
          if (ok) break;
        }
      } catch (_) {}
    }
    if (!ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text(AppLocalizations.of(context).cryAnalyzerCouldNotOpenDialerError),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    final result = widget.result;
    final confidencePct = (result.confidence * 100).round();
    final isBestGuess =
        result.key != 'uncertain' && result.confidence > 0 && result.confidence < 0.45;
    final secondLabel = result.secondKey != null
        ? localizedCryLabel(l10n, result.secondKey!,
            kCryLabels[result.secondKey] ?? result.secondKey!)
        : null;
    final showQuickFeed = result.key == 'hungry';
    final showQuickSleep = result.key == 'sleepy';

    final confidenceSuffix =
        confidencePct > 0 ? l10n.cryAnalyzerConfidenceSurePercent(confidencePct) : '';
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: scheme.onSecondary,
          borderRadius: BorderRadius.circular(28),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
                result.key == 'uncertain'
                    ? l10n.cryAnalyzerResultHmm
                    : isBestGuess
                        ? l10n.cryAnalyzerResultBestGuess(confidenceSuffix)
                        : l10n.cryAnalyzerResultBabySeems(confidenceSuffix),
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: scheme.onSurfaceVariant,
                    letterSpacing: 1)),
            if (isBestGuess) ...[
              const SizedBox(height: 6),
              Text(
                l10n.cryAnalyzerBestGuessDisclaimer,
                style: TextStyle(
                    fontSize: 12.5,
                    color: scheme.onSurfaceVariant,
                    height: 1.35),
              ),
            ],
            const SizedBox(height: 4),
            Text(localizedCryLabel(l10n, result.key, result.label),
                style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    color: scheme.onSurface)),
            if (secondLabel != null) ...[
              const SizedBox(height: 6),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  l10n.cryAnalyzerCouldAlsoBe(secondLabel),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
            if (result.redFlag) ...[
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFFDECEA),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFF5C6C0)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.favorite_rounded,
                            size: 20, color: Color(0xFFC0574A)),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            l10n.cryAnalyzerRedFlagWarning,
                            style: TextStyle(
                              fontSize: 13,
                              height: 1.4,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF8A3B31),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: _callForHelp,
                      icon: const Icon(Icons.call_rounded,
                          size: 18, color: Color(0xFF8A3B31)),
                      label: Text(l10n.cryAnalyzerRedFlagCallButton),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF8A3B31),
                        side: const BorderSide(color: Color(0xFFC0574A)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 16),
            Text(l10n.cryAnalyzerWhatToDoNowHeading,
                style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: scheme.onSurface)),
            const SizedBox(height: 12),
            ...localizedCrySteps(l10n, result.key).asMap().entries.map((e) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle, color: scheme.primary),
                        child: Center(
                            child: Text('${e.key + 1}',
                                style: TextStyle(
                                    color: scheme.onPrimary,
                                    fontWeight: FontWeight.w800))),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                          child: Text(e.value,
                              style: TextStyle(
                                  fontSize: 15,
                                  color: scheme.onSurfaceVariant,
                                  height: 1.45))),
                    ],
                  ),
                )),
            if (showQuickFeed || showQuickSleep) ...[
              const SizedBox(height: 4),
              GestureDetector(
                onTap: showQuickFeed ? widget.onLogFeed : widget.onOpenTracker,
                child: Container(
                  height: 46,
                  decoration: BoxDecoration(
                    color: scheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        showQuickFeed
                            ? Icons.local_drink_outlined
                            : Icons.bedtime_outlined,
                        size: 18,
                        color: scheme.primary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        showQuickFeed
                            ? l10n.cryAnalyzerLogFeedThatFollowsButton
                            : l10n.cryAnalyzerStartSleepInTrackerButton,
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 14,
                          color: scheme.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],
            Row(
              children: [
                Expanded(
                  child: Text(
                    _feedbackGiven != null
                        ? l10n.cryAnalyzerFeedbackThanks
                        : l10n.cryAnalyzerFeedbackWasThisRight,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ),
                if (_feedbackGiven == null) ...[
                  IconButton(
                    icon: const Icon(Icons.thumb_up_outlined, size: 20),
                    color: scheme.primary,
                    onPressed: () {
                      setState(() => _feedbackGiven = true);
                      widget.onFeedback(true);
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.thumb_down_outlined, size: 20),
                    color: scheme.onSurfaceVariant,
                    onPressed: () {
                      setState(() => _feedbackGiven = false);
                      widget.onFeedback(false);
                    },
                  ),
                ],
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: widget.onListenAgain,
                    child: Container(
                      height: 52,
                      decoration: BoxDecoration(
                          color: scheme.primary,
                          borderRadius: BorderRadius.circular(999)),
                      child: Center(
                          child: Text(l10n.cryAnalyzerListenAgainButton,
                              style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  color: scheme.onPrimary))),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: GestureDetector(
                    onTap: widget.onDone,
                    child: Container(
                      height: 52,
                      decoration: BoxDecoration(
                        border: Border.all(color: scheme.primary, width: 2),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Center(
                          child: Text(l10n.cryAnalyzerDoneButton,
                              style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  color: scheme.primary))),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Center(
              child: Text(
                widget.usageRemaining != null
                    ? l10n.cryAnalyzerGuidanceDisclaimerWithUsage(
                        widget.usageRemaining!)
                    : l10n.cryAnalyzerGuidanceDisclaimer,
                style: TextStyle(
                  fontSize: 11.5,
                  color: scheme.onSurfaceVariant.withOpacity(0.8),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorCard extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  final bool showSettings;
  final bool showRetry;

  const _ErrorCard({
    required this.message,
    required this.onRetry,
    this.showSettings = false,
    this.showRetry = true,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: scheme.outlineVariant.withOpacity(0.5)),
        ),
        child: Column(
          children: [
            Icon(Icons.error_outline_rounded, color: scheme.error, size: 48),
            const SizedBox(height: 16),
            Text(message,
                textAlign: TextAlign.center,
                style: TextStyle(color: scheme.onSurfaceVariant)),
            if (showRetry || showSettings) ...[
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (showRetry)
                Flexible(
                  child: ElevatedButton(
                      onPressed: onRetry,
                      child: Text(l10n.cryAnalyzerTryAgainButton)),
                ),
                if (showSettings) ...[
                  const SizedBox(width: 12),
                  Flexible(
                    child: OutlinedButton(
                      onPressed: openAppSettings,
                      child: Text(l10n.cryAnalyzerOpenSettingsButton),
                    ),
                  ),
                ],
              ],
            ),
            ],
          ],
        ),
      ),
    );
  }
}

class _HistoryTile extends StatelessWidget {
  final CryResult result;
  const _HistoryTile({required this.result});

  String _timeAgo(BuildContext context, DateTime t) {
    final l10n = AppLocalizations.of(context);
    final d = DateTime.now().difference(t);
    if (d.inMinutes < 1) return l10n.cryAnalyzerTimeAgoJustNow;
    if (d.inHours < 1) return l10n.cryAnalyzerTimeAgoMinutes(d.inMinutes);
    if (d.inDays < 1) return l10n.cryAnalyzerTimeAgoHours(d.inHours);
    return l10n.cryAnalyzerTimeAgoDays(d.inDays);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: scheme.surfaceContainer,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            Text(result.emoji, style: const TextStyle(fontSize: 22)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(localizedCryLabel(l10n, result.key, result.label),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                color: scheme.onSurface)),
                      ),
                      if (result.redFlag) ...[
                        const SizedBox(width: 6),
                        const Icon(Icons.medical_information_rounded,
                            size: 15, color: Color(0xFFC0574A)),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Text(_timeAgo(context, result.analyzedAt),
                style: TextStyle(
                    fontSize: 11.5, color: scheme.onSurfaceVariant)),
          ],
        ),
      ),
    );
  }
}

class _FedPillRow extends StatelessWidget {
  final List<String> options;
  final String? selected;
  final ValueChanged<String> onSelect;

  const _FedPillRow(
      {required this.options, required this.selected, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Text(AppLocalizations.of(context).cryAnalyzerLastFedLabel,
              style: TextStyle(
                  fontWeight: FontWeight.w700, color: scheme.onSurfaceVariant)),
          const SizedBox(width: 12),
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: options.map((opt) {
                  final isSelected = selected == opt;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: GestureDetector(
                      onTap: () => onSelect(opt),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? scheme.primary
                              : scheme.surfaceContainer,
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(
                              color: isSelected
                                  ? scheme.primary
                                  : scheme.outlineVariant),
                        ),
                        child: Text(
                          opt,
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: isSelected
                                ? scheme.onPrimary
                                : scheme.onSurface,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
