import 'package:simple_sheet_music/simple_sheet_music.dart';
import 'package:numerus/numerus.dart';

class NoteModel {
  int octave;
  String modern;
  String solfegio;
  String length;
  Note sheet;
  double pitch;
  NoteModel(
    this.octave,
    this.modern,
    this.solfegio,
    this.sheet,
    this.pitch, {
    this.length = "N",
  });

  String octaveStr() {
    if(octave == 0) {
      return "N";
    }
    return octave.toRomanNumeralString()!;
  }

  // String tab() {
  //   return modern2tab(modern, octave);
  // }
}
