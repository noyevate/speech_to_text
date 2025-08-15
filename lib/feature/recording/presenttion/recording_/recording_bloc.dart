// import 'dart:async';

// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:myapp/core/audio_record_service.dart';
// import 'package:myapp/feature/recording/presenttion/recording_/recording_event.dart';
// import 'package:myapp/feature/recording/presenttion/recording_/recording_state.dart';

// class RecordingBloc extends Bloc<RecordingEvent, RecordingState> {
//   final AudioRecordService recorderService;
//   Timer? _timer;
//   StreamSubscription _ampSubscription;

//   RecordingBloc(this.recorderService) : super(RecordingState.initial()) {
//     on<StartRecording>(_onStartRecording);
//     on<StopRecording>(_onStopRecording);
//     on<UpdateAmplitude>(_onUpdateAmplitude);
//     on<TickTimer>(_onTickTimer);
//   }

//   Future<void> _onStartRecording(
//     StartRecording event,
//     Emitter<RecordingState> emit,
//   ) async {
//     await recorderService.startRecording(event.filePath);

//     // start the timer

//     _timer = Timer.periodic(const Duration(seconds: 1), (_) {
//       add(TickTimer());
//     });

//     // listen to the amplitude

//     final ampStream = await recorderService.onAmplitudeChange();
//     _ampSubscription = ampStream.listen((amp) {
//       add(UpdateAmplitude(amp.current));
//     });

//     emit(state.copyWith(isRecording: true, elapsedTime: Duration.zero));
//   }

//   Future<void> _onStopRecording(StopRecording event, Emitter<RecordingState> emit) async{
//     await recorderService.stopRecording();
//     _timer?.cancel();
//     _ampSubscription.cancel();
//     emit(state.copyWith(isRecording: false));
//   }

//   void _onUpdateAmplitude(UpdateAmplitude event, Emitter<RecordingState> emit) {
//     emit(state.copyWith(amplitude: event.amplitude));
//   }

//   void _onTickTimer(TickTimer event, Emitter<RecordingState> emit) {

//   }
//   @override
//   Future<void> close() {
//     _timer?.cancel();
//     _ampSubscription.cancel();
//     return super.close();
//   }

// }
