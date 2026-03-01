import 'package:flutter/material.dart';

class MenuButton extends StatelessWidget {
  final IconData icon;
  final String text;
  final Function() onPressed;

  const MenuButton(this.icon, this.text, this.onPressed, {super.key});

  @override
  Widget build(BuildContext context) {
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
}

class MainMenuView extends StatefulWidget {
  const MainMenuView({super.key});

  @override
  State<MainMenuView> createState() => _MainMenuViewState();
}

class _MainMenuViewState extends State<MainMenuView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Bass helper")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            MenuButton(
              Icons.games,
              "Play",
              () => Navigator.pushNamed(context, '/game'),
            ),
            MenuButton(
              Icons.menu_book,
              "Library",
              () => Navigator.pushNamed(context, '/library'),
            ),
            MenuButton(
              Icons.punch_clock,
              "Metronome",
              () => Navigator.pushNamed(context, '/metronome'),
            ),
            MenuButton(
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
