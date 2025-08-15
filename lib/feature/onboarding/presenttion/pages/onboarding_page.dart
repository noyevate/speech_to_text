import 'package:flutter/material.dart';
import 'package:myapp/core/widgets/reusable_text.dart';
import 'package:myapp/feature/onboarding/presenttion/widgets/fa_b.dart';
import 'package:myapp/feature/recording/presenttion/pages/recording_page.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => SpeechToPdfPage()),
          );
        },
        child: FaB(),
      ),
      backgroundColor: Colors.white,
      body: Column(
        children: [
          SizedBox(height: 30),
          Padding(
            padding: EdgeInsets.only(left: 20, right: 20),
            child: Image.asset("images/Ts-img1.jpg"),
          ),

          SizedBox(height: 30),

          ReuseableText(
            title: "Welcome",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.black,
              fontSize: 20,
            ),
          ),

          SizedBox(height: 50),

          ReuseableText(
            title: "Enhance incusive learning",
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: const Color.fromARGB(255, 95, 91, 91),
              fontSize: 20,
            ),
          ),

          ReuseableText(
            title: "through speech-to-text",
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: const Color.fromARGB(255, 95, 91, 91),
              fontSize: 20,
            ),
          ),
        ],
      ),
    );
  }
}
