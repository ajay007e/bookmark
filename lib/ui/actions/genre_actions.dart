import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../models/genre_count.dart';
import '../widgets/genre/all_genres_sheet.dart';

/// Opens the page with everything of one genre.
void openGenre(BuildContext context, String name) {
  context.push(
    Uri(path: '/genre', queryParameters: {'name': name}).toString(),
  );
}

/// Shows every genre, then opens the picked one.
Future<void> browseAllGenres(
  BuildContext context,
  List<GenreCount> genres,
) async {
  final name = await askGenre(context, genres);
  if (name != null && context.mounted) openGenre(context, name);
}
