import 'package:flutter/material.dart';

import '../data/content_repository.dart';
import '../screens/guide_screen.dart';
import '../screens/home_screen.dart';
import '../screens/learn_screen.dart';
import '../screens/rights_screen.dart';
import '../screens/about_screen.dart';
import '../state/app_state.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.state, required this.selectedIndex, required this.onSelect});

  final AppState state;
  final int selectedIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final ContentBundle? content = state.content;
    final ColorScheme colors = Theme.of(context).colorScheme;
    final Widget body;

    if (content == null) {
      body = state.loading
          ? const Center(child: CircularProgressIndicator())
          : Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Icon(Icons.error_outline, size: 48, color: colors.error),
                    const SizedBox(height: 16),
                    Text(
                      'Content could not be loaded',
                      style: Theme.of(context).textTheme.titleMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      state.error ?? 'Please try again.',
                      style: Theme.of(context).textTheme.bodySmall,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: state.initialize,
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            );
    } else {
      body = IndexedStack(
        index: selectedIndex,
        children: <Widget>[
          HomeScreen(state: state, content: content, onNavigate: onSelect),
          LearnScreen(state: state, content: content),
          RightsScreen(content: content),
          GuideScreen(state: state, content: content),
        ],
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Claimora'),
        actions: <Widget>[
          IconButton(
            tooltip: 'About and disclaimer',
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              Navigator.of(context).push<void>(
                MaterialPageRoute<void>(
                  builder: (BuildContext context) => AboutScreen(
                    disclaimer: content?.disclaimers['general'] ?? '',
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: SafeArea(child: body),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: onSelect,
        destinations: const <NavigationDestination>[
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.menu_book_outlined), selectedIcon: Icon(Icons.menu_book), label: 'Learn'),
          NavigationDestination(icon: Icon(Icons.balance_outlined), selectedIcon: Icon(Icons.balance), label: 'Rights'),
          NavigationDestination(icon: Icon(Icons.checklist_outlined), selectedIcon: Icon(Icons.checklist), label: 'Guide'),
        ],
      ),
    );
  }
}
