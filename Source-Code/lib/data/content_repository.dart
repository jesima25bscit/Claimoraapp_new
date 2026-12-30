import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/glossary_entry.dart';
import '../models/guide_step.dart';
import '../models/right_or_duty.dart';

class ContentBundle {
  const ContentBundle({
    required this.glossary,
    required this.rightsAndDuties,
    required this.steps,
    required this.disclaimers,
  });

  final List<GlossaryEntry> glossary;
  final List<RightOrDuty> rightsAndDuties;
  final List<GuideStep> steps;
  final Map<String, String> disclaimers;

  List<String> get glossaryCategories {
    final Set<String> categories = <String>{
      for (GlossaryEntry entry in glossary) entry.category,
    };
    final List<String> sorted = categories.toList()..sort();
    return sorted;
  }

  int get totalChecklistItems {
    int count = 0;
    for (GuideStep step in steps) {
      count += step.checklistItems.length;
    }
    return count;
  }
}

class ContentRepository {
  const ContentRepository({AssetBundle? bundle})
      : _bundle = bundle ?? rootBundle;

  final AssetBundle _bundle;

  Future<ContentBundle> load() async {
    final String glossaryJson = await _bundle.loadString('assets/content/glossary.json');
    final String rightsJson = await _bundle.loadString('assets/content/rights.json');
    final String guideJson = await _bundle.loadString('assets/content/guide.json');
    return parse(
      glossaryJson: glossaryJson,
      rightsJson: rightsJson,
      guideJson: guideJson,
    );
  }

  static ContentBundle parse({
    required String glossaryJson,
    required String rightsJson,
    required String guideJson,
  }) {
    final Map<String, dynamic> glossaryMap =
        jsonDecode(glossaryJson) as Map<String, dynamic>;
    final Map<String, dynamic> rightsMap =
        jsonDecode(rightsJson) as Map<String, dynamic>;
    final Map<String, dynamic> guideMap =
        jsonDecode(guideJson) as Map<String, dynamic>;

    final List<GlossaryEntry> glossary = (glossaryMap['entries'] as List<dynamic>)
        .map((dynamic item) => GlossaryEntry.fromJson(item as Map<String, dynamic>))
        .toList(growable: false);
    final List<RightOrDuty> rightsAndDuties =
        (rightsMap['items'] as List<dynamic>)
            .map((dynamic item) => RightOrDuty.fromJson(item as Map<String, dynamic>))
            .toList(growable: false);
    final List<GuideStep> steps = (guideMap['steps'] as List<dynamic>)
        .map((dynamic item) => GuideStep.fromJson(item as Map<String, dynamic>))
        .toList(growable: false)
      ..sort((GuideStep a, GuideStep b) => a.order.compareTo(b.order));

    return ContentBundle(
      glossary: glossary,
      rightsAndDuties: rightsAndDuties,
      steps: steps,
      disclaimers: <String, String>{
        'general': glossaryMap['disclaimer'] as String? ?? '',
        'rights': rightsMap['disclaimer'] as String? ?? '',
        'guide': guideMap['disclaimer'] as String? ?? '',
      },
    );
  }
}
