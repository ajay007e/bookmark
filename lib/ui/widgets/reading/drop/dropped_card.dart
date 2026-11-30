import 'package:flutter/material.dart';

/// Why and where you stopped a book, with an edit button.
class DroppedCard extends StatelessWidget {
  const DroppedCard({super.key, this.reason, this.page, required this.onEdit});

  final String? reason;
  final int? page;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final hasReason = reason != null && reason!.isNotEmpty;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 12, 4, 12),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Did not complete', style: text.titleSmall),
                const SizedBox(height: 4),
                if (hasReason) Text('Reason: $reason', style: text.bodyMedium),
                if (page != null)
                  Text('Stopped at page $page', style: text.bodyMedium),
                if (!hasReason && page == null)
                  Text('No reason or page added', style: text.bodySmall),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Edit',
            icon: const Icon(Icons.edit_outlined),
            onPressed: onEdit,
          ),
        ],
      ),
    );
  }
}
