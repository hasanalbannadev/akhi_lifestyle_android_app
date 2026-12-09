import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/features/catalog/presentation/providers/catalog_providers.dart';
import 'package:akhi_lifestyle/features/catalog/presentation/providers/recent_searches_provider.dart';
import 'package:akhi_lifestyle/features/catalog/presentation/widgets/search_row.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _ctrl = TextEditingController();
  Timer? _debounce;
  String _q = '';

  @override
  void dispose() {
    _debounce?.cancel();
    _ctrl.dispose();
    super.dispose();
  }

  void _onChanged(String v) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () {
      if (mounted) setState(() => _q = v.trim());
    });
  }

  void _go(String q) {
    final t = q.trim();
    if (t.isEmpty) return;
    ref.read(recentSearchesProvider.notifier).add(t);
    context.push(Routes.shopPath(query: t, title: t));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Padding(
          padding: const EdgeInsets.only(right: 16),
          child: TextField(
            controller: _ctrl,
            autofocus: true,
            textInputAction: TextInputAction.search,
            onChanged: _onChanged,
            onSubmitted: _go,
            decoration: InputDecoration(
              fillColor: Colors.white,
              hintText: 'Search products...',
              prefixIcon: const Icon(Icons.search, size: 20),
              contentPadding: const EdgeInsets.symmetric(vertical: 10),
              suffixIcon: _ctrl.text.isEmpty
                  ? null
                  : IconButton(
                      icon: const Icon(Icons.close, size: 18),
                      onPressed: () {
                        _ctrl.clear();
                        setState(() => _q = '');
                      },
                    ),
            ),
          ),
        ),
      ),
      body: _q.length >= 2 ? _live() : _idle(),
    );
  }

  Widget _live() {
    final async = ref.watch(suggestProvider(_q));
    return async.when(
      loading: () => const Center(
          child: CircularProgressIndicator(color: AppColors.primary)),
      error: (_, __) => const SizedBox.shrink(),
      data: (list) => ListView(
        children: [
          SearchRow(text: 'Search for "$_q"', onTap: () => _go(_q)),
          for (final s in list) SearchRow(text: s.name, onTap: () => _go(s.name)),
        ],
      ),
    );
  }

  Widget _idle() {
    final cats = (ref.watch(categoriesProvider).valueOrNull ?? const [])
        .where((c) => c.isActive)
        .take(6)
        .toList();
    final recent = ref.watch(recentSearchesProvider);
    final notifier = ref.read(recentSearchesProvider.notifier);
    return ListView(
      children: [
        if (cats.isNotEmpty) const SearchSectionTitle('Search Suggestions'),
        for (final c in cats) SearchRow(text: c.name, onTap: () => _go(c.name)),
        if (recent.isNotEmpty)
          SearchSectionTitle('Recent Searches',
              action: 'Clear All', onAction: notifier.clear),
        for (final r in recent)
          SearchRow(
            text: r,
            onTap: () => _go(r),
            onRemove: () => notifier.remove(r),
          ),
      ],
    );
  }
}
