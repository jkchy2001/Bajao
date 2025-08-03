import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/services/audio_service.dart';

class EqualizerScreen extends StatefulWidget {
  final AudioPlayerService audioService;

  const EqualizerScreen({
    super.key,
    required this.audioService,
  });

  @override
  State<EqualizerScreen> createState() => _EqualizerScreenState();
}

class _EqualizerScreenState extends State<EqualizerScreen> {
  final List<double> _frequencies = [60, 170, 310, 600, 1000, 3000, 6000, 12000, 14000, 16000];
  final List<double> _gains = List.filled(10, 0.0);
  bool _isEnabled = true;

  void _updateEqualizer() {
    final List<BandGain> bands = [];
    for (int i = 0; i < _frequencies.length; i++) {
      bands.add(BandGain(i, _gains[i]));
    }
    widget.audioService.setEqualizer(bands);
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
                child: _buildEqualizerBands(),
              ),
              _buildPresets(),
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
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back),
            color: Colors.white,
            onPressed: () => Navigator.pop(context),
          ),
          const Text(
            'Equalizer',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          Switch(
            value: _isEnabled,
            onChanged: (value) {
              setState(() {
                _isEnabled = value;
              });
              if (!value) {
                for (int i = 0; i < _gains.length; i++) {
                  _gains[i] = 0.0;
                }
                _updateEqualizer();
              }
            },
            activeColor: AppTheme.neonBlue,
          ),
        ],
      ),
    );
  }

  Widget _buildEqualizerBands() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(
          _frequencies.length,
          (index) => _buildBand(index),
        ),
      ),
    );
  }

  Widget _buildBand(int index) {
    return Column(
      children: [
        Expanded(
          child: RotatedBox(
            quarterTurns: 3,
            child: SliderTheme(
              data: SliderTheme.of(context).copyWith(
                activeTrackColor: AppTheme.neonBlue,
                inactiveTrackColor: Colors.white.withOpacity(0.1),
                thumbColor: AppTheme.neonBlue,
                overlayColor: AppTheme.neonBlue.withOpacity(0.2),
                trackHeight: 2.0,
              ),
              child: Slider(
                value: _gains[index],
                min: -15.0,
                max: 15.0,
                onChanged: _isEnabled
                    ? (value) {
                        setState(() {
                          _gains[index] = value;
                        });
                        _updateEqualizer();
                      }
                    : null,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          '${_frequencies[index]}Hz',
          style: TextStyle(
            color: Colors.white.withOpacity(0.7),
            fontSize: 12,
          ),
        ),
        Text(
          '${_gains[index].toStringAsFixed(1)}dB',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildPresets() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.glassomorphicBox(),
      child: Column(
        children: [
          const Text(
            'Presets',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildPresetButton('Flat'),
                _buildPresetButton('Rock'),
                _buildPresetButton('Pop'),
                _buildPresetButton('Jazz'),
                _buildPresetButton('Classical'),
                _buildPresetButton('Bass Boost'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPresetButton(String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: ElevatedButton(
        onPressed: _isEnabled
            ? () {
                // Apply preset
              }
            : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppTheme.neonPurple.withOpacity(0.3),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(
              color: AppTheme.neonBlue,
              width: 1,
            ),
          ),
        ),
        child: Text(label),
      ),
    );
  }
}
