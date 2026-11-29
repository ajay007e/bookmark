import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../config/regions.dart';
import '../../providers/settings/reading_settings_provider.dart';
import '../../providers/settings/region_provider.dart';
import '../widgets/settings/reading_times/reading_times_sheet.dart';
import '../widgets/settings/region/region_sheet.dart';

/// Asks for the check-in timing of reading sessions and saves it.
Future<void> editReadingTimes(BuildContext context, WidgetRef ref) async {
  final current = await ref.read(readingSettingsProvider.future);
  if (!context.mounted) return;

  final picked = await askReadingTimes(context, current);
  if (picked != null) {
    await ref.read(readingSettingsProvider.notifier).save(picked);
  }
}

/// Asks for the streaming country and saves it.
Future<void> editRegion(BuildContext context, WidgetRef ref) async {
  final current = ref.read(regionProvider).asData?.value ?? defaultRegion;
  final notifier = ref.read(regionProvider.notifier);

  final picked = await askRegion(context, current: current);
  if (picked != null) await notifier.set(picked);
}
