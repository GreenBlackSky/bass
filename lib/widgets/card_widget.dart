import 'package:flutter/material.dart';
import 'package:simple_sheet_music/simple_sheet_music.dart';
import '../util/data_models.dart';
import '../widgets/static_fretboard_widget.dart';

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

class ModernNotationLine extends StatelessWidget {
  final NoteModel note;
  const ModernNotationLine(this.note, {super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Modern notation:"),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(note.modern, style: TextStyle(fontSize: 30)),
        ),
      ],
    );
  }
}

class ClassicNotationLine extends StatelessWidget {
  final NoteModel note;
  const ClassicNotationLine(this.note, {super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Classical notation:"),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(note.solfegio, style: TextStyle(fontSize: 30)),
        ),
      ],
    );
  }
}

class SheetNotationLine extends StatelessWidget {
  final NoteModel note;
  const SheetNotationLine(this.note, {super.key});

  @override
  Widget build(BuildContext context) {
    final sheetMusicSize = MediaQuery.of(context).size;
    final width = sheetMusicSize.width / 2;
    final height = sheetMusicSize.height / 15;
    final bassClef = Clef(ClefType.bass);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Sheet music:"),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: SimpleSheetMusic(
            height: height,
            width: width,
            measures: [
              Measure([bassClef, note.sheet]),
            ],
          ),
        ),
      ],
    );
  }
}

class TabNotationLine extends StatelessWidget {
  final NoteModel note;
  const TabNotationLine(this.note, {super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Fretboard position:"),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: SizedBox(
            width: 200,
            height: 100,
            child: BassFretboard(note: note),
          ),
        ),
      ],
    );
  }
}

class PitchLine extends StatelessWidget {
  final NoteModel note;
  const PitchLine(this.note, {super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Padding(padding: const EdgeInsets.all(8.0), child: Text("Pitch:")),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("${note.pitch} Hz"),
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
    return Column(
      children: [
        ModernNotationLine(note),
        Divider(),
        ClassicNotationLine(note),
        Divider(),
        SheetNotationLine(note),
        Divider(),
        TabNotationLine(note),
        Divider(),
        PitchLine(note),
      ],
    );
  }
}
