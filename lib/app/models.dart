// =============================================================
// models.dart
// おみくじのデータと固定値。
//   ・抽選ロジックは logic.dart
//   ・画面は omikuji_screen.dart
// に分けています。
// =============================================================

// 運勢1種類。
//   name    … 表示名（大吉など）
//   weight  … 出やすさ（大きいほど出やすい）
//   message … ひとことメッセージ
//   color   … テーマ色（0xAARRGGBB）
class Fortune {
  final String name;
  final int weight;
  final String message;
  final int color;
  const Fortune(this.name, this.weight, this.message, this.color);
}

// おみくじの中身（上ほど良い運勢。weightで出現確率を調整）。
const List<Fortune> fortunes = [
  Fortune('大吉', 1, '最高の運気！思い切って挑戦しよう。', 0xFFD32F2F),
  Fortune('中吉', 3, '良い流れ。丁寧に進めれば吉。', 0xFFEF6C00),
  Fortune('小吉', 4, 'まずまず。小さな幸せを大切に。', 0xFFF9A825),
  Fortune('吉', 5, '穏やかな運勢。基本を大事に。', 0xFF388E3C),
  Fortune('末吉', 4, 'これから上向き。焦らずいこう。', 0xFF00897B),
  Fortune('凶', 2, '慎重に。無理をしないのが吉。', 0xFF5C6BC0),
  Fortune('大凶', 1, '今は休むとき。次のチャンスを待とう。', 0xFF455A64),
];
