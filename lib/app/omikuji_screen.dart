// =============================================================
// omikuji_screen.dart
// おみくじ本体（画面・抽選・演出）。
//   ・ボタンを押すと、少しの「シャカシャカ」演出のあと運勢が決まる
//   ・運勢に応じた色とメッセージを表示
// 抽選計算は logic.dart に分けています。
// =============================================================

import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

import 'logic.dart';
import 'models.dart';

class OmikujiScreen extends StatefulWidget {
  const OmikujiScreen({super.key});

  @override
  State<OmikujiScreen> createState() => _OmikujiScreenState();
}

class _OmikujiScreenState extends State<OmikujiScreen> {
  final Random _random = Random();

  Fortune? _result; // 確定した運勢（null は未抽選）
  bool _drawing = false; // 抽選演出中か
  String _spinName = ''; // 演出中に表示する仮の名前
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  // おみくじを引く（演出 → 確定）
  void _draw() {
    if (_drawing) return;
    _drawing = true;
    _result = null;

    int ticks = 0;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(milliseconds: 80), (t) {
      // 演出：ランダムな名前をパラパラ表示
      _spinName = fortunes[_random.nextInt(fortunes.length)].name;
      ticks++;
      if (ticks >= 12) {
        t.cancel();
        _result = draw(fortunes, _random); // 本抽選（重み付き）
        _drawing = false;
      }
      setState(() {});
    });
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFB71C1C),
      appBar: AppBar(
        title: const Text('おみくじ'),
        backgroundColor: const Color(0xFF7F0000),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildCard(),
            const SizedBox(height: 32),
            _buildButton(),
          ],
        ),
      ),
    );
  }

  // 結果カード
  Widget _buildCard() {
    final result = _result;
    // 表示する色（演出中・未抽選は白っぽく）
    final Color color =
        result != null ? Color(result.color) : Colors.white70;

    return Container(
      width: 260,
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black45, blurRadius: 12, offset: Offset(0, 6)),
        ],
      ),
      child: Column(
        children: [
          const Text('🎍 今日の運勢 🎍',
              style: TextStyle(fontSize: 16, color: Colors.black54)),
          const SizedBox(height: 20),
          // メインの文字（運勢名）
          Text(
            _drawing ? _spinName : (result?.name ?? '？'),
            style: TextStyle(
              fontSize: 64,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 16),
          // メッセージ
          SizedBox(
            height: 48,
            child: Text(
              _drawing
                  ? '…'
                  : (result?.message ?? 'ボタンを押して運勢を占おう'),
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildButton() {
    return ElevatedButton.icon(
      onPressed: _drawing ? null : _draw,
      icon: const Icon(Icons.casino),
      label: Text(_result == null ? 'おみくじを引く' : 'もう一度引く'),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.amber,
        foregroundColor: Colors.black,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }
}
