import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/database/app_database.dart';
import '../../../providers/core/database_provider.dart';
import '../../widgets/reading/drop/drop_sheet.dart';

/// Changes the reason and page of a book marked "did not complete".
Future<void> editDrop(
  BuildContext context,
  WidgetRef ref,
  MediaItem book,
) async {
  final db = ref.read(databaseProvider);
  final result = await showDropSheet(
    context,
    reason: book.dropReason,
    page: book.droppedAtPage,
    pageCount: book.pageCount,
  );
  if (result == null) return;
  await db.setDropped(book.id, result.reason, result.page);
}
