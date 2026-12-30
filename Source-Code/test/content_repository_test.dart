import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'package:claimora/data/content_repository.dart';

void main() {
  group('ContentRepository.parse', () {
    late String glossaryJson;
    late String rightsJson;
    late String guideJson;

    setUpAll(() {
      glossaryJson = File('assets/content/glossary.json').readAsStringSync();
      rightsJson = File('assets/content/rights.json').readAsStringSync();
      guideJson = File('assets/content/guide.json').readAsStringSync();
    });

    test('parses all bundled content files', () {
      final ContentBundle bundle = ContentRepository.parse(
        glossaryJson: glossaryJson,
        rightsJson: rightsJson,
        guideJson: guideJson,
      );

      expect(bundle.glossary.length, greaterThanOrEqualTo(15));
      expect(bundle.rightsAndDuties.length, greaterThanOrEqualTo(12));
      expect(bundle.steps.length, 6);
      expect(bundle.totalChecklistItems, 13);
      expect(bundle.glossaryCategories, isNotEmpty);
      expect(bundle.disclaimers['general'], isNotEmpty);
    });

    test('orders guide steps by step number', () {
      final ContentBundle bundle = ContentRepository.parse(
        glossaryJson: glossaryJson,
        rightsJson: rightsJson,
        guideJson: guideJson,
      );

      for (int index = 1; index < bundle.steps.length; index++) {
        expect(
          bundle.steps[index].order,
          greaterThan(bundle.steps[index - 1].order),
        );
      }
    });
  });
}
