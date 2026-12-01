import 'package:flutter/material.dart';

import 'screens/my_pc_page.dart';

void main() => runApp(const PcCheckerApp());

class PcCheckerApp extends StatelessWidget {
  const PcCheckerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PC Checker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.dark,
        useMaterial3: true,
      ),
      home: const MyPcPage(),
    );
  }
}
