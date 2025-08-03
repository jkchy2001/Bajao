# Bajao - The Ultimate Offline Music Player

Bajao is a modern, feature-rich offline music player built with Flutter. It offers a futuristic aesthetic with neon glow, cyberpunk-inspired gradients, and glassmorphism elements.

## Features

### Core Features
- 🎵 Offline Music Playback
  - Support for multiple audio formats
  - Gapless playback
  - Background playback
  - Media notifications

### Music Library
- 📚 Advanced Music Library Management
  - Grid and list view options
  - Sort by title, artist, album
  - Search functionality
  - Tabbed interface for Songs, Albums, Artists, and Playlists

### Music Player
- 🎧 Modern Now Playing Screen
  - Rotating album art with neon glow
  - Real-time audio visualizer
  - Smooth animations
  - Progress bar with time indicators
  - Play/Pause, Next/Previous, Shuffle/Repeat controls

### Audio Controls
- 🎛️ Professional Audio Controls
  - 10-band equalizer
  - Preset equalizer settings
  - Volume and playback speed control

### UI/UX
- � Futuristic Design
  - Cyberpunk-inspired color scheme
  - Glassmorphism effects
  - Neon glows and gradients
  - Smooth animations and transitions

## Getting Started

### Prerequisites

- Flutter SDK (Latest Version)
- Android Studio / Xcode
- VS Code with Flutter extension

### Installation

1. Clone the repository
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Run the app:
   ```bash
   flutter run
   ```

### Building from Source

1. Clone this repository
2. Navigate to the project directory
3. Install dependencies:
   ```bash
   flutter pub get
   ```
4. Run in debug mode:
   ```bash
   flutter run
   ```
5. Build release version:
   ```bash
   flutter build apk
   ```

## Project Structure

```
lib/
├── core/
│   ├── services/
│   │   ├── audio_service.dart
│   │   └── storage_service.dart
│   └── theme/
│       └── app_theme.dart
└── features/
    ├── library/
    │   └── presentation/
    │       ├── pages/
    │       │   └── library_page.dart
    │       └── widgets/
    │           └── song_list_item.dart
    └── music_player/
        └── presentation/
            ├── pages/
            │   ├── now_playing_screen.dart
            │   └── equalizer_screen.dart
            └── widgets/
                └── audio_visualizer.dart
```

## Dependencies

- just_audio: Audio playback
- just_audio_background: Background playback support
- flutter_audio_query: Music library management
- audio_service: Audio service management
- glassmorphism: UI effects
- palette_generator: Dynamic color extraction
- and more...

## Contributing

1. Fork the repository
2. Create your feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## License

This project is proprietary and confidential.

## Acknowledgments

- Flutter Team
- just_audio developers
- All contributors
# Bajao
