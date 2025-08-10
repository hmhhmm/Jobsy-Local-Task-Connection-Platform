import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../core/constants/app_colors.dart';
import '../models/task_model.dart';
import 'package:intl/intl.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final VoidCallback? onTap;
  final bool showActions;

  const TaskCard({
    super.key,
    required this.task,
    this.onTap,
    this.showActions = true,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: InkWell(
        onTap: onTap ?? () => context.go('/user/task/${task.id}'),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              const SizedBox(height: 12),
              _buildDescription(),
              const SizedBox(height: 12),
              _buildDetails(context),
              if (showActions) ...[
                const SizedBox(height: 12),
                _buildActions(context),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                task.title,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  _buildStatusChip(),
                  if (task.isUrgent) ...[
                    const SizedBox(width: 8),
                    _buildUrgentChip(),
                  ],
                  if (task.isRecurring) ...[
                    const SizedBox(width: 8),
                    _buildRecurringChip(),
                  ],
                ],
              ),
            ],
          ),
        ),
        _buildBudget(context),
      ],
    );
  }

  Widget _buildStatusChip() {
    Color color;
    String text;
    
    switch (task.status) {
      case TaskStatus.open:
        color = AppColors.primary;
        text = 'Open';
        break;
      case TaskStatus.assigned:
        color = AppColors.accent;
        text = 'Assigned';
        break;
      case TaskStatus.inProgress:
        color = AppColors.info;
        text = 'In Progress';
        break;
      case TaskStatus.completed:
        color = AppColors.success;
        text = 'Completed';
        break;
      case TaskStatus.cancelled:
        color = AppColors.error;
        text = 'Cancelled';
        break;
      case TaskStatus.expired:
        color = AppColors.neutral;
        text = 'Expired';
        break;
    }
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color, width: 1),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildUrgentChip() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.error.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.error, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.priority_high,
            color: AppColors.error,
            size: 12,
          ),
          const SizedBox(width: 4),
          Text(
            'Urgent',
            style: TextStyle(
              color: AppColors.error,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecurringChip() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.secondary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.secondary, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.repeat,
            color: AppColors.secondary,
            size: 12,
          ),
          const SizedBox(width: 4),
          Text(
            'Recurring',
            style: TextStyle(
              color: AppColors.secondary,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBudget(BuildContext context) {
    String budgetText;
    if (task.budgetType == BudgetType.hourly) {
      budgetText = '\$${task.budget.toStringAsFixed(0)}/hr';
    } else if (task.budgetType == BudgetType.negotiable) {
      budgetText = 'Negotiable';
    } else {
      budgetText = '\$${task.budget.toStringAsFixed(0)}';
    }
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        budgetText,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          color: AppColors.primary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildDescription() {
    return Text(
      task.description,
      style: const TextStyle(
        color: AppColors.textSecondary,
        height: 1.4,
      ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildDetails(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Icon(
              Icons.category,
              size: 16,
              color: AppColors.textTertiary,
            ),
            const SizedBox(width: 8),
            Text(
              task.category,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const Spacer(),
            Icon(
              Icons.location_on,
              size: 16,
              color: AppColors.textTertiary,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                task.location.city,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Icon(
              Icons.schedule,
              size: 16,
              color: AppColors.textTertiary,
            ),
            const SizedBox(width: 8),
            Text(
              DateFormat('MMM dd, yyyy').format(task.scheduledDate),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const Spacer(),
            if (task.requiredSkills.isNotEmpty) ...[
              Icon(
                Icons.work,
                size: 16,
                color: AppColors.textTertiary,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  task.requiredSkills.join(', '),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }

  Widget _buildActions(BuildContext context) {
    if (task.status == TaskStatus.open) {
      return Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 40, // Consistent height
              child: OutlinedButton.icon(
                onPressed: () {
                  // Navigate to worker selection
                  context.go('/user/workers');
                },
                icon: const Icon(Icons.people, size: 16),
                label: const Text('Find Workers', style: TextStyle(fontSize: 12)),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: SizedBox(
              height: 40, // Consistent height
              child: ElevatedButton.icon(
                onPressed: () {
                  // Instant hire functionality
                  context.go('/user/instant-hire');
                },
                icon: const Icon(Icons.flash_on, size: 16),
                label: const Text('Instant Hire', style: TextStyle(fontSize: 12)),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                ),
              ),
            ),
          ),
        ],
      );
    } else if (task.status == TaskStatus.assigned || task.status == TaskStatus.inProgress) {
      return Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 40, // Consistent height
              child: OutlinedButton.icon(
                onPressed: () {
                  // Navigate to chat
                  context.go('/user/chat/${task.id}');
                },
                icon: const Icon(Icons.chat, size: 16),
                label: const Text('Chat', style: TextStyle(fontSize: 12)),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: SizedBox(
              height: 40, // Consistent height
              child: ElevatedButton.icon(
                onPressed: () {
                  // Track progress
                  context.go('/user/track/${task.id}');
                },
                icon: const Icon(Icons.track_changes, size: 16),
                label: const Text('Track', style: TextStyle(fontSize: 12)),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                ),
              ),
            ),
          ),
        ],
      );
    } else if (task.status == TaskStatus.completed) {
      return Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 40, // Consistent height
              child: OutlinedButton.icon(
                onPressed: () {
                  // View details
                  context.go('/user/task/${task.id}');
                },
                icon: const Icon(Icons.visibility, size: 16),
                label: const Text('View Details', style: TextStyle(fontSize: 12)),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: SizedBox(
              height: 40, // Consistent height
              child: ElevatedButton.icon(
                onPressed: () {
                  // Rate worker
                  context.go('/user/rate/${task.id}');
                },
                icon: const Icon(Icons.star, size: 16),
                label: const Text('Rate', style: TextStyle(fontSize: 12)),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                ),
              ),
            ),
          ),
        ],
      );
    }
    
    return const SizedBox.shrink();
  }
}
