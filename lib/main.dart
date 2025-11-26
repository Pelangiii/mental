import 'package:flutter/material.dart';
import 'assessment/question1_goal.dart';
import 'assessment/question2_gender.dart';
import 'assessment/question3_age.dart';
import 'assessment/question4_mood.dart';
import 'assessment/question5_pain.dart';
import 'assessment/question6_meds.dart';
import 'assessment/question7_stress.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/q1',
      routes: {
        '/q1': (context) => Question1Goal(),
        '/q2': (context) => Question2Gender(),
        '/q3': (context) => Question3Age(),
        '/q4': (context) => Question4Mood(),
        '/q5': (context) => Question5Physical(),
        '/q6': (context) => Question6Medication(),
        '/q7': (context) => Question7Stress(),
      },
    );
  }
}
