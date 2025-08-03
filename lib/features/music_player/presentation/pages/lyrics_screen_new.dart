import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class LyricsScreen extends StatefulWidget {
  final String title;
  final String artist;
  final int position;
  final String lyricsText;

  const LyricsScreen({
    super.key,
    required this.title,
    required this.artist,
    required this.position,
    required this.lyricsText,
  });

  @override
  State<LyricsScreen> createState() => _LyricsScreenState();
}

class _LyricsScreenState extends State<LyricsScreen> {
  late final List<String> _lines;

  @override
  void initState() {
    super.initState();
    _lines = widget.lyricsText.split('\n');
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
                child: _buildLyrics(),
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
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  widget.artist,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLyrics() {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: AppTheme.glassomorphicBox(),
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _lines.length,
        itemBuilder: (context, index) {
          final isCurrentLine = index == widget.position;
          return Text(
            _lines[index],
            style: TextStyle(
              color: isCurrentLine ? AppTheme.neonBlue : Colors.white.withOpacity(0.9),
              fontSize: isCurrentLine ? 18 : 16,
              height: 1.5,
              fontWeight: isCurrentLine ? FontWeight.bold : FontWeight.normal,
            ),
            textAlign: TextAlign.center,
          );
        },
      ),
    );
  }
}
