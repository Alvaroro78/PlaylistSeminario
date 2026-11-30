import 'package:material_ui/material_ui.dart';
import 'package:playlist_app/components/song_card.dart';
import 'package:playlist_app/models/song.dart';

/// List of songs, or a message when there are none.
class SongList extends StatelessWidget {
  final List<Song> songs;
  final Function(Song) onDelete;
  final Function(Song) onToggleFavorite;
  final String emptyMessage;
  final Function(Song) onOpen;

  const SongList({
    super.key,
    required this.songs,
    required this.onDelete,
    required this.onToggleFavorite,
    required this.emptyMessage,
    required this.onOpen,
  });

  @override
  Widget build(BuildContext context) {
    print('build() SongList');
    if (songs.isEmpty) {
      return Padding(
        padding: EdgeInsets.all(24),
        child: Text(emptyMessage, style: TextStyle(color: Colors.grey)),
      );
    }
    return Column(
      children: [
        for (final song in songs)
          SongCard(
            song: song,
            onDelete: () => onDelete(song),
            onToggleFavorite: () => onToggleFavorite(song),
            onTap: () => onOpen(song),
          ),
      ],
    );
  }
}
