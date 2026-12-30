class SavedSelection {
  const SavedSelection({
    required this.id,
    required this.label,
    required this.category,
    required this.createdAt,
  });

  final String id;
  final String label;
  final String category;
  final DateTime createdAt;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'label': label,
        'category': category,
        'createdAt': createdAt.toIso8601String(),
      };

  factory SavedSelection.fromJson(Map<String, dynamic> json) {
    return SavedSelection(
      id: json['id'] as String,
      label: json['label'] as String,
      category: json['category'] as String,
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ?? DateTime.now(),
    );
  }
}

class ChecklistState {
  const ChecklistState({
    this.completedItemIds = const <String>{},
    this.bookmarkedTermIds = const <String>{},
    this.visitedContentIds = const <String>{},
    this.notesById = const <String, String>{},
    this.savedSelections = const <SavedSelection>[],
  });

  final Set<String> completedItemIds;
  final Set<String> bookmarkedTermIds;
  final Set<String> visitedContentIds;
  final Map<String, String> notesById;
  final List<SavedSelection> savedSelections;

  ChecklistState copyWith({
    Set<String>? completedItemIds,
    Set<String>? bookmarkedTermIds,
    Set<String>? visitedContentIds,
    Map<String, String>? notesById,
    List<SavedSelection>? savedSelections,
  }) {
    return ChecklistState(
      completedItemIds: completedItemIds ?? this.completedItemIds,
      bookmarkedTermIds: bookmarkedTermIds ?? this.bookmarkedTermIds,
      visitedContentIds: visitedContentIds ?? this.visitedContentIds,
      notesById: notesById ?? this.notesById,
      savedSelections: savedSelections ?? this.savedSelections,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'completedItemIds': completedItemIds.toList(),
        'bookmarkedTermIds': bookmarkedTermIds.toList(),
        'visitedContentIds': visitedContentIds.toList(),
        'notesById': notesById,
        'savedSelections': savedSelections
            .map((SavedSelection selection) => selection.toJson())
            .toList(),
      };

  factory ChecklistState.fromJson(Map<String, dynamic> json) {
    return ChecklistState(
      completedItemIds: Set<String>.from(
        json['completedItemIds'] as List<dynamic>? ?? const <dynamic>[],
      ),
      bookmarkedTermIds: Set<String>.from(
        json['bookmarkedTermIds'] as List<dynamic>? ?? const <dynamic>[],
      ),
      visitedContentIds: Set<String>.from(
        json['visitedContentIds'] as List<dynamic>? ?? const <dynamic>[],
      ),
      notesById: Map<String, String>.from(
        json['notesById'] as Map<dynamic, dynamic>? ?? const <dynamic, dynamic>{},
      ),
      savedSelections: (json['savedSelections'] as List<dynamic>? ?? const <dynamic>[])
          .map(
            (dynamic item) =>
                SavedSelection.fromJson(item as Map<String, dynamic>),
          )
          .toList(),
    );
  }
}
