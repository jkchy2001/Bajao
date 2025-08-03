import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/services/audio_service.dart';

class PlaybackSettingsScreen extends StatefulWidget {
  final AudioPlayerService audioService;

  const PlaybackSettingsScreen({
    super.key,
    required this.audioService,
  });

  @override
  State<PlaybackSettingsScreen> createState() => _PlaybackSettingsScreenState();
}

class _PlaybackSettingsScreenState extends State<PlaybackSettingsScreen> {
  late SharedPreferences _prefs;
  
  // Sleep timer
  bool _sleepTimerEnabled = false;
  int _sleepTimerMinutes = 30;
  
  // Crossfade
  bool _crossfadeEnabled = false;
  double _crossfadeDuration = 3.0;
  
  // Audio normalization
  bool _normalizationEnabled = false;
  double _targetLoudness = -14.0;
  
  // Playback speed
  double _playbackSpeed = 1.0;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    _prefs = await SharedPreferences.getInstance();
    setState(() {
      _sleepTimerEnabled = _prefs.getBool('sleepTimerEnabled') ?? false;
      _sleepTimerMinutes = _prefs.getInt('sleepTimerMinutes') ?? 30;
      _crossfadeEnabled = _prefs.getBool('crossfadeEnabled') ?? false;
      _crossfadeDuration = _prefs.getDouble('crossfadeDuration') ?? 3.0;
      _normalizationEnabled = _prefs.getBool('normalizationEnabled') ?? false;
      _targetLoudness = _prefs.getDouble('targetLoudness') ?? -14.0;
      _playbackSpeed = _prefs.getDouble('playbackSpeed') ?? 1.0;
    });
  }

  Future<void> _saveSettings() async {
    await _prefs.setBool('sleepTimerEnabled', _sleepTimerEnabled);
    await _prefs.setInt('sleepTimerMinutes', _sleepTimerMinutes);
    await _prefs.setBool('crossfadeEnabled', _crossfadeEnabled);
    await _prefs.setDouble('crossfadeDuration', _crossfadeDuration);
    await _prefs.setBool('normalizationEnabled', _normalizationEnabled);
    await _prefs.setDouble('targetLoudness', _targetLoudness);
    await _prefs.setDouble('playbackSpeed', _playbackSpeed);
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
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    _buildSleepTimerSection(),
                    const SizedBox(height: 24),
                    _buildCrossfadeSection(),
                    const SizedBox(height: 24),
                    _buildNormalizationSection(),
                    const SizedBox(height: 24),
                    _buildPlaybackSpeedSection(),
                  ],
                ),
              ),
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
            color: Colors.white,
            onPressed: () => Navigator.pop(context),
          ),
          const SizedBox(width: 16),
          const Text(
            'Playback Settings',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSleepTimerSection() {
    return Container(
      decoration: AppTheme.glassomorphicBox(),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Sleep Timer',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Switch(
                value: _sleepTimerEnabled,
                onChanged: (value) {
                  setState(() {
                    _sleepTimerEnabled = value;
                  });
                  _saveSettings();
                },
                activeColor: AppTheme.neonBlue,
              ),
            ],
          ),
          if (_sleepTimerEnabled) ...[
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Stop playing in $_sleepTimerMinutes minutes',
                  style: const TextStyle(color: Colors.white),
                ),
                PopupMenuButton<int>(
                  icon: const Icon(Icons.timer, color: AppTheme.neonBlue),
                  onSelected: (minutes) {
                    setState(() {
                      _sleepTimerMinutes = minutes;
                    });
                    _saveSettings();
                  },
                  itemBuilder: (context) => [
                    for (var minutes in [15, 30, 45, 60, 90])
                      PopupMenuItem(
                        value: minutes,
                        child: Text('$minutes minutes'),
                      ),
                  ],
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildCrossfadeSection() {
    return Container(
      decoration: AppTheme.glassomorphicBox(),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Crossfade',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Switch(
                value: _crossfadeEnabled,
                onChanged: (value) {
                  setState(() {
                    _crossfadeEnabled = value;
                  });
                  _saveSettings();
                },
                activeColor: AppTheme.neonBlue,
              ),
            ],
          ),
          if (_crossfadeEnabled) ...[
            const SizedBox(height: 16),
            Text(
              'Crossfade duration: ${_crossfadeDuration.toStringAsFixed(1)} seconds',
              style: const TextStyle(color: Colors.white),
            ),
            Slider(
              value: _crossfadeDuration,
              min: 1.0,
              max: 12.0,
              divisions: 22,
              activeColor: AppTheme.neonBlue,
              inactiveColor: Colors.white.withOpacity(0.3),
              onChanged: (value) {
                setState(() {
                  _crossfadeDuration = value;
                });
              },
              onChangeEnd: (value) {
                _saveSettings();
              },
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildNormalizationSection() {
    return Container(
      decoration: AppTheme.glassomorphicBox(),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Audio Normalization',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Switch(
                value: _normalizationEnabled,
                onChanged: (value) {
                  setState(() {
                    _normalizationEnabled = value;
                  });
                  _saveSettings();
                },
                activeColor: AppTheme.neonBlue,
              ),
            ],
          ),
          if (_normalizationEnabled) ...[
            const SizedBox(height: 16),
            Text(
              'Target loudness: ${_targetLoudness.toStringAsFixed(1)} dB LUFS',
              style: const TextStyle(color: Colors.white),
            ),
            Slider(
              value: _targetLoudness,
              min: -23.0,
              max: -9.0,
              divisions: 28,
              activeColor: AppTheme.neonBlue,
              inactiveColor: Colors.white.withOpacity(0.3),
              onChanged: (value) {
                setState(() {
                  _targetLoudness = value;
                });
              },
              onChangeEnd: (value) {
                _saveSettings();
              },
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPlaybackSpeedSection() {
    return Container(
      decoration: AppTheme.glassomorphicBox(),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Playback Speed',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Speed: ${_playbackSpeed.toStringAsFixed(2)}x',
            style: const TextStyle(color: Colors.white),
          ),
          Slider(
            value: _playbackSpeed,
            min: 0.5,
            max: 2.0,
            divisions: 30,
            activeColor: AppTheme.neonBlue,
            inactiveColor: Colors.white.withOpacity(0.3),
            onChanged: (value) {
              setState(() {
                _playbackSpeed = value;
              });
              widget.audioService.setSpeed(value);
            },
            onChangeEnd: (value) {
              _saveSettings();
            },
          ),
          Wrap(
            spacing: 8,
            children: [0.5, 0.75, 1.0, 1.25, 1.5, 2.0].map((speed) {
              return TextButton(
                onPressed: () {
                  setState(() {
                    _playbackSpeed = speed;
                  });
                  widget.audioService.setSpeed(speed);
                  _saveSettings();
                },
                child: Text(
                  '${speed}x',
                  style: TextStyle(
                    color: _playbackSpeed == speed
                        ? AppTheme.neonBlue
                        : Colors.white,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
