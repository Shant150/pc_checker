PC CHECKER
==========

A small Windows app that tells you whether your PC can run a game.

  1. My PC         - pick your CPU, GPU, RAM, free storage and Windows version.
  2. Requirements  - pick a game, choose Minimum or Recommended specs, and tick
                     the extras your PC has (SSD, DirectX 12, 64-bit OS).
  3. Result        - a verdict (Can run / Minimum only / Can't run), a bar for
                     each part, the bottleneck, and an upgrade tip.

Nothing is scanned or downloaded. All parts, scores and games are fixed lists in
lib\data\presets.dart - edit that file to add or change them.


WHAT YOU NEED
-------------
  - Windows 10 or 11
  - Flutter SDK, with its "bin" folder on your PATH
      https://docs.flutter.dev/get-started/install/windows
  - Visual Studio 2022 with the "Desktop development with C++" workload
    (Flutter needs this to build Windows apps)

Check your setup with:   flutter doctor


HOW TO LAUNCH
-------------
Easiest: double-click  run.bat

Or from a terminal in this folder:

  run.bat            Debug mode. Press r to hot reload, R to hot restart,
                     q to quit.
  run.bat release    Builds a fast release version and opens it.

Without the batch file:

  flutter pub get
  flutter run -d windows

From VS Code: open this folder and press F5.


WHERE THE BUILT APP IS
----------------------
  Debug:    build\windows\x64\runner\Debug\pc_checker.exe
  Release:  build\windows\x64\runner\Release\pc_checker.exe

To give the app to someone else, copy the WHOLE Release folder, not just the
.exe - it needs the DLLs and the "data" folder next to it.


RUNNING THE TESTS
-----------------
  flutter test
