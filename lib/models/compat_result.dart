import 'game.dart';
import 'pc_specs.dart';

enum Verdict { canRun, minimumOnly, cantRun }

/// One bar on the result page: CPU, GPU, RAM or Disk.
class ComponentResult {
  final String label;
  final double have;
  final double need;

  const ComponentResult(this.label, this.have, this.need);

  /// Ratio = your value / required value.
  double get ratio => need == 0 ? 1.0 : have / need;
  bool get meets => ratio >= 1.0;
}

class CompatResult {
  final Verdict verdict;
  final Level level;
  final List<ComponentResult> components;
  final ComponentResult bottleneck;
  final String upgradeTip;
  final Set<Extra> missingExtras;

  const CompatResult({
    required this.verdict,
    required this.level,
    required this.components,
    required this.bottleneck,
    required this.upgradeTip,
    required this.missingExtras,
  });
}
