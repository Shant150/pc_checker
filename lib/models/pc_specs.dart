/// A CPU or GPU choice with a benchmark-style score.
class Part {
  final String name;
  final int score;
  const Part(this.name, this.score);
}

/// Extras that a PC can have and a game can require.
enum Extra { ssd, directx12, os64 }

extension ExtraLabel on Extra {
  String get label {
    switch (this) {
      case Extra.ssd:
        return 'SSD';
      case Extra.directx12:
        return 'DirectX 12';
      case Extra.os64:
        return '64-bit OS';
    }
  }
}

/// What the user entered on page 1.
class PcSpecs {
  final Part cpu;
  final Part gpu;
  final int ramGb;
  final int diskGb;
  final String os;

  const PcSpecs({
    required this.cpu,
    required this.gpu,
    required this.ramGb,
    required this.diskGb,
    required this.os,
  });
}
