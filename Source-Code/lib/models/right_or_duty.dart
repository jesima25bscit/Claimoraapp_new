enum ResponsibilityKind { right, responsibility }

class RightOrDuty {
  const RightOrDuty({
    required this.id,
    required this.kind,
    required this.category,
    required this.title,
    required this.body,
  });

  final String id;
  final ResponsibilityKind kind;
  final String category;
  final String title;
  final String body;

  factory RightOrDuty.fromJson(Map<String, dynamic> json) {
    final String rawKind = json['kind'] as String;
    return RightOrDuty(
      id: json['id'] as String,
      kind: rawKind == 'right'
          ? ResponsibilityKind.right
          : ResponsibilityKind.responsibility,
      category: json['category'] as String,
      title: json['title'] as String,
      body: json['body'] as String,
    );
  }
}
