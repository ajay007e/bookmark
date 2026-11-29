import 'package:flutter/material.dart';

import '../../../../config/regions.dart';

/// All countries, with a tick next to the [current] one.
class RegionList extends StatelessWidget {
  const RegionList({
    super.key,
    required this.controller,
    required this.current,
    required this.onPick,
  });

  final ScrollController controller;
  final String current;
  final ValueChanged<String> onPick;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return ListView.builder(
      controller: controller,
      itemCount: regions.length,
      itemBuilder: (_, i) {
        final r = regions[i];
        final selected = r.code == current;
        return ListTile(
          selected: selected,
          title: Text(r.name),
          subtitle: Text(r.code),
          trailing: selected
              ? Icon(Icons.check_circle, color: scheme.primary)
              : null,
          onTap: () => onPick(r.code),
        );
      },
    );
  }
}
