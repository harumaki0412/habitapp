# 習慣追跡アプリ開発仕様書

## プロジェクト概要
DotHabitライクな習慣追跡iOSアプリをSwiftUIで開発する。
30日間のドットマトリックス表示による視覚的な進捗管理が核となる機能。

## MVP機能要件

### ホーム画面
- 登録された全習慣をカード形式のリストで表示
- 各カードには「習慣名」と「過去30日間の完了状況グリッド」を表示
- グリッド：完了日は色付き四角、未完了は空白
- 「+」ボタンで習慣追加画面へ遷移

### 習慣追加画面
- 習慣名入力フィールド
- テーマカラー選択
- 保存機能

## プロジェクト構造

```
HabitTracker/
├── HabitTrackerApp.swift          # アプリエントリーポイント
├── Models/
│   ├── Habit.swift                # 習慣データモデル
│   └── HabitStore.swift           # データ管理クラス
├── Views/
│   ├── ContentView.swift          # メインビュー
│   ├── HomeView.swift             # ホーム画面
│   ├── HabitCardView.swift        # 習慣カードコンポーネント
│   ├── HabitGridView.swift        # 30日グリッドコンポーネント
│   └── AddHabitView.swift         # 習慣追加画面
└── Resources/
    └── Assets.xcassets            # アセット（色、アイコンなど）
```

## 実装ステップ

### Phase 1: プロジェクト基盤
1. Xcodeプロジェクト作成
2. 基本的なデータモデル定義
3. メイン画面構造の実装

### Phase 2: コアUI実装
1. ホーム画面レイアウト
2. 習慣カードコンポーネント
3. 30日グリッドコンポーネント

### Phase 3: 機能実装
1. 習慣追加画面
2. データ永続化
3. グリッドタップ機能

### Phase 4: 仕上げ
1. UI調整・ポリッシュ
2. テスト・デバッグ

## 技術仕様

### データモデル
- Habit: id, name, color, completionDates
- 30日間の完了記録を配列で管理
- UserDefaultsまたはCore Dataで永続化

### UI設計
- SwiftUI NavigationView
- LazyVGrid for 30日グリッド（6行×5列）
- カスタムカラーパレット
- ダークモード対応

## 開始方針
全体的な画面構成から実装を開始し、段階的にコンポーネントを詳細化していく。