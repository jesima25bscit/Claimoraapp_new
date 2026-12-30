import 'package:flutter/material.dart';

import '../data/content_repository.dart';
import '../models/glossary_entry.dart';
import '../state/app_state.dart';
import '../widgets/section_card.dart';
import 'term_detail_screen.dart';

class LearnScreen extends StatefulWidget {
  const LearnScreen({super.key, required this.state, required this.content});

  final AppState state;
  final ContentBundle content;

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  String? _category;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<GlossaryEntry> get _filtered {
    final String query = _query.trim().toLowerCase();
    return widget.content.glossary.where((GlossaryEntry entry) {
      final bool matchesCategory = _category == null || entry.category == _category;
      final bool matchesQuery = query.isEmpty ||
          entry.term.toLowerCase().contains(query) ||
          entry.shortDefinition.toLowerCase().contains(query) ||
          entry.details.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final List<GlossaryEntry> results = _filtered;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        TextField(
          controller: _searchController,
          onChanged: (String value) => setState(() => _query = value),
          decoration: InputDecoration(
            hintText: 'Search definitions',
            prefixIcon: const Icon(Icons.search),
            suffixIcon: _query.isEmpty
                ? null
                : IconButton(
                    tooltip: 'Clear search',
                    icon: const Icon(Icons.close),
                    onPressed: () {
                      _searchController.clear();
                      setState(() => _query = '');
                    },
                  ),
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          children: <Widget>[
            FilterChip(
              label: const Text('All'),
              selected: _category == null,
              onSelected: (bool selected) => setState(() => _category = null),
            ),
            for (String category in widget.content.glossaryCategories)
              FilterChip(
                label: Text(category),
                selected: _category == category,
                onSelected: (bool selected) => setState(
                  () => _category = selected ? category : null,
                ),
              ),
          ],
        ),
        const SizedBox(height: 16),
        if (results.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 32),
            child: Center(child: Text('No matching terms.')),
          )
        else
          for (GlossaryEntry entry in results) ...<Widget>[
            SectionCard(
              title: entry.term,
              subtitle: entry.shortDefinition,
              leading: const Icon(Icons.article_outlined),
              trailing: IconButton(
                tooltip: 'Bookmark term',
                icon: Icon(
                  widget.state.isBookmarked(entry.id)
                      ? Icons.bookmark
                      : Icons.bookmark_border,
                ),
                onPressed: () => widget.state.toggleBookmark(entry.id),
              ),
              onTap: () {
                widget.state.recordVisit(entry.id);
                Navigator.of(context).push<void>(
                  MaterialPageRoute<void>(
                    builder: (BuildContext context) => TermDetailScreen(
                      state: widget.state,
                      entry: entry,
                      content: widget.content,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 8),
          ],
      ],
    );
  }
}
