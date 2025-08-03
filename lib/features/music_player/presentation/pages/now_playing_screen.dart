import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:audio_video_progress_bar/audio_video_progress_bar.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/services/audio_service.dart';
import '../../../../core/animations/animated_widgets.dart';
import '../widgets/audio_visualizer.dart';
import 'lyrics_screen.dart';

class NowPlayingScreen extends StatefulWidget {
  final AudioPlayerService audioService;

  const NowPlayingScreen({
    super.key,
    required this.audioService,
  });

  @override
  State<NowPlayingScreen> createState() => _NowPlayingScreenState();
}

class _NowPlayingScreenState extends State<NowPlayingScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _rotationController;
  bool _isPlaying = false;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      duration: const Duration(seconds: 10),
      vsync: this,
    )..repeat();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.black,
              AppTheme.neonPurple.withOpacity(0.3),
              AppTheme.neonBlue.withOpacity(0.2),
            ],
          ),
        ),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: SafeArea(
            child: Column(
              children: [
                _buildAppBar(),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildAlbumArt(),
                      _buildSongInfo(),
                      _buildVisualizer(),
                      _buildProgressBar(),
                      _buildControls(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: AppTheme.glassomorphicBox(),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.keyboard_arrow_down),
            color: Colors.white,
            onPressed: () => Navigator.pop(context),
          ),
          const Text(
            'Now Playing',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.queue_music),
            color: Colors.white,
            onPressed: () {
              // Show queue
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAlbumArt() {
    return AnimatedGlowingContainer(
      glowColor: AppTheme.neonBlue,
      maxGlowRadius: 30,
      minGlowRadius: 10,
      child: Container(
        width: 300,
        height: 300,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: RotationTransition(
            turns: _rotationController,
            child: Container(
              decoration: const BoxDecoration(
                gradient: SweepGradient(
                  colors: [
                    AppTheme.neonBlue,
                    AppTheme.neonPurple,
                    AppTheme.neonPink,
                    AppTheme.neonTeal,
                    AppTheme.neonBlue,
                  ],
                ),
              ),
              child: const WaveAnimation(
                child: Icon(
                  Icons.music_note,
                  size: 100,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSongInfo() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        children: [
          const Text(
            'Song Title',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Artist • Album',
            style: TextStyle(
              color: Colors.white.withOpacity(0.7),
              fontSize: 16,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildVisualizer() {
    return const SizedBox(
      height: 100,
      child: AudioVisualizer(),
    );
  }

  Widget _buildProgressBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: StreamBuilder<PositionData>(
        stream: widget.audioService.positionDataStream,
        builder: (context, snapshot) {
          final positionData = snapshot.data;
          return ProgressBar(
            progress: positionData?.position ?? Duration.zero,
            total: positionData?.duration ?? Duration.zero,
            buffered: positionData?.bufferedPosition ?? Duration.zero,
            onSeek: widget.audioService.seek,
            baseBarColor: Colors.white.withOpacity(0.1),
            progressBarColor: AppTheme.neonBlue,
            bufferedBarColor: AppTheme.neonBlue.withOpacity(0.3),
            thumbColor: AppTheme.neonBlue,
            timeLabelTextStyle: const TextStyle(color: Colors.white),
          );
        },
      ),
    );
  }

  Widget _buildControls() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.glassomorphicBox(),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(
                icon: const Icon(Icons.shuffle),
                color: Colors.white,
                onPressed: () {
                  // Toggle shuffle
                },
              ),
              IconButton(
                icon: const Icon(Icons.skip_previous),
                color: Colors.white,
                iconSize: 36,
                onPressed: () {
                  // Previous track
                },
              ),
              AnimatedGlowingContainer(
                glowColor: _isPlaying ? AppTheme.neonBlue : AppTheme.neonPurple,
                child: Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        AppTheme.neonBlue,
                        AppTheme.neonPurple.withOpacity(0.8),
                      ],
                    ),
                  ),
                  child: IconButton(
                    icon: Icon(_isPlaying ? Icons.pause : Icons.play_arrow),
                    color: Colors.white,
                    iconSize: 40,
                    onPressed: () {
                      setState(() {
                        _isPlaying = !_isPlaying;
                      });
                      if (_isPlaying) {
                        widget.audioService.play();
                        _rotationController.repeat();
                      } else {
                        widget.audioService.pause();
                        _rotationController.stop();
                      }
                    },
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.skip_next),
                color: Colors.white,
                iconSize: 36,
                onPressed: () {
                  // Next track
                },
              ),
              IconButton(
                icon: const Icon(Icons.repeat),
                color: Colors.white,
                onPressed: () {
                  // Toggle repeat
                },
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(
                icon: const Icon(Icons.equalizer),
                color: Colors.white,
                onPressed: () {
                  // Navigate to equalizer
                },
              ),
              IconButton(
                icon: const Icon(Icons.playlist_play),
                color: Colors.white,
                onPressed: () {
                  // Show queue
                },
              ),
              IconButton(
                icon: const Icon(Icons.lyrics),
                color: Colors.white,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LyricsScreen(
                        title: 'Current Song',
                        artist: 'Artist Name',
                        position: 0,
                        lyricsText: 'No lyrics available', // Add actual lyrics here
                      ),
                    ),
                  );
                },
              ),
              IconButton(
                icon: const Icon(Icons.favorite_border),
                color: Colors.white,
                onPressed: () {
                  // Toggle favorite
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _rotationController.dispose();
    super.dispose();
  }
}
