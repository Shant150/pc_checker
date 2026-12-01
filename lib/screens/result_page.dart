import 'package:flutter/material.dart';

import '../logic/compat_engine.dart';
import '../models/game.dart';
import '../models/pc_specs.dart';
import '../widgets/component_bar.dart';
import '../widgets/verdict_banner.dart';

/// Page 3: verdict banner, one bar per component, bottleneck and upgrade tip.
class ResultPage extends StatelessWidget {
  final PcSpecs pc;
  final Game game;
  final Level level;
  final Set<Extra> pcExtras;

  const ResultPage({
    super.key,
    required this.pc,
    required this.game,
    required this.level,
    required this.pcExtras,
  });

  @override
  Widget build(BuildContext context) {
    final result = CompatEngine.check(
      pc: pc,
      game: game,
      level: level,
      pcExtras: pcExtras,
    );
    final levelName = level == Level.minimum ? 'minimum' : 'recommended';

    return Scaffold(
      appBar: AppBar(title: Text(game.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          VerdictBanner(verdict: result.verdict),
          const SizedBox(height: 20),
          Text(
            'Compared with the $levelName specs',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: 8),
          ...result.components.map((c) => ComponentBar(result: c)),
          const SizedBox(height: 16),
          Text(
            'Bottleneck: ${result.bottleneck.label}',
            style: const TextStyle(
              color: Color(0xFFDC2626),
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(result.upgradeTip),
          const SizedBox(height: 24),
          OutlinedButton(
            onPressed: () =>
                Navigator.popUntil(context, (route) => route.isFirst),
            child: const Text('START OVER'),
          ),
        ],
      ),
    );
  }
}
