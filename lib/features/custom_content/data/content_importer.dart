import 'dart:convert';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import '../models/lesson.dart';

/// Service for importing custom learning content
class ContentImporter {
  /// Import from JSON file
  Future<Course?> importFromJson() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['json'],
      );

      if (result != null && result.files.single.path != null) {
        final file = File(result.files.single.path!);
        final content = await file.readAsString();
        final json = jsonDecode(content);
        
        return Course.fromJson(json);
      }
    } catch (e) {
      throw Exception('Failed to import JSON: $e');
    }
    return null;
  }

  /// Import from CSV file
  Future<Course?> importFromCsv() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['csv'],
      );

      if (result != null && result.files.single.path != null) {
        final file = File(result.files.single.path!);
        final lines = await file.readAsLines();
        
        // Parse CSV: question, answer, type, hint, audio
        final questions = <Map<String, dynamic>>[];
        
        // Skip header if present
        final startIndex = lines[0].contains('question') ? 1 : 0;
        
        for (var i = startIndex; i < lines.length; i++) {
          final parts = lines[i].split(',');
          if (parts.length >= 2) {
            questions.add({
              'id': 'custom-q-${i + 1}',
              'type': parts[2].trim().isEmpty ? 'multiple_choice' : parts[2].trim(),
              'question': parts[0].trim(),
              'answer': parts[1].trim(),
              'hint': parts.length > 3 ? parts[3].trim() : null,
              'audio': parts.length > 4 ? parts[4].trim() : null,
            });
          }
        }
        
        return Course(
          id: 'custom-${DateTime.now().millisecondsSinceEpoch}',
          name: 'Custom Course',
          targetLanguage: 'ja',
          sourceLanguage: 'en',
          units: [
            Unit(
              id: 'custom-unit-1',
              title: 'Custom Lessons',
              lessons: [
                Lesson(
                  id: 'custom-lesson-1',
                  title: 'Imported Content',
                  questions: questions
                      .map((q) => Question.fromJson(q))
                      .toList(),
                ),
              ],
            ),
          ],
        );
      }
    } catch (e) {
      throw Exception('Failed to import CSV: $e');
    }
    return null;
  }
  
  /// Parse JSON string directly
  Course? parseJsonString(String jsonString) {
    try {
      final json = jsonDecode(jsonString);
      return Course.fromJson(json);
    } catch (e) {
      return null;
    }
  }
}