import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:claimora/app.dart';
import 'package:claimora/data/content_repository.dart';
import 'package:claimora/data/preferences_store.dart';
import 'package:claimora/models/checklist_state.dart';
import 'package:claimora/state/app_state.dart';

void main() {
  testWidgets('Claimora shows home, navigation and searchable glossary',
      (WidgetTester tester) async {
    final ContentBundle content = ContentRepository.parse(
      glossaryJson: File('assets/content/glossary.json').readAsStringSync(),
      rightsJson: File('assets/content/rights.json').readAsStringSync(),
      guideJson: File('assets/content/guide.json').readAsStringSync(),
    );
    final AppState state = AppState(
      content: content,
      checklist: const ChecklistState(),
      store: PreferencesStore(memoryStore: <String, String>{}),
    );

    await tester.pumpWidget(ClaimoraApp(state: state));
    await tester.pumpAndSettle();

    expect(find.text('Prepare with confidence'), findsOneWidget);
    expect(find.text('Learn'), findsOneWidget);
    expect(find.text('Rights'), findsOneWidget);
    expect(find.text('Guide'), findsOneWidget);

    await tester.tap(find.text('Learn'));
    await tester.pumpAndSettle();
    expect(find.text('Search definitions'), findsOneWidget);
    expect(find.text('Complaint'), findsWidgets);

    await tester.enterText(find.byType(TextField).first, 'mediation');
    await tester.pumpAndSettle();
    expect(find.text('Mediation'), findsOneWidget);
    expect(find.text('Grievance'), findsNothing);
  });
}
