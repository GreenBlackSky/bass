import 'package:flutter/material.dart';
import 'package:simple_sheet_music/simple_sheet_music.dart';
import '../util/data_models.dart';

class CardWidget extends StatelessWidget {
  const CardWidget(this.note, {super.key});
  final NoteModel note;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 161,
        height: 100,
        child: Card(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [Text(note.modern), Text(note.solfegio())],
          ),
        ),
      ),
    );
  }
}
