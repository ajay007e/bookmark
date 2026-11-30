import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/database/app_database.dart';
import '../../../models/reading/progress_result.dart';
import '../../../providers/core/database_provider.dart';
import '../../../providers/detail/book_providers.dart';
import '../../../providers/reading/reading_session_provider.dart';
import '../../widgets/reading/progress/finished_dialog.dart';
import '../../widgets/reading/progress/progress_sheet.dart';

/// The page count found online, to prefill the progress sheet.
int? _suggestedPages(WidgetRef ref, MediaItem item) => ref
    .read(bookInfoProvider(item.externalId))
    .maybeWhen<int?>(data: (i) => i.pages, orElse: () => null);

/// Opens the progress sheet. Gives null when it is cancelled.
Future<ProgressResult?> askProgress(
  BuildContext context,
  WidgetRef ref,
  MediaItem item, {
  required bool starting,
  int? fixedMinutes,
}) => showProgressSheet(
  context,
  item: item,
  starting: starting,
  suggestedPageCount: _suggestedPages(ref, item),
  fixedMinutes: fixedMinutes,
);

/// Asks where the user is starting from, then moves the book to Reading.
Future<void> startReading(
  BuildContext context,
  WidgetRef ref,
  MediaItem item,
) async {
  final r = await askProgress(context, ref, item, starting: true);
  if (r == null) return;
  await ref
      .read(databaseProvider)
      .saveProgress(
        item.id,
        unit: r.unit,
        pageCount: r.pageCount,
        value: r.value,
      );
}

/// Asks for the new position and saves it. At the end of the book, offers to
/// mark it as read. false when it was cancelled.
Future<bool> updateProgressFlow(
  BuildContext context,
  WidgetRef ref,
  MediaItem item, {
  int? fixedMinutes,
}) async {
  final db = ref.read(databaseProvider);
  final r = await askProgress(
    context,
    ref,
    item,
    starting: false,
    fixedMinutes: fixedMinutes,
  );
  if (r == null) return false;

  final atEnd = await db.saveProgress(
    item.id,
    unit: r.unit,
    pageCount: r.pageCount,
    value: r.value,
    minutes: r.minutes,
  );

  if (atEnd && context.mounted) {
    final finished = await confirmFinished(context, item.title);
    if (finished) {
      await db.markBookRead(item.id, counted: true);
      final s = ref.read(readingSessionProvider).session;
      if (s != null && s.itemId == item.id) {
        await ref.read(readingSessionProvider.notifier).end();
      }
    }
  }
  return true;
}
