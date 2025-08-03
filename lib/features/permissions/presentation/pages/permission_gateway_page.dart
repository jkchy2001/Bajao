import 'package:flutter/material.dart';
import '../../../../core/services/permission_service.dart';
import '../../../library/presentation/pages/library_page.dart';

class PermissionGatewayPage extends StatefulWidget {
  const PermissionGatewayPage({super.key});

  @override
  State<PermissionGatewayPage> createState() => _PermissionGatewayPageState();
}

class _PermissionGatewayPageState extends State<PermissionGatewayPage> {
  final _permissionService = PermissionService();
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _checkPermissions();
  }

  Future<void> _checkPermissions() async {
    final hasPermissions = await _permissionService.checkPermissions();
    if (hasPermissions) {
      _navigateToLibrary();
    } else {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _requestPermissions() async {
    setState(() => _isLoading = true);
    
    final granted = await _permissionService.requestInitialPermissions(context);
    
    if (granted) {
      _navigateToLibrary();
    } else {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _navigateToLibrary() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const LibraryPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Theme.of(context).colorScheme.primary,
              Theme.of(context).colorScheme.secondary,
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(
                  Icons.music_note,
                  size: 80,
                  color: Colors.white,
                ),
                const SizedBox(height: 24),
                Text(
                  'Welcome to Bajao',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                const Text(
                  'To provide you with the best music experience, we need a few permissions:',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                _buildPermissionItem(
                  icon: Icons.folder,
                  title: 'Storage',
                  description: 'To access and play your music files',
                ),
                const SizedBox(height: 16),
                _buildPermissionItem(
                  icon: Icons.notifications,
                  title: 'Notifications',
                  description: 'For playback controls and updates',
                ),
                const SizedBox(height: 16),
                _buildPermissionItem(
                  icon: Icons.mic,
                  title: 'Microphone',
                  description: 'For voice commands',
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: _requestPermissions,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: Colors.white,
                    foregroundColor: Theme.of(context).colorScheme.primary,
                  ),
                  child: const Text(
                    'Grant Permissions',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPermissionItem({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: Colors.white,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                description,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
