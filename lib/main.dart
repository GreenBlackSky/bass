import 'package:flutter/material.dart';
import "menu_view.dart";
import 'game_view.dart';
import 'library_view.dart';
import 'metronome_view.dart';
import 'pitch_detection_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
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
