// =============================================================
// main.dart
// アプリの入口です。テーマ（色）を決めて、おみくじ画面を表示します。
// =============================================================

import 'package:flutter/material.dart';

import 'app/omikuji_screen.dart';

void main() {
  runApp(const OmikujiApp());
}

class OmikujiApp extends StatelessWidget {
  const OmikujiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'おみくじ',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
      ),
      home: const OmikujiScreen(),
    );
  }
}
