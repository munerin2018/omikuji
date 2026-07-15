// =============================================================
// logic.dart
// おみくじの計算部分（純粋なロジック）。
//   ・重みの合計
//   ・乱数値から運勢を選ぶ（重み付き抽選）
// Flutter に依存しないので、test/logic_test.dart で検証できます。
// =============================================================

import 'dart:math';

import 'models.dart';

// 重みの合計を返す。
int totalWeight(List<Fortune> list) {
  int sum = 0;
  for (final f in list) {
    sum += f.weight;
  }
  return sum;
}

// 0以上 totalWeight 未満の値 roll から、重み付きで運勢を1つ選ぶ。
// 例：weightが[1,3]なら、roll 0 → 1つ目、roll 1〜3 → 2つ目。
// roll を外から渡すことで、テストで結果を固定できる（純粋関数）。
Fortune drawByValue(List<Fortune> list, int roll) {
  int acc = 0;
  for (final f in list) {
    acc += f.weight;
    if (roll < acc) return f;
  }
  // 念のため（rollが範囲外のとき）は最後の運勢を返す
  return list.last;
}

// 乱数を使って実際に1回引く。
Fortune draw(List<Fortune> list, Random random) {
  final roll = random.nextInt(totalWeight(list));
  return drawByValue(list, roll);
}
