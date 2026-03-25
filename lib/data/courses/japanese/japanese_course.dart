// Japanese N5 Course Data - ひらがな Basic
import '../../features/lessons/data/models/lesson.dart';
import '../../features/lessons/data/models/question.dart';

final japaneseCourse = Course(
  id: 'japanese-n5',
  name: '日本語 N5',
  description: 'Learn Japanese from scratch - Hiragana, Katakana, and basic grammar',
  targetLanguage: 'ja',
  sourceLanguage: 'en',
  level: 'N5',
  units: [
    // Unit 1: Hiragana - Vowels
    const Unit(
      id: 'unit-1',
      title: 'Chapter 1: Hiragana - Vowels',
      description: 'Learn the basic Japanese vowels',
      order: 1,
      lessons: [
        Lesson(
          id: 'lesson-1-1',
          title: ' あ行 (A-row)',
          description: 'Learn the a-row hiragana',
          estimatedMinutes: 5,
          questions: [
            const Question(
              id: 'q1-1-1',
              type: QuestionType.multipleChoice,
              question: 'Which hiragana is "あ"?',
              options: [
                QuestionOption(text: 'あ', correct: true),
                QuestionOption(text: 'い', correct: false),
                QuestionOption(text: 'う', correct: false),
                QuestionOption(text: 'え', correct: false),
              ],
            ),
            const Question(
              id: 'q1-1-2',
              type: QuestionType.multipleChoice,
              question: 'Which hiragana is "い"?',
              options: [
                QuestionOption(text: 'あ', correct: false),
                QuestionOption(text: 'い', correct: true),
                QuestionOption(text: 'う', correct: false),
                QuestionOption(text: 'お', correct: false),
              ],
            ),
            const Question(
              id: 'q1-1-3',
              type: QuestionType.typing,
              question: 'Type "あ"',
              answer: 'あ',
              hint: 'First hiragana',
            ),
            const Question(
              id: 'q1-1-4',
              type: QuestionType.multipleChoice,
              question: 'Which is "う"?',
              options: [
                QuestionOption(text: 'あ', correct: false),
                QuestionOption(text: 'う', correct: true),
                QuestionOption(text: 'お', correct: false),
                QuestionOption(text: 'え', correct: false),
              ],
            ),
          ],
        ),
        Lesson(
          id: 'lesson-1-2',
          title: ' い行 (I-row)',
          description: 'Learn the i-row hiragana',
          estimatedMinutes: 5,
          questions: [
            const Question(
              id: 'q1-2-1',
              type: QuestionType.multipleChoice,
              question: 'Which hiragana is "い"?',
              options: [
                QuestionOption(text: 'い', correct: true),
                QuestionOption(text: 'き', correct: false),
                QuestionOption(text: 'し', correct: false),
                QuestionOption(text: 'ち', correct: false),
              ],
            ),
            const Question(
              id: 'q1-2-2',
              type: QuestionType.typing,
              question: 'Type "い"',
              answer: 'い',
            ),
          ],
        ),
      ],
    ),
    
    // Unit 2: Basic Phrases
    const Unit(
      id: 'unit-2',
      title: 'Chapter 2: Basic Phrases',
      description: 'Essential Japanese greetings',
      order: 2,
      lessons: [
        Lesson(
          id: 'lesson-2-1',
          title: 'Greetings',
          description: 'Common Japanese greetings',
          estimatedMinutes: 7,
          questions: [
            const Question(
              id: 'q2-1-1',
              type: QuestionType.multipleChoice,
              question: 'What does "こんにちは" mean?',
              options: [
                QuestionOption(text: 'Hello', correct: true),
                QuestionOption(text: 'Goodbye', correct: false),
                QuestionOption(text: 'Thank you', correct: false),
                QuestionOption(text: 'Sorry', correct: false),
              ],
            ),
            const Question(
              id: 'q2-1-2',
              type: QuestionType.multipleChoice,
              question: 'What does "ありがとう" mean?',
              options: [
                QuestionOption(text: 'Hello', correct: false),
                QuestionOption(text: 'Goodbye', correct: false),
                QuestionOption(text: 'Thank you', correct: true),
                QuestionOption(text: 'Please', correct: false),
              ],
            ),
            const Question(
              id: 'q2-1-3',
              type: QuestionType.typing,
              question: 'Type "こんにちは"',
              answer: 'こんにちは',
              hint: 'Hello',
            ),
            const Question(
              id: 'q2-1-4',
              type: QuestionType.multipleChoice,
              question: 'What does "さようなら" mean?',
              options: [
                QuestionOption(text: 'Hello', correct: false),
                QuestionOption(text: 'Goodbye', correct: true),
                QuestionOption(text: 'Thank you', correct: false),
                QuestionOption(text: 'Sorry', correct: false),
              ],
            ),
            const Question(
              id: 'q2-1-5',
              type: QuestionType.typing,
              question: 'Type "ありがとう"',
              answer: 'ありがとう',
              hint: 'Thank you',
            ),
          ],
        ),
        Lesson(
          id: 'lesson-2-2',
          title: 'Self Introduction',
          description: 'Introduce yourself in Japanese',
          estimatedMinutes: 7,
          questions: [
            const Question(
              id: 'q2-2-1',
              type: QuestionType.multipleChoice,
              question: 'How do you say "My name is..." in Japanese?',
              options: [
                QuestionOption(text: '〜です', correct: false),
                QuestionOption(text: '〜と申し上げます', correct: false),
                QuestionOption(text: '〜と言います', correct: true),
                QuestionOption(text: '〜にします', correct: false),
              ],
            ),
          ],
        ),
      ],
    ),
  ],
);