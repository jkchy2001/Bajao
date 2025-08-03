import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class PermissionService {
  Future<bool> requestInitialPermissions(BuildContext context) async {
    // List of permissions needed for Android 9 and above
    Map<Permission, String> permissions = {
      Permission.storage: 'Storage access is needed to play your music files',
      Permission.notification: 'Notifications are used for playback controls',
      Permission.microphone: 'Microphone access is needed for voice commands',
      Permission.ignoreBatteryOptimizations: 'This allows music playback in background',
    };

    // Request each permission with explanation
    for (var entry in permissions.entries) {
      final permission = entry.key;
      final explanation = entry.value;
      
      final status = await permission.status;
      
      if (!status.isGranted) {
        // Show explanation dialog before requesting permission
        if (context.mounted) {
          final bool shouldRequest = await _showPermissionDialog(
            context,
            permission.toString().split('.').last,
            explanation,
          );

          if (!shouldRequest) {
            return false;
          }

          final result = await permission.request();
          if (!result.isGranted) {
            if (context.mounted) {
              await _showSettingsDialog(context, permission.toString().split('.').last);
            }
            return false;
          }
        }
      }
    }

    // Additional Android-specific permissions for background service
    if (await Permission.systemAlertWindow.status.isGranted == false) {
      await Permission.systemAlertWindow.request();
    }

    return true;
  }

  Future<bool> _showPermissionDialog(
    BuildContext context,
    String permissionName,
    String explanation,
  ) async {
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text('$permissionName Permission Required'),
        content: Text(explanation),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('DENY'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('CONTINUE'),
          ),
        ],
      ),
    );

    return result ?? false;
  }

  Future<void> _showSettingsDialog(BuildContext context, String permissionName) async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text('$permissionName Permission Required'),
        content: Text(
          '$permissionName permission is required for the app to work properly. '
          'Please enable it in app settings.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('CANCEL'),
          ),
          TextButton(
            onPressed: () async {
              await openAppSettings();
              if (context.mounted) {
                Navigator.of(context).pop();
              }
            },
            child: const Text('OPEN SETTINGS'),
          ),
        ],
      ),
    );
  }

  // Check if all permissions are granted
  Future<bool> checkPermissions() async {
    final storageStatus = await Permission.storage.status;
    final notificationStatus = await Permission.notification.status;
    final microphoneStatus = await Permission.microphone.status;
    final batteryStatus = await Permission.ignoreBatteryOptimizations.status;

    return storageStatus.isGranted &&
           notificationStatus.isGranted &&
           microphoneStatus.isGranted &&
           batteryStatus.isGranted;
  }

  // Check specific permission status
  Future<bool> checkPermission(Permission permission) async {
    final status = await permission.status;
    return status.isGranted;
  }
}
