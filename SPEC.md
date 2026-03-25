# Language Learning App - 仕様書

> アプリ名：**LinguFlash**（リンガフラッシュ）  
> バージョン：1.0.0  
> フレームワーク：Flutter  
> ターゲット：iOS, Android, Web

---

## 1. Duolingo 学習メソッドの研究

### 1.1 5つの核心原則

Duolingo の学習法は以下の5つの柱に基づいています：

| 原則 | 説明 | 実装方法 |
|------|------|----------|
| **Engagement > Education** | 学習意欲を最大化 | ゲーム化要素、ストリーク報酬 |
| **Spaced Repetition** | 忘れる前に復習 | AI 駆動の間欠復習システム |
| **Bite-sized Lessons** | 短時間で完結 | 1レッスン3-5分設計 |
| **Personalization** | 個人最適化 | AI が弱点を分析し復習問題を生成 |
| **Fun & Gamification** | ゲームのように楽しい | XP、バッジ、リーダーボード |

### 1.2 ゲーム化要素

```
🏆 成就系統
├── XP（経験値）        - レッスン完了で獲得
├── 💎 Lingot          - ジム.currency（ショップ利用）
├── 🔥 Streak          - 連続学習日数
├── 🎖 バッジ          - 達成報酬（初級/中級/上級）
└── 👥 リーダーボード   - 週間XP競争

📈 進捗系統
├── スキルツリー       - 単元ごとの習得表示
├── レバル            - 全体の習熟度
└── パーセンテージ     - コース完了率
```

### 1.3 Spaced Repetition System (SRS)

Duolingo の Research 論文に基づく実装：

```
記憶曲線モデル（SM-2 ベース）
┌─────────────────────────────────────────┐
│ 復習間隔 = 前回間隔 × Ease Factor       │
│ Ease Factor = 2.5 ± (正解率 - 0.8) × 0.1 │
│                                         │
│ 正解率  間隔（例）                        │
│ 90%+   1日 → 3日 → 7日 → 15日 → 30日    │
│ 70%+   1日 → 2日 → 4日 → 8日 → 16日    │
│ <70%   1日 → 1日 → 2日 → 3日 → 4日     │
└─────────────────────────────────────────┘
```

### 1.4 問題タイプ

| タイプ | 例 | 説明 |
|--------|-----|------|
| 選択問題 | 🅰️ 🅱️ 🔄 | 4つの選択肢から正解選択 |
| 並べ替え | 単語を並び替え | 文を正しい順序に並べる |
| 听力選択 | 🎧 → 🅰️🅱️ | 音声を聞いて選択 |
| 'écriture | キーボード入力 | 日本語/英語をタイプ |
| 穴埋め | _ _ _ _ | 欠けている部分を埋める |
| マッチング | 🔗 | ペアを結びつける |

---

## 2. システムアーキテクチャ

### 2.1 全体構成

```
┌─────────────────────────────────────────────────────────────┐
│                     Flutter Cross-Platform                  │
│                   (iOS / Android / Web)                   │
└─────────────────────────────────────────────────────────────┘
                              │
        ┌─────────────────────┼─────────────────────┐
        ▼                     ▼                     ▼
┌───────────────┐   ┌─────────────────┐   ┌─────────────────┐
│   UI Layer    │   │  Business Logic │   │   Data Layer    │
│   (Flutter)   │◄─►│   (BLoC/Dart)   │◄─►│  (Repository)   │
└───────────────┘   └─────────────────┘   └─────────────────┘
                                                │
                    ┌───────────────────────────┼───────────┐
                    ▼                           ▼           ▼
            ┌──────────────┐          ┌────────────┐  ┌─────────┐
            │ Local SQLite  │          │  REST API  │  │  JSON   │
            │ (Questions)  │          │ (Backend)  │  │ (Files) │
            └──────────────┘          └────────────┘  └─────────┘
```

### 2.2 モジュール設計

