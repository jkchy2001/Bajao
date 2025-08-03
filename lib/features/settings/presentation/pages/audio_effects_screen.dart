import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/services/audio_service.dart';

class AudioEffectsScreen extends StatefulWidget {
  final AudioPlayerService audioService;

  const AudioEffectsScreen({
    super.key,
    required this.audioService,
  });

  @override
  State<AudioEffectsScreen> createState() => _AudioEffectsScreenState();
}

class _AudioEffectsScreenState extends State<AudioEffectsScreen> {
  late SharedPreferences _prefs;

  // Virtualizer
  bool _virtualizerEnabled = false;
  double _virtualizerStrength = 500;

  // Bass Boost
  bool _bassBoostEnabled = false;
  double _bassStrength = 0;

  // Reverb
  bool _reverbEnabled = false;
  String _reverbPreset = 'LARGE_HALL';

  // 3D Audio
  bool _spatialAudioEnabled = false;
  double _spatialStrength = 50;

  // Visualizer
  String _visualizerStyle = 'BARS';
  bool _visualizerGlow = true;
  double _visualizerSensitivity = 1.0;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    _prefs = await SharedPreferences.getInstance();
    setState(() {
      _virtualizerEnabled = _prefs.getBool('virtualizerEnabled') ?? false;
      _virtualizerStrength = _prefs.getDouble('virtualizerStrength') ?? 500;
      _bassBoostEnabled = _prefs.getBool('bassBoostEnabled') ?? false;
      _bassStrength = _prefs.getDouble('bassStrength') ?? 0;
      _reverbEnabled = _prefs.getBool('reverbEnabled') ?? false;
      _reverbPreset = _prefs.getString('reverbPreset') ?? 'LARGE_HALL';
      _spatialAudioEnabled = _prefs.getBool('spatialAudioEnabled') ?? false;
      _spatialStrength = _prefs.getDouble('spatialStrength') ?? 50;
      _visualizerStyle = _prefs.getString('visualizerStyle') ?? 'BARS';
      _visualizerGlow = _prefs.getBool('visualizerGlow') ?? true;
      _visualizerSensitivity = _prefs.getDouble('visualizerSensitivity') ?? 1.0;
    });
  }

  Future<void> _saveSettings() async {
    await _prefs.setBool('virtualizerEnabled', _virtualizerEnabled);
    await _prefs.setDouble('virtualizerStrength', _virtualizerStrength);
    await _prefs.setBool('bassBoostEnabled', _bassBoostEnabled);
    await _prefs.setDouble('bassStrength', _bassStrength);
    await _prefs.setBool('reverbEnabled', _reverbEnabled);
    await _prefs.setString('reverbPreset', _reverbPreset);
    await _prefs.setBool('spatialAudioEnabled', _spatialAudioEnabled);
    await _prefs.setDouble('spatialStrength', _spatialStrength);
    await _prefs.setString('visualizerStyle', _visualizerStyle);
    await _prefs.setBool('visualizerGlow', _visualizerGlow);
    await _prefs.setDouble('visualizerSensitivity', _visualizerSensitivity);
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
                    _buildVisualizerSection(),
                    const SizedBox(height: 24),
                    _buildVirtualizerSection(),
                    const SizedBox(height: 24),
                    _buildBassBoostSection(),
                    const SizedBox(height: 24),
                    _buildReverbSection(),
                    const SizedBox(height: 24),
                    _buildSpatialAudioSection(),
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
            'Audio Effects & Visualizer',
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

  Widget _buildVisualizerSection() {
    return Container(
      decoration: AppTheme.glassomorphicBox(),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Visualizer',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            children: [
              ChoiceChip(
                label: const Text('Bars'),
                selected: _visualizerStyle == 'BARS',
                onSelected: (selected) {
                  if (selected) {
                    setState(() {
                      _visualizerStyle = 'BARS';
                    });
                    _saveSettings();
                  }
                },
              ),
              ChoiceChip(
                label: const Text('Wave'),
                selected: _visualizerStyle == 'WAVE',
                onSelected: (selected) {
                  if (selected) {
                    setState(() {
                      _visualizerStyle = 'WAVE';
                    });
                    _saveSettings();
                  }
                },
              ),
              ChoiceChip(
                label: const Text('Circle'),
                selected: _visualizerStyle == 'CIRCLE',
                onSelected: (selected) {
                  if (selected) {
                    setState(() {
                      _visualizerStyle = 'CIRCLE';
                    });
                    _saveSettings();
                  }
                },
              ),
              ChoiceChip(
                label: const Text('Particles'),
                selected: _visualizerStyle == 'PARTICLES',
                onSelected: (selected) {
                  if (selected) {
                    setState(() {
                      _visualizerStyle = 'PARTICLES';
                    });
                    _saveSettings();
                  }
                },
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Glow Effect',
                style: TextStyle(color: Colors.white),
              ),
              Switch(
                value: _visualizerGlow,
                onChanged: (value) {
                  setState(() {
                    _visualizerGlow = value;
                  });
                  _saveSettings();
                },
                activeColor: AppTheme.neonBlue,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Sensitivity: ${(_visualizerSensitivity * 100).toStringAsFixed(0)}%',
            style: const TextStyle(color: Colors.white),
          ),
          Slider(
            value: _visualizerSensitivity,
            min: 0.1,
            max: 2.0,
            divisions: 19,
            activeColor: AppTheme.neonBlue,
            inactiveColor: Colors.white.withOpacity(0.3),
            onChanged: (value) {
              setState(() {
                _visualizerSensitivity = value;
              });
            },
            onChangeEnd: (value) {
              _saveSettings();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildVirtualizerSection() {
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
                'Virtualizer',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Switch(
                value: _virtualizerEnabled,
                onChanged: (value) {
                  setState(() {
                    _virtualizerEnabled = value;
                  });
                  _saveSettings();
                },
                activeColor: AppTheme.neonBlue,
              ),
            ],
          ),
          if (_virtualizerEnabled) ...[
            const SizedBox(height: 16),
            Text(
              'Strength: ${(_virtualizerStrength / 1000).toStringAsFixed(2)}',
              style: const TextStyle(color: Colors.white),
            ),
            Slider(
              value: _virtualizerStrength,
              min: 0,
              max: 1000,
              divisions: 100,
              activeColor: AppTheme.neonBlue,
              inactiveColor: Colors.white.withOpacity(0.3),
              onChanged: (value) {
                setState(() {
                  _virtualizerStrength = value;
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

  Widget _buildBassBoostSection() {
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
                'Bass Boost',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Switch(
                value: _bassBoostEnabled,
                onChanged: (value) {
                  setState(() {
                    _bassBoostEnabled = value;
                  });
                  _saveSettings();
                },
                activeColor: AppTheme.neonBlue,
              ),
            ],
          ),
          if (_bassBoostEnabled) ...[
            const SizedBox(height: 16),
            Text(
              'Strength: ${(_bassStrength / 1000).toStringAsFixed(2)}',
              style: const TextStyle(color: Colors.white),
            ),
            Slider(
              value: _bassStrength,
              min: 0,
              max: 1000,
              divisions: 100,
              activeColor: AppTheme.neonBlue,
              inactiveColor: Colors.white.withOpacity(0.3),
              onChanged: (value) {
                setState(() {
                  _bassStrength = value;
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

  Widget _buildReverbSection() {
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
                'Reverb',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Switch(
                value: _reverbEnabled,
                onChanged: (value) {
                  setState(() {
                    _reverbEnabled = value;
                  });
                  _saveSettings();
                },
                activeColor: AppTheme.neonBlue,
              ),
            ],
          ),
          if (_reverbEnabled) ...[
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              children: [
                for (var preset in [
                  'SMALL_ROOM',
                  'MEDIUM_ROOM',
                  'LARGE_ROOM',
                  'MEDIUM_HALL',
                  'LARGE_HALL',
                  'PLATE'
                ])
                  ChoiceChip(
                    label: Text(preset.replaceAll('_', ' ')),
                    selected: _reverbPreset == preset,
                    onSelected: (selected) {
                      if (selected) {
                        setState(() {
                          _reverbPreset = preset;
                        });
                        _saveSettings();
                      }
                    },
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSpatialAudioSection() {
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
                '3D Spatial Audio',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Switch(
                value: _spatialAudioEnabled,
                onChanged: (value) {
                  setState(() {
                    _spatialAudioEnabled = value;
                  });
                  _saveSettings();
                },
                activeColor: AppTheme.neonBlue,
              ),
            ],
          ),
          if (_spatialAudioEnabled) ...[
            const SizedBox(height: 16),
            Text(
              'Strength: ${_spatialStrength.toStringAsFixed(0)}%',
              style: const TextStyle(color: Colors.white),
            ),
            Slider(
              value: _spatialStrength,
              min: 0,
              max: 100,
              divisions: 100,
              activeColor: AppTheme.neonBlue,
              inactiveColor: Colors.white.withOpacity(0.3),
              onChanged: (value) {
                setState(() {
                  _spatialStrength = value;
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
}
