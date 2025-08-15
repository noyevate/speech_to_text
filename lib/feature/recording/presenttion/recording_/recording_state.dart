import 'package:equatable/equatable.dart';

class RecordingState extends Equatable {
  final bool isRecording;
  final Duration elapsedTime;
  final double amplitude;

  const RecordingState({
    required this.isRecording,
    required this.elapsedTime,
    required this.amplitude,
  });

  factory RecordingState.initial() {
    return const RecordingState(
      isRecording: false,
      elapsedTime: Duration.zero,
      amplitude: 0.0,
    );
  }

  RecordingState copyWith({
    bool? isRecording,
    Duration? elapsedTime,
    double? amplitude,
  }) {
    return RecordingState(
      isRecording: isRecording ?? this.isRecording,
      elapsedTime: elapsedTime ?? this.elapsedTime,
      amplitude: amplitude ?? this.amplitude,
    );
  }
  
  @override

  List<Object?> get props => [isRecording, elapsedTime, amplitude];
}
