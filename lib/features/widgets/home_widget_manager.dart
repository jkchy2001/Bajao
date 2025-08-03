import 'package:flutter/material.dart';
import 'package:home_widget/home_widget.dart';

class HomeWidgetManager {
  static const String _appWidgetProviderClass =
      'com.bajao.app.AppWidgetProvider';
  
  static Future<void> updateSmallWidget({
    required String songTitle,
    required String artist,
    required bool isPlaying,
  }) async {
    try {
      await HomeWidget.saveWidgetData('songTitle', songTitle);
      await HomeWidget.saveWidgetData('artist', artist);
      await HomeWidget.saveWidgetData('isPlaying', isPlaying);
      
      await HomeWidget.updateWidget(
        androidName: _appWidgetProviderClass,
        iOSName: 'BajaoMusicWidget',
      );
    } catch (e) {
      debugPrint('Error updating widget: $e');
    }
  }

  static Future<void> updateMediumWidget({
    required String songTitle,
    required String artist,
    required String album,
    required bool isPlaying,
    required Duration position,
    required Duration duration,
  }) async {
    try {
      await HomeWidget.saveWidgetData('songTitle', songTitle);
      await HomeWidget.saveWidgetData('artist', artist);
      await HomeWidget.saveWidgetData('album', album);
      await HomeWidget.saveWidgetData('isPlaying', isPlaying);
      await HomeWidget.saveWidgetData('position', position.inSeconds);
      await HomeWidget.saveWidgetData('duration', duration.inSeconds);
      
      await HomeWidget.updateWidget(
        androidName: '${_appWidgetProviderClass}Medium',
        iOSName: 'BajaoMusicWidgetMedium',
      );
    } catch (e) {
      debugPrint('Error updating widget: $e');
    }
  }

  static Future<void> updateLargeWidget({
    required String songTitle,
    required String artist,
    required String album,
    required bool isPlaying,
    required Duration position,
    required Duration duration,
    required List<String> queue,
  }) async {
    try {
      await HomeWidget.saveWidgetData('songTitle', songTitle);
      await HomeWidget.saveWidgetData('artist', artist);
      await HomeWidget.saveWidgetData('album', album);
      await HomeWidget.saveWidgetData('isPlaying', isPlaying);
      await HomeWidget.saveWidgetData('position', position.inSeconds);
      await HomeWidget.saveWidgetData('duration', duration.inSeconds);
      await HomeWidget.saveWidgetData('queue', queue.join('|'));
      
      await HomeWidget.updateWidget(
        androidName: '${_appWidgetProviderClass}Large',
        iOSName: 'BajaoMusicWidgetLarge',
      );
    } catch (e) {
      debugPrint('Error updating widget: $e');
    }
  }

  static Future<void> setupWidgetClicks() async {
    HomeWidget.widgetClicked.listen((uri) {
      // Handle widget click events
      final action = uri?.queryParameters['action'];
      switch (action) {
        case 'play':
          // Handle play
          break;
        case 'pause':
          // Handle pause
          break;
        case 'next':
          // Handle next
          break;
        case 'previous':
          // Handle previous
          break;
        case 'openPlayer':
          // Open now playing screen
          break;
      }
    });
  }
}
