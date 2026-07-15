// ロジック（logic.dart）の自動テストです。

import 'package:flutter_test/flutter_test.dart';

import 'package:omikuji/app/logic.dart';
import 'package:omikuji/app/models.dart';

void main() {
  // テスト用の運勢（重み 1,3 の2種類）
  const testList = [
    Fortune('A', 1, 'msg', 0xFFFFFFFF),
    Fortune('B', 3, 'msg', 0xFFFFFFFF),
  ];

  group('重み合計', () {
    test('合計は1+3=4', () {
      expect(totalWeight(testList), 4);
    });
    test('本番データの合計', () {
      expect(totalWeight(fortunes), 20);
    });
  });

  group('重み付き抽選', () {
    test('roll 0 はA、roll 1〜3 はB', () {
      expect(drawByValue(testList, 0).name, 'A');
      expect(drawByValue(testList, 1).name, 'B');
      expect(drawByValue(testList, 3).name, 'B');
    });

    test('全rollを集計すると重みどおりの回数', () {
      int a = 0, b = 0;
      for (int roll = 0; roll < totalWeight(testList); roll++) {
        final f = drawByValue(testList, roll);
        if (f.name == 'A') a++;
        if (f.name == 'B') b++;
      }
      expect(a, 1);
      expect(b, 3);
    });
  });
}
