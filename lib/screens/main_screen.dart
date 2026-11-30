import 'package:material_ui/material_ui.dart';
import 'package:playlist_app/models/song.dart';
import 'package:playlist_app/pages/favorites_page.dart';
import 'package:playlist_app/pages/playlist_page.dart';
import 'package:playlist_app/pages/profile_page.dart';

/// Screen that owns the playlist and hosts its three pages.
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final List<Song> _songs = [];
  // Qué pestaña está abierta: 0 Playlist, 1 Favoritas, 2 Perfil.
  int _currentIndex = 0;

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

  Future<void> _openSong(Song song) async {
    final result = await Navigator.pushNamed(context, '/song', arguments: song);
    if (result == true) {
      _deleteSong(song);
    }
  }

  Future<void> _openAddSong() async {
    final result = await Navigator.pushNamed(context, '/add-song');
    if (result is Song) {
      _addSong(result);
    }
  }

  void _logout() {
    Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    final name = ModalRoute.of(context)!.settings.arguments as String? ?? '';
    return Scaffold(
      appBar: AppBar(
        title: Text('Hola, $name'),
        actions: [
          IconButton(
            onPressed: () => _logout(),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      // IndexedStack mantiene vivas las tres Pages y solo muestra la del índice:
      // al volver a una pestaña, conserva su scroll y su estado.
      body: SafeArea(
        child: IndexedStack(
          index: _currentIndex,
          children: [
            PlaylistPage(
              songs: _songs,
              onDelete: (song) => _deleteSong(song),
              onToggleFavorite: (song) => _toggleFavorite(song),
              onOpen: (song) => _openSong(song),
            ),
            FavoritesPage(
              songs: _songs,
              onDelete: (song) => _deleteSong(song),
              onToggleFavorite: (song) => _toggleFavorite(song),
              onOpen: (song) => _openSong(song),
            ),
            ProfilePage(name: name, songs: _songs),
          ],
        ),
      ),
      // El + solo en la pestaña Playlist; en las otras, null = sin botón.
      floatingActionButton: _currentIndex == 0
          ? FloatingActionButton(
              onPressed: () => _openAddSong(),
              child: const Icon(Icons.add),
            )
          : null,
      // La barra de abajo: lee el índice y lo cambia con setState al tocarla.
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.queue_music), label: 'Playlist'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favoritas'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
        ],
      ),
    );
  }
}
