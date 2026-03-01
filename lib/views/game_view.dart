import 'package:flutter/material.dart';
import '../widgets/static_fretboard_widget.dart';
import "../util/data_storage.dart";

class GameView extends StatefulWidget {
  const GameView({super.key});

  @override
  State<GameView> createState() => _GameViewState();
}

class _GameViewState extends State<GameView> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Bass helper")),
      body: Center(
        // child: BassFretboard(note:allNotes[28])
        child: Text("GAME")
      ),
    );
  }
}
