import 'package:flutter/material.dart';
import "views/menu_view.dart";
import 'views/game_view.dart';
import 'views/library_view.dart';
import 'views/metronome_view.dart';
import 'views/pitch_detection_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bass stuff',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: "/home",
      routes: {
        '/home': (context) => MainMenuView(),
        '/game': (context) => GameView(),
        '/library': (context) => LibraryView(),
        '/metronome': (context) => MetronomeView(),
        '/pitch': (context) => PitchDetectionPage(),
      },
    );
  }
}
