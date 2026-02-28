import 'package:flutter/material.dart';

class MainMenuView extends StatefulWidget {
  const MainMenuView({super.key});

  @override
  State<MainMenuView> createState() => _MainMenuViewState();
}

class _MainMenuViewState extends State<MainMenuView> {
  Widget createButton(IconData icon, String text, Function() onPressed) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        width: 161,
        height: 100,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
          ),
          onPressed: onPressed,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [Icon(icon), Text(text)],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Bass helper")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            createButton(
              Icons.games,
              "Play",
              () => Navigator.pushNamed(context, '/game'),
            ),
            createButton(
              Icons.menu_book,
              "Library",
              () => Navigator.pushNamed(context, '/library'),
            ),
            createButton(
              Icons.punch_clock,
              "Metronome",
              () => Navigator.pushNamed(context, '/metronome'),
            ),
            createButton(
              Icons.mic,
              "Pitch detection",
              () => Navigator.pushNamed(context, '/pitch'),
            ),
          ],
        ),
      ),
    );
  }
}
