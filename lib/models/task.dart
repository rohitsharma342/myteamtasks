import 'user.dart';

class Task {
  final String id;
  final String title;
  final String description;
  final User assignee;
  final DateTime dueDate;
  final String status;
  final String priority;
  final DateTime createdAt;
  final User createdBy;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.assignee,
    required this.dueDate,
    required this.status,
    required this.priority,
    required this.createdAt,
    required this.createdBy,
  });

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      assignee: User.fromJson(json['assignee']),
      dueDate: DateTime.parse(json['dueDate']),
      status: json['status'],
      priority: json['priority'],
      createdAt: DateTime.parse(json['createdAt']),
      createdBy: User.fromJson(json['createdBy']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'assignee': assignee.toJson(),
      'dueDate': dueDate.toIso8601String(),
      'status': status,
      'priority': priority,
      'createdAt': createdAt.toIso8601String(),
      'createdBy': createdBy.toJson(),
    };
  }

  Task copyWith({
    String? id,
    String? title,
    String? description,
    User? assignee,
    DateTime? dueDate,
    String? status,
    String? priority,
    DateTime? createdAt,
    User? createdBy,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      assignee: assignee ?? this.assignee,
      dueDate: dueDate ?? this.dueDate,
      status: status ?? this.status,
      priority: priority ?? this.priority,
      createdAt: createdAt ?? this.createdAt,
      createdBy: createdBy ?? this.createdBy,
    );
  }

  bool get isOverdue {
    return DateTime.now().isAfter(dueDate) && status != 'Completed';
  }

  bool get isDueToday {
    final now = DateTime.now();
    return dueDate.year == now.year &&
        dueDate.month == now.month &&
        dueDate.day == now.day;
  }
}