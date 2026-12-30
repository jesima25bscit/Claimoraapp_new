import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'package:claimora/data/content_repository.dart';
import 'package:claimora/data/preferences_store.dart';
import 'package:claimora/state/app_state.dart';

void main() {
  test('AppState persists checklist, bookmarks and selections', () async {
    final ContentBundle content = ContentRepository.parse(
      glossaryJson: File('assets/content/glossary.json').readAsStringSync(),
      rightsJson: File('assets/content/rights.json').readAsStringSync(),
      guideJson: File('assets/content/guide.json').readAsStringSync(),
    );
    final Map<String, String> memory = <String, String>{};
    final PreferencesStore store = PreferencesStore(memoryStore: memory);
    final AppState state = AppState(content: content, store: store);

    expect(state.progress, 0);
    await state.toggleChecklistItem('s1-c1');
    expect(state.isChecklistItemComplete('s1-c1'), isTrue);
    expect(state.completedCount, 1);
    expect(state.progress, closeTo(1 / 13, 0.0001));

    await state.toggleBookmark('complaint');
    expect(state.isBookmarked('complaint'), isTrue);

    await state.saveSelection(
      id: 'step-1',
      label: 'Step 1: Define the issue',
      category: 'Guide',
    );
    expect(state.checklist.savedSelections.length, 1);

    final AppState reloaded = AppState(
      content: content,
      checklist: await store.load(),
      store: store,
    );
    expect(reloaded.isChecklistItemComplete('s1-c1'), isTrue);
    expect(reloaded.isBookmarked('complaint'), isTrue);
    expect(reloaded.checklist.savedSelections.single.label, 'Step 1: Define the issue');
  });
}
