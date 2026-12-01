import 'package:flutter/material.dart';

import '../models/compat_result.dart';

class VerdictBanner extends StatelessWidget {
  final Verdict verdict;
  const VerdictBanner({super.key, required this.verdict});

  @override
  Widget build(BuildContext context) {
    final String text;
    final Color color;
    switch (verdict) {
      case Verdict.canRun:
        text = 'Can run';
        color = const Color(0xFF16A34A);
        break;
      case Verdict.minimumOnly:
        text = 'Minimum only';
        color = const Color(0xFFD97706);
        break;
      case Verdict.cantRun:
        text = "Can't run";
        color = const Color(0xFFDC2626);
        break;
    }
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 28),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 28,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
