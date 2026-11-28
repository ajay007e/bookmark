import 'package:flutter/material.dart';

/// A slider from 0 to [max] with -10, -1, +1 and +10 buttons under it,
/// so a number can be picked without typing.
class SteppedSlider extends StatelessWidget {
  const SteppedSlider({
    super.key,
    required this.value,
    required this.max,
    required this.onChanged,
    required this.onStep,
  });

  final int value;
  final int max;
  final ValueChanged<int> onChanged; // the slider was moved
  final ValueChanged<int> onStep; // a button was pressed, with its amount

  Widget _step(String label, int delta) => Expanded(
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 3),
      child: OutlinedButton(
        onPressed: () => onStep(delta),
        child: Text(label),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Slider(
          value: value.toDouble(),
          min: 0,
          max: max.toDouble(),
          onChanged: (v) => onChanged(v.round()),
        ),
        Row(
          children: [
            _step('-10', -10),
            _step('-1', -1),
            _step('+1', 1),
            _step('+10', 10),
          ],
        ),
      ],
    );
  }
}
