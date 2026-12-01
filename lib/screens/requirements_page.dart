import 'package:flutter/material.dart';

import '../data/presets.dart';
import '../models/game.dart';
import '../models/pc_specs.dart';
import '../widgets/labeled_dropdown.dart';
import 'result_page.dart';

/// Page 2: game drop-down, radio buttons for the spec level and
/// checkboxes for the extras the PC has.
class RequirementsPage extends StatefulWidget {
  final PcSpecs pc;
  const RequirementsPage({super.key, required this.pc});

  @override
  State<RequirementsPage> createState() => _RequirementsPageState();
}

class _RequirementsPageState extends State<RequirementsPage> {
  Game? _game;
  Level _level = Level.recommended;
  final Set<Extra> _extras = {};

  void _check() {
    if (_game == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please choose a game')));
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ResultPage(
          pc: widget.pc,
          game: _game!,
          level: _level,
          pcExtras: Set<Extra>.of(_extras),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final titleStyle = Theme.of(context).textTheme.titleSmall;
    return Scaffold(
      appBar: AppBar(title: const Text('Game requirements')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          LabeledDropdown<Game>(
            label: 'Game',
            value: _game,
            items: Presets.games,
            itemLabel: (g) => g.name,
            onChanged: (v) => setState(() => _game = v),
          ),
          Text('Spec level', style: titleStyle),
          RadioGroup<Level>(
            groupValue: _level,
            onChanged: (v) {
              if (v != null) setState(() => _level = v);
            },
            child: const Column(
              children: [
                RadioListTile<Level>(
                  title: Text('Minimum'),
                  value: Level.minimum,
                ),
                RadioListTile<Level>(
                  title: Text('Recommended'),
                  value: Level.recommended,
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text('My PC has', style: titleStyle),
          ...Extra.values.map(
            (e) => CheckboxListTile(
              title: Text(e.label),
              value: _extras.contains(e),
              controlAffinity: ListTileControlAffinity.leading,
              onChanged: (checked) => setState(() {
                if (checked == true) {
                  _extras.add(e);
                } else {
                  _extras.remove(e);
                }
              }),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton(onPressed: _check, child: const Text('CHECK')),
        ],
      ),
    );
  }
}
