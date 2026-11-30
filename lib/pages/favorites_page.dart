import 'package:material_ui/material_ui.dart';
import 'package:playlist_app/components/song_list.dart';
import 'package:playlist_app/models/song.dart';

/// Page with the favorite songs only.
class FavoritesPage extends StatelessWidget {
  final List<Song> songs;
  final Function(Song) onDelete;
  final Function(Song) onToggleFavorite;
  final Function(Song) onOpen;

  const FavoritesPage({
    super.key,
    required this.songs,
    required this.onDelete,
    required this.onToggleFavorite,
    required this.onOpen,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: SongList(
        songs: [
          for (final song in songs)
            if (song.isFavorite) song,
        ],
        onDelete: (song) => onDelete(song),
        onToggleFavorite: (song) => onToggleFavorite(song),
        onOpen: (song) => onOpen(song),
        emptyMessage: 'No tienes favoritas',
      ),
    );
  }
}
