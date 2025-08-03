import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:audio_session/audio_session.dart';
import 'package:rxdart/rxdart.dart';
import 'package:flutter/foundation.dart';

class AudioPlayerService {
  final AudioPlayer _player = AudioPlayer();
  
  // Streams for UI updates
  Stream<Duration> get position => _player.positionStream;
  Stream<Duration?> get duration => _player.durationStream;
  Stream<bool> get playing => _player.playingStream;
  Stream<PlayerState> get playerState => _player.playerStateStream;

  // Computed stream for progress bar
  Stream<PositionData> get positionDataStream =>
      Rx.combineLatest3<Duration, Duration?, Duration, PositionData>(
        _player.positionStream,
        _player.durationStream,
        _player.bufferedPositionStream,
        (position, duration, bufferedPosition) =>
            PositionData(position, duration ?? Duration.zero, bufferedPosition),
      );
      
  // Volume control
  double get volume => _player.volume;
  Future<void> setVolume(double volume) async {
    await _player.setVolume(volume.clamp(0.0, 1.0));
  }

  // Playback controls
  Future<void> skipToNext() async {
    await _player.seekToNext();
  }

  Future<void> skipToPrevious() async {
    await _player.seekToPrevious();
  }

  Future<void> toggleShuffle() async {
    final mode = _player.shuffleModeEnabled;
    await _player.setShuffleModeEnabled(!mode);
  }

  Future<void> toggleRepeatMode() async {
    final modes = [
      LoopMode.off,
      LoopMode.one,
      LoopMode.all,
    ];
    final currentIndex = modes.indexOf(_player.loopMode);
    final nextIndex = (currentIndex + 1) % modes.length;
    await _player.setLoopMode(modes[nextIndex]);
  }

  // Favorites functionality
  final ValueNotifier<Set<String>> _favorites = ValueNotifier<Set<String>>({});
  
  Future<void> toggleFavorite() async {
    if (_player.sequence?.isEmpty ?? true) return;
    
    final currentItem = _player.sequence![_player.currentIndex!].tag as MediaItem;
    final favorites = _favorites.value;
    
    if (favorites.contains(currentItem.id)) {
      favorites.remove(currentItem.id);
    } else {
      favorites.add(currentItem.id);
    }
    
    _favorites.value = Set.from(favorites);
  }

  bool isFavorite(String id) => _favorites.value.contains(id);
  ValueNotifier<Set<String>> get favorites => _favorites;

  Future<void> init() async {
    try {
      // Configure audio session
      final session = await AudioSession.instance;
      await session.configure(const AudioSessionConfiguration.music());
    } catch (e) {
      debugPrint('Error initializing audio session: $e');
    }
  }

  Future<void> setAudioSource(String url, {
    required String title,
    required String artist,
    String? album,
    String? artUrl,
  }) async {
    try {
      await _player.setAudioSource(
        AudioSource.uri(
          Uri.parse(url),
          tag: MediaItem(
            id: url,
            title: title,
            artist: artist,
            album: album,
            artUri: artUrl != null ? Uri.parse(artUrl) : null,
          ),
        ),
      );
    } catch (e) {
      debugPrint('Error loading audio source: $e');
    }
  }

  Future<void> play() => _player.play();
  Future<void> pause() => _player.pause();
  Future<void> seek(Duration position) => _player.seek(position);
  Future<void> stop() => _player.stop();
  Future<void> setSpeed(double speed) => _player.setSpeed(speed);

  // Set the volume multiplier for a specific frequency band
  Future<void> setEqualizerBand(int bandIndex, double gain) async {
    try {
      // Note: Custom equalizer implementation would go here
      // For now, we'll just adjust the overall volume as a basic implementation
      await _player.setVolume(gain.clamp(0.0, 1.0));
    } catch (e) {
      debugPrint('Error setting equalizer band: $e');
    }
  }

  Future<void> setEqualizer(List<BandGain> bands) async {
    try {
      // Calculate the average gain across all bands
      double avgGain = bands.fold(0.0, (sum, band) => sum + band.gain) / bands.length;
      await _player.setVolume(avgGain.clamp(0.0, 1.0));
    } catch (e) {
      debugPrint('Error setting equalizer: $e');
    }
  }

  void dispose() {
    _player.dispose();
  }
}

class PositionData {
  final Duration position;
  final Duration duration;
  final Duration bufferedPosition;

  PositionData(this.position, this.duration, this.bufferedPosition);
}

class BandGain {
  final int bandId;
  final double gain;

  BandGain(this.bandId, this.gain);
}
