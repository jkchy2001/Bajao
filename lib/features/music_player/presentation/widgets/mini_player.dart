import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/animations/animated_widgets.dart';
import '../../../../core/animations/page_routes.dart';
import '../../../../core/services/audio_service.dart';
import '../pages/now_playing_screen.dart';

class MiniPlayer extends StatelessWidget {
  final String title;
  final String artist;
  final bool isPlaying;
  final VoidCallback onPlayPause;
  final VoidCallback onNext;
  final VoidCallback onPrevious;
  final AudioPlayerService audioService;

  const MiniPlayer({
    super.key,
    required this.title,
    required this.artist,
    required this.isPlaying,
    required this.onPlayPause,
    required this.onNext,
    required this.onPrevious,
    required this.audioService,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          ScalePageRoute(
            page: NowPlayingScreen(audioService: audioService),
          ),
        );
      },
      onVerticalDragUpdate: (details) {
        if (details.primaryDelta! < -20) {
          Navigator.of(context).push(
            ScalePageRoute(
              page: NowPlayingScreen(audioService: audioService),
            ),
          );
        }
      },
      child: Container(
        height: 70,
        margin: const EdgeInsets.all(16),
        decoration: AppTheme.glassomorphicBox(),
        child: AnimatedGlowingContainer(
          glowColor: AppTheme.neonPurple,
          maxGlowRadius: 10,
          minGlowRadius: 2,
          child: Row(
            children: [
              const SizedBox(width: 16),
              PulseAnimation(
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppTheme.neonBlue.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.music_note, color: AppTheme.neonBlue),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      artist,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.7),
                        fontSize: 12,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.skip_previous),
                color: Colors.white,
                onPressed: onPrevious,
              ),
              IconButton(
                icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
                color: AppTheme.neonBlue,
                onPressed: onPlayPause,
              ),
              IconButton(
                icon: const Icon(Icons.skip_next),
                color: Colors.white,
                onPressed: onNext,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
