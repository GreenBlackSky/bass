import 'package:flutter/material.dart';

class MetronomeView extends StatefulWidget {
  const MetronomeView({super.key});

  @override
  State<MetronomeView> createState() => _MetronomeViewState();
}

class _MetronomeViewState extends State<MetronomeView> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Bass helper")),
      body: Center(
        child: Text("Metronome")
      ),
    );
  }
}
