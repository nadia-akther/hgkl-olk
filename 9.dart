import 'package:flutter/material.dart';

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Simple Quiz App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const QuizPage(),
    );
  }
}

class Question {
  String questionText;
  List<String> options;
  int correctAnswerIndex;

  Question({
    required this.questionText,
    required this.options,
    required this.correctAnswerIndex,
  });
}

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  final List<Question> _questions = [
    Question(
      questionText: "বাংলাদেশের রাজধানী কী?",
      options: ["ঢাকা", "চট্টগ্রাম", "খুলনা"],
      correctAnswerIndex: 0,
    ),
    Question(
      questionText: "বাংলাদেশের মুদ্রার নাম কী?",
      options: ["রুপি", "টাকা", "ডলার"],
      correctAnswerIndex: 1,
    ),
    Question(
      questionText: "পদ্মা সেতুর দৈর্ঘ্য কত?",
      options: ["6.15 কিমি", "5 কিমি", "7 কিমি"],
      correctAnswerIndex: 0,
    ),
  ];

  int _currentQuestionIndex = 0;
  int _score = 0;
  bool _answered = false;

  void _checkAnswer(int index) {
    if (!_answered) {
      setState(() {
        _answered = true;
        if (index == _questions[_currentQuestionIndex].correctAnswerIndex) {
          _score++;
        }
      });
    }
  }

  void _nextQuestion() {
    setState(() {
      _currentQuestionIndex++;
      _answered = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_currentQuestionIndex >= _questions.length) {
      return Scaffold(
        appBar: AppBar(title: const Text("Quiz Result")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("আপনার স্কোর: $_score / ${_questions.length}",
                  style: const TextStyle(fontSize: 22)),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _currentQuestionIndex = 0;
                    _score = 0;
                    _answered = false;
                  });
                },
                child: const Text("আবার শুরু করুন"),
              ),
            ],
          ),
        ),
      );
    }

    Question currentQ = _questions[_currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Simple Quiz App"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              "প্রশ্ন ${_currentQuestionIndex + 1}/${_questions.length}",
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            Text(
              currentQ.questionText,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ...List.generate(currentQ.options.length, (index) {
              Color? btnColor;
              if (_answered) {
                if (index == currentQ.correctAnswerIndex) {
                  btnColor = Colors.green;
                } else {
                  btnColor = Colors.red;
                }
              }
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: btnColor,
                  ),
                  onPressed: () => _checkAnswer(index),
                  child: Text(currentQ.options[index]),
                ),
              );
            }),
            const SizedBox(height: 20),
            if (_answered)
              ElevatedButton(
                onPressed: _nextQuestion,
                child: const Text("Next"),
              ),
          ],
        ),
      ),
    );
  }
}