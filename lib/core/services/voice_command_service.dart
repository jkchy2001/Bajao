import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import '../../../../core/services/audio_service.dart';

class VoiceCommandService {
  final AudioPlayerService _audioService;
  final SpeechToText _speechToText = SpeechToText();
  bool _isListening = false;

  VoiceCommandService(this._audioService);

  Future<void> initialize() async {
    final available = await _speechToText.initialize();
    if (!available) {
      debugPrint('Speech recognition not available');
    }
  }

  Future<void> startListening() async {
    if (!_isListening) {
      _isListening = true;
      await _speechToText.listen(
        onResult: _handleVoiceCommand,
        listenFor: const Duration(seconds: 5),
        pauseFor: const Duration(seconds: 3),
        listenOptions: SpeechListenOptions(partialResults: false),
        localeId: 'en_US',
      );
    }
  }

  void stopListening() {
    _speechToText.stop();
    _isListening = false;
  }

  void _handleVoiceCommand(SpeechRecognitionResult result) {
    if (result.finalResult) {
      final command = result.recognizedWords.toLowerCase();
      
      if (command.contains('play')) {
        _audioService.play();
      } else if (command.contains('pause') || command.contains('stop')) {
        _audioService.pause();
      } else if (command.contains('next') || command.contains('skip')) {
        _audioService.skipToNext();
      } else if (command.contains('previous') || command.contains('back')) {
        _audioService.skipToPrevious();
      } else if (command.contains('volume up')) {
        _audioService.setVolume(_audioService.volume + 0.1);
      } else if (command.contains('volume down')) {
        _audioService.setVolume(_audioService.volume - 0.1);
      } else if (command.contains('shuffle')) {
        _audioService.toggleShuffle();
      } else if (command.contains('repeat')) {
        _audioService.toggleRepeatMode();
      } else if (command.contains('favorite') || command.contains('like')) {
        _audioService.toggleFavorite();
      }
    }
  }

  bool get isListening => _isListening;
}
