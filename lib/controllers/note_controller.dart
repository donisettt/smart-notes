import 'package:flutter/material.dart';
import '../models/note_model.dart';
import '../services/database_service.dart';
import '../utils/constants.dart';

class NoteController extends ChangeNotifier {
  final DatabaseService _databaseService = DatabaseService.instance;

  List<Note> _notes = [];
  List<Note> _filteredNotes = [];
  bool _isLoading = false;

  String _searchQuery = '';
  String _filterStatus = AppConstants.filterAll;
  String _selectedCategory = 'All';
  String _sortOption = AppConstants.sortByDateDesc;

  List<Note> get notes => _filteredNotes;
  bool get isLoading => _isLoading;
  String get searchQuery => _searchQuery;
  String get filterStatus => _filterStatus;
  String get selectedCategory => _selectedCategory;
  String get sortOption => _sortOption;

  // Get unique categories
  List<String> get categories {
    final cats = _notes.map((note) => note.category).toSet().toList();
    cats.insert(0, 'All');
    return cats;
  }

  // Load all notes
  Future<void> loadNotes() async {
    _isLoading = true;
    notifyListeners();

    try {
      _notes = await _databaseService.getAllNotes();
      _applyFiltersAndSort();
    } catch (e) {
      debugPrint('Error loading notes: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Add new note
  Future<bool> addNote(Note note) async {
    try {
      final newNote = await _databaseService.createNote(note);
      _notes.insert(0, newNote);
      _applyFiltersAndSort();
      return true;
    } catch (e) {
      debugPrint('Error adding note: $e');
      return false;
    }
  }

  // Update existing note
  Future<bool> updateNote(Note note) async {
    try {
      await _databaseService.updateNote(
        note.copyWith(updatedAt: DateTime.now()),
      );

      final index = _notes.indexWhere((n) => n.id == note.id);
      if (index != -1) {
        _notes[index] = note.copyWith(updatedAt: DateTime.now());
        _applyFiltersAndSort();
      }
      return true;
    } catch (e) {
      debugPrint('Error updating note: $e');
      return false;
    }
  }

  // Delete note
  Future<bool> deleteNote(int id) async {
    try {
      await _databaseService.deleteNote(id);
      _notes.removeWhere((note) => note.id == id);
      _applyFiltersAndSort();
      return true;
    } catch (e) {
      debugPrint('Error deleting note: $e');
      return false;
    }
  }

  // Toggle note completion status
  Future<void> toggleNoteStatus(Note note) async {
    final updatedNote = note.copyWith(
      isDone: !note.isDone,
      updatedAt: DateTime.now(),
    );
    await updateNote(updatedNote);
  }

  // Search
  void searchNotes(String query) {
    _searchQuery = query;
    _applyFiltersAndSort();
  }

  // Filter by status
  void filterByStatus(String status) {
    _filterStatus = status;
    _applyFiltersAndSort();
  }

  // Filter by category
  void filterByCategory(String category) {
    _selectedCategory = category;
    _applyFiltersAndSort();
  }

  // Sort notes
  void sortNotes(String sortOption) {
    _sortOption = sortOption;
    _applyFiltersAndSort();
  }

  // Clear all filters
  void clearFilters() {
    _searchQuery = '';
    _filterStatus = AppConstants.filterAll;
    _selectedCategory = 'All';
    _sortOption = AppConstants.sortByDateDesc;
    _applyFiltersAndSort();
  }

  // Apply all filters and sorting
  void _applyFiltersAndSort() {
    _filteredNotes = List.from(_notes);

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      _filteredNotes = _filteredNotes.where((note) {
        return note.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            note.content.toLowerCase().contains(_searchQuery.toLowerCase());
      }).toList();
    }

    // Apply status filter
    if (_filterStatus == AppConstants.filterDone) {
      _filteredNotes = _filteredNotes.where((note) => note.isDone).toList();
    } else if (_filterStatus == AppConstants.filterNotDone) {
      _filteredNotes = _filteredNotes.where((note) => !note.isDone).toList();
    }

    // Apply category filter
    if (_selectedCategory != 'All') {
      _filteredNotes = _filteredNotes
          .where((note) => note.category == _selectedCategory)
          .toList();
    }

    // Apply sorting
    switch (_sortOption) {
      case AppConstants.sortByDateDesc:
        _filteredNotes.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
        break;
      case AppConstants.sortByDateAsc:
        _filteredNotes.sort((a, b) => a.updatedAt.compareTo(b.updatedAt));
        break;
      case AppConstants.sortByTitle:
        _filteredNotes.sort((a, b) => a.title.compareTo(b.title));
        break;
      case AppConstants.sortByPriority:
        _filteredNotes.sort((a, b) => b.priority.compareTo(a.priority));
        break;
    }

    notifyListeners();
  }
}
