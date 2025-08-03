import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/services/audio_service.dart';
import '../../../../core/animations/animated_widgets.dart';

class CarModeScreen extends StatefulWidget {
  final AudioPlayerService audioService;

  const CarModeScreen({
    super.key,
    required this.audioService,
  });

  @override
  State<CarModeScreen> createState() => _CarModeScreenState();
}

class _CarModeScreenState extends State<CarModeScreen> {
  bool _isPlaying = false;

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
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              const Spacer(),
              _buildNowPlaying(),
              const Spacer(),
              _buildControls(),
              const SizedBox(height: 32),
              _buildQuickActions(),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.glassomorphicBox(),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back),
            iconSize: 32,
            color: Colors.white,
            onPressed: () => Navigator.pop(context),
          ),
          const SizedBox(width: 16),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Car Mode',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Simplified controls for driving',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNowPlaying() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 32),
      padding: const EdgeInsets.all(24),
      decoration: AppTheme.glassomorphicBox(),
      child: Column(
        children: [
          const Text(
            'Now Playing',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Song Title',
            style: TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          const Text(
            'Artist Name',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 24,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.timer, color: Colors.white70),
              const SizedBox(width: 8),
              Text(
                '3:45 / 5:30',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildControls() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildControlButton(
          icon: Icons.skip_previous,
          size: 48,
          onPressed: () {
            // Previous track
          },
        ),
        AnimatedGlowingContainer(
          glowColor: _isPlaying ? AppTheme.neonBlue : AppTheme.neonPurple,
          child: _buildControlButton(
            icon: _isPlaying ? Icons.pause : Icons.play_arrow,
            size: 72,
            onPressed: () {
              setState(() {
                _isPlaying = !_isPlaying;
              });
              if (_isPlaying) {
                widget.audioService.play();
              } else {
                widget.audioService.pause();
              }
            },
          ),
        ),
        _buildControlButton(
          icon: Icons.skip_next,
          size: 48,
          onPressed: () {
            // Next track
          },
        ),
      ],
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required double size,
    required VoidCallback onPressed,
  }) {
    return Container(
      width: size * 1.5,
      height: size * 1.5,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [
            AppTheme.neonBlue.withOpacity(0.5),
            AppTheme.neonPurple.withOpacity(0.3),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.neonBlue.withOpacity(0.2),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: IconButton(
        icon: Icon(icon),
        iconSize: size,
        color: Colors.white,
        onPressed: onPressed,
      ),
    );
  }

  Widget _buildQuickActions() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 32),
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.glassomorphicBox(),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildQuickActionButton(
            icon: Icons.shuffle,
            label: 'Shuffle',
            onPressed: () {
              // Toggle shuffle
            },
          ),
          _buildQuickActionButton(
            icon: Icons.repeat,
            label: 'Repeat',
            onPressed: () {
              // Toggle repeat
            },
          ),
          _buildQuickActionButton(
            icon: Icons.playlist_play,
            label: 'Queue',
            onPressed: () {
              // Show queue
            },
          ),
          _buildQuickActionButton(
            icon: Icons.favorite_border,
            label: 'Like',
            onPressed: () {
              // Toggle favorite
            },
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withOpacity(0.1),
          ),
          child: IconButton(
            icon: Icon(icon),
            iconSize: 32,
            color: Colors.white,
            onPressed: onPressed,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}
