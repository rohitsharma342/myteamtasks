import 'package:flutter/material.dart';
import '../models/task.dart';
import '../utils/theme.dart';
import 'package:intl/intl.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final VoidCallback onTap;

  const TaskCard({
    Key? key,
    required this.task,
    required this.onTap,
  }) : super(key: key);

  Color _getStatusColor() {
    switch (task.status) {
      case 'Completed':
        return AppTheme.successColor;
      case 'In Progress':
        return AppTheme.accentColor;
      case 'Review':
        return AppTheme.warningColor;
      default:
        return AppTheme.textSecondaryColor;
    }
  }

  Color _getPriorityColor() {
    switch (task.priority) {
      case 'Critical':
        return AppTheme.errorColor;
      case 'High':
        return AppTheme.warningColor;
      case 'Medium':
        return AppTheme.accentColor;
      default:
        return AppTheme.textSecondaryColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isOverdue = task.isOverdue;
    final isDueToday = task.isDueToday;
    
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      task.title,
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: isOverdue ? AppTheme.errorColor : AppTheme.textPrimaryColor,
                        decoration: task.status == 'Completed' 
                            ? TextDecoration.lineThrough 
                            : null,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _getPriorityColor().withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: _getPriorityColor(), width: 1),
                    ),
                    child: Text(
                      task.priority,
                      style: TextStyle(
                        color: _getPriorityColor(),
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              if (task.description.isNotEmpty) ..._buildDescription(context),
              const SizedBox(height: 12),
              Row(
                children: [
                  CircleAvatar(
                    radius: 12,
                    backgroundImage: NetworkImage(task.assignee.avatarUrl),
                    onBackgroundImageError: (_, __) {},
                    child: task.assignee.avatarUrl.isEmpty
                        ? Text(
                            task.assignee.name[0].toUpperCase(),
                            style: const TextStyle(fontSize: 12),
                          )
                        : null,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      task.assignee.name,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _getStatusColor().withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      task.status,
                      style: TextStyle(
                        color: _getStatusColor(),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(
                    Icons.calendar_today,
                    size: 14,
                    color: isOverdue 
                        ? AppTheme.errorColor 
                        : (isDueToday ? AppTheme.warningColor : AppTheme.textSecondaryColor),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Due: ${DateFormat('MMM dd, yyyy').format(task.dueDate)}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: isOverdue 
                          ? AppTheme.errorColor 
                          : (isDueToday ? AppTheme.warningColor : AppTheme.textSecondaryColor),
                      fontWeight: isDueToday || isOverdue ? FontWeight.w600 : FontWeight.normal,
                    ),
                  ),
                  ..._buildDueDateIndicator(isOverdue, isDueToday),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildDescription(BuildContext context) {
    return [
      const SizedBox(height: 8),
      Text(
        task.description,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: AppTheme.textSecondaryColor,
        ),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    ];
  }

  List<Widget> _buildDueDateIndicator(bool isOverdue, bool isDueToday) {
    if (isOverdue) {
      return [
        const SizedBox(width: 8),
        const Icon(
          Icons.warning_rounded,
          size: 14,
          color: AppTheme.errorColor,
        ),
      ];
    } else if (isDueToday) {
      return [
        const SizedBox(width: 8),
        const Icon(
          Icons.today,
          size: 14,
          color: AppTheme.warningColor,
        ),
      ];
    }
    return [];
  }
}