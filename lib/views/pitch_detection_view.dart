import 'package:flutter/material.dart';
import 'package:flutter_pitch_detection/flutter_pitch_detection.dart';

class PitchDetectionPage extends StatefulWidget {
  const PitchDetectionPage({super.key});

  @override
  State<PitchDetectionPage> createState() => _PitchDetectionPageState();
}

class _PitchDetectionPageState extends State<PitchDetectionPage> {
  final pitchDetector = FlutterPitchDetection();

  _PitchDetectionPageState() {
    pitchDetector.setSampleRate(44100);
    pitchDetector.setBufferSize(8192);
    pitchDetector.setMinPrecision(0.8);
    pitchDetector.setToleranceCents(0.6);
    pitchDetector.setA4Reference(440.0);
  }

  Widget buildScreen() {
    return Text("!");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Bass helper"),
      ),
      body: Center(
        child: FutureBuilder(
          future: pitchDetector.startDetection(),
          builder: ((BuildContext context, AsyncSnapshot<void> snapshot) {
            if (snapshot.hasData) {
              return buildScreen();
            } else {
              return Text("Loading...");
            }
          }),
        ),
      ),
    );
  }
}
