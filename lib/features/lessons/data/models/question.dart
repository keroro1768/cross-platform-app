import 'package:equatable/equatable.dart';

enum QuestionType {
  multipleChoice,
  typing,
  listening,
  matching,
  ordering,
  fillBlank,
}

class Question extends Equatable {
  final String id;
  final QuestionType type;
  final String question;
  final List<QuestionOption>? options;
  final String? answer;
  final String? hint;
  final String? audioUrl;
  final String? imageUrl;

  const Question({
    required this.id,
    required this.type,
    required this.question,
    this.options,
    this.answer,
    this.hint,
    this.audioUrl,
    this.imageUrl,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'] as String,
      type: QuestionType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => QuestionType.multipleChoice,
      ),
      question: json['question'] as String,
      options: (json['options'] as List?)
          ?.map((e) => QuestionOption.fromJson(e))
          .toList(),
      answer: json['answer'] as String?,
      hint: json['hint'] as String?,
      audioUrl: json['audio'] as String?,
      imageUrl: json['image'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type.name,
      'question': question,
      'options': options?.map((e) => e.toJson()).toList(),
      'answer': answer,
      'hint': hint,
      'audio': audioUrl,
      'image': imageUrl,
    };
  }

  @override
  List<Object?> get props => [id, type, question, options, answer];
}

class QuestionOption extends Equatable {
  final String text;
  final bool correct;

  const QuestionOption({
    required this.text,
    required this.correct,
  });

  factory QuestionOption.fromJson(Map<String, dynamic> json) {
    return QuestionOption(
      text: json['text'] as String,
      correct: json['correct'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'text': text,
      'correct': correct,
    };
  }

  @override
  List<Object?> get props => [text, correct];
}