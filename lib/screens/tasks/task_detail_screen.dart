import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../providers/task_provider.dart';
import '../../providers/category_provider.dart';
import '../../models/task.dart';
import '../../core/constants/app_constants.dart';

class TaskDetailScreen extends StatefulWidget {
  final Task task;

  const TaskDetailScreen({super.key, required this.task});

  @override
  State<TaskDetailScreen> createState() => _TaskDetailScreenState();
}

class _TaskDetailScreenState extends State<TaskDetailScreen> {
  late Task _task;
  bool _isEditing = false;
  bool _isLoading = false;

  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _task = widget.task;
    _titleController.text = _task.title;
    _descriptionController.text = _task.description;
  }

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
        title: Text(_isEditing ? AppConstants.editTask : _task.title),
        actions: [
          if (!_isEditing)
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () {
                setState(() {
                  _isEditing = true;
                });
              },
            ),
          if (_isEditing) ...[
            TextButton(
              onPressed: _isLoading ? null : _saveChanges,
              child: _isLoading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text(AppConstants.save),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  _isEditing = false;
                  _titleController.text = _task.title;
                  _descriptionController.text = _task.description;
                });
              },
              child: const Text(AppConstants.cancel),
            ),
          ],
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Task Title
            if (_isEditing)
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: AppConstants.taskTitle,
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return AppConstants.titleRequired;
                  }
                  return null;
                },
              )
            else
              Text(
                _task.title,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            const SizedBox(height: AppConstants.paddingMedium),

            // Task Description
            if (_isEditing)
              TextFormField(
                controller: _descriptionController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: AppConstants.taskDescription,
                  border: OutlineInputBorder(),
                ),
              )
            else if (_task.description.isNotEmpty)
              Text(
                _task.description,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            const SizedBox(height: AppConstants.paddingLarge),

            // Task Details Cards
            _buildDetailCard(
              'Status',
              _getStatusText(_task.status),
              Icons.flag,
              _getStatusColor(_task.status),
            ),
            const SizedBox(height: AppConstants.paddingSmall),

            _buildDetailCard(
              'Priority',
              _getPriorityText(_task.priority),
              Icons.priority_high,
              _getPriorityColor(_task.priority),
            ),
            const SizedBox(height: AppConstants.paddingSmall),

            _buildDetailCard(
              'Category',
              _getCategoryName(_task.categoryId),
              Icons.category,
              AppConstants.primaryColor,
            ),
            const SizedBox(height: AppConstants.paddingSmall),

            _buildDetailCard(
              'Due Date',
              DateFormat('MMM dd, yyyy').format(_task.dueDate),
              Icons.calendar_today,
              _task.dueDate.isBefore(DateTime.now()) && _task.status != TaskStatus.completed
                  ? AppConstants.errorColor
                  : AppConstants.successColor,
            ),
            const SizedBox(height: AppConstants.paddingSmall),

            _buildDetailCard(
              'Created',
              DateFormat('MMM dd, yyyy').format(_task.createdAt),
              Icons.create,
              Colors.grey,
            ),
            const SizedBox(height: AppConstants.paddingLarge),

            // Progress Section
            if (!_isEditing) ...[
              Text(
                'Progress',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: AppConstants.paddingSmall),
              LinearProgressIndicator(
                value: _task.progress / 100,
                backgroundColor: Colors.grey[300],
                valueColor: AlwaysStoppedAnimation<Color>(
                  _task.progress == 100 ? AppConstants.successColor : AppConstants.primaryColor,
                ),
              ),
              const SizedBox(height: AppConstants.paddingSmall),
              Text('${_task.progress}% Complete'),
              const SizedBox(height: AppConstants.paddingLarge),
            ],

            // Action Buttons
            if (!_isEditing) ...[
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _isLoading ? null : _toggleTaskStatus,
                      icon: Icon(_task.status == TaskStatus.completed 
                          ? Icons.undo 
                          : Icons.check),
                      label: Text(_task.status == TaskStatus.completed 
                          ? 'Mark Incomplete' 
                          : 'Mark Complete'),
                    ),
                  ),
                  const SizedBox(width: AppConstants.paddingSmall),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _isLoading ? null : _deleteTask,
                      icon: const Icon(Icons.delete),
                      label: const Text(AppConstants.delete),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppConstants.paddingMedium),

              // Progress Slider
              Text(
                'Update Progress',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: AppConstants.paddingSmall),
              Slider(
                value: _task.progress.toDouble(),
                min: 0,
                max: 100,
                divisions: 10,
                label: '${_task.progress}%',
                onChanged: (value) {
                  setState(() {
                    _task = _task.copyWith(progress: value.round());
                  });
                },
                onChangeEnd: (value) {
                  _updateTaskProgress(value.round());
                },
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildDetailCard(String title, String value, IconData icon, Color color) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(title),
        subtitle: Text(value),
      ),
    );
  }

  String _getStatusText(TaskStatus status) {
    switch (status) {
      case TaskStatus.notStarted:
        return AppConstants.notStarted;
      case TaskStatus.inProgress:
        return AppConstants.inProgress;
      case TaskStatus.completed:
        return AppConstants.completed;
      case TaskStatus.overdue:
        return AppConstants.overdue;
    }
  }

  Color _getStatusColor(TaskStatus status) {
    switch (status) {
      case TaskStatus.notStarted:
        return Colors.grey;
      case TaskStatus.inProgress:
        return AppConstants.primaryColor;
      case TaskStatus.completed:
        return AppConstants.successColor;
      case TaskStatus.overdue:
        return AppConstants.errorColor;
    }
  }

  String _getPriorityText(Priority priority) {
    switch (priority) {
      case Priority.low:
        return AppConstants.lowPriority;
      case Priority.medium:
        return AppConstants.mediumPriority;
      case Priority.high:
        return AppConstants.highPriority;
      case Priority.urgent:
        return AppConstants.urgentPriority;
    }
  }

  Color _getPriorityColor(Priority priority) {
    switch (priority) {
      case Priority.low:
        return AppConstants.lowPriorityColor;
      case Priority.medium:
        return AppConstants.mediumPriorityColor;
      case Priority.high:
        return AppConstants.highPriorityColor;
      case Priority.urgent:
        return AppConstants.urgentPriorityColor;
    }
  }

  String _getCategoryName(String categoryId) {
    final categoryProvider = context.read<CategoryProvider>();
    final category = categoryProvider.getCategoryById(categoryId);
    return category?.name ?? 'Unknown Category';
  }

  Future<void> _toggleTaskStatus() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final newStatus = _task.status == TaskStatus.completed 
          ? TaskStatus.inProgress 
          : TaskStatus.completed;
      
      final success = await context.read<TaskProvider>().updateTaskStatus(_task.id, newStatus);
      
      if (success) {
        setState(() {
          _task = _task.copyWith(
            status: newStatus,
            completedAt: newStatus == TaskStatus.completed ? DateTime.now() : null,
          );
        });
        
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Task ${newStatus == TaskStatus.completed ? 'completed' : 'marked incomplete'}')),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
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

  Future<void> _updateTaskProgress(int progress) async {
    try {
      final success = await context.read<TaskProvider>().updateTaskProgress(_task.id, progress);
      if (success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Progress updated')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }

  Future<void> _saveChanges() async {
    if (_titleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppConstants.titleRequired)),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final updatedTask = _task.copyWith(
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
      );

      final success = await context.read<TaskProvider>().updateTask(updatedTask);
      
      if (success) {
        setState(() {
          _task = updatedTask;
          _isEditing = false;
        });
        
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text(AppConstants.taskUpdated)),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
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

  Future<void> _deleteTask() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Task'),
        content: const Text('Are you sure you want to delete this task?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text(AppConstants.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text(AppConstants.delete),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      setState(() {
        _isLoading = true;
      });

      try {
        final success = await context.read<TaskProvider>().deleteTask(_task.id);
        
        if (success && mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text(AppConstants.taskDeleted)),
          );
          Navigator.of(context).pop();
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error: $e')),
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
} 