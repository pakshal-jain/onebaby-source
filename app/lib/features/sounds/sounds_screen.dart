import 'dart:async';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../shared/widgets/custome_app_bar.dart';
import '../../l10n/generated/app_localizations.dart';

class _SoundItem {
  final String id;
  final String name;
  final String asset;
  final String? imageAsset;
  final Color Function(ColorScheme) getBgColor;

  const _SoundItem({
    required this.id,
    required this.name,
    required this.asset,
    this.imageAsset,
    required this.getBgColor,
  });
}

Color _lightColorForId(String id, ColorScheme scheme) {
  final int h = id.hashCode & 0xFFFFF;
  final double hue = (h % 360).toDouble();
  final c = HSLColor.fromAHSL(1.0, hue, 0.28, 0.90).toColor();
  return c;
}
List<_SoundItem> _buildSounds(AppLocalizations l10n) => [
  _SoundItem(
    id: 'abcd_song',
    name: l10n.soundNameAbcdSong,
    asset: 'sounds/29audios/abcd-Song.mp3',
    imageAsset: 'assets/sounds/abcd song.svg',
    getBgColor: (scheme) => _lightColorForId('abcd_song', scheme),
  ),
  _SoundItem(
    id: 'ba_ba_black_sheep',
    name: l10n.soundNameBaaBaaBlackSheep,
    asset: 'sounds/29audios/baa-baa-black-sheep.mp3',
    imageAsset: 'assets/sounds/ba ba black sheep.svg',
    getBgColor: (scheme) => _lightColorForId('ba_ba_black_sheep', scheme),
  ),
  _SoundItem(
    id: 'bingo',
    name: l10n.soundNameBingo,
    asset: 'sounds/29audios/bingo.mp3',
    imageAsset: 'assets/sounds/bingo.svg',
    getBgColor: (scheme) => _lightColorForId('bingo', scheme),
  ),
  _SoundItem(
    id: 'brahms_lullaby',
    name: l10n.soundNameBrahmsLullaby,
    asset: 'sounds/29audios/brahms-lullaby.mp3',
    imageAsset: 'assets/sounds/brahms lullaby.svg',
    getBgColor: (scheme) => _lightColorForId('brahms_lullaby', scheme),
  ),
  _SoundItem(
    id: 'calming_rain',
    name: l10n.soundNameCalmingRain,
    asset: 'sounds/29audios/calming-rain.mp3',
    imageAsset: 'assets/sounds/calming rain.svg',
    getBgColor: (scheme) => _lightColorForId('calming_rain', scheme),
  ),
  _SoundItem(
    id: 'head_shoulders',
    name: l10n.soundNameHeadShoulders,
    asset: 'sounds/29audios/head-shoulders-knees-and-toes.mp3',
    imageAsset: 'assets/sounds/head shoulders.svg',
    getBgColor: (scheme) => _lightColorForId('head_shoulders', scheme),
  ),
  _SoundItem(
    id: 'heartbeat',
    name: l10n.soundNameHeartbeat,
    asset: 'sounds/29audios/heartbeat-sound.mp3',
    imageAsset: 'assets/sounds/heartbeat sound.svg',
    getBgColor: (scheme) => _lightColorForId('heartbeat', scheme),
  ),
  _SoundItem(
    id: 'hey_diddle',
    name: l10n.soundNameHeyDiddle,
    asset: 'sounds/29audios/hey-diddle-diddle.mp3',
    imageAsset: 'assets/sounds/hey diddle.svg',
    getBgColor: (scheme) => _lightColorForId('hey_diddle', scheme),
  ),
  _SoundItem(
    id: 'hickory_dickory',
    name: l10n.soundNameHickoryDickory,
    asset: 'sounds/29audios/hickory-dickory-dock.mp3',
    imageAsset: 'assets/sounds/hickory dickory.svg',
    getBgColor: (scheme) => _lightColorForId('hickory_dickory', scheme),
  ),
  _SoundItem(
    id: 'humm',
    name: l10n.soundNameHumming,
    asset: 'sounds/humm.mp3',
    imageAsset: 'assets/sounds/lullaby baby sleep.svg',
    getBgColor: (scheme) => _lightColorForId('humm', scheme),
  ),
  _SoundItem(
    id: 'hush_little_baby',
    name: l10n.soundNameHushLittleBaby,
    asset: 'sounds/29audios/hush-little-baby.mp3',
    imageAsset: 'assets/sounds/hush little baby.svg',
    getBgColor: (scheme) => _lightColorForId('hush_little_baby', scheme),
  ),
  _SoundItem(
    id: 'i_am_a_little_teapot',
    name: l10n.soundNameIAmALittleTeapot,
    asset: 'sounds/29audios/i-am-a-little-teapot.mp3',
    imageAsset: 'assets/sounds/i am a little teapot.svg',
    getBgColor: (scheme) => _lightColorForId('i_am_a_little_teapot', scheme),
  ),
  _SoundItem(
    id: 'if_youre_happy',
    name: l10n.soundNameIfYoureHappy,
    asset: 'sounds/29audios/if-youre-happy-and-you-know-it.mp3',
    imageAsset: 'assets/sounds/if youre happy.svg',
    getBgColor: (scheme) => _lightColorForId('if_youre_happy', scheme),
  ),
  _SoundItem(
    id: 'incy_wincy_spider',
    name: l10n.soundNameIncyWincySpider,
    asset: 'sounds/29audios/incy-wincy-spider.mp3',
    imageAsset: 'assets/sounds/incy wincy spider.svg',
    getBgColor: (scheme) => _lightColorForId('incy_wincy_spider', scheme),
  ),
  _SoundItem(
    id: 'low_pink_noise',
    name: l10n.soundNameLowPinkNoise,
    asset: 'sounds/29audios/low-pink-noise.mp3',
    imageAsset: 'assets/sounds/low pink noise.svg',
    getBgColor: (scheme) => _lightColorForId('low_pink_noise', scheme),
  ),
  _SoundItem(
    id: 'lullaby_baby_sleep',
    name: l10n.soundNameLullaby,
    asset: 'sounds/29audios/lullaby-baby-sleep-music.mp3',
    imageAsset: 'assets/sounds/lullaby baby sleep.svg',
    getBgColor: (scheme) => _lightColorForId('lullaby_baby_sleep', scheme),
  ),
  _SoundItem(
    id: 'mary_had_a_little_lamb',
    name: l10n.soundNameMaryHadALittleLamb,
    asset: 'sounds/29audios/mary-had-a-little-lamb.mp3',
    imageAsset: 'assets/sounds/mary had a little lamb.svg',
    getBgColor: (scheme) => _lightColorForId('mary_had_a_little_lamb', scheme),
  ),
  _SoundItem(
    id: 'old_macdonald',
    name: l10n.soundNameOldMacDonald,
    asset: 'sounds/29audios/old-macdonald-had-a-farm.mp3',
    imageAsset: 'assets/sounds/old macdonald had a farm.svg',
    getBgColor: (scheme) => _lightColorForId('old_macdonald', scheme),
  ),
  _SoundItem(
    id: 'one_two_buckle_my_shoe',
    name: l10n.soundNameOneTwoBuckleMyShoe,
    asset: 'sounds/29audios/one-two-buckle-my-shoe.mp3',
    imageAsset: 'assets/sounds/one two buckle my.svg',
    getBgColor: (scheme) => _lightColorForId('one_two_buckle_my_shoe', scheme),
  ),
  _SoundItem(
    id: 'pat_a_cake',
    name: l10n.soundNamePatACake,
    asset: 'sounds/29audios/pat-a-cake.mp3',
    imageAsset: 'assets/sounds/pat a cake.svg',
    getBgColor: (scheme) => _lightColorForId('pat_a_cake', scheme),
  ),
  _SoundItem(
    id: 'peace_relax_rain_and',
    name: l10n.soundNamePeaceRelaxRain,
    asset: 'sounds/29audios/peace_relax-rain-and-thunder-for-better-sleep.mp3',
    imageAsset: 'assets/sounds/peace relax rain and.svg',
    getBgColor: (scheme) => _lightColorForId('peace_relax_rain_and', scheme),
  ),
  _SoundItem(
    id: 'rock_a_bye_baby',
    name: l10n.soundNameRockABye,
    asset: 'sounds/29audios/rock-a-bye-baby.mp3',
    imageAsset: 'assets/sounds/rock a bye baby.svg',
    getBgColor: (scheme) => _lightColorForId('rock_a_bye_baby', scheme),
  ),
  _SoundItem(
    id: 'row_row_row_your_boat',
    name: l10n.soundNameRowRowRowYourBoat,
    asset: 'sounds/29audios/row-row-row-your-boat.mp3',
    imageAsset: 'assets/sounds/row row row your boat.svg',
    getBgColor: (scheme) => _lightColorForId('row_row_row_your_boat', scheme),
  ),
  _SoundItem(
    id: 'soft_brown_noise',
    name: l10n.soundNameSoftBrownNoise,
    asset: 'sounds/29audios/soft-brown-noise.mp3',
    imageAsset: 'assets/sounds/soft brown noise.svg',
    getBgColor: (scheme) => _lightColorForId('soft_brown_noise', scheme),
  ),
  _SoundItem(
    id: 'soft_lullaby_spanish',
    name: l10n.soundNameSoftLullabySpanish,
    asset: 'sounds/29audios/soft-lullaby-in-spanish.mp3',
    imageAsset: 'assets/sounds/soft lullaby in spanish.svg',
    getBgColor: (scheme) => _lightColorForId('soft_lullaby_spanish', scheme),
  ),
  _SoundItem(
    id: 'soothing_ocean_waves',
    name: l10n.soundNameSoothingOceanWaves,
    asset: 'sounds/29audios/soothing-ocean-waves.mp3',
    imageAsset: 'assets/sounds/soothing ocean waves.svg',
    getBgColor: (scheme) => _lightColorForId('soothing_ocean_waves', scheme),
  ),
  _SoundItem(
    id: 'the_forest_is_dreaming',
    name: l10n.soundNameTheForestIsDreaming,
    asset: 'sounds/29audios/the-forest-is-dreaming-lullaby.mp3',
    imageAsset: 'assets/sounds/the forest is dreaming.svg',
    getBgColor: (scheme) => _lightColorForId('the_forest_is_dreaming', scheme),
  ),
  _SoundItem(
    id: 'twinkle_twinkle',
    name: l10n.soundNameTwinkleTwinkle,
    asset: 'sounds/29audios/twinkle-twinkle-little-star.mp3',
    imageAsset: 'assets/sounds/twinkle twinkle.svg',
    getBgColor: (scheme) => _lightColorForId('twinkle_twinkle', scheme),
  ),
  _SoundItem(
    id: 'wheels_on_the_bus',
    name: l10n.soundNameWheelsOnTheBus,
    asset: 'sounds/29audios/wheels-on-the-bus.mp3',
    imageAsset: 'assets/sounds/wheels on the bus.svg',
    getBgColor: (scheme) => _lightColorForId('wheels_on_the_bus', scheme),
  ),
  _SoundItem(
    id: 'white_noise',
    name: l10n.soundNameWhiteNoise,
    asset: 'sounds/29audios/white-noise.mp3',
    imageAsset: 'assets/sounds/white noise.svg',
    getBgColor: (scheme) => _lightColorForId('white_noise', scheme),
  ),
];

final _playingIdProvider = StateProvider<String?>((ref) => null);
final _isPausedProvider = StateProvider<bool>((ref) => false);
final _currentTabProvider = StateProvider<int>((ref) => 0);
final _volumeProvider = StateProvider<double>((ref) => 0.7);
final _loopProvider = StateProvider<bool>((ref) => true);
final _favoritesProvider = StateNotifierProvider<_FavoritesNotifier, Set<String>>((ref) {
  return _FavoritesNotifier();
});

class _FavoritesNotifier extends StateNotifier<Set<String>> {
  static const _kKey = 'obaby:sound_favorites';

  _FavoritesNotifier() : super({}) {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_kKey);
    if (saved != null && mounted) state = saved.toSet();
  }

  void toggleFavorite(String id) {
    if (state.contains(id)) {
      state = {...state}..remove(id);
    } else {
      state = {...state, id};
    }
    _persist();
  }

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_kKey, state.toList());
  }
}

class SoundsScreen extends ConsumerStatefulWidget {
  const SoundsScreen({super.key});

  @override
  ConsumerState<SoundsScreen> createState() => _SoundsScreenState();
}

class _SoundsScreenState extends ConsumerState<SoundsScreen> {
  final AudioPlayer _player = AudioPlayer();

  int? _sleepMinutes;
  Timer? _sleepTimer;

  Duration _currentPosition = Duration.zero;
  Duration _totalDuration = Duration.zero;

  @override
  void initState() {
    super.initState();

    _player.onPositionChanged.listen((position) {
      if (!mounted) return;

      setState(() {
        _currentPosition = position;
      });
    });

    _player.onDurationChanged.listen((duration) {
      if (!mounted) return;

      setState(() {
        _totalDuration = duration;
      });
    });
    _player.onPlayerComplete.listen((event) {
      if (!mounted) return;

      _sleepTimer?.cancel();
      _sleepTimer = null;

      ref.read(_playingIdProvider.notifier).state = null;

      setState(() {
        _currentPosition = Duration.zero;
      });
    });
  }
  String _formatDuration(Duration duration) {
    final minutes =
    duration.inMinutes.remainder(60).toString().padLeft(2, '0');

    final seconds =
    duration.inSeconds.remainder(60).toString().padLeft(2, '0');

    return '$minutes:$seconds';
  }

  @override
  void dispose() {
    _sleepTimer?.cancel();
    _player.stop();
    _player.dispose();
    ref.read(_playingIdProvider.notifier).state = null;
    ref.read(_isPausedProvider.notifier).state = false;
    super.dispose();
  }

  Future<void> _stopSound() async {
    _sleepTimer?.cancel();
    _sleepTimer = null;
    await _player.stop();
    if (mounted) {
      ref.read(_playingIdProvider.notifier).state = null;
      ref.read(_isPausedProvider.notifier).state = false;
    }
  }

