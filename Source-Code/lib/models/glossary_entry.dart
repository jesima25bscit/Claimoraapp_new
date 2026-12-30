class GlossaryEntry {
  const GlossaryEntry({
    required this.id,
    required this.term,
    required this.shortDefinition,
    required this.details,
    required this.category,
    required this.relatedIds,
  });

  final String id;
  final String term;
  final String shortDefinition;
  final String details;
  final String category;
  final List<String> relatedIds;

  factory GlossaryEntry.fromJson(Map<String, dynamic> json) {
    return GlossaryEntry(
      id: json['id'] as String,
      term: json['term'] as String,
      shortDefinition: json['shortDefinition'] as String,
      details: json['details'] as String,
      category: json['category'] as String,
      relatedIds: List<String>.from(
        (json['relatedIds'] as List<dynamic>? ?? const <dynamic>[]),
      ),
    );
  }
}
