import 'pc_specs.dart';

/// One set of requirements (minimum or recommended).
class SpecLevel {
  final int cpuScore;
  final int gpuScore;
  final int ramGb;
  final int diskGb;

  const SpecLevel({
    required this.cpuScore,
    required this.gpuScore,
    required this.ramGb,
    required this.diskGb,
  });
}

class Game {
  final String name;
  final SpecLevel minimum;
  final SpecLevel recommended;
  final Set<Extra> requiredExtras;

  const Game({
    required this.name,
    required this.minimum,
    required this.recommended,
    this.requiredExtras = const {},
  });
}

/// Radio button choice on page 2.
enum Level { minimum, recommended }
