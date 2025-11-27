import '../models/user.dart';
import '../models/task.dart';

class StaticData {
  static final List<User> users = [
    User(
      id: '1',
      name: 'John Smith',
      email: 'john.smith@company.com',
      role: 'Project Manager',
      avatarUrl: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=100&h=100&fit=crop&crop=face',
      isOnline: true,
    ),
    User(
      id: '2',
      name: 'Sarah Johnson',
      email: 'sarah.johnson@company.com',
      role: 'Designer',
      avatarUrl: 'https://images.unsplash.com/photo-1494790108755-2616b332c8d2?w=100&h=100&fit=crop&crop=face',
      isOnline: true,
    ),
    User(
      id: '3',
      name: 'Mike Chen',
      email: 'mike.chen@company.com',
      role: 'Developer',
      avatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100&h=100&fit=crop&crop=face',
      isOnline: false,
    ),
    User(
      id: '4',
      name: 'Emily Davis',
      email: 'emily.davis@company.com',
      role: 'QA Tester',
      avatarUrl: 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=100&h=100&fit=crop&crop=face',
      isOnline: true,
    ),
    User(
      id: '5',
      name: 'Alex Rodriguez',
      email: 'alex.rodriguez@company.com',
      role: 'Developer',
      avatarUrl: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=100&h=100&fit=crop&crop=face',
      isOnline: false,
    ),
  ];

  static List<Task> getTasks() {
    final now = DateTime.now();
    return [
      Task(
        id: '1',
        title: 'Design Login Screen UI',
        description: 'Create mockups and prototypes for the login screen with dark theme support',
        assignee: users[1], // Sarah Johnson
        dueDate: now.add(Duration(days: 3)),
        status: 'In Progress',
        priority: 'High',
        createdAt: now.subtract(Duration(days: 2)),
        createdBy: users[0], // John Smith
      ),
      Task(
        id: '2',
        title: 'Implement User Authentication',
        description: 'Build secure login/logout functionality with JWT tokens',
        assignee: users[2], // Mike Chen
        dueDate: now.add(Duration(days: 5)),
        status: 'To Do',
        priority: 'Critical',
        createdAt: now.subtract(Duration(days: 1)),
        createdBy: users[0], // John Smith
      ),
      Task(
        id: '3',
        title: 'Test Dashboard Functionality',
        description: 'Comprehensive testing of dashboard features including task filtering and search',
        assignee: users[3], // Emily Davis
        dueDate: now.add(Duration(days: 7)),
        status: 'To Do',
        priority: 'Medium',
        createdAt: now.subtract(Duration(hours: 12)),
        createdBy: users[0], // John Smith
      ),
      Task(
        id: '4',
        title: 'Setup Database Schema',
        description: 'Design and implement database tables for users, tasks, and notifications',
        assignee: users[4], // Alex Rodriguez
        dueDate: now.add(Duration(days: 2)),
        status: 'Review',
        priority: 'High',
        createdAt: now.subtract(Duration(days: 3)),
        createdBy: users[0], // John Smith
      ),
      Task(
        id: '5',
        title: 'Create Team Onboarding Guide',
        description: 'Document the process for new team members to get started with the app',
        assignee: users[1], // Sarah Johnson
        dueDate: now.subtract(Duration(days: 1)),
        status: 'Completed',
        priority: 'Low',
        createdAt: now.subtract(Duration(days: 5)),
        createdBy: users[0], // John Smith
      ),
      Task(
        id: '6',
        title: 'Optimize App Performance',
        description: 'Profile and improve app loading times and memory usage',
        assignee: users[2], // Mike Chen
        dueDate: now.add(Duration(days: 10)),
        status: 'To Do',
        priority: 'Medium',
        createdAt: now.subtract(Duration(hours: 6)),
        createdBy: users[0], // John Smith
      ),
      Task(
        id: '7',
        title: 'Design Task Detail Screen',
        description: 'Create detailed task view with editing capabilities and status tracking',
        assignee: users[1], // Sarah Johnson
        dueDate: now.add(Duration(days: 4)),
        status: 'In Progress',
        priority: 'High',
        createdAt: now.subtract(Duration(days: 1)),
        createdBy: users[0], // John Smith
      ),
      Task(
        id: '8',
        title: 'Implement Notification System',
        description: 'Build push notifications for task assignments and due date reminders',
        assignee: users[4], // Alex Rodriguez
        dueDate: now.add(Duration(days: 8)),
        status: 'To Do',
        priority: 'Medium',
        createdAt: now.subtract(Duration(hours: 18)),
        createdBy: users[0], // John Smith
      ),
    ];
  }

  static User getCurrentUser() {
    return users[0]; // John Smith as current user
  }
}