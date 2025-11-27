import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/task_controller.dart';
import '../controllers/user_controller.dart';
import '../widgets/task_card.dart';
import '../widgets/team_filter_dropdown.dart';
import '../utils/constants.dart';
import '../utils/theme.dart';
import 'task_detail_screen.dart';
import 'task_creation_screen.dart';
import 'user_management_screen.dart';

class DashboardScreen extends StatefulWidget {
  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: Constants.filterTabs.length, vsync: this);
    _tabController.addListener(_onTabChanged);
  }

  void _onTabChanged() {
    if (_tabController.indexIsChanging) {
      final taskController = Provider.of<TaskController>(context, listen: false);
      taskController.setFilter(Constants.filterTabs[_tabController.index]);
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              Constants.appName,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            Consumer<UserController>(
              builder: (context, userController, child) {
                return Text(
                  'Welcome, ${userController.currentUser?.name ?? 'User'}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppTheme.textSecondaryColor,
                  ),
                );
              },
            ),
          ],
        ),
        actions: [
          Consumer<TaskController>(
            builder: (context, taskController, child) {
              return Stack(
                children: [
                  IconButton(
                    icon: const Icon(Icons.notifications_outlined),
                    onPressed: () {
                      taskController.markNotificationsAsRead();
                      _showNotificationsBottomSheet(context);
                    },
                  ),
                  if (taskController.notificationCount > 0)
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: const BoxDecoration(
                          color: AppTheme.errorColor,
                          shape: BoxShape.circle,
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 16,
                          minHeight: 16,
                        ),
                        child: Text(
                          '${taskController.notificationCount}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
          Consumer<UserController>(
            builder: (context, userController, child) {
              return IconButton(
                icon: CircleAvatar(
                  radius: 16,
                  backgroundImage: userController.currentUser?.avatarUrl.isNotEmpty == true
                      ? NetworkImage(userController.currentUser!.avatarUrl)
                      : null,
                  child: userController.currentUser?.avatarUrl.isEmpty ?? true
                      ? Text(
                          userController.currentUser?.name[0].toUpperCase() ?? 'U',
                          style: const TextStyle(fontSize: 14),
                        )
                      : null,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => UserManagementScreen(),
                    ),
                  );
                },
              );
            },
          ),
          const SizedBox(width: 8),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(160),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TextField(
                  controller: _searchController,
                  onChanged: (value) {
                    Provider.of<TaskController>(context, listen: false)
                        .setSearchQuery(value);
                  },
                  style: Theme.of(context).textTheme.bodyLarge,
                  decoration: InputDecoration(
                    hintText: 'Search tasks, assignees...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchController.clear();
                              Provider.of<TaskController>(context, listen: false)
                                  .setSearchQuery('');
                            },
                          )
                        : null,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Consumer<TaskController>(
                      builder: (context, taskController, child) {
                        return TeamFilterDropdown(
                          teams: taskController.getAvailableTeams(),
                          selectedTeam: taskController.selectedTeam,
                          onTeamSelected: (team) {
                            taskController.setTeamFilter(team);
                          },
                        );
                      },
                    ),
                    const SizedBox(width: 12),
                    Consumer<TaskController>(
                      builder: (context, taskController, child) {
                        if (taskController.selectedTeam != null) {
                          return GestureDetector(
                            onTap: () {
                              taskController.clearTeamFilter();
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: AppTheme.primaryColor.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'Clear',
                                    style: TextStyle(
                                      color: AppTheme.primaryColor,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  Icon(
                                    Icons.close,
                                    size: 14,
                                    color: AppTheme.primaryColor,
                                  ),
                                ],
                              ),
                            ),
                          );
                        }
                        return const SizedBox.shrink();
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              TabBar(
                controller: _tabController,
                isScrollable: true,
                indicatorColor: AppTheme.primaryColor,
                labelColor: AppTheme.primaryColor,
                unselectedLabelColor: AppTheme.textSecondaryColor,
                labelStyle: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
                unselectedLabelStyle: const TextStyle(
                  fontWeight: FontWeight.normal,
                  fontSize: 14,
                ),
                tabs: Constants.filterTabs
                    .map((filter) => Tab(text: filter))
                    .toList(),
              ),
            ],
          ),
        ),
      ),
      body: Consumer<TaskController>(
        builder: (context, taskController, child) {
          if (taskController.tasks.isEmpty) {
            return _buildEmptyState(context);
          }

          return RefreshIndicator(
            onRefresh: () async {
              // Simulate refresh
              await Future.delayed(const Duration(milliseconds: 500));
            },
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: taskController.tasks.length,
              itemBuilder: (context, index) {
                final task = taskController.tasks[index];
                return TaskCard(
                  task: task,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => TaskDetailScreen(taskId: task.id),
                      ),
                    );
                  },
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => TaskCreationScreen(),
            ),
          );
        },
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: AppTheme.backgroundColor,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppTheme.surfaceColor,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.task_outlined,
              size: 40,
              color: AppTheme.textSecondaryColor,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'No tasks found',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: AppTheme.textSecondaryColor,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Create your first task to get started!',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppTheme.textSecondaryColor,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => TaskCreationScreen(),
                ),
              );
            },
            icon: const Icon(Icons.add),
            label: const Text('Create Task'),
          ),
        ],
      ),
    );
  }

  void _showNotificationsBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.surfaceColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Notifications',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Consumer<TaskController>(
                builder: (context, taskController, child) {
                  final overdueTasks = taskController.getOverdueTasks();
                  final todayTasks = taskController.getTodayTasks();
                  
                  return Column(
                    children: [
                      if (overdueTasks.isNotEmpty)
                        ListTile(
                          leading: const Icon(
                            Icons.warning_rounded,
                            color: AppTheme.errorColor,
                          ),
                          title: Text('${overdueTasks.length} overdue tasks'),
                          subtitle: const Text('Require immediate attention'),
                        ),
                      if (todayTasks.isNotEmpty)
                        ListTile(
                          leading: const Icon(
                            Icons.today,
                            color: AppTheme.warningColor,
                          ),
                          title: Text('${todayTasks.length} tasks due today'),
                          subtitle: const Text('Don\'t forget to complete them'),
                        ),
                      if (overdueTasks.isEmpty && todayTasks.isEmpty)
                        const ListTile(
                          leading: Icon(
                            Icons.check_circle_outline,
                            color: AppTheme.successColor,
                          ),
                          title: Text('All caught up!'),
                          subtitle: Text('No urgent notifications'),
                        ),
                    ],
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}