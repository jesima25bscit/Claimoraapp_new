import 'package:flutter/material.dart';

import '../data/content_repository.dart';
import '../models/guide_step.dart';
import '../state/app_state.dart';
import '../widgets/section_card.dart';
import 'step_detail_screen.dart';

class GuideScreen extends StatelessWidget {
  const GuideScreen({
    super.key,
    required this.state,
    required this.content,
  });

  final AppState state;
  final ContentBundle content;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        Text('Complaint preparation guide', style: theme.textTheme.headlineSmall),
        const SizedBox(height: 8),
        Text(
          'Work through each step at your own pace. Checklist progress is saved on this device.',
          style: theme.textTheme.bodyMedium,
        ),
        const SizedBox(height: 16),
        for (GuideStep step in content.steps) ...<Widget>[
          SectionCard(
            title: '${step.order}. ${step.title}',
            subtitle: step.summary,
            leading: CircleAvatar(
              child: Text('${step.order}'),
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              state.recordVisit(step.id);
              Navigator.of(context).push<void>(
                MaterialPageRoute<void>(
                  builder: (BuildContext context) => StepDetailScreen(
                    state: state,
                    step: step,
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 8),
        ],
        const SizedBox(height: 8),
        Text(
          content.disclaimers['guide'] ?? '',
          style: theme.textTheme.bodySmall,
        ),
      ],
    );
  }
}
