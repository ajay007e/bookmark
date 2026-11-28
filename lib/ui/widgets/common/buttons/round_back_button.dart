import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'overlay_icon_button.dart';

/// The round back button shown over posters and in compact app bars.
class RoundBackButton extends StatelessWidget {
  const RoundBackButton({super.key});

  @override
  Widget build(BuildContext context) =>
      OverlayIconButton(icon: Icons.arrow_back, onPressed: () => context.pop());
}
