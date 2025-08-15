import 'package:equatable/equatable.dart';

abstract class RecordingEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class StartRecording extends RecordingEvent {
  final String filePath;
  StartRecording(this.filePath);

  @override
  List<Object?> get props => [filePath];
}

class StopRecording extends RecordingEvent {}

class UpdateAmplitude extends RecordingEvent {
  final double amplitude;
  UpdateAmplitude(this.amplitude);
  @override
  List<Object?> get props => [amplitude];
}

class TickTimer extends RecordingEvent {}
