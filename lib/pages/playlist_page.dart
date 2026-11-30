import 'package:material_ui/material_ui.dart';
import 'package:playlist_app/components/song_list.dart';
import 'package:playlist_app/models/song.dart';

/// Page with every song of the playlist.
class PlaylistPage extends StatelessWidget {
  final List<Song> songs;
  final Function(Song) onDelete;
  final Function(Song) onToggleFavorite;
  final Function(Song) onOpen;

  const PlaylistPage({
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
        songs: songs,
        onDelete: (song) => onDelete(song),
        onToggleFavorite: (song) => onToggleFavorite(song),
        onOpen: (song) => onOpen(song),
        emptyMessage: 'Todavía no hay canciones',
      ),
    );
  }
}
