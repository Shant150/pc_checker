import 'package:flutter_test/flutter_test.dart' show expect, test;
import 'package:pc_checker/data/presets.dart';
import 'package:pc_checker/logic/compat_engine.dart';
import 'package:pc_checker/models/compat_result.dart';
import 'package:pc_checker/models/game.dart';
import 'package:pc_checker/models/pc_specs.dart';

void main() {
  final minecraft = Presets.games.firstWhere((g) => g.name == 'Minecraft');
  final elden = Presets.games.firstWhere((g) => g.name == 'Elden Ring');

  PcSpecs pc(
          {int cpu = 22000, int gpu = 17000, int ram = 16, int disk = 500}) =>
      PcSpecs(
        cpu: Part('cpu', cpu),
        gpu: Part('gpu', gpu),
        ramGb: ram,
        diskGb: disk,
        os: 'Windows 11',
      );

  test('strong PC can run Minecraft', () {
    final r = CompatEngine.check(
        pc: pc(), game: minecraft, level: Level.recommended, pcExtras: {});
    expect(r.verdict, Verdict.canRun);
  });

  test('meets minimum but not recommended', () {
    final r = CompatEngine.check(
        pc: pc(cpu: 5000, gpu: 3000, ram: 4),
        game: minecraft,
        level: Level.recommended,
        pcExtras: {});
    expect(r.verdict, Verdict.minimumOnly);
  });

  test('below minimum means cannot run, and RAM is the bottleneck', () {
    final r = CompatEngine.check(
        pc: pc(ram: 4),
        game: elden,
        level: Level.minimum,
        pcExtras: {Extra.directx12, Extra.os64});
    expect(r.verdict, Verdict.cantRun);
    expect(r.bottleneck.label, 'RAM');
  });

  test('missing required extra means cannot run', () {
    final r = CompatEngine.check(
        pc: pc(),
        game: elden,
        level: Level.recommended,
        pcExtras: {Extra.os64});
    expect(r.verdict, Verdict.cantRun);
    expect(r.missingExtras, {Extra.directx12});
  });
}
