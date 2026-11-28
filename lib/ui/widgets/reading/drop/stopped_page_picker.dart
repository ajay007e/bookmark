import 'package:flutter/material.dart';

import '../stepped_slider.dart';

/// The optional page where the reader stopped.
class StoppedPagePicker extends StatelessWidget {
  const StoppedPagePicker({
    super.key,
    required this.page,
    required this.max,
    required this.onChanged,
    required this.onStep,
  });

  final int? page; // null = not set
  final int max;
  final ValueChanged<int?> onChanged;
  final ValueChanged<int> onStep;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                page == null
                    ? 'Page stopped at: not set'
                    : 'Page stopped at: $page',
                style: text.titleSmall,
              ),
            ),
            if (page != null)
              TextButton(
                onPressed: () => onChanged(null),
                child: const Text('Clear'),
              ),
          ],
        ),
        SteppedSlider(
          value: page ?? 0,
          max: max,
          onChanged: onChanged,
          onStep: onStep,
        ),
      ],
    );
  }
}
