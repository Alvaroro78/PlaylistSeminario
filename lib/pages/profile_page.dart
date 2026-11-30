import 'package:material_ui/material_ui.dart';
import 'package:playlist_app/models/song.dart';

/// Page with the user's name and how many songs they saved.
class ProfilePage extends StatelessWidget {
  final String name;
  final List<Song> songs;

  const ProfilePage({super.key, required this.name, required this.songs});

  @override
  Widget build(BuildContext context) {
    final favorites = songs.where((song) => song.isFavorite).length;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircleAvatar(radius: 40, child: Icon(Icons.person, size: 40)),
          const SizedBox(height: 16),
          Text(
            name,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text('${songs.length} canciones'),
          Text('$favorites favoritas'),
        ],
      ),
    );
  }
}