```
lib/
├── main.dart
├── app.dart
│
├── core/                      # コア機能
│   ├── constants/             # 定数定義
│   ├── theme/                 # テーマ設定
│   ├── utils/                 # ユーティリティ
│   └── extensions/            # Dart 拡張
│
├── features/                  # 機能モジュール
│   ├── auth/                  # 認証（ログイン/登録）
│   ├── home/                  # ダッシュボード
│   ├── lessons/               # レッスン機能
│   │   ├── data/              # データ層
│   │   │   ├── models/        # データモデル
│   │   │   └── repositories/  # リポジトリ
│   │   ├── domain/            # ドメイン層
│   │   │   ├── entities/      # エンティティ
│   │   │   └── usecases/      # ユースケース
│   │   └── presentation/      # プレゼンテーション層
│   │       ├── bloc/          # BLoC 状態管理
│   │       ├── pages/         # ページ
│   │       └── widgets/       # ウィジェット
│   ├── practice/              # 復習（SRS）機能
│   │   └── ...
│   ├── profile/               # プロフィール
│   │   └── ...
│   └── courses/               # コース管理
│       └── ...
│
├── services/                 # 共有サービス
│   ├── srs/                  # Spaced Repetition エンジン
│   ├── gamification/         # ゲーム化サービス
│   ├── storage/               # ローカルストレージ
│   ├── analytics/            # 分析サービス
│   └── router/               # ルーティング
│
└── shared/                   # 共有コンポーネント
    ├── widgets/               # 再利用可能なウィジェット
    └── theme/                # テーマコンポーネント
```

### 2.3 データフロー

```
User Action → BLoC Event → UseCase → Repository → Data Source
     │              │            │           │
     ▼              ▼            ▼           ▼
  UI Update ← BLoC State ← Result ← Response
```

---

## 3. カスタム教材機能

### 3.1 概要

Duolingo と異なる核心機能：**ユーザーが自分の学習データを追加できる**

### 3.2 対応フォーマット

```
📂 サポートするファイル形式
├── JSON              # 推奨フォーマット
│   └── questions.json
├── CSV                # 表形式
│   └── vocab.csv
├── Markdown          # テキストベース
│   └── lesson.md
└── Anki Deck (.apkg) # 未来対応
```

### 3.3 JSON フォーマット例

```json
{
  "course": {
    "id": "japanese-n5-custom",
    "name": "日本語 N5 カスタム",
    "description": "自分だけの学習セット",
    "language": "ja",
    "level": "N5"
  },
  "units": [
    {
      "id": "unit-1",
      "title": "基本フレーズ",
      "lessons": [
        {
          "id": "lesson-1",
          "title": "こんにちは",
          "questions": [
            {
              "type": "multiple_choice",
              "question": "「こんにちは」は何を意味しますか？",
              "options": [
                {"text": "Hello", "correct": true},
                {"text": "Goodbye", "correct": false},
                {"text": "Thank you", "correct": false},
                {"text": "Sorry", "correct": false}
              ],
              "audio": "konnichiwa.mp3"
            },
            {
              "type": "typing",
              "question": "Hello を日本語で入力してください",
              "answer": "こんにちは",
              "hint": "こんにちは"
            },
            {
              "type": "listening",
              "question": "この会話を聞いてください",
              "audio": "conversation1.mp3",
              "options": [
                {"text": "朝の挨拶", "correct": true},
                {"text": "夜の挨拶", "correct": false}
              ]
            }
          ]
        }
      ]
    }
  ]
}
```

### 3.4 CSV フォーマット

```csv
question,answer,type,hint,audio
"ねこは日语怎么说？","猫","typing","猫",cat.mp3
"选择正确的翻译","Hello","multiple_choice","こんにちは;再见;谢谢",,
"听写：狗","狗","typing","动物的叫声","dog.mp3"
```

### 3.5 教材インポート UI

```
┌─────────────────────────────────────┐
│  📚 マイ教材                        │
├─────────────────────────────────────┤
│                                     │
│  ┌─────────┐  ┌─────────┐          │
│  │ 📁 JSON │  │ 📁 CSV  │          │
│  │ 選択    │  │ 選択    │          │
│  └─────────┘  └─────────┘          │
│                                     │
│  📱 ファイルを選択                  │
│  ┌─────────────────────────────┐  │
│  │ my-vocabulary.json         │  │
│  │ 2024-01-15 | 50 questions  │  │
│  └─────────────────────────────┘  │
│                                     │
│  [+ 新しい教材を追加]              │
│                                     │
└─────────────────────────────────────┘
```

---

## 4. 日本語コース設計

### 4.1 コース構造（Duolingo 風）

