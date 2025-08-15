import 'package:flutter/material.dart';
import 'package:myapp/feature/onboarding/presenttion/pages/onboarding_page.dart';
import 'package:myapp/feature/recording/presenttion/pages/recording_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ts-Transcribe',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: SpeechToPdfPage(),
    );
  }
}
