import 'package:flutter/foundation.dart';

import '../data/content_repository.dart';
import '../data/preferences_store.dart';
import '../models/checklist_state.dart';

class AppState extends ChangeNotifier {
  AppState({
    ContentBundle? content,
    ChecklistState? checklist,
    PreferencesStore? store,
  })  : _content = content,
        _checklist = checklist ?? const ChecklistState(),
        _store = store ?? PreferencesStore();

  ContentBundle? _content;
  ChecklistState _checklist;
  final PreferencesStore _store;
  bool _loading = false;
  String? _error;

  ContentBundle? get content => _content;
  ChecklistState get checklist => _checklist;
  bool get loading => _loading;
  String? get error => _error;

  bool get isReady => _content != null;

  int get completedCount => _checklist.completedItemIds.length;

  double get progress {
    final int total = _content?.totalChecklistItems ?? 0;
    if (total == 0) {
      return 0;
    }
    return (completedCount / total).clamp(0.0, 1.0);
  }

  Future<void> initialize() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      final ContentBundle loaded = await const ContentRepository().load();
      final ChecklistState saved = await _store.load();
      _content = loaded;
      _checklist = saved;
    } catch (Object error) {
      _error = error.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  bool isChecklistItemComplete(String itemId) =>
      _checklist.completedItemIds.contains(itemId);

  bool isBookmarked(String termId) =>
      _checklist.bookmarkedTermIds.contains(termId);

  Future<void> toggleChecklistItem(String itemId) async {
    final Set<String> updated = Set<String>.from(_checklist.completedItemIds);
    if (!updated.remove(itemId)) {
      updated.add(itemId);
    }
    await _update(_checklist.copyWith(completedItemIds: updated));
  }

  Future<void> toggleBookmark(String termId) async {
    final Set<String> updated = Set<String>.from(_checklist.bookmarkedTermIds);
    if (!updated.remove(termId)) {
      updated.add(termId);
    }
    await _update(_checklist.copyWith(bookmarkedTermIds: updated));
  }

  Future<void> recordVisit(String contentId) async {
    if (_checklist.visitedContentIds.contains(contentId)) {
      return;
    }
    final Set<String> updated = Set<String>.from(_checklist.visitedContentIds)
      ..add(contentId);
    await _update(_checklist.copyWith(visitedContentIds: updated));
  }

  Future<void> saveSelection({
    required String id,
    required String label,
    required String category,
  }) async {
    final List<SavedSelection> updated = List<SavedSelection>.from(
      _checklist.savedSelections,
    )..insert(
        0,
        SavedSelection(
          id: id,
          label: label,
          category: category,
          createdAt: DateTime.now(),
        ),
      );
    await _update(_checklist.copyWith(savedSelections: updated.take(20).toList()));
  }

  Future<void> setNote(String contentId, String note) async {
    final Map<String, String> updated = Map<String, String>.from(_checklist.notesById);
    if (note.trim().isEmpty) {
      updated.remove(contentId);
    } else {
      updated[contentId] = note.trim();
    }
    await _update(_checklist.copyWith(notesById: updated));
  }

  Future<void> _update(ChecklistState next) async {
    _checklist = next;
    notifyListeners();
    await _store.save(next);
  }
}
