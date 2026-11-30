import 'package:material_ui/material_ui.dart';

/// Screen that greets the name typed in the field.
class GreetingScreen extends StatefulWidget {
  const GreetingScreen({super.key});

  @override
  State<GreetingScreen> createState() => _GreetingScreenState();
}

class _GreetingScreenState extends State<GreetingScreen> {
  late TextEditingController _nameController;
  String _greeting = 'Hola';

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    print('initState');
  }

  void _greet() {
    setState(() {
      _greeting = 'Hola, ${_nameController.text}';
    });
  }

  @override
  Widget build(BuildContext context) {
    print('build');
    return Scaffold(
      appBar: AppBar(title: const Text('Saludo')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Nombre',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () => _greet(),
                child: const Text('Saludar'),
              ),
              const SizedBox(height: 24),
              Text(_greeting, style: const TextStyle(fontSize: 24)),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }
}
