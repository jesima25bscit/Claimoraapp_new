import 'package:flutter/material.dart';

import '../data/content_repository.dart';
import '../models/right_or_duty.dart';

class RightsScreen extends StatefulWidget {
  const RightsScreen({super.key, required this.content});

  final ContentBundle content;

  @override
  State<RightsScreen> createState() => _RightsScreenState();
}

class _RightsScreenState extends State<RightsScreen> {
  ResponsibilityKind _kind = ResponsibilityKind.right;

  List<RightOrDuty> get _items => widget.content.rightsAndDuties
      .where((RightOrDuty item) => item.kind == _kind)
      .toList();

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final List<RightOrDuty> items = _items;
    final List<String> categories = <String>{
      for (RightOrDuty item in items) item.category,
    }.toList()..sort();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        Text('Rights & responsibilities', style: theme.textTheme.headlineSmall),
        const SizedBox(height: 8),
        Text(
          'Know what you can expect and what helps keep a complaint fair and clear.',
          style: theme.textTheme.bodyMedium,
        ),
        const SizedBox(height: 16),
        SegmentedButton<ResponsibilityKind>(
          segments: const <ButtonSegment<ResponsibilityKind>>[
            ButtonSegment<ResponsibilityKind>(
              value: ResponsibilityKind.right,
              label: Text('Rights'),
              icon: Icon(Icons.verified_user_outlined),
            ),
            ButtonSegment<ResponsibilityKind>(
              value: ResponsibilityKind.responsibility,
              label: Text('Responsibilities'),
              icon: Icon(Icons.fact_check_outlined),
            ),
          ],
          selected: <ResponsibilityKind>{_kind},
          onSelectionChanged: (Set<ResponsibilityKind> selection) {
            if (selection.isNotEmpty) {
              setState(() => _kind = selection.first);
            }
          },
        ),
        const SizedBox(height: 16),
        for (String category in categories) ...<Widget>[
          Text(category, style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          for (RightOrDuty item
              in items.where((RightOrDuty entry) => entry.category == category))
            Card(
              child: ExpansionTile(
                title: Text(item.title),
                subtitle: Text(
                  item.body,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                expandedCrossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(item.body, style: theme.textTheme.bodyMedium),
                ],
              ),
            ),
          const SizedBox(height: 12),
        ],
        const SizedBox(height: 8),
        Text(
          widget.content.disclaimers['rights'] ?? '',
          style: theme.textTheme.bodySmall,
        ),
      ],
    );
  }
}
