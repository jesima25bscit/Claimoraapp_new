import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key, required this.disclaimer});

  final String disclaimer;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('About Claimora')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: <Widget>[
          Text('Claimora', style: theme.textTheme.headlineSmall),
          const SizedBox(height: 8),
          Text(
            'A structured, offline-first awareness resource for learning how to prepare a complaint: definitions, rights, responsibilities, and step-by-step guidance.',
            style: theme.textTheme.bodyLarge,
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                disclaimer.isEmpty
                    ? 'General awareness only, not legal advice.'
                    : disclaimer,
                style: theme.textTheme.bodyMedium,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Your bookmarks, notes, saved selections and checklist progress are stored only on this device.',
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
