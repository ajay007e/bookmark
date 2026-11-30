import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../data/database/app_database.dart';

/// Takes the place of the episodes: a spinner while they load for an unsaved
/// series, otherwise why there are none.
class EpisodesPlaceholder extends StatelessWidget {
  const EpisodesPlaceholder({super.key, this.draftState});

  /// Only set for a series that is not saved yet.
  final AsyncValue<List<Episode>>? draftState;

  @override
  Widget build(BuildContext context) {
    final state = draftState;
    final String message = (state != null && state.hasError)
        ? "Couldn't load the episodes. Check your connection and try again."
        : 'No episodes were saved for this series.';

    return Center(
      child: (state != null && state.isLoading)
          ? const CircularProgressIndicator()
          : Padding(
              padding: const EdgeInsets.all(24),
              child: Text(message, textAlign: TextAlign.center),
            ),
    );
  }
}
