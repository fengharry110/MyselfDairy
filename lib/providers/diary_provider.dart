import 'package:flutter/foundation.dart';
import '../models/diary_entry.dart';
import '../models/folder.dart';
import '../models/tag.dart';
import '../models/task.dart';
import '../services/database_service.dart';

class DiaryProvider extends ChangeNotifier {
  final DatabaseService _db = DatabaseService();
  
  List<DiaryEntry> _entries = [];
  List<Folder> _folders = [];
  List<Tag> _tags = [];
  List<Task> _tasks = [];
  int? _selectedFolderId;
  String _searchQuery = '';
  bool _isLoading = false;

  List<DiaryEntry> get entries => _entries;
  List<Folder> get folders => _folders;
  List<Tag> get tags => _tags;
  List<Task> get tasks => _tasks;
  int? get selectedFolderId => _selectedFolderId;
  String get searchQuery => _searchQuery;
  bool get isLoading => _isLoading;

  List<DiaryEntry> get filteredEntries {
    if (_searchQuery.isEmpty && _selectedFolderId == null) {
      return _entries;
    }
    
    return _entries.where((entry) {
      bool matchesSearch = _searchQuery.isEmpty || 
          entry.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          entry.content.toLowerCase().contains(_searchQuery.toLowerCase());
      
      bool matchesFolder = _selectedFolderId == null || 
          entry.folderId == _selectedFolderId;
      
      return matchesSearch && matchesFolder;
    }).toList();
  }

  List<Task> get incompleteTasks => _tasks.where((t) => !t.isCompleted).toList();
  List<Task> get completedTasks => _tasks.where((t) => t.isCompleted).toList();

  Future<void> loadAllData() async {
    _isLoading = true;
    notifyListeners();
    
    await Future.wait([
      loadEntries(),
      loadFolders(),
      loadTags(),
      loadTasks(),
    ]);
    
    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadEntries() async {
    _entries = await _db.getDiaryEntries();
    notifyListeners();
  }

  Future<void> loadFolders() async {
    _folders = await _db.getFolders();
    notifyListeners();
  }

  Future<void> loadTags() async {
    _tags = await _db.getTags();
    notifyListeners();
  }

  Future<void> loadTasks() async {
    _tasks = await _db.getTasks();
    notifyListeners();
  }

  void setSelectedFolder(int? folderId) {
    _selectedFolderId = folderId;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  Future<void> addEntry(DiaryEntry entry) async {
    await _db.insertDiaryEntry(entry);
    await loadEntries();
  }

  Future<void> updateEntry(DiaryEntry entry) async {
    await _db.updateDiaryEntry(entry);
    await loadEntries();
  }

  Future<void> deleteEntry(int id) async {
    await _db.deleteDiaryEntry(id);
    await loadEntries();
  }

  Future<void> addFolder(Folder folder) async {
    await _db.insertFolder(folder);
    await loadFolders();
  }

  Future<void> updateFolder(Folder folder) async {
    await _db.updateFolder(folder);
    await loadFolders();
  }

  Future<void> deleteFolder(int id) async {
    await _db.deleteFolder(id);
    await loadFolders();
  }

  Future<void> addTag(Tag tag) async {
    await _db.insertTag(tag);
    await loadTags();
  }

  Future<void> updateTag(Tag tag) async {
    await _db.updateTag(tag);
    await loadTags();
  }

  Future<void> deleteTag(int id) async {
    await _db.deleteTag(id);
    await loadTags();
  }

  Future<void> addTask(Task task) async {
    await _db.insertTask(task);
    await loadTasks();
  }

  Future<void> updateTask(Task task) async {
    await _db.updateTask(task);
    await loadTasks();
  }

  Future<void> deleteTask(int id) async {
    await _db.deleteTask(id);
    await loadTasks();
  }

  Future<void> toggleTaskComplete(Task task) async {
    final updatedTask = task.copyWith(isCompleted: !task.isCompleted);
    await _db.updateTask(updatedTask);
    await loadTasks();
  }

  // Statistics
  Future<Map<String, int>> getStatistics() async {
    return {
      'entries': await _db.getDiaryEntryCount(),
      'folders': await _db.getFolderCount(),
      'tags': await _db.getTagCount(),
      'tasks': await _db.getTaskCount(),
      'completedTasks': await _db.getCompletedTaskCount(),
    };
  }
}
