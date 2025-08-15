import 'package:flutter/material.dart';
import 'package:myapp/core/widgets/reusable_text.dart';

class RecordingTimer extends StatelessWidget {
  final Duration duration;

  const RecordingTimer({super.key, required this.duration});

  String _formatDuration(Duration d) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    return "${twoDigits(d.inHours)}:${twoDigits(d.inMinutes)}:${twoDigits(d.inSeconds.remainder(60))}";
  }

  @override
  Widget build(BuildContext context) {
    return ReuseableText(
      title: _formatDuration(duration),
      style: const TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
    );
  }
}
