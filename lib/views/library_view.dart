import 'package:flutter/material.dart';
import '../widgets/card_widget.dart';
import '../util/data_models.dart';
import '../util/data_storage.dart';

class LibraryView extends StatefulWidget {
  const LibraryView({super.key});

  @override
  State<LibraryView> createState() => _LibraryViewState();
}

class _LibraryViewState extends State<LibraryView> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Bass helper")),
      body: Center(
        child: ListView(children: all_notes.map<CardWidget>((NoteModel n) => CardWidget(n)).toList())
      ),
    );
  }
}
