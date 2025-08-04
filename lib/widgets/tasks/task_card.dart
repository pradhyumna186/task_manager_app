import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../models/task.dart';
import '../../providers/category_provider.dart';
import '../../core/constants/app_constants.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  const TaskCard({
    super.key,
    required this.task,
    this.onTap,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppConstants.paddingSmall),
      child: InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.paddingMedium),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with title and priority
              Row(
                children: [
                  Expanded(
                    child: Text(
                      task.title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        decoration: task.status == TaskStatus.completed 
                            ? TextDecoration.lineThrough 
                            : null,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  _buildPriorityChip(task.priority),
                ],
              ),
              const SizedBox(height: AppConstants.paddingSmall),

              // Description
              if (task.description.isNotEmpty) ...[
                Text(
                  task.description,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    decoration: task.status == TaskStatus.completed 
                        ? TextDecoration.lineThrough 
                        : null,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppConstants.paddingSmall),
              ],

              // Progress bar
              if (task.progress > 0) ...[
                LinearProgressIndicator(
                  value: task.progress / 100,
                  backgroundColor: Colors.grey[300],
                  valueColor: AlwaysStoppedAnimation<Color>(
                    task.progress == 100 ? AppConstants.successColor : AppConstants.primaryColor,
                  ),
                ),
                const SizedBox(height: AppConstants.paddingSmall),
                Text(
                  '${task.progress}% Complete',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: AppConstants.paddingSmall),
              ],

              // Footer with category, due date, and status
              Row(
                children: [
                  // Category
                  Consumer<CategoryProvider>(
                    builder: (context, categoryProvider, child) {
                      final category = categoryProvider.getCategoryById(task.categoryId);
                      if (category == null) return const SizedBox.shrink();
                      
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Color(int.parse(category.color.replaceAll('#', '0xFF'))).withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          category.name,
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(int.parse(category.color.replaceAll('#', '0xFF'))),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      );
                    },
                  ),
                  const Spacer(),
                  
                  // Due date
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.calendar_today,
                        size: 16,
                        color: _getDueDateColor(),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        DateFormat('MMM dd').format(task.dueDate),
                        style: TextStyle(
                          fontSize: 12,
                          color: _getDueDateColor(),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              // Status indicator
              const SizedBox(height: AppConstants.paddingSmall),
              Row(
                children: [
                  Icon(
                    _getStatusIcon(),
                    size: 16,
                    color: _getStatusColor(),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    _getStatusText(),
                    style: TextStyle(
                      fontSize: 12,
                      color: _getStatusColor(),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPriorityChip(Priority priority) {
    Color color;
    String label;

    switch (priority) {
      case Priority.low:
        color = AppConstants.lowPriorityColor;
        label = AppConstants.lowPriority;
        break;
      case Priority.medium:
        color = AppConstants.mediumPriorityColor;
        label = AppConstants.mediumPriority;
        break;
      case Priority.high:
        color = AppConstants.highPriorityColor;
        label = AppConstants.highPriority;
        break;
      case Priority.urgent:
        color = AppConstants.urgentPriorityColor;
        label = AppConstants.urgentPriority;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          color: color,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Color _getDueDateColor() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final dueDate = DateTime(task.dueDate.year, task.dueDate.month, task.dueDate.day);
    
    if (task.status == TaskStatus.completed) {
      return AppConstants.successColor;
    }
    
    if (dueDate.isBefore(today)) {
      return AppConstants.errorColor;
    } else if (dueDate.isAtSameMomentAs(today)) {
      return AppConstants.warningColor;
    } else {
      return Colors.grey;
    }
  }

  IconData _getStatusIcon() {
    switch (task.status) {
      case TaskStatus.notStarted:
        return Icons.schedule;
      case TaskStatus.inProgress:
        return Icons.play_circle_outline;
      case TaskStatus.completed:
        return Icons.check_circle;
      case TaskStatus.overdue:
        return Icons.warning;
    }
  }

  Color _getStatusColor() {
    switch (task.status) {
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

  String _getStatusText() {
    switch (task.status) {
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
} 