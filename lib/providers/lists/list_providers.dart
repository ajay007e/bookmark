import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/database/app_database.dart';
import '../core/database_provider.dart';

/// Every custom list with its item count.
final listsProvider = StreamProvider<List<({UserList list, int count})>>(
  (ref) => ref.watch(databaseProvider).listsWithCounts(),
);

final listProvider = StreamProvider.family<UserList?, int>(
  (ref, id) => ref.watch(databaseProvider).watchList(id),
);

final listItemsProvider = StreamProvider.family<List<MediaItem>, int>(
  (ref, id) => ref.watch(databaseProvider).itemsInList(id),
);

/// The ids of the lists one item is in.
final itemListIdsProvider = StreamProvider.family<Set<int>, int>(
  (ref, itemId) => ref.watch(databaseProvider).listIdsOfItem(itemId),
);
