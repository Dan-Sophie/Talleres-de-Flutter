import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'presentation/providers/game_provider.dart';
import 'presentation/screens/game_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Usamos ChangeNotifierProvider para que la instancia de GameProvider
    // esté disponible y pueda notificar a sus oyentes (los widgets).
    return ChangeNotifierProvider(
      create: (context) => GameProvider()..initializeGame(), // <-- Inicializamos el juego aquí
      child: MaterialApp(
        title: 'Pokémon Match Game',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: false,
        ),
        home: const GameScreen(),
      ),
    );
  }
}