import 'package:flutter/material.dart';
import 'ui/theme/theme.dart';

void main() {
  runApp(const PensaApp());
}

class PensaApp extends StatelessWidget {
  const PensaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pensa Sheet Music',
      theme: PensaTheme.lightTheme,
      darkTheme: PensaTheme.darkTheme,
      themeMode: ThemeMode.system, // Adaptativo (claro/escuro)
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pensa Sheet Music'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.music_note,
              size: 80,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 20),
            Text(
              'Benvido a Pensa',
              style: Theme.of(context).textTheme.displaySmall,
            ),
            const SizedBox(height: 10),
            Text(
              'Xestor de Partituras Dixitais',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {},
              child: const Text('Explorar Repertorio'),
            ),
          ],
        ),
      ),
    );
  }
}