  void _setSleepTimer(int? minutes) {
    _sleepTimer?.cancel();
    _sleepTimer = null;
    setState(() => _sleepMinutes = minutes);
    if (minutes == null) return;
    if (ref.read(_playingIdProvider) == null) return;
    _sleepTimer = Timer(Duration(minutes: minutes), () {
      _stopSound();
    });
  }

  Future<void> _toggleSound(_SoundItem sound) async {
    final playing = ref.read(_playingIdProvider);
    final isPaused = ref.read(_isPausedProvider);

    try {
      if (playing == sound.id) {
        if (isPaused) {
          await _player.resume();
          ref.read(_isPausedProvider.notifier).state = false;
        } else {
          await _player.pause();
          ref.read(_isPausedProvider.notifier).state = true;
        }
        return;
      }

      await _player.stop();

      _sleepTimer?.cancel();
      _sleepTimer = null;

      final currentVol = ref.read(_volumeProvider);
      await _player.setVolume(currentVol);

      await _player.setReleaseMode(
        ref.read(_loopProvider)
            ? ReleaseMode.loop
            : ReleaseMode.release,
      );

      ref.read(_playingIdProvider.notifier).state = sound.id;
      ref.read(_isPausedProvider.notifier).state = false;

      await _player.play(AssetSource(sound.asset));

      if (_sleepMinutes != null) {
        _sleepTimer = Timer(
          Duration(minutes: _sleepMinutes!),
              () {
            _stopSound();
          },
        );
      }
    } catch (e, stackTrace) {
      debugPrint('Sound playback error: $e');
      debugPrintStack(stackTrace: stackTrace);

      ref.read(_playingIdProvider.notifier).state = null;
      ref.read(_isPausedProvider.notifier).state = false;

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            behavior: SnackBarBehavior.floating,
            content: Text(
              AppLocalizations.of(context)
                  .soundsCouldNotPlay(sound.name),
            ),
            duration: const Duration(seconds: 2),
          ),
        );
      }
    }
  }

  Future<void> _updateVolume(double value) async {
    ref.read(_volumeProvider.notifier).state = value;
    await _player.setVolume(value);
  }

  Future<void> _toggleLoop() async {
    final next = !ref.read(_loopProvider);
    ref.read(_loopProvider.notifier).state = next;
    try {
      await _player
          .setReleaseMode(next ? ReleaseMode.loop : ReleaseMode.release);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);

    final playingId = ref.watch(_playingIdProvider);
    final activeTab = ref.watch(_currentTabProvider);
    final favorites = ref.watch(_favoritesProvider);
    final volume = ref.watch(_volumeProvider);

    final kSounds = _buildSounds(l10n);
    final displayedSounds = activeTab == 0
        ? kSounds
        : kSounds.where((s) => favorites.contains(s.id)).toList();

    final currentSound = playingId != null
        ? kSounds.firstWhere((s) => s.id == playingId)
        : null;

    return CustomAppBar(
      title: l10n.soundsAppBarTitle,
      subtitle: l10n.soundsAppBarSubtitle,
      imageAsset: 'assets/images/soundstoolbaby.png',
      bottomNavigationBar: currentSound==null?SizedBox(): Padding(
        padding:
        const EdgeInsets.fromLTRB(
          16,
          12,
          16,
          12,
        ),
        child:
        _buildModernPlayer(
          scheme,
          currentSound!,
          favorites.contains(
            currentSound.id,
          ),
        ),
      ),
      onBack: () => Navigator.of(context).maybePop(),

      searchWidget: Container(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: scheme.onSecondary,
          borderRadius: BorderRadius.circular(20)
        ),
        child: Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () => ref.read(_currentTabProvider.notifier).state = 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: activeTab == 0 ? scheme.surfaceContainer : Colors.transparent,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.music_note_rounded,
                        size: 16,
                        color: activeTab == 0 ? scheme.primary : scheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        l10n.soundsTabAllSounds,
                        style: TextStyle(
                          fontFamily: 'Nunito',
                          fontWeight: FontWeight.w800,
                          fontSize: 13,
                          color: activeTab == 0 ? scheme.primary : scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: GestureDetector(
                onTap: () => ref.read(_currentTabProvider.notifier).state = 1,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: activeTab == 1 ? scheme.surfaceContainer : Colors.transparent,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.star_rounded,
                        size: 16,
                        color: activeTab == 1 ? scheme.primary : scheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        l10n.soundsTabFavorites,
                        style: TextStyle(
                          fontFamily: 'Nunito',
                          fontWeight: FontWeight.w800,
                          fontSize: 13,
                          color: activeTab == 1 ? scheme.primary : scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      slivers: [
        const SliverToBoxAdapter(
          child: SizedBox(height: 16),
        ),

        displayedSounds.isEmpty
            ? SliverFillRemaining(
          hasScrollBody: false,
          child: Center(
            child: Column(
              mainAxisAlignment:
              MainAxisAlignment.center,
              children: [
                Icon(
                  Icons
                      .favorite_border_rounded,
                  size: 48,
                  color: scheme
                      .onSurfaceVariant
                      .withValues(
                    alpha: 0.4,
                  ),
                ),

                const SizedBox(
                  height: 12,
                ),

                Text(
                  l10n.soundsNoFavoritesYet,
                  style: TextStyle(
                    fontFamily:
                    'Nunito',
                    color: scheme
                        .onSurfaceVariant,
                    fontWeight:
                    FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        )
            : SliverPadding(
          padding:
          const EdgeInsets.symmetric(
            horizontal: 16,
          ),
          sliver: SliverList(
            delegate:
            SliverChildBuilderDelegate(
                  (context, index) {
                final sound =
                displayedSounds[index];

                final isPlaying =
                    playingId ==
                        sound.id;

                final isFav =
                favorites.contains(
                  sound.id,
                );

                return Column(
                  children: [
                    _buildSoundListTile(
                      scheme,
                      sound,
                      isPlaying,
                      isFav,
                    ),

                    if (index <
                        displayedSounds
                            .length -
                            1)
                      Divider(
                        color: scheme
                            .outlineVariant
                            .withValues(
                          alpha: 0.4,
                        ),
                        height: 1,
                        indent: 72,
                      ),
                  ],
                );
              },
              childCount:
              displayedSounds.length,
            ),
          ),
        ),

      ],    );
  }

  Widget _buildSoundListTile(ColorScheme scheme, _SoundItem sound, bool isPlaying, bool isFav) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: sound.getBgColor(scheme),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: sound.imageAsset != null
                  ? (sound.imageAsset!.toLowerCase().endsWith('.svg')
                      ? SvgPicture.asset(
                          sound.imageAsset!,
                        )
                      : Image.asset(
                          sound.imageAsset!,
                          width: 22,
                          height: 22,
                        ))
                  : Icon(Icons.music_note_rounded, color: scheme.onPrimaryContainer, size: 22),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              sound.name,
              style: TextStyle(
                fontFamily: 'Nunito',
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: scheme.onSurface,
              ),
            ),
          ),
          IconButton(
            onPressed: () => _toggleSound(sound),
            icon: Icon(
              isPlaying ? Icons.pause_circle_filled_rounded : Icons.play_circle_filled_rounded,
              color: scheme.primary,
              size: 32,
            ),
          ),
          IconButton(
            onPressed: () => ref.read(_favoritesProvider.notifier).toggleFavorite(sound.id),
            icon: Icon(
              isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
              color: isFav ? scheme.primary : scheme.onSurfaceVariant,
              size: 22,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModernPlayer(
      ColorScheme scheme,
      _SoundItem sound,
      bool isFav,
      ) {
    final isPlaying =
        ref.watch(_playingIdProvider) == sound.id &&
            !ref.watch(_isPausedProvider);
    return SafeArea(

      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: scheme.surfaceContainer,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.06),
              spreadRadius: 1,
            )
          ],
          borderRadius: BorderRadius.circular(30),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
      
            Row(
              children: [
      
                Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    color: sound.getBgColor(scheme),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: sound.imageAsset != null
                        ? (sound.imageAsset!
                        .toLowerCase()
                        .endsWith('.svg')
                        ? SvgPicture.asset(
                      sound.imageAsset!,
                    )
                        : Image.asset(
                      sound.imageAsset!,
                    ))
                        : Icon(
                      Icons.music_note_rounded,
                      color: scheme.primary,
                    ),
                  ),
                ),
      
                const SizedBox(width: 14),
      
                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        sound.name,
                        maxLines: 1,
                        overflow:
                        TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight:
                          FontWeight.w800,
                          color:
                          scheme.onSurface,
                        ),
                      ),
      
                      const SizedBox(height: 2),
      
                      Text(
                        AppLocalizations.of(context).soundsAmbientAudioLabel,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight:
                          FontWeight.w600,
                          color: scheme
                              .onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 8),
      
                InkWell(
                  borderRadius:
                  BorderRadius.circular(100),
                  onTap: () {
                    ref
                        .read(
                      _favoritesProvider
                          .notifier,
                    )
                        .toggleFavorite(
                      sound.id,
                    );
                  },
                  child: Padding(
                    padding:
                    const EdgeInsets.all(6),
                    child: Icon(
                      isFav
                          ? Icons
                          .favorite_rounded
                          : Icons
                          .favorite_border_rounded,
                      size: 22,
                      color: isFav
                          ? Colors.redAccent
                          : scheme
                          .onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
      
            const SizedBox(height: 10),
      
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
      
                      Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _formatDuration(_currentPosition),
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                          Text(
                            _formatDuration(_totalDuration),
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
      
                      const SizedBox(height: 8),
      
                      SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          trackHeight: 3,
                          activeTrackColor: scheme.primary,
                          inactiveTrackColor:
                          scheme.outlineVariant.withOpacity(.25),
                          thumbColor: scheme.primary,
                          overlayColor: Colors.transparent,
                          overlayShape:
                          SliderComponentShape.noOverlay,
                          thumbShape:
                          const RoundSliderThumbShape(
                            enabledThumbRadius: 5,
                          ),
                        ),
                        child: Slider(
                          value: _currentPosition.inSeconds
                              .toDouble()
                              .clamp(
                            0,
                            _totalDuration.inSeconds == 0
                                ? 1
                                : _totalDuration.inSeconds
                                .toDouble(),
                          ),
                          min: 0,
                          max: _totalDuration.inSeconds == 0
                              ? 1
                              : _totalDuration.inSeconds
                              .toDouble(),
                          onChanged: (value) async {
                            await _player.seek(
                              Duration(
                                seconds: value.toInt(),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
      
                const SizedBox(width: 16),
      
                InkWell(
                  borderRadius: BorderRadius.circular(100),
                  onTap: () async {
                    await _toggleSound(sound);
                  },
                  child: Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: scheme.primary,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: scheme.primary.withOpacity(.25),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Icon(
                      isPlaying
                          ? Icons.pause_rounded
                          : Icons.play_arrow_rounded,
                      color: scheme.onPrimary,
                      size: 25,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Icon(
                  Icons.bedtime_rounded,
                  size: 16,
                  color: scheme.primary,
                ),
                const SizedBox(width: 6),
                Text(
                  AppLocalizations.of(context).soundsSleepTimerLabel,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: scheme.onSurface,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            Row(
              children: [
                _sleepChip(scheme, 15),
                const SizedBox(width: 6),
                _sleepChip(scheme, 30),
                const SizedBox(width: 6),
                _sleepChip(scheme, 60),
                const SizedBox(width: 6),
                _sleepChip(scheme, null),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Icon(
                  Icons.volume_down_rounded,
                  size: 18,
                  color: scheme.onSurfaceVariant,
                ),
                Expanded(
                  child: SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      trackHeight: 3,
                      activeTrackColor: scheme.primary,
                      inactiveTrackColor:
                          scheme.outlineVariant.withOpacity(.25),
                      thumbColor: scheme.primary,
                      overlayColor: Colors.transparent,
                      overlayShape: SliderComponentShape.noOverlay,
                      thumbShape: const RoundSliderThumbShape(
                        enabledThumbRadius: 5,
                      ),
                    ),
                    child: Slider(
                      value: ref.watch(_volumeProvider).clamp(0.0, 1.0),
                      min: 0,
                      max: 1,
                      onChanged: (v) => _updateVolume(v),
                    ),
                  ),
                ),
                Icon(
                  Icons.volume_up_rounded,
                  size: 18,
                  color: scheme.onSurfaceVariant,
                ),
                const SizedBox(width: 10),
                InkWell(
                  borderRadius: BorderRadius.circular(100),
                  onTap: _toggleLoop,
                  child: Container(
                    padding: const EdgeInsets.all(7),
                    decoration: BoxDecoration(
                      color: ref.watch(_loopProvider)
                          ? scheme.primary.withOpacity(0.15)
                          : Colors.transparent,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.repeat_rounded,
                      size: 18,
                      color: ref.watch(_loopProvider)
                          ? scheme.primary
                          : scheme.onSurfaceVariant.withOpacity(0.5),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                InkWell(
                  borderRadius: BorderRadius.circular(100),
                  onTap: _stopSound,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: scheme.errorContainer,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.stop_rounded,
                          size: 16,
                          color: scheme.onErrorContainer,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          AppLocalizations.of(context).soundsStopButton,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: scheme.onErrorContainer,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _sleepChip(
      ColorScheme scheme,
      int? minutes,
      ) {
    final selected = _sleepMinutes == minutes;

    return InkWell(
      onTap: () => _setSleepTimer(minutes),
      borderRadius: BorderRadius.circular(100),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 6,
        ),
        decoration: BoxDecoration(
          color: selected
              ? scheme.primary
              : scheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(100),
        ),
        child: Text(
          minutes == null
              ? AppLocalizations.of(context).soundsSleepChipOff
              : AppLocalizations.of(context).soundsSleepChipMinutes(minutes),
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: selected
                ? scheme.onPrimary
                : scheme.onSurface,
          ),
        ),
      ),
    );
  }

  Widget _buildSleepChip(
    ColorScheme scheme, {
    required String label,
    required int? minutes,
  }) {
    final selected = _sleepMinutes == minutes;
    return GestureDetector(
      onTap: () => _setSleepTimer(minutes),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: selected ? scheme.primary : scheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected
                ? scheme.primary
                : scheme.outlineVariant.withOpacity(0.6),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: 'Nunito',
            fontSize: 11,
            fontWeight: FontWeight.w800,
            color: selected ? scheme.onPrimary : scheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

