import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:pdf/widgets.dart' as pw;
import 'package:pdf/pdf.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

class SpeechToPdfPage extends StatefulWidget {
  const SpeechToPdfPage({super.key});

  @override
  State<SpeechToPdfPage> createState() => _SpeechToPdfPageState();
}

class _SpeechToPdfPageState extends State<SpeechToPdfPage> {
  late stt.SpeechToText _speech;
  bool _isListening = false;
  String _text = '';
  bool _canConvertToPdf = false;

  @override
  void initState() {
    super.initState();
    _speech = stt.SpeechToText();
  }

  void _listen() async {
    if (!_isListening) {
      bool available = await _speech.initialize();
      if (available) {
        setState(() => _isListening = true);
        _speech.listen(
          onResult: (result) {
            setState(() => _text = result.recognizedWords);
          },
        );
      }
    } else {
      _speech.stop();
      setState(() {
        _isListening = false;
        _canConvertToPdf = _text.isNotEmpty;
      });
    }
  }

  Future<void> _convertToPdf() async {
    final pdf = pw.Document();
    pdf.addPage(pw.Page(build: (pw.Context context) => pw.Text(_text)));

    final directory = await getApplicationDocumentsDirectory();
    final file = File("${directory.path}/speech_text.pdf");
    await file.writeAsBytes(await pdf.save());

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("PDF saved at: ${file.path}")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Speech to PDF")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  _text.isEmpty ? "Say something..." : _text,
                  style: const TextStyle(fontSize: 18),
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  backgroundColor: _isListening ? Colors.red : Colors.blue,
                  onPressed: _listen,
                  child: Icon(_isListening ? Icons.stop : Icons.mic),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: _canConvertToPdf ? _convertToPdf : null,
                  child: const Text("Convert to PDF"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
