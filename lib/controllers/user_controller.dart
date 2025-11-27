import 'package:flutter/material.dart';
import '../models/user.dart';
import '../data/static_data.dart';

class UserController extends ChangeNotifier {
  List<User> _users = [];
  User? _currentUser;

  List<User> get users => _users;
  User? get currentUser => _currentUser;

  UserController() {
    _loadUsers();
  }

  void _loadUsers() {
    _users = StaticData.users;
    _currentUser = StaticData.getCurrentUser();
    notifyListeners();
  }

  User? getUserById(String id) {
    try {
      return _users.firstWhere((user) => user.id == id);
    } catch (e) {
      return null;
    }
  }

  List<User> getTeamMembers() {
    return _users.where((user) => user.id != _currentUser?.id).toList();
  }

  List<User> getOnlineUsers() {
    return _users.where((user) => user.isOnline).toList();
  }

  void updateUserStatus(String userId, bool isOnline) {
    final index = _users.indexWhere((user) => user.id == userId);
    if (index != -1) {
      _users[index] = _users[index].copyWith(isOnline: isOnline);
      notifyListeners();
    }
  }

  void addUser(User user) {
    _users.add(user);
    notifyListeners();
  }

  void removeUser(String userId) {
    _users.removeWhere((user) => user.id == userId);
    notifyListeners();
  }
}