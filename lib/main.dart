import 'package:material_ui/material_ui.dart';
import 'package:playlist_app/screens/add_song_screen.dart';
import 'package:playlist_app/screens/login_screen.dart';
import 'package:playlist_app/screens/main_screen.dart';
import 'package:playlist_app/screens/song_detail_screen.dart';

void main() {
  runApp(const App());
}

/// Root of the app, with the route table.
class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/',
      // Tabla de rutas: nombre -> pantalla.
      routes: {
        '/': (context) => const LoginScreen(),
        '/playlist': (context) => const MainScreen(),
        '/song': (context) => const SongDetailScreen(),
        '/add-song': (context) => const AddSongScreen(),
      },
    );
  }
}
