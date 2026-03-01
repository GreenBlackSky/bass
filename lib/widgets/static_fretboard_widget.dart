import 'package:flutter/material.dart';
import 'package:numerus/numerus.dart';
import '../util/data_models.dart';

class FretPos {
  final int string;
  final int fret;
  FretPos(this.string, this.fret);
}

Map<(int, String), List<FretPos>> fretboardPositions = {
  (0, "B"): [FretPos(0, 0)],
  (1, "C"): [FretPos(0, 1)],
  (1, "C♯"): [FretPos(0, 2)],
  (1, "D♭"): [FretPos(0, 2)],
  (1, "D"): [FretPos(0, 3)],
  (1, "D♯"): [FretPos(0, 4)],
  (1, "E♭"): [FretPos(0, 4)],
  (1, "E"): [FretPos(0, 5), FretPos(1, 0)],
  (1, "F"): [FretPos(0, 6), FretPos(1, 1)],
  (1, "F♯"): [FretPos(0, 7), FretPos(1, 2)],
  (1, "G♭"): [FretPos(0, 7), FretPos(1, 2)],
  (1, "G"): [FretPos(0, 8), FretPos(1, 3)],
  (1, "G♯"): [FretPos(0, 9), FretPos(1, 4)],
  (1, "A♭"): [FretPos(0, 9), FretPos(1, 4)],
  (1, "A"): [FretPos(0, 10), FretPos(1, 5), FretPos(2, 0)],
  (1, "A♯"): [FretPos(0, 11), FretPos(1, 6), FretPos(2, 1)],
  (1, "B♭"): [FretPos(0, 11), FretPos(1, 6), FretPos(2, 1)],
  (1, "B"): [FretPos(0, 12), FretPos(1, 7), FretPos(2, 2)],
  (2, "C"): [FretPos(1, 8), FretPos(2, 3)],
  (2, "C♯"): [FretPos(1, 9), FretPos(2, 4)],
  (2, "D♭"): [FretPos(1, 9), FretPos(2, 4)],
  (2, "D"): [FretPos(1, 10), FretPos(2, 5), FretPos(3, 0)],
  (2, "D♯"): [FretPos(1, 11), FretPos(2, 6), FretPos(3, 1)],
  (2, "E♭"): [FretPos(1, 11), FretPos(2, 6), FretPos(3, 1)],
  (2, "E"): [FretPos(1, 12), FretPos(2, 7), FretPos(3, 2)],
  (2, "F"): [FretPos(2, 8), FretPos(3, 3)],
  (2, "F♯"): [FretPos(2, 9), FretPos(3, 4)],
  (2, "G♭"): [FretPos(2, 9), FretPos(3, 4)],
  (2, "G"): [FretPos(2, 10), FretPos(3, 5), FretPos(4, 0)],
  (2, "G♯"): [FretPos(2, 11), FretPos(3, 6), FretPos(4, 1)],
  (2, "A♭"): [FretPos(2, 11), FretPos(3, 6), FretPos(4, 1)],
  (2, "A"): [FretPos(2, 12), FretPos(3, 7), FretPos(4, 2)],
  (2, "A♯"): [FretPos(3, 8), FretPos(4, 3)],
  (2, "B♭"): [FretPos(3, 8), FretPos(4, 3)],
  (2, "B"): [FretPos(3, 9), FretPos(4, 4)],
  (3, "C"): [FretPos(3, 10), FretPos(4, 5)],
  (3, "C♯"): [FretPos(3, 11), FretPos(4, 6)],
  (3, "D♭"): [FretPos(3, 11), FretPos(4, 6)],
  (3, "D"): [FretPos(3, 12), FretPos(4, 7)],
  (3, "D♯"): [FretPos(4, 8)],
  (3, "E♭"): [FretPos(4, 8)],
  (3, "E"): [FretPos(4, 9)],
  (3, "F"): [FretPos(4, 10)],
  (3, "F♯"): [FretPos(4, 11)],
  (3, "G♭"): [FretPos(4, 11)],
  (3, "G"): [FretPos(4, 12)],
};

List<FretPos> getPositions(NoteModel note) {
  return fretboardPositions[(note.octave, note.modern)]!;
}

class BassFretboard extends StatelessWidget {
  final List<FretPos> targets;
  final fretCount = 12;
  final strings = 5;

  BassFretboard({super.key, required NoteModel note})
    : targets = getPositions(note);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AspectRatio(
        aspectRatio: 1 / 2,
        child: LayoutBuilder(
          builder: (context, constraints) {
            double fretHeight = constraints.maxHeight / (fretCount + 1) - 1;
            double stringWidth = constraints.maxWidth / (strings - 1) - 1;
            double markerR = fretHeight / 3;

            return Stack(
              children: [
                // 1. Draw Frets
                ...List.generate(
                  fretCount + 1,
                  (i) => Positioned(
                    top: (i * fretHeight) + (fretHeight / 2),
                    left: 0,
                    right: 0,
                    child: Container(height: 2, color: Colors.grey[300]),
                  ),
                ),

                // 2. Draw Strings (Horizontal Lines)
                ...List.generate(
                  strings,
                  (i) => Positioned(
                    top: 0,
                    left: i * stringWidth,
                    bottom: 0,
                    child: Container(width: 2, color: Colors.grey[400]),
                  ),
                ),

                // 3. Draw the Note Marker
                ..._buildMarkers(targets, fretHeight, stringWidth, markerR),

                // 4. Add fret Numbers
                ..._buildFretNumbers(fretHeight, stringWidth, markerR),
              ],
            );
          },
        ),
      ),
    );
  }

  List<Widget> _buildMarkers(
    List<FretPos> targets,
    double fretHeight,
    double stringWidth,
    double markerR,
  ) {
    List<Widget> markers = [];
    for (FretPos pos in targets) {
      if (pos.string >= 0 && pos.string <= strings) {
        markers.add(
          Positioned(
            left: (pos.string * stringWidth) - markerR,
            top: (pos.fret * fretHeight) + (fretHeight / 2) - markerR,
            child: CircleAvatar(
              radius: markerR.toDouble(),
              backgroundColor: Colors.redAccent,
            ),
          ),
        );
      }
    }
    return markers;
  }

  List<Widget> _buildFretNumbers(
    double fretHeight,
    double stringWidth,
    double markerR,
  ) {
    List<int> numbers = [1, 3, 5, 7, 9, 12];
    List<Widget> ret = [];
    for (int n in numbers) {
      ret.add(
        Positioned(
          left: stringWidth / 2 - markerR,
          top: (n * fretHeight) + (fretHeight / 2) - markerR * 2,
          child: Text(
            n.toRomanNumeralString()!,
            style: TextStyle(fontSize: 20),
          ),
        ),
      );
    }
    return ret;
  }
}
