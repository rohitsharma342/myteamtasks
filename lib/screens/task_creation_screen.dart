import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/task_controller.dart';
import '../controllers/user_controller.dart';
import '../models/user.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/custom_button.dart';
import '../utils/constants.dart';
import '../utils/theme.dart';
import 'package:intl/intl.dart';

class TaskCreationScreen extends StatefulWidget {
  @override
  _TaskCreationScreenState createState() => _TaskCreationScreenState();
}

class _TaskCreationScreenState extends State<TaskCreationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  
  User? _selectedAssignee;
  DateTime? _selectedDueDate;
  String _selectedPriority = 'Medium';
  bool _isLoading = false;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create New Task'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _buildHeader(),
            const SizedBox(height: 24),
            CustomTextField(
              controller: _titleController,
              label: 'Task Title *',
              hint: 'Enter a clear, descriptive title',
              validator: (value) {
                if (value?.trim().isEmpty ?? true) {
                  return 'Please enter a task title';
                }
                if (value!.trim().length < 3) {
                  return 'Title must be at least 3 characters long';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            CustomTextField(
              controller: _descriptionController,
              label: 'Description',
              hint: 'Add more details about this task...',
              maxLines: 4,
            ),
            const SizedBox(height: 16),
            _buildAssigneeDropdown(),
            const SizedBox(height: 16),
            _buildDueDatePicker(),
            const SizedBox(height: 16),
            _buildPriorityDropdown(),
            const SizedBox(height: 32),
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    text: 'Cancel',
                    isSecondary: true,
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: CustomButton(
                    text: 'Create Task',
                    isLoading: _isLoading,
                    onPressed: _createTask,
                    icon: Icons.add_task,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.add_task,
                color: AppTheme.primaryColor,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'New Task',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  Text(
                    'Fill in the details below to create a new task',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppTheme.textSecondaryColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAssigneeDropdown() {
    return Consumer<UserController>(
      builder: (context, userController, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Assignee',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const Text(
                  ' *',
                  style: TextStyle(color: AppTheme.errorColor),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.surfaceColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _selectedAssignee == null 
                      ? AppTheme.errorColor.withOpacity(0.3)
                      : Colors.transparent,
                ),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<User>(
                  value: _selectedAssignee,
                  hint: const Text('Select team member'),
                  dropdownColor: AppTheme.surfaceColor,
                  items: userController.users.map((user) {
                    return DropdownMenuItem<User>(
                      value: user,
                      child: Row(
                        children: [
                          Stack(
                            children: [
                              CircleAvatar(
                                radius: 16,
                                backgroundImage: NetworkImage(user.avatarUrl),
                                onBackgroundImageError: (_, __) {},
                                child: user.avatarUrl.isEmpty
                                    ? Text(
                                        user.name[0].toUpperCase(),
                                        style: const TextStyle(fontSize: 12),
                                      )
                                    : null,
                              ),
                              if (user.isOnline)
                                Positioned(
                                  bottom: 0,
                                  right: 0,
                                  child: Container(
                                    width: 10,
                                    height: 10,
                                    decoration: BoxDecoration(
                                      color: AppTheme.successColor,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: AppTheme.surfaceColor,
                                        width: 1,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(user.name),
                                Text(
                                  '${user.role} ${user.isOnline ? '• Online' : '• Offline'}',
                                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: user.isOnline 
                                        ? AppTheme.successColor 
                                        : AppTheme.textSecondaryColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: (User? user) {
                    setState(() {
                      _selectedAssignee = user;
                    });
                  },
                ),
              ),
            ),
            if (_selectedAssignee == null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  'Please select an assignee',
                  style: TextStyle(
                    color: AppTheme.errorColor,
                    fontSize: 12,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _buildDueDatePicker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Due Date',
              style: Theme.of(context).textTheme.labelLarge,
            ),
            const Text(
              ' *',
              style: TextStyle(color: AppTheme.errorColor),
            ),
          ],
        ),
        const SizedBox(height: 8),
        InkWell(
          onTap: () async {
            final DateTime? picked = await showDatePicker(
              context: context,
              initialDate: DateTime.now().add(const Duration(days: 1)),
              firstDate: DateTime.now(),
              lastDate: DateTime.now().add(const Duration(days: 365)),
              builder: (context, child) {
                return Theme(
                  data: Theme.of(context).copyWith(
                    colorScheme: Theme.of(context).colorScheme.copyWith(
                      primary: AppTheme.primaryColor,
                      onPrimary: AppTheme.backgroundColor,
                    ),
                  ),
                  child: child!,
                );
              },
            );
            if (picked != null) {
              setState(() {
                _selectedDueDate = picked;
              });
            }
          },
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.surfaceColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: _selectedDueDate == null 
                    ? AppTheme.errorColor.withOpacity(0.3)
                    : Colors.transparent,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.calendar_today,
                  color: _selectedDueDate != null 
                      ? AppTheme.primaryColor 
                      : AppTheme.textSecondaryColor,
                ),
                const SizedBox(width: 12),
                Text(
                  _selectedDueDate != null
                      ? DateFormat('MMM dd, yyyy').format(_selectedDueDate!)
                      : 'Select due date',
                  style: TextStyle(
                    color: _selectedDueDate != null 
                        ? AppTheme.textPrimaryColor 
                        : AppTheme.textSecondaryColor,
                  ),
                ),
                const Spacer(),
                const Icon(
                  Icons.arrow_drop_down,
                  color: AppTheme.textSecondaryColor,
                ),
              ],
            ),
          ),
        ),
        if (_selectedDueDate == null)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              'Please select a due date',
              style: TextStyle(
                color: AppTheme.errorColor,
                fontSize: 12,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildPriorityDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Priority',
          style: Theme.of(context).textTheme.labelLarge,
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.surfaceColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _selectedPriority,
              dropdownColor: AppTheme.surfaceColor,
              items: Constants.taskPriorities.map((priority) {
                Color priorityColor;
                switch (priority) {
                  case 'Critical':
                    priorityColor = AppTheme.errorColor;
                    break;
                  case 'High':
                    priorityColor = AppTheme.warningColor;
                    break;
                  case 'Medium':
                    priorityColor = AppTheme.accentColor;
                    break;
                  default:
                    priorityColor = AppTheme.textSecondaryColor;
                }
                
                return DropdownMenuItem<String>(
                  value: priority,
                  child: Row(
                    children: [
                      Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: priorityColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(priority),
                    ],
                  ),
                );
              }).toList(),
              onChanged: (String? priority) {
                if (priority != null) {
                  setState(() {
                    _selectedPriority = priority;
                  });
                }
              },
            ),
          ),
        ),
      ],
    );
  }

  void _createTask() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_selectedAssignee == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select an assignee'),
          backgroundColor: AppTheme.errorColor,
        ),
      );
      return;
    }

    if (_selectedDueDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a due date'),
          backgroundColor: AppTheme.errorColor,
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final taskController = Provider.of<TaskController>(context, listen: false);
      
      taskController.createTask(
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        assignee: _selectedAssignee!,
        dueDate: _selectedDueDate!,
        priority: _selectedPriority,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Task created successfully!'),
            backgroundColor: AppTheme.successColor,
          ),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to create task. Please try again.'),
            backgroundColor: AppTheme.errorColor,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }
}