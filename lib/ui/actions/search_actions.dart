import 'package:flutter/material.dart';

import '../../data/database/app_database.dart';
import '../pages/search/search_page.dart';

/// Opens the search page, starting on [type].
void openSearch(BuildContext context, {MediaType type = MediaType.movie}) {
  Navigator.of(context).push(
    MaterialPageRoute(builder: (_) => SearchPage(initialType: type)),
  );
}
