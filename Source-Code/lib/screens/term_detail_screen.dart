import 'package:flutter/material.dart';

import '../data/content_repository.dart';
import '../models/glossary_entry.dart';
import '../state/app_state.dart';
import '../widgets/section_card.dart';

class TermDetailScreen extends StatefulWidget {
  const TermDetailScreen({
    super.key,
    required this.state,
    required this.entry,
    required this.content,
  });

  final AppState state;
  final GlossaryEntry entry;
  final ContentBundle content;

  @override
  State<TermDetailScreen> createState() => _TermDetailScreenState();
}

class _TermDetailScreenState extends State<TermDetailScreen> {
  late final TextEditingController _noteController;

  @override
  void initState() {
    super.initState();
    _noteController = TextEditingController(
      text: widget.state.checklist.notesById[widget.entry.id] ?? '',
    );
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final List<GlossaryEntry> related = widget.content.glossary
        .where((GlossaryEntry entry) => widget.entry.relatedIds.contains(entry.id))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.entry.term),
        actions: <Widget>[
          IconButton(
            tooltip: 'Bookmark term',
            icon: Icon(
              widget.state.isBookmarked(widget.entry.id)
                  ? Icons.bookmark
                  : Icons.bookmark_border,
            ),
            onPressed: () => widget.state.toggleBookmark(widget.entry.id),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: <Widget>[
          Text(widget.entry.category, style: theme.textTheme.labelLarge),
          const SizedBox(height: 8),
          Text(widget.entry.shortDefinition, style: theme.textTheme.titleMedium),
          const SizedBox(height: 16),
          Text(widget.entry.details, style: theme.textTheme.bodyLarge),
          const SizedBox(height: 24),
          TextField(
            controller: _noteController,
            maxLines: 3,
            onChanged: (String value) =>
                widget.state.setNote(widget.entry.id, value),
            decoration: const InputDecoration(
              labelText: 'Personal note',
              hintText: 'Record how this applies to your situation',
            ),
          ),
          if (related.isNotEmpty) ...<Widget>[
            const SizedBox(height: 24),
            Text('Related terms', style: theme.textTheme.titleLarge),
            const SizedBox(height: 12),
            for (GlossaryEntry entry in related) ...<Widget>[
              SectionCard(
                title: entry.term,
                subtitle: entry.shortDefinition,
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.of(context).pushReplacement<void, void>(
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
        ],
      ),
    );
  }
}
