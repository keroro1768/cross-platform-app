import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/models/lesson.dart';
import '../data/models/question.dart';
import '../../../core/theme/app_theme.dart';

class LessonPlayerPage extends StatefulWidget {
  final Lesson lesson;

  const LessonPlayerPage({super.key, required this.lesson});

  @override
  State<LessonPlayerPage> createState() => _LessonPlayerPageState();
}

class _LessonPlayerPageState extends State<LessonPlayerPage> {
  int _currentIndex = 0;
  int _correctCount = 0;
  bool _answered = false;
  String _userAnswer = '';
  bool _isCorrect = false;

  Question get _currentQuestion => widget.lesson.questions[_currentIndex];
  bool get _isLastQuestion => _currentIndex >= widget.lesson.questions.length - 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.lesson.title),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Center(
              child: Text(
                '${_currentIndex + 1}/${widget.lesson.questions.length}',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Progress bar
            LinearProgressIndicator(
              value: (_currentIndex + 1) / widget.lesson.questions.length,
              backgroundColor: Colors.grey[300],
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
              minHeight: 6,
            ),
            
            // Question content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Question text
                    Text(
                      _currentQuestion.question,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    
                    const SizedBox(height: 32),
                    
                    // Answer area based on question type
                    if (_answered)
                      _buildFeedback()
                    else
                      _buildAnswerArea(),
                  ],
                ),
              ),
            ),
            
            // Bottom action button
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _answered ? _handleNext : _handleSubmit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text(
                    _answered
                        ? (_isLastQuestion ? 'Finish' : 'Continue')
                        : 'Check',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnswerArea() {
    switch (_currentQuestion.type) {
      case QuestionType.multipleChoice:
        return _buildMultipleChoice();
      case QuestionType.typing:
        return _buildTyping();
      default:
        return _buildMultipleChoice();
    }
  }

  Widget _buildMultipleChoice() {
    return Column(
      children: _currentQuestion.options?.map((option) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: InkWell(
            onTap: () {
              if (!_answered) {
                setState(() {
                  _userAnswer = option.text;
                  _answered = true;
                  _isCorrect = option.correct;
                  if (option.correct) _correctCount++;
                });
              }
            },
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
              decoration: BoxDecoration(
                border: Border.all(
                  color: _userAnswer == option.text
                      ? (option.correct ? AppColors.success : AppColors.error)
                      : Colors.grey[400]!,
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                option.text,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: _userAnswer == option.text ? FontWeight.bold : FontWeight.normal,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        );
      }).toList() ?? [],
    );
  }

  Widget _buildTyping() {
    return Column(
      children: [
        TextField(
          decoration: InputDecoration(
            hintText: 'Type your answer...',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          ),
          style: const TextStyle(fontSize: 18),
          onChanged: (value) => _userAnswer = value,
        ),
        if (_currentQuestion.hint != null)
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Text(
              '💡 Hint: ${_currentQuestion.hint}',
              style: TextStyle(color: Colors.grey[600]),
            ),
          ),
      ],
    );
  }

  Widget _buildFeedback() {
    return Column(
      children: [
        Icon(
          _isCorrect ? Icons.check_circle : Icons.cancel,
          size: 80,
          color: _isCorrect ? AppColors.success : AppColors.error,
        ),
        const SizedBox(height: 16),
        Text(
          _isCorrect ? 'Correct! 🎉' : 'Not quite...',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: _isCorrect ? AppColors.success : AppColors.error,
          ),
        ),
        if (!_isCorrect && _currentQuestion.answer != null)
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Text(
              'Correct answer: ${_currentQuestion.answer}',
              style: const TextStyle(fontSize: 16),
            ),
          ),
      ],
    );
  }

  void _handleSubmit() {
    if (_currentQuestion.type == QuestionType.typing) {
      final correct = _userAnswer == _currentQuestion.answer ||
          _userAnswer.replaceAll(' ', '') == _currentQuestion.answer?.replaceAll(' ', '');
      setState(() {
        _answered = true;
        _isCorrect = correct;
        if (correct) _correctCount++;
      });
    }
  }

  void _handleNext() {
    if (_isLastQuestion) {
      // Show completion screen
      _showCompletionDialog();
    } else {
      setState(() {
        _currentIndex++;
        _answered = false;
        _userAnswer = '';
      });
    }
  }

  void _showCompletionDialog() {
    final percentage = (_correctCount / widget.lesson.questions.length * 100).round();
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Lesson Complete! 🎉'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '$percentage%',
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            Text('$_correctCount of ${widget.lesson.questions.length} correct'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('Continue'),
          ),
        ],
      ),
    );
  }
}