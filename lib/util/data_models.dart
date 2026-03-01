import 'package:simple_sheet_music/simple_sheet_music.dart';
import 'package:numerus/numerus.dart';


String modern2tab(String modern, int octave) {
  return "---";
}

String modern2sheet(String modern, int octave, String length) {
  return "Do";
}

double modern2pitch(String modern, int octave) {
  return 440.0;
}

class NoteModel {
  int octave;
  String modern;
  String solfegio;
  String length;
  Note sheet;
  NoteModel(this.octave, this.modern, this.solfegio, this.sheet, {this.length = "N"});

  String octaveStr() {return octave.toRomanNumeralString()!;}
  // double pitch() {
  //   return modern2pitch(modern, octave);
  // }

  // String tab() {
  //   return modern2tab(modern, octave);
  // }
}
