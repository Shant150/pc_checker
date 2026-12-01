import 'package:flutter/material.dart';

import '../models/compat_result.dart';

/// Progress bar for one component. Green when the ratio is at least 1.0,
/// amber from 0.7, red below that.
class ComponentBar extends StatelessWidget {
  final ComponentResult result;
  const ComponentBar({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    final r = result.ratio;
    final color = r >= 1.0
        ? const Color(0xFF16A34A)
        : r >= 0.7
        ? const Color(0xFFD97706)
        : const Color(0xFFDC2626);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          SizedBox(width: 48, child: Text(result.label)),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: r.clamp(0.0, 1.0),
                minHeight: 14,
                color: color,
                backgroundColor: const Color(0xFFE2E8F0),
              ),
            ),
          ),
          SizedBox(
            width: 64,
            child: Text('${(r * 100).round()}%', textAlign: TextAlign.right),
          ),
        ],
      ),
    );
  }
}
