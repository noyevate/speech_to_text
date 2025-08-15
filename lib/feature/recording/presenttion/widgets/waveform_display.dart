import 'package:flutter/material.dart';
import 'package:audio_waveforms/audio_waveforms.dart';

class WaveformDisplay extends StatelessWidget {
  final RecorderController recorderController;

  const WaveformDisplay({super.key, required this.recorderController});

  @override
  Widget build(BuildContext context) {
    return AudioWaveforms(
      enableGesture: false,
      size: Size(MediaQuery.of(context).size.width, 100),
      recorderController: recorderController,
      waveStyle: WaveStyle(
        waveColor: Colors.blueAccent,
        extendWaveform: true,
        showMiddleLine: false,
      ),
    );
  }
}
