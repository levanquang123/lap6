import 'package:flutter/material.dart';

import 'quiz_brain.dart';

void main() => runApp(const QuizzlerApp());

class QuizzlerApp extends StatelessWidget {
  const QuizzlerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quizzler',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const QuizPage(),
    );
  }
}

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  final QuizBrain quizBrain = QuizBrain();
  final List<Icon> scoreKeeper = [];
  int correctAnswers = 0;

  void checkAnswer(bool userPickedAnswer) {
    final bool correctAnswer = quizBrain.questionAnswer;
    final bool isCorrect = userPickedAnswer == correctAnswer;

    setState(() {
      scoreKeeper.add(
        Icon(
          isCorrect ? Icons.check : Icons.close,
          color: isCorrect ? Colors.greenAccent : Colors.redAccent,
        ),
      );

      if (isCorrect) {
        correctAnswers++;
      }

      if (quizBrain.isFinished) {
        showResult();
      } else {
        quizBrain.nextQuestion();
      }
    });
  }

  void showResult() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return AlertDialog(
            title: const Text('Hoan thanh quiz'),
            content: Text(
              'Ban tra loi dung $correctAnswers/${quizBrain.questionCount} cau.',
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  setState(() {
                    quizBrain.reset();
                    scoreKeeper.clear();
                    correctAnswers = 0;
                  });
                },
                child: const Text('Lam lai'),
              ),
            ],
          );
        },
      );
    });
  }

  Expanded buildAnswerButton({
    required String label,
    required Color color,
    required bool answer,
  }) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        child: TextButton(
          style: TextButton.styleFrom(
            backgroundColor: color,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(26),
            ),
          ),
          onPressed: () => checkAnswer(answer),
          child: Text(
            label,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF202020),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  'Cau ${quizBrain.questionNumber}/${quizBrain.questionCount}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white54),
                ),
              ),
              Expanded(
                flex: 5,
                child: Center(
                  child: Text(
                    quizBrain.questionText,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              buildAnswerButton(
                label: 'Dung',
                color: const Color(0xFF4CAF50),
                answer: true,
              ),
              buildAnswerButton(
                label: 'Sai',
                color: const Color(0xFFF44336),
                answer: false,
              ),
              SizedBox(
                height: 34,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(children: scoreKeeper),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
