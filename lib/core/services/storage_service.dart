import 'dart:io';
import 'package:permission_handler/permission_handler.dart';
import 'package:on_audio_query/on_audio_query.dart';

class StorageService {
  final OnAudioQuery audioQuery = OnAudioQuery();
  
  Future<bool> requestPermissions() async {
    if (Platform.isAndroid) {
      final status = await Permission.storage.request();
      return status.isGranted;
    }
    return true;
  }

  Future<List<SongModel>> getAllSongs() async {
    if (!await requestPermissions()) {
      throw Exception('Storage permission denied');
    }
    return await audioQuery.querySongs(
      sortType: null,
      orderType: OrderType.ASC_OR_SMALLER,
      uriType: UriType.EXTERNAL,
      ignoreCase: true,
    );
  }

  Future<List<AlbumModel>> getAllAlbums() async {
    if (!await requestPermissions()) {
      throw Exception('Storage permission denied');
    }
    return await audioQuery.queryAlbums(
      sortType: null,
      orderType: OrderType.ASC_OR_SMALLER,
      ignoreCase: true,
    );
  }

  Future<List<ArtistModel>> getAllArtists() async {
    if (!await requestPermissions()) {
      throw Exception('Storage permission denied');
    }
    return await audioQuery.queryArtists(
      sortType: null,
      orderType: OrderType.ASC_OR_SMALLER,
      ignoreCase: true,
    );
  }

  Future<List<PlaylistModel>> getAllPlaylists() async {
    if (!await requestPermissions()) {
      throw Exception('Storage permission denied');
    }
    return await audioQuery.queryPlaylists(
      sortType: null,
      orderType: OrderType.ASC_OR_SMALLER,
      ignoreCase: true,
    );
  }

  Future<List<SongModel>> getSongsByAlbum(int albumId) async {
    if (!await requestPermissions()) {
      throw Exception('Storage permission denied');
    }
    return await audioQuery.queryAudiosFrom(
      AudiosFromType.ALBUM_ID,
      albumId,
      sortType: null,
      orderType: OrderType.ASC_OR_SMALLER,
    );
  }

  Future<List<SongModel>> getSongsByArtist(int artistId) async {
    if (!await requestPermissions()) {
      throw Exception('Storage permission denied');
    }
    return await audioQuery.queryAudiosFrom(
      AudiosFromType.ARTIST_ID,
      artistId,
      sortType: null,
      orderType: OrderType.ASC_OR_SMALLER,
    );
  }

  Future<List<SongModel>> getSongsByPlaylist(int playlistId) async {
    if (!await requestPermissions()) {
      throw Exception('Storage permission denied');
    }
    return await audioQuery.queryAudiosFrom(
      AudiosFromType.PLAYLIST,
      playlistId,
      sortType: null,
      orderType: OrderType.ASC_OR_SMALLER,
    );
  }

  Future<void> createPlaylist(String name) async {
    await audioQuery.createPlaylist(name);
  }

  Future<bool> removePlaylist(int playlistId) async {
    return await audioQuery.removePlaylist(playlistId);
  }

  Future<bool> addToPlaylist(int playlistId, int audioId) async {
    return await audioQuery.addToPlaylist(playlistId, audioId);
  }

  Future<bool> removeFromPlaylist(int playlistId, int audioId) async {
    return await audioQuery.removeFromPlaylist(playlistId, audioId);
  }
}
