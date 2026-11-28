import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// Opens a web link outside the app, and says so when it can't.
Future<void> openLink(BuildContext context, String? link) async {
  final messenger = ScaffoldMessenger.of(context);
  final uri = Uri.tryParse(link ?? '');
  var opened = false;
  if (uri != null) {
    try {
      opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {}
  }
  if (!opened) {
    messenger.showSnackBar(
      const SnackBar(content: Text("Couldn't open the link.")),
    );
  }
}
