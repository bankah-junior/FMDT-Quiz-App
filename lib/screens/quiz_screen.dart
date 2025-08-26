import 'package:flutter/material.dart';
import 'package:fmdt_quiz_app/providers/quiz_provider.dart';
import 'package:provider/provider.dart';

class QuizScreen extends StatefulWidget {
  final String title;
  final int questions;

  const QuizScreen({super.key, required this.title, required this.questions});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Center(
        child: Consumer<QuizProvider>(
          builder: (context, quizProvider, child) {
            return Text(
              "Get ready for your ${widget.questions} ${quizProvider.difficulty} questions on ${widget.title}!!!",
            );
          },
        ),
      ),
    );
  }
}
