// 画面が表示されることを確認する簡単なテストです。

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:omikuji/main.dart';

void main() {
  testWidgets('引くボタンと初期表示が出る', (WidgetTester tester) async {
    await tester.pumpWidget(const OmikujiApp());
    await tester.pump();

    expect(find.text('おみくじを引く'), findsOneWidget);
    expect(find.text('？'), findsOneWidget);

    // タイマーが残らないように最後に空フレームを流す
    await tester.pumpWidget(const SizedBox());
  });
}
