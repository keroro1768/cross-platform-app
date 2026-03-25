import 'package:equatable/equatable.dart';
import 'question.dart';

class Lesson extends Equatable {
  final String id;
  final String title;
  final String? description;
  final List<Question> questions;
  final int estimatedMinutes;

  const Lesson({
    required this.id,
    required this.title,
    this.description,
    required this.questions,
    this.estimatedMinutes = 5,
  });

  factory Lesson.fromJson(Map<String, dynamic> json) {
    return Lesson(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      questions: (json['questions'] as List?)
          ?.map((e) => Question.fromJson(e))
          .toList() ?? [],
      estimatedMinutes: json['estimated_minutes'] as int? ?? 5,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'questions': questions.map((e) => e.toJson()).toList(),
      'estimated_minutes': estimatedMinutes,
    };
  }

  @override
  List<Object?> get props => [id, title, questions];
}

class Unit extends Equatable {
  final String id;
  final String title;
  final String? description;
  final List<Lesson> lessons;
  final int order;

  const Unit({
    required this.id,
    required this.title,
    this.description,
    required this.lessons,
    this.order = 0,
  });

  factory Unit.fromJson(Map<String, dynamic> json) {
    return Unit(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      lessons: (json['lessons'] as List?)
          ?.map((e) => Lesson.fromJson(e))
          .toList() ?? [],
      order: json['order'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'lessons': lessons.map((e) => e.toJson()).toList(),
      'order': order,
    };
  }

  @override
  List<Object?> get props => [id, title, lessons, order];
}

class Course extends Equatable {
  final String id;
  final String name;
  final String? description;
  final String targetLanguage;
  final String sourceLanguage;
  final String? level;
  final List<Unit> units;
  final String? imageUrl;

  const Course({
    required this.id,
    required this.name,
    this.description,
    required this.targetLanguage,
    required this.sourceLanguage,
    this.level,
    required this.units,
    this.imageUrl,
  });

  int get totalLessons => units.fold(0, (sum, unit) => sum + unit.lessons.length);

  int get totalQuestions => units.fold(
      0, (sum, unit) => sum + unit.lessons.fold(0, (s, l) => s + l.questions.length));

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      targetLanguage: json['target_language'] as String,
      sourceLanguage: json['source_language'] as String,
      level: json['level'] as String?,
      units: (json['units'] as List?)
          ?.map((e) => Unit.fromJson(e))
          .toList() ?? [],
      imageUrl: json['image_url'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'target_language': targetLanguage,
      'source_language': sourceLanguage,
      'level': level,
      'units': units.map((e) => e.toJson()).toList(),
      'image_url': imageUrl,
    };
  }

  @override
  List<Object?> get props => [id, name, units];
}