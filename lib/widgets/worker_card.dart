import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../core/constants/app_colors.dart';
import '../models/user_model.dart';

class WorkerCard extends StatelessWidget {
  final User worker;
  final VoidCallback? onTap;
  final bool showActions;

  const WorkerCard({
    super.key,
    required this.worker,
    this.onTap,
    this.showActions = true,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: InkWell(
        onTap: onTap ?? () => context.go('/user/worker/${worker.id}'),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              const SizedBox(height: 12),
              if (worker.bio != null) ...[
                _buildBio(),
                const SizedBox(height: 12),
              ],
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
        // Profile Image
        CircleAvatar(
          radius: 24,
          backgroundColor: AppColors.primary,
          backgroundImage: worker.profileImageUrl != null
              ? NetworkImage(worker.profileImageUrl!)
              : null,
          child: worker.profileImageUrl == null
              ? Text(
                  worker.name.substring(0, 1).toUpperCase(),
                  style: const TextStyle(
                    color: AppColors.textInverse,
                    fontWeight: FontWeight.w600,
                  ),
                )
              : null,
        ),
        
        const SizedBox(width: 12),
        
        // Worker Info
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      worker.name,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (worker.isVerified)
                    Icon(
                      Icons.verified,
                      color: AppColors.primary,
                      size: 20,
                    ),
                ],
              ),
              const SizedBox(height: 4),
              _buildRatingRow(),
              const SizedBox(height: 4),
              if (worker.hourlyRate != null)
                Text(
                  '\$${worker.hourlyRate!.toStringAsFixed(0)}/hr',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRatingRow() {
    return Row(
      children: [
        Row(
          children: List.generate(5, (index) {
            return Icon(
              index < (worker.rating ?? 0).floor()
                  ? Icons.star
                  : index < (worker.rating ?? 0)
                      ? Icons.star_half
                      : Icons.star_border,
              size: 16,
              color: AppColors.accent,
            );
          }),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            '${worker.rating?.toStringAsFixed(1) ?? '0.0'} (${worker.totalReviews})',
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildBio() {
    return Text(
      worker.bio!,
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
        if (worker.skills.isNotEmpty) ...[
          Row(
            children: [
              Icon(
                Icons.work,
                size: 16,
                color: AppColors.textTertiary,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Skills: ${worker.skills.join(', ')}',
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
        ],
        Row(
          children: [
            Icon(
              Icons.location_on,
              size: 16,
              color: AppColors.textTertiary,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                worker.location?.city ?? 'Location not set',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (worker.backgroundCheckCompleted)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.verified_user,
                      size: 12,
                      color: Colors.green,
                    ),
                    SizedBox(width: 4),
                    Text(
                      'Verified',
                      style: TextStyle(
                        color: Colors.green,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildActions(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 40, // Consistent height
            child: OutlinedButton.icon(
              onPressed: () {
                // Navigate to worker profile
                context.go('/user/worker/${worker.id}');
              },
              icon: const Icon(Icons.visibility, size: 16),
              label: const Text('View Profile', style: TextStyle(fontSize: 12)),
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
                // Start chat with worker
                context.go('/user/chat/chat1'); // Mock chat ID
              },
              icon: const Icon(Icons.chat, size: 16),
              label: const Text('Chat', style: TextStyle(fontSize: 12)),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 8),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
