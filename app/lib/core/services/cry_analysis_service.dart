import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';

import '../api/api_client.dart';

class CryClassification {
  final String key;
  final String label;
  final String emoji;
  final String reason;
  final List<String> steps;
  final double confidence;
  final String source;
  final String? secondKey;
  final double? secondConfidence;
  final bool redFlag;
  final String? id;
  final int? usageRemaining;

  const CryClassification({
    required this.key,
    required this.label,
    required this.emoji,
    required this.reason,
    required this.steps,
    required this.confidence,
    required this.source,
    this.secondKey,
    this.secondConfidence,
    this.redFlag = false,
    this.id,
    this.usageRemaining,
  });
}

const kCryLabels = {
  'hungry': 'Hungry',
  'sleepy': 'Sleepy',
  'pain_discomfort': 'Pain or discomfort',
  'attention': 'Seeking attention',
  'discomfort': 'Pain or discomfort',
  'burp': 'Pain or discomfort',
  'colic': 'Pain or discomfort',
  'pain': 'Pain or discomfort',
  'teething': 'Pain or discomfort',
  'illness': 'Pain or discomfort',
  'overstimulated': 'Seeking attention',
};

class CryAnalysisException implements Exception {
  final String message;
  final bool isDailyCap;
  CryAnalysisException(this.message, {this.isDailyCap = false});
  @override
  String toString() => message;
}

class CryAnalysisService {
  final ApiClient _api = ApiClient();

  Future<CryClassification> analyze(
    String audioPath, {
    required Map<String, int?> context,
    int? durationMs,
    CancelToken? cancelToken,
  }) async {
    final file = File(audioPath);
    if (!await file.exists()) {
      throw CryAnalysisException('cryAnalyzerNoRecordingFoundError');
    }
    final bytes = await file.readAsBytes();
    final b64 = base64Encode(bytes);

    try {
      final res = await _api.post(
        '/api/cry/analyze',
        cancelToken: cancelToken,
        options: Options(
          sendTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 60),
        ),
        data: {
        'audioBase64': b64,
        'format': 'wav',
        'durationMs': durationMs,
        'ts': DateTime.now().millisecondsSinceEpoch,
        'context': {
          'babyAgeDays': context['babyAgeDays'],
          'minsSinceFeed': context['minsSinceFeed'],
          'minsSinceSleep': context['minsSinceSleep'],
          'minsSinceDiaper': context['minsSinceDiaper'],
        },
        },
      );

      final r = (res is Map ? res['result'] : null) as Map?;
      if (r == null) {
        throw CryAnalysisException('cryAnalyzerEmptyResponseError');
      }
      final usage = (res['usage'] as Map?) ?? const {};
      final rawSteps = r['steps'];
      return CryClassification(
        key: (r['key'] ?? 'uncertain').toString(),
        label: (r['label'] ?? 'Not sure yet').toString(),
        emoji: (r['emoji'] ?? '🤔').toString(),
        reason: (r['reason'] ?? '').toString(),
        steps: rawSteps is List
            ? rawSteps.map((s) => s.toString()).toList()
            : const [],
        confidence: (r['confidence'] as num?)?.toDouble() ?? 0.0,
        source: (r['source'] ?? 'server').toString(),
        secondKey: r['secondKey']?.toString(),
        secondConfidence: (r['secondConfidence'] as num?)?.toDouble(),
        redFlag: r['redFlag'] == true,
        id: r['id']?.toString(),
        usageRemaining: (usage['remaining'] as num?)?.toInt(),
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) rethrow;
      final code = e.response?.statusCode;
      if (code == 429) {
        throw CryAnalysisException('cryAnalyzerDailyLimitError', isDailyCap: true);
      }
      if (code == 401) {
        throw CryAnalysisException('cryAnalyzerNotLoggedInError');
      }
      if (code == 404) {
        throw CryAnalysisException('cryAnalyzerServiceUpgradingError');
      }
      if (code == 413) {
        throw CryAnalysisException('cryAnalyzerClipTooLargeError');
      }
      if (code == 400) {
        throw CryAnalysisException('cryAnalyzerNoCryHeardError');
      }
      if (code != null && code >= 500) {
        throw CryAnalysisException('cryAnalyzerServiceUnavailableError');
      }
      throw CryAnalysisException('cryAnalyzerNetworkError');
    }
  }

  Future<void> sendFeedback(String logId,
      {required bool helpful, String? correctedLabel}) async {
    await _api.patch('/api/cry/$logId/feedback', data: {
      'helpful': helpful,
      if (correctedLabel != null) 'correctedLabel': correctedLabel,
    });
  }
}
