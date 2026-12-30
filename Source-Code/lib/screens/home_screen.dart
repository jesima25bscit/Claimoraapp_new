import 'package:flutter/material.dart';

import '../data/content_repository.dart';
import '../models/checklist_state.dart';
import '../state/app_state.dart';
import '../widgets/progress_card.dart';
import '../widgets/section_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.state,
    required this.content,
    required this.onNavigate,
  });

  final AppState state;
  final ContentBundle content;
  final ValueChanged<int> onNavigate;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ChecklistState checklist = state.checklist;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        Card(
          color: theme.colorScheme.primaryContainer,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text('Prepare with confidence', style: theme.textTheme.headlineSmall),
                const SizedBox(height: 8),
                Text(
                  'Definitions, rights, responsibilities and a step-by-step guide in one offline place.',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: () => onNavigate(3),
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Start preparing'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        ProgressCard(
          progress: state.progress,
          completed: state.completedCount,
          total: content.totalChecklistItems,
          bookmarks: checklist.bookmarkedTermIds.length,
          savedSelections: checklist.savedSelections.length,
        ),
        const SizedBox(height: 24),
        Text('Explore', style: theme.textTheme.titleLarge),
        const SizedBox(height: 12),
        SectionCard(
          title: 'Learn the terms',
          subtitle: '${content.glossary.length} plain-language definitions',
          leading: const Icon(Icons.menu_book_outlined),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => onNavigate(1),
        ),
        const SizedBox(height: 8),
        SectionCard(
          title: 'Rights & responsibilities',
          subtitle: '${content.rightsAndDuties.length} points to know',
          leading: const Icon(Icons.balance_outlined),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => onNavigate(2),
        ),
        if (checklist.savedSelections.isNotEmpty) ...<Widget>[
          const SizedBox(height: 24),
          Text('Saved decisions', style: theme.textTheme.titleLarge),
          const SizedBox(height: 12),
          for (SavedSelection selection in checklist.savedSelections.take(5))
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: SectionCard(
                title: selection.label,
                subtitle: '${selection.category} • ${_formatDate(selection.createdAt)}',
                leading: const Icon(Icons.bookmark),
              ),
            ),
        ],
        const SizedBox(height: 24),
        Text(
          content.disclaimers['general'] ?? '',
          style: theme.textTheme.bodySmall,
        ),
      ],
    );
  }

  String _formatDate(DateTime date) =>
      '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
}
