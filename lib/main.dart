import 'package:flutter/material.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const FlutterCampusFeedbackApp());
}

class FlutterCampusFeedbackApp extends StatelessWidget {
  const FlutterCampusFeedbackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Campus Feedback',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}
