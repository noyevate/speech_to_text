import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:myapp/feature/recording/presenttion/pages/recording_page.dart';

class FaB extends StatelessWidget {
  const FaB({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          CupertinoPageRoute(builder: (_) => SpeechToPdfPage()),
        );
      },
      child: FloatingActionButton(
        key: Key('record'),
        onPressed: () {
          // Navigator.push(
          //   context,
          //   CupertinoPageRoute(builder: (_) => TaskView()),
          // );
        },
        child: Material(
          borderRadius: BorderRadius.circular(15),
          elevation: 20,
          child: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.lightBlue,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Center(child: Icon(Icons.arrow_right, color: Colors.white)),
          ),
        ),
      ),
    );
  }
}
