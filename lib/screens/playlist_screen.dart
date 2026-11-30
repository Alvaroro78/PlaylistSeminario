import 'package:material_ui/material_ui.dart';
import 'package:playlist_app/models/song.dart';
import 'package:playlist_app/components/song_list.dart';
import 'package:playlist_app/components/song_form.dart';
import 'package:playlist_app/components/playlist_summary.dart';

/// Screen that builds a playlist from a form.
class PlaylistScreen extends StatefulWidget {
  const PlaylistScreen({super.key});

  @override
  State<PlaylistScreen> createState() => _PlaylistScreenState();
}

class _PlaylistScreenState extends State<PlaylistScreen> {
  final List<Song> _songs = [];
  bool _onlyFavourites = false;

  void _addSong(Song song) {
    setState(() {
      _songs.add(song);
    });
  }

  void _deleteSong(Song song) {
    setState(() {
      _songs.remove(song);
    });
  }

  void _toggleFavorite(Song song) {
    setState(() {
      final index = _songs.indexOf(song);
      _songs[index] = song.copyWith(isFavorite: !song.isFavorite);
    });
  }

  void _toggleFilter() {
    setState(() {
      _onlyFavourites = !_onlyFavourites;
    });
  }

  void _openSong(Song song) {
    Navigator.pushNamed(context, '/song', arguments: song);
  }

  @override
  Widget build(BuildContext context) {
    print('build() PlaylistScreen');
    final visibleSongs = _onlyFavourites
        ? _songs.where((song) => song.isFavorite).toList()
        : _songs;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi playlist'),
        actions: [
          IconButton(
            onPressed: () => Navigator.pushNamedAndRemoveUntil(
              context,
              '/',
              (route) => false,
            ),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              PlaylistSummary(
                count: _songs.length,
                onlyFavourites: _onlyFavourites,
                onToggleFilter: () => _toggleFilter(),
              ),
              SongForm(onAdd: (song) => _addSong(song)),
              SongList(
                songs: visibleSongs,
                onDelete: (song) => _deleteSong(song),
                onToggleFavorite: (song) => _toggleFavorite(song),
                emptyMessage: _onlyFavourites
                    ? 'No tienes favoritas'
                    : 'Todavía no hay canciones',
                onOpen: (song) => _openSong(song),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
