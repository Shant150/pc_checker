import '../models/game.dart';
import '../models/pc_specs.dart';

/// Built-in choices for the drop-down menus. No database: everything is a
/// constant. The scores are rounded sample values, edit them freely.
class Presets {
  static const List<Part> cpus = [
    Part('Intel Core i3-10100', 7000),
    Part('AMD Ryzen 5 3600', 17000),
    Part('Intel Core i5-12400', 19500),
    Part('AMD Ryzen 5 5600X', 22000),
    Part('Intel Core i7-12700K', 34000),
  ];

  static const List<Part> gpus = [
    Part('GTX 1050 Ti', 6300),
    Part('GTX 1650', 7900),
    Part('GTX 1660 Super', 12600),
    Part('RTX 3060', 17000),
    Part('RTX 4060', 19500),
    Part('RTX 4070', 27000),
  ];

  static const List<int> ramOptions = [4, 8, 16, 32, 64];
  static const List<int> diskOptions = [20, 50, 100, 250, 500, 1000];
  static const List<String> operatingSystems = ['Windows 11', 'Windows 10'];

  static const List<Game> games = [
    Game(
      name: 'Minecraft',
      minimum: SpecLevel(cpuScore: 3000, gpuScore: 1500, ramGb: 4, diskGb: 4),
      recommended:
          SpecLevel(cpuScore: 7000, gpuScore: 4000, ramGb: 8, diskGb: 4),
    ),
    Game(
      name: 'Fortnite',
      minimum: SpecLevel(cpuScore: 4000, gpuScore: 2000, ramGb: 8, diskGb: 30),
      recommended:
          SpecLevel(cpuScore: 9000, gpuScore: 6000, ramGb: 16, diskGb: 30),
      requiredExtras: {Extra.os64},
    ),
    Game(
      name: 'Elden Ring',
      minimum: SpecLevel(cpuScore: 8000, gpuScore: 6000, ramGb: 12, diskGb: 60),
      recommended:
          SpecLevel(cpuScore: 11000, gpuScore: 12000, ramGb: 16, diskGb: 60),
      requiredExtras: {Extra.directx12, Extra.os64},
    ),
    Game(
      name: 'Cyberpunk 2077',
      minimum: SpecLevel(cpuScore: 8000, gpuScore: 6300, ramGb: 12, diskGb: 70),
      recommended:
          SpecLevel(cpuScore: 12000, gpuScore: 12600, ramGb: 16, diskGb: 70),
      requiredExtras: {Extra.ssd, Extra.directx12, Extra.os64},
    ),
  ];
}
