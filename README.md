# LinguFlash - 語言學習 App

一個类似 Duolingo 的跨平台語言學習應用，使用 Flutter 構建。

![Flutter](https://img.shields.io/badge/Flutter-3.x-blue)
![License](https://img.shields.io/badge/License-MIT-green)

## 🚀 快速開始

### 環境需求
- Flutter SDK 3.x+
- Dart 3.x+
- Android Studio（開發 Android）
- Xcode（開發 iOS）

### 安裝步驟

```bash
# 1. 克隆專案
git clone https://github.com/keroro1768/cross-platform-app.git
cd cross-platform-app

# 2. 安裝依賴
flutter pub get

# 3. 執行（debug）
flutter run
```

### 構建

```bash
# Android APK（Debug）
flutter build apk --debug

# Android APK（Release）
flutter build apk --release

# iOS
flutter build ios --debug

# Web（PWA）
flutter build web
```

## 📚 功能

### ✅ 已実装
- **日本語 N5 コース** - ひらがな、基本フレーズ
- **レッスンプレーヤー** - 選択肢/タイピング問題
- **カスタム教材インポート** - JSON/CSV ファイル対応
- **Duolingo 風 UI** - テーマ、進捗バー

### 🔄 開発中
- SRS（Spaced Repetition）エンジン
- ゲーム化（XP、ストリーク、バッジ）
- 音声再生

## 📂 專案結構

```
lib/
├── core/
│   ├── constants/         # 定数
│   └── theme/            # テーマ
├── features/
│   ├── lessons/          # レッスン機能
│   │   ├── data/models/ # Question, Lesson, Course
│   │   └── presentation/# プレーヤーUI
│   └── custom_content/  # カスタム教材
├── data/courses/japanese/ # 日本語コース
└── main.dart
```

## 📖 カスタム教材の追加

### JSON 格式

```json
{
  "id": "my-course",
  "name": "My Course",
  "target_language": "ja",
  "source_language": "en",
  "units": [
    {
      "id": "unit-1",
      "title": "Lesson 1",
      "lessons": [
        {
          "id": "lesson-1",
          "title": "Words",
          "questions": [
            {
              "id": "q1",
              "type": "multiple_choice",
              "question": "猫 means?",
              "options": [
                {"text": "Cat", "correct": true},
                {"text": "Dog", "correct": false},
                {"text": "Bird", "correct": false},
                {"text": "Fish", "correct": false}
              ]
            },
            {
              "id": "q2",
              "type": "typing",
              "question": "Type: Cat",
              "answer": "猫",
              "hint": "Cat in Japanese"
            }
          ]
        }
      ]
    }
  ]
}
```

### CSV 格式

```csv
question,answer,type,hint
"猫 means?","Cat","multiple_choice",
"Type: Cat","猫","typing","Cat in Japanese"
```

## 🎨 テーマ

Duolingo 風デザイン：
- Primary: `#58CC02` (Green)
- Secondary: `#1CB0F6` (Blue)
- Error: `#FF4B4B` (Red)

## 🤝 貢献

歡迎提交 Pull Request！

## 📄 License

MIT License