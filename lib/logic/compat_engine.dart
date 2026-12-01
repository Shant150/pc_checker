import '../models/compat_result.dart';
import '../models/game.dart';
import '../models/pc_specs.dart';

class CompatEngine {
  /// Compares [pc] with [game].
  ///
  /// The verdict always looks at both levels:
  ///  - can't run: a component is below the minimum, or a required extra is missing
  ///  - minimum only: meets the minimum but not the recommended specs
  ///  - can run: every ratio is at least 1.0 against the recommended specs
  /// The bars, bottleneck and upgrade tip use the [level] the user picked.
  static CompatResult check({
    required PcSpecs pc,
    required Game game,
    required Level level,
    required Set<Extra> pcExtras,
  }) {
    final missing = game.requiredExtras.difference(pcExtras);
    final meetsMin = _components(pc, game.minimum).every((c) => c.meets);
    final meetsRec = _components(pc, game.recommended).every((c) => c.meets);

    final Verdict verdict;
    if (missing.isNotEmpty || !meetsMin) {
      verdict = Verdict.cantRun;
    } else if (meetsRec) {
      verdict = Verdict.canRun;
    } else {
      verdict = Verdict.minimumOnly;
    }

    final target = level == Level.minimum ? game.minimum : game.recommended;
    final components = _components(pc, target);
    final bottleneck = components.reduce((a, b) => a.ratio <= b.ratio ? a : b);

    return CompatResult(
      verdict: verdict,
      level: level,
      components: components,
      bottleneck: bottleneck,
      upgradeTip: _tip(bottleneck, missing),
      missingExtras: missing,
    );
  }

  static List<ComponentResult> _components(PcSpecs pc, SpecLevel spec) => [
        ComponentResult('CPU', pc.cpu.score.toDouble(), spec.cpuScore.toDouble()),
        ComponentResult('GPU', pc.gpu.score.toDouble(), spec.gpuScore.toDouble()),
        ComponentResult('RAM', pc.ramGb.toDouble(), spec.ramGb.toDouble()),
        ComponentResult('Disk', pc.diskGb.toDouble(), spec.diskGb.toDouble()),
      ];

  static String _tip(ComponentResult b, Set<Extra> missing) {
    final parts = <String>[];
    if (!b.meets) {
      switch (b.label) {
        case 'RAM':
          parts.add('Upgrade to ${b.need.round()} GB of RAM');
          break;
        case 'Disk':
          parts.add('Free up ${b.need.round()} GB of storage');
          break;
        default:
          parts.add(
              'Upgrade your ${b.label} to a score of ${b.need.round()} or higher');
      }
    }
    if (missing.isNotEmpty) {
      parts.add('Missing: ${missing.map((e) => e.label).join(', ')}');
    }
    return parts.isEmpty ? 'No upgrade needed for this level' : parts.join('. ');
  }
}
