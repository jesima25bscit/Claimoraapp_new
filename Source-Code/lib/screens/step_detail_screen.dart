import 'package:flutter/material.dart';

import '../models/guide_step.dart';
import '../state/app_state.dart';

class StepDetailScreen extends StatelessWidget {
  const StepDetailScreen({
    super.key,
    required this.state,
    required this.step,
  });

  final AppState state;
  final GuideStep step;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text('Step ${step.order}: ${step.title}')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: <Widget>[
          Text(step.summary, style: theme.textTheme.titleMedium),
          const SizedBox(height: 20),
          Text('What to do', style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          for (String action in step.actions)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Icon(Icons.check_circle_outline, size: 20, color: colors.primary),
                  const SizedBox(width: 10),
                  Expanded(child: Text(action)),
                ],
              ),
            ),
          if (step.tips.isNotEmpty) ...<Widget>[
            const SizedBox(height: 16),
            Text('Tips', style: theme.textTheme.titleLarge),
            const SizedBox(height: 8),
            for (String tip in step.tips)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Icon(Icons.lightbulb_outline, size: 20, color: colors.tertiary),
                    const SizedBox(width: 10),
                    Expanded(child: Text(tip)),
                  ],
                ),
              ),
          ],
          const SizedBox(height: 16),
          Text('Checklist', style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          for (ChecklistItem item in step.checklistItems)
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              value: state.isChecklistItemComplete(item.id),
              onChanged: (bool? checked) => state.toggleChecklistItem(item.id),
              title: Text(item.label),
            ),
          const SizedBox(height: 20),
          OutlinedButton.icon(
            onPressed: () => state.saveSelection(
              id: step.id,
              label: 'Step ${step.order}: ${step.title}',
              category: 'Guide',
            ),
            icon: const Icon(Icons.bookmark_add_outlined),
            label: const Text('Save this step to my record'),
          ),
        ],
      ),
    );
  }
}
