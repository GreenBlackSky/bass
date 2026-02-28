import 'package:simple_sheet_music/simple_sheet_music.dart';


Map<String, String> modern2solfegio = {
  "C♭": "Do♭",
  "C": "Do",
  "C♯": "Do♯",
  "D♭": "Re♭",
  "D": "Re",
  "D♯": "Re♯",
  "E♭": "Mi♭",
  "E": "Mi",
  "E♯": "Mi♯",
  "F♭": "Fa♭",
  "F": "Fa",
  "F♯": "Fa♯",
  "G♭": "Sol♭",
  "G": "Sol",
  "G♯": "Sol♯",
  "A♭": "La♭",
  "A": "La",
  "A♯": "La♯",
  "B♭": "Si♭",
  "B": "Si",
  "B♯": "Si♯",
};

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
  String length;
  NoteModel(this.octave, this.modern, {this.length = "N"});

  // double pitch() {
  //   return modern2pitch(modern, octave);
  // }

  // String tab() {
  //   return modern2tab(modern, octave);
  // }

  // Note sheet() {
  //   return modern2sheet(modern, octave, length);
  // }

  String solfegio() {
    return modern2solfegio[modern]!;
  }
}
