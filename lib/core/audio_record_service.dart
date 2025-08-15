import 'package:record/record.dart';

class AudioRecordService {
  final _record = AudioRecorder();

  Future<void> startRecording(String filePath) async {
    if (await _record.hasPermission()) {
      await _record.start(
        RecordConfig(
          encoder: AudioEncoder.aacLc,
          bitRate: 128000,
          sampleRate: 44100,
        ),
        path: filePath,
      );
    }
  }

  Future<void> stopRecording() async {
    await _record.stop();
  }

  Future<Stream<Amplitude>> onAmplitudeChange() async {
    return _record.onAmplitudeChanged(const Duration(milliseconds: 100));
  }

  Future<bool> isRecording() async {
    return _record.isRecording();
  }
  
}
