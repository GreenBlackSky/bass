import 'package:flutter/material.dart';
import 'package:simple_sheet_music/simple_sheet_music.dart';
import '../util/data_models.dart';

class SmallCard extends StatelessWidget {
  final NoteModel note;

  const SmallCard(this.note, {super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(note.modern, style: TextStyle(fontSize: 40)),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(note.octaveStr(), style: TextStyle(fontSize: 40)),
        ),
      ],
    );
  }
}

class BigCard extends StatelessWidget {
  final NoteModel note;

  const BigCard(this.note, {super.key});

  @override
  Widget build(BuildContext context) {
    final sheetMusicSize = MediaQuery.of(context).size;
    final width = sheetMusicSize.width;
    final height = sheetMusicSize.height / 10;
    return Column(
      children: [
        Text(note.solfegio, style: TextStyle(fontSize: 30)),
        SimpleSheetMusic(
          height: height,
          width: width,
          measures: [
            Measure([note.sheet]),
          ],
        ),
      ],
    );
  }
}
