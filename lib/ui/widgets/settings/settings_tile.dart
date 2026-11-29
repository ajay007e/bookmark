import 'package:flutter/material.dart';

import 'soon_badge.dart';

/// One row in a settings section. Set [soon] for features that are not built yet.
class SettingsTile extends StatelessWidget {
  const SettingsTile({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.soon = false,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool soon;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: soon ? 0.6 : 1,
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: subtitle == null ? null : Text(subtitle!),
        trailing: soon ? const SoonBadge() : trailing,
        onTap: soon ? null : onTap,
      ),
    );
  }
}
