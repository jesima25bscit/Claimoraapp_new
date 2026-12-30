class ChecklistItem {
  const ChecklistItem({required this.id, required this.label});

  final String id;
  final String label;

  factory ChecklistItem.fromJson(Map<String, dynamic> json) {
    return ChecklistItem(
      id: json['id'] as String,
      label: json['label'] as String,
    );
  }
}

class GuideStep {
  const GuideStep({
    required this.id,
    required this.order,
    required this.title,
    required this.summary,
    required this.actions,
    required this.tips,
    required this.checklistItems,
  });

  final String id;
  final int order;
  final String title;
  final String summary;
  final List<String> actions;
  final List<String> tips;
  final List<ChecklistItem> checklistItems;

  factory GuideStep.fromJson(Map<String, dynamic> json) {
    return GuideStep(
      id: json['id'] as String,
      order: (json['order'] as num).toInt(),
      title: json['title'] as String,
      summary: json['summary'] as String,
      actions: List<String>.from(json['actions'] as List<dynamic>? ?? const <dynamic>[]),
      tips: List<String>.from(json['tips'] as List<dynamic>? ?? const <dynamic>[]),
      checklistItems: (json['checklistItems'] as List<dynamic>? ?? const <dynamic>[])
          .map((dynamic item) => ChecklistItem.fromJson(item as Map<String, dynamic>))
          .toList(growable: false),
    );
  }
}
