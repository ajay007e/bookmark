import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../config/secrets.dart';
import '../../../data/database/app_database.dart';
import '../../../models/search_result.dart';
import '../../../providers/core/api_providers.dart';
import '../../../providers/library/library_providers.dart';
import '../../widgets/common/empty_state.dart';
import '../../widgets/search/media_type_selector.dart';
import '../../widgets/search/search_field.dart';
import '../../widgets/search/search_results_list.dart';

class SearchPage extends ConsumerStatefulWidget {
  const SearchPage({super.key, this.initialType = MediaType.movie});

  final MediaType initialType;

  @override
  ConsumerState<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends ConsumerState<SearchPage> {
  late MediaType _type = widget.initialType;
  final _controller = TextEditingController();
  Timer? _debounce;
  List<SearchResult> _results = const [];
  bool _loading = false;
  String? _error;
  int _searchId = 0; // used to ignore out-of-date responses

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  String get _hint => switch (_type) {
    MediaType.movie => 'Search movies',
    MediaType.series => 'Search series',
    MediaType.book => 'Search books or authors',
  };

  void _onChanged(String text) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), _search);
    setState(() {}); // refresh the clear button
  }

  void _clear() {
    _controller.clear();
    _search();
  }

  void _changeType(MediaType type) {
    setState(() {
      _type = type;
      _results = const [];
      _error = null;
    });
    _search();
  }

  Future<void> _search() async {
    final query = _controller.text.trim();
    final id = ++_searchId;

    if (query.length < 2) {
      setState(() {
        _results = const [];
        _loading = false;
        _error = null;
      });
      return;
    }

    if (_type != MediaType.book && tmdbApiKey == 'YOUR_TMDB_API_KEY') {
      setState(() {
        _error = 'Add your TMDB API key in lib/config/secrets.dart, then restart the app.';
        _loading = false;
      });
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final results = _type == MediaType.book
          ? await ref.read(openLibraryProvider).search(query)
          : await ref.read(tmdbProvider).search(_type, query);
      if (!mounted || id != _searchId) return;
      setState(() {
        _results = results;
        _loading = false;
      });
    } catch (_) {
      if (!mounted || id != _searchId) return;
      setState(() {
        _error =
            'The search failed. Check your internet connection and try again.';
        _loading = false;
      });
    }
  }

  /// Opens the saved page for items you have, or a page for a new one.
  void _open(SearchResult r, int? ownedId) {
    if (ownedId != null) {
      context.push('/item/$ownedId');
    } else {
      context.push('/preview', extra: r);
    }
  }

  @override
  Widget build(BuildContext context) {
    // external id -> database id, for the items already in the library
    final owned = ref
        .watch(itemsByTypeProvider(_type))
        .maybeWhen<Map<String, int>>(
          data: (items) => {for (final i in items) i.externalId: i.id},
          orElse: () => const <String, int>{},
        );

    return Scaffold(
      appBar: AppBar(title: const Text('Add to Bookmark')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: MediaTypeSelector(selected: _type, onChanged: _changeType),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SearchField(
              controller: _controller,
              hint: _hint,
              onChanged: _onChanged,
              onSubmitted: _search,
              onClear: _clear,
            ),
          ),
          const SizedBox(height: 8),
          Expanded(child: _body(owned)),
        ],
      ),
    );
  }

  Widget _body(Map<String, int> owned) {
    if (_loading) return const Center(child: CircularProgressIndicator());
    if (_error != null) {
      return EmptyState(
        compact: true,
        title: 'Search problem',
        message: _error!,
      );
    }
    if (_controller.text.trim().length < 2) {
      return const EmptyState(
        compact: true,
        title: 'Find something to add',
        message: 'Type at least two letters above to search.',
      );
    }
    if (_results.isEmpty) {
      return const EmptyState(
        compact: true,
        title: 'No results',
        message: 'Try a different title or spelling.',
      );
    }

    return SearchResultsList(results: _results, owned: owned, onOpen: _open);
  }
}