```
日本語学習パス（N5 レベル相当）
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
🟢 第1章: ひらがな
  ├── 1-1 あ行
  ├── 1-2 か行
  ├── 1-3 さ行
  ├── ...
  └── 1-5 や行 + ら行 + わ行

🟢 第2章: カタカナ
  ├── 2-1 ア行～ナ行
  └── 2-2 ハ行～ワ行

🟢 第3章: 基本フレーズ
  ├── 3-1  greetings
  ├── 3-2 self-introduction
  └── 3-3 daily expressions

🟢 第4章: 名詞と動詞
  ├── 4-1 これ/それ/あれ
  ├── 4-2 です/ます
  └── 4-3 動詞の基本

🟢 第5章: 文法
  ├── 5-1 を / が / は
  ├── 5-2 に / で / と
  └── 5-3 助詞の組み合わせ
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

### 4.2 レッスン設計

```
1レッスン構成（3-5分）
┌────────────────────────────────┐
│  warm-up (30秒)               │
│  → 前回の復習問題を1-2問      │
├────────────────────────────────┤
│  new content (2-3分)          │
│  → 新しい語彙/文法を5-6問     │
│  → インタラクティブな説明     │
├────────────────────────────────┤
│  practice (1-2分)             │
│  →  Mixed 問題（復習+新規）   │
└────────────────────────────────┘
```

### 4.3 語彙データ例

```dart
// lib/data/japanese/lesson_data.dart

class JapaneseLesson {
  static const List<Map<String, dynamic>> hiraganaBasic = [
    {'char': 'あ', 'reading': 'a', 'example': 'あめ (雨)'},
    {'char': 'い', 'reading': 'i', 'example': 'いぬ (犬)'},
    {'char': 'う', 'reading': 'u', 'example': 'うみ (海)'},
    {'char': 'え', 'reading': 'e', 'example': 'えき (駅)'},
    {'char': 'お', 'reading': 'o', 'example': 'おかね (お金)'},
    // ... 継続
  ];
  
  static const List<Map<String, dynamic>> phrases = [
    {'jp': 'こんにちは', 'en': 'Hello', 'audio': 'konnichiwa.mp3'},
    {'jp': 'ありがとう', 'en': 'Thank you', 'audio': 'arigatou.mp3'},
    {'jp': 'すみません', 'en': 'Excuse me', 'audio': 'sumimasen.mp3'},
    {'jp': 'おはよう', 'en': 'Good morning', 'audio': 'ohayou.mp3'},
    {'jp': 'さようなら', 'en': 'Goodbye', 'audio': 'sayounara.mp3'},
    // ... 継続
  ];
}
```

---

## 5. UI/UX 設計

### 5.1 カラーパレット

```dart
// lib/core/theme/colors.dart
class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFF58CC02);    // Duolingo Green
  static const Color secondary = Color(0xFF1CB0F6); // Blue
  static const Color tertiary = Color(0xFFFF9600);  // Orange (Warning)
  
  // Background Colors
  static const Color background = Color(0xFFF7F7F7);
  static const Color surface = Color(0xFFFFFFFF);
  
  // Text Colors
  static const Color textPrimary = Color(0xFF3C3C3C);
  static const Color textSecondary = Color(0xFF808080);
  
  // Feedback Colors
  static const Color success = Color(0xFF58CC02);
  static const Color error = Color(0xFFFF4B4B);
  static const Color warning = Color(0xFFFF9600);
}
```

### 5.2 画面構成

#### ホーム画面
```
┌─────────────────────────────────────┐
│  🔥 7日連続  💎 150                 │
├─────────────────────────────────────┤
│                                     │
│  日本語                              │
│  ┌─────────────────────────────────┐│
│  │  ████████████░░░  70%          ││
│  │  Unit 3: 基本フレーズ           ││
│  └─────────────────────────────────┘│
│                                     │
│  ┌───┐ ┌───┐ ┌───┐ ┌───┐ ┌───┐    │
│  │ 1 │ │ 2 │ │ 3 │ │ 4 │ │ 5 │    │
│  │ ✓ │ │ ✓ │ │ 🔥 │ │ 🔒 │ │ 🔒 │    │
│  └───┘ └───┘ └───┘ └───┘ └───┘    │
│                                     │
│  [ 🎯 今日の目標 ]                  │
│  30 XP / 50 XP                      │
│                                     │
└─────────────────────────────────────┘
```

#### レッスン画面
```
┌─────────────────────────────────────┐
│  ×│━━━━━━━━━━━━━━━━━│ 3/5          │
├─────────────────────────────────────┤
│                                     │
│  猫は            [?]                │
│  ┌─────────────────────────────────┐│
│  │     🐱                          ││
│  └─────────────────────────────────┘│
│                                     │
│  を選択してください                  │
│                                     │
│  ┌───────────┐  ┌───────────┐      │
│  │   いぬ    │  │   とり    │      │
│  └───────────┘  └───────────┘      │
│  ┌───────────┐  ┌───────────┐      │
│  │   ねこ   │  │   さかな   │      │
│  └───────────┘  └───────────┘      │
│                                     │
└─────────────────────────────────────┘
```

---

## 6. 技術スタック

### 6.1 依存関係

```yaml
# pubspec.yaml
dependencies:
  flutter:
    sdk: flutter
  
  # State Management
  flutter_bloc: ^8.1.3
  equatable: ^2.0.5
  
  # Dependency Injection
  get_it: ^7.6.7
  injectable: ^2.3.2
  
  # Routing
  go_router: ^13.2.0
  
  # Network
  dio: ^5.4.0
  
  # Local Storage
  sqflite: ^2.3.0
  shared_preferences: ^2.2.2
  hive: ^2.2.3
  
  # Gamification
  flutter_animate: ^4.3.0
  confetti: ^0.7.0
  
  # Audio
  just_audio: ^0.9.36
  
  # Utils
  uuid: ^4.2.1
  intl: ^0.18.1
  path_provider: ^2.1.1
  file_picker: ^6.1.1
  
