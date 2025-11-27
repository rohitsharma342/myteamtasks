import 'package:flutter/material.dart';
import '../models/task.dart';
import '../models/user.dart';
import '../data/static_data.dart';
import 'package:uuid/uuid.dart';

class TaskController extends ChangeNotifier {
  List<Task> _tasks = [];
  List<Task> _filteredTasks = [];
  String _currentFilter = 'All';
  String _searchQuery = '';
  int _notificationCount = 3;

  List<Task> get tasks => _filteredTasks;
  String get currentFilter => _currentFilter;
  String get searchQuery => _searchQuery;
  int get notificationCount => _notificationCount;

  TaskController() {
    _loadTasks();
  }

  void _loadTasks() {
    _tasks = StaticData.getTasks();
    _applyFilters();
  }

  void setFilter(String filter) {
    _currentFilter = filter;
    _applyFilters();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    _applyFilters();
  }

  void _applyFilters() {
    List<Task> filtered = List.from(_tasks);
    
    // Apply filter
    switch (_currentFilter) {
      case 'My Tasks':
        filtered = filtered.where((task) => task.assignee.id == StaticData.getCurrentUser().id).toList();
        break;
      case 'Team Tasks':
        filtered = filtered.where((task) => task.assignee.id != StaticData.getCurrentUser().id).toList();
        break;
      case 'Completed':
        filtered = filtered.where((task) => task.status == 'Completed').toList();
        break;
      case 'All':
      default:
        break;
    }
    
    // Apply search
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((task) {
        return task.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
               task.description.toLowerCase().contains(_searchQuery.toLowerCase()) ||
               task.assignee.name.toLowerCase().contains(_searchQuery.toLowerCase());
      }).toList();
    }
    
    _filteredTasks = filtered;
    notifyListeners();
  }

  Task? getTaskById(String id) {
    try {
      return _tasks.firstWhere((task) => task.id == id);
    } catch (e) {
      return null;
    }
  }

  void createTask({
    required String title,
    required String description,
    required User assignee,
    required DateTime dueDate,
    String status = 'To Do',
    String priority = 'Medium',
  }) {
    final newTask = Task(
      id: const Uuid().v4(),
      title: title,
      description: description,
      assignee: assignee,
      dueDate: dueDate,
      status: status,
      priority: priority,
      createdAt: DateTime.now(),
      createdBy: StaticData.getCurrentUser(),
    );
    
    _tasks.insert(0, newTask);
    _applyFilters();
  }

  void updateTask(String id, {
    String? title,
    String? description,
    User? assignee,
    DateTime? dueDate,
    String? status,
    String? priority,
  }) {
    final index = _tasks.indexWhere((task) => task.id == id);
    if (index != -1) {
      _tasks[index] = _tasks[index].copyWith(
        title: title,
        description: description,
        assignee: assignee,
        dueDate: dueDate,
        status: status,
        priority: priority,
      );
      _applyFilters();
    }
  }

  void deleteTask(String id) {
    _tasks.removeWhere((task) => task.id == id);
    _applyFilters();
  }

  List<Task> getOverdueTasks() {
    return _tasks.where((task) => task.isOverdue).toList();
  }

  List<Task> getTodayTasks() {
    return _tasks.where((task) => task.isDueToday).toList();
  }

  void markNotificationsAsRead() {
    _notificationCount = 0;
    notifyListeners();
  }
}