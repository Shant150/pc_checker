import 'package:flutter/material.dart';

import '../data/presets.dart';
import '../models/pc_specs.dart';
import 'requirements_page.dart';

/// Page 1: drop-downs for the hardware and radio buttons for the OS.
class MyPcPage extends StatefulWidget {
  const MyPcPage({super.key});

  @override
  State<MyPcPage> createState() => _MyPcPageState();
}

class _MyPcPageState extends State<MyPcPage> {
  Part? _cpu;
  Part? _gpu;
  int? _ram;
  int? _disk;
  String _os = Presets.operatingSystems.first;

  void _next() {
    if (_cpu == null || _gpu == null || _ram == null || _disk == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please choose all of your PC specs')),
      );
      return;
    }
    final pc = PcSpecs(
      cpu: _cpu!,
      gpu: _gpu!,
      ramGb: _ram!,
      diskGb: _disk!,
      os: _os,
    );
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => RequirementsPage(pc: pc)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My PC')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          DropdownButtonFormField<Part>(
            initialValue: _cpu,
            decoration: const InputDecoration(labelText: 'CPU model'),
            items: Presets.cpus
                .map(
                  (cpu) =>
                      DropdownMenuItem<Part>(value: cpu, child: Text(cpu.name)),
                )
                .toList(),
            onChanged: (v) => setState(() => _cpu = v),
          ),
          DropdownButtonFormField<Part>(
            initialValue: _gpu,
            decoration: const InputDecoration(labelText: 'GPU model'),
            items: Presets.gpus
                .map(
                  (gpu) =>
                      DropdownMenuItem<Part>(value: gpu, child: Text(gpu.name)),
                )
                .toList(),
            onChanged: (v) => setState(() => _gpu = v),
          ),
          DropdownButtonFormField<int>(
            initialValue: _ram,
            decoration: const InputDecoration(labelText: 'RAM (GB)'),
            items: Presets.ramOptions
                .map(
                  (ram) =>
                      DropdownMenuItem<int>(value: ram, child: Text('$ram GB')),
                )
                .toList(),
            onChanged: (v) => setState(() => _ram = v),
          ),
          DropdownButtonFormField<int>(
            initialValue: _disk,
            decoration: const InputDecoration(labelText: 'Free storage (GB)'),
            items: Presets.diskOptions
                .map(
                  (disk) => DropdownMenuItem<int>(
                    value: disk,
                    child: Text('$disk GB'),
                  ),
                )
                .toList(),
            onChanged: (v) => setState(() => _disk = v),
          ),
          const SizedBox(height: 4),
          Text(
            'Operating system',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          // Radio buttons: RadioGroup owns the selected value.
          RadioGroup<String>(
            groupValue: _os,
            onChanged: (v) {
              if (v != null) setState(() => _os = v);
            },
            child: Column(
              children: [
                for (final os in Presets.operatingSystems)
                  RadioListTile<String>(title: Text(os), value: os),
              ],
            ),
          ),
          const SizedBox(height: 16),
          FilledButton(onPressed: _next, child: const Text('NEXT')),
        ],
      ),
    );
  }
}