dev_dependencies:
  flutter_test:
    sdk: flutter
  bloc_test: ^9.1.5
  mocktail: ^1.0.3
  flutter_lints: ^3.0.1
```

---

## 7. 実装計画

### Phase 1: コア機能（2-3週間）
- [ ] プロジェクトセットアップ
- [ ] 基本UI / テーマ
- [ ] 認証システム
- [ ] コース表示機能

### Phase 2: レッスン機能（3-4週間）
- [ ] レッスンプレーヤー
- [ ] 問題タイプ実装
- [ ] 進行状況トラッキング
- [ ] 音声再生

### Phase 3: SRS & 復習（2-3週間）
- [ ] SRS エンジン実装
- [ ] 復習スケジュール
- [ ] パフォーマンス分析

### Phase 4: ゲーム化（2週間）
- [ ] XP / ストリーク
- [ ] バッジシステム
- [ ] リーダーボード
- [ ] アニメーション

### Phase 5: カスタム教材（2-3週間）
- [ ] ファイルインポーター
- [ ] JSON/CSV パarser
- [ ] 教材エディタ

### Phase 6: テスト & 最適化（2週間）
- [ ] ユニットテスト
- [ ] 統合テスト
- [ ] パフォーマンス最適化

---

## 8. テストデータ

### サンプル問題（JSON）

```json
{
  "course_id": "japanese-hiragana",
  "questions": [
    {
      "id": "q1",
      "type": "multiple_choice",
      "question": "あ sound",
      "options": [
        {"text": "あ", "correct": true},
        {"text": "い", "correct": false},
        {"text": "う", "correct": false},
        {"text": "え", "correct": false}
      ],
      "audio": "a.mp3"
    },
    {
      "id": "q2", 
      "type": "typing",
      "question": "Type: a",
      "answer": "あ",
      "hint": "first letter"
    }
  ]
}
```

---

## 9. 成功指標

| 指標 | 目標 |
|------|------|
| 日間アクティブユーザー | 1,000+ |
| 平均学習時間/日 | 10分以上 |
| 7日間ストリーク率 | 40%以上 |
| コース完了率 | 30%以上 |
| リテンション（30日） | 25%以上 |

---

## 10. 参考資料

- Duolingo Whitepaper: "The Duolingo Method" (2023)
- Duolingo Research: "A Trainable Spaced Repetition Model"
- Duolingo Blog: "5 Key Principles of the Duolingo Method"
- CEFR (Common European Framework of Reference)
- JLPT (Japanese-Language Proficiency Test)