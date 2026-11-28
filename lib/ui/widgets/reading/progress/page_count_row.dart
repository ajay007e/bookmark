import 'package:flutter/material.dart';

/// The book's total pages, with a button to add or change it.
class PageCountRow extends StatelessWidget {
  const PageCountRow({super.key, this.pageCount, required this.onEdit});

  final int? pageCount;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                pageCount == null
                    ? 'Total pages: not set'
                    : 'Total pages: $pageCount',
                style: text.bodyMedium,
              ),
            ),
            TextButton(
              onPressed: onEdit,
              child: Text(pageCount == null ? 'Add' : 'Edit'),
            ),
          ],
        ),
        if (pageCount == null)
          Text(
            'Without a page count, progress is tracked in percent.',
            style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
      ],
    );
  }
}
