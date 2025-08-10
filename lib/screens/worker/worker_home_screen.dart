import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../providers/auth_provider.dart';
import '../../providers/task_provider.dart';
import '../../widgets/task_card.dart';
import '../../widgets/worker_skill_card.dart';
import '../../models/task_model.dart';
import '../../models/user_model.dart';
import '../../screens/worker/worker_chat_screen.dart';
import '../../screens/worker/worker_profile_screen.dart';

class WorkerHomeScreen extends StatefulWidget {
  const WorkerHomeScreen({super.key});

  @override
  State<WorkerHomeScreen> createState() => _WorkerHomeScreenState();
}

class _WorkerHomeScreenState extends State<WorkerHomeScreen> {
  int _selectedIndex = 0;
  final List<Map<String, dynamic>> _workerSkills = [
    {
      'skillName': 'House Cleaning',
      'description': 'Professional cleaning services including deep cleaning, regular maintenance, and specialized cleaning for homes and offices.',
      'hourlyRate': 25.0,
      'completedTasks': 45,
      'rating': 4.8,
      'icon': 'cleaning',
    },
    {
      'skillName': 'Handyman Services',
      'description': 'General repairs, installations, and maintenance work including furniture assembly, minor plumbing, and electrical work.',
      'hourlyRate': 35.0,
      'completedTasks': 32,
      'rating': 4.9,
      'icon': 'handyman',
    },
    {
      'skillName': 'Garden Maintenance',
      'description': 'Landscaping, lawn care, pruning, planting, and garden design services for residential and commercial properties.',
      'hourlyRate': 30.0,
      'completedTasks': 28,
      'rating': 4.7,
      'icon': 'gardening',
    },
    {
      'skillName': 'Pet Care',
      'description': 'Pet sitting, dog walking, feeding, and basic care services for cats, dogs, and other domestic pets.',
      'hourlyRate': 20.0,
      'completedTasks': 15,
      'rating': 4.9,
      'icon': 'petcare',
    },
    {
      'skillName': 'TV & Art Mounting',
      'description': 'Professional mounting services for TVs, artwork, mirrors, and other wall decorations with proper tools and expertise.',
      'hourlyRate': 40.0,
      'completedTasks': 67,
      'rating': 5.0,
      'icon': 'mounting',
    },
  ];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    // Load mock data for demonstration
    final taskProvider = context.read<TaskProvider>();
    
    // Add some mock tasks for workers to browse
    taskProvider.addTask(Task(
      id: '3',
      title: 'House Cleaning',
      description: 'Need help with general house cleaning',
      budget: 50.0,
      budgetType: BudgetType.fixed,
      userId: 'user_2',
      location: Location(
        latitude: 3.1390,
        longitude: 101.6869,
        address: 'Kuala Lumpur, Malaysia',
        city: 'Kuala Lumpur',
        state: 'Selangor',
        country: 'Malaysia',
        postalCode: '50000',
      ),
      category: 'Cleaning',
      status: TaskStatus.open,
      scheduledDate: DateTime.now().add(const Duration(days: 1)),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ));

    taskProvider.addTask(Task(
      id: '4',
      title: 'Garden Maintenance',
      description: 'Help with garden maintenance and landscaping',
      budget: 80.0,
      budgetType: BudgetType.fixed,
      userId: 'user_3',
      location: Location(
        latitude: 3.1390,
        longitude: 101.6869,
        address: 'Kuala Lumpur, Malaysia',
        city: 'Kuala Lumpur',
        state: 'Selangor',
        country: 'Malaysia',
        postalCode: '50000',
      ),
      category: 'Gardening',
      status: TaskStatus.open,
      scheduledDate: DateTime.now().add(const Duration(days: 2)),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ));

    taskProvider.addTask(Task(
      id: '5',
      title: 'Pet Sitting',
      description: 'Need someone to take care of my dog for the weekend',
      budget: 100.0,
      budgetType: BudgetType.fixed,
      userId: 'user_4',
      location: Location(
        latitude: 3.1390,
        longitude: 101.6869,
        address: 'Kuala Lumpur, Malaysia',
        city: 'Kuala Lumpur',
        state: 'Selangor',
        country: 'Malaysia',
        postalCode: '50000',
      ),
      category: 'Pet Care',
      status: TaskStatus.open,
      scheduledDate: DateTime.now().add(const Duration(days: 3)),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ));

    taskProvider.addTask(Task(
      id: '6',
      title: 'Handyman Work',
      description: 'Need help with minor repairs around the house',
      budget: 60.0,
      budgetType: BudgetType.fixed,
      userId: 'user_5',
      location: Location(
        latitude: 3.1390,
        longitude: 101.6869,
        address: 'Kuala Lumpur, Malaysia',
        city: 'Kuala Lumpur',
        state: 'Selangor',
        country: 'Malaysia',
        postalCode: '50000',
      ),
      category: 'Handyman',
      status: TaskStatus.open,
      scheduledDate: DateTime.now().add(const Duration(days: 1)),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: _buildBody(),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    final currentUser = context.read<AuthProvider>().currentUser;
    
    return AppBar(
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Welcome back, ${currentUser?.name ?? 'Worker'}!',
            style: Theme.of(context).textTheme.headlineSmall!.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    switch (_selectedIndex) {
      case 0:
        return _buildHomeTab();
      case 1:
        return _buildBrowseTab();
      case 2:
        return _buildChatTab();
      case 3:
        return _buildProfileTab();
      default:
        return _buildHomeTab();
    }
  }

  Widget _buildHomeTab() {
    return RefreshIndicator(
      onRefresh: () async => _loadData(),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildQuickStats(),
            const SizedBox(height: 24),
            _buildRecentEarnings(),
            const SizedBox(height: 24),
            _buildMySkills(),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickStats() {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            'Completed',
            '12',
            Icons.check_circle,
            AppColors.primary,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            'Earnings',
            '\$450',
            Icons.payments,
            AppColors.secondary,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            'Rating',
            '4.8',
            Icons.star,
            AppColors.accent,
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineSmall!.copyWith(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            title,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildRecentEarnings() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recent Earnings',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadow,
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'This Week',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    '\$120',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'This Month',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    '\$450',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.secondary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMySkills() {
    final displayedSkills = _workerSkills.take(3).toList();
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'My Skills',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            TextButton(
              onPressed: () => setState(() => _selectedIndex = 1),
              child: const Text('View All'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (displayedSkills.isEmpty)
          _buildEmptyState(
            'No skills added',
            'Add your skills to start getting work',
            Icons.work_outline,
          )
        else
          ...displayedSkills.map((skill) => WorkerSkillCard(
            skillName: skill['skillName'],
            description: skill['description'],
            hourlyRate: skill['hourlyRate'],
            completedTasks: skill['completedTasks'],
            rating: skill['rating'],
            icon: skill['icon'],
            onTap: () {
              // TODO: Navigate to skill details
            },
          )),
      ],
    );
  }

  Widget _buildBrowseTab() {
    return RefreshIndicator(
      onRefresh: () async => _loadData(),
      child: Column(
        children: [
          // Search and Filter Bar
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search skills...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                IconButton(
                  onPressed: () {
                    // TODO: Show filter dialog
                  },
                  icon: const Icon(Icons.filter_list),
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.textInverse,
                  ),
                ),
              ],
            ),
          ),
          
          // Skills List
          Expanded(
            child: _workerSkills.isEmpty
                ? _buildEmptyState(
                    'No skills available',
                    'Add your skills to start getting work',
                    Icons.work_outline,
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _workerSkills.length,
                    itemBuilder: (context, index) {
                      final skill = _workerSkills[index];
                      return WorkerSkillCard(
                        skillName: skill['skillName'],
                        description: skill['description'],
                        hourlyRate: skill['hourlyRate'],
                        completedTasks: skill['completedTasks'],
                        rating: skill['rating'],
                        icon: skill['icon'],
                        onTap: () {
                          // TODO: Navigate to skill details
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildChatTab() {
    return const WorkerChatScreen();
  }

  Widget _buildProfileTab() {
    return const WorkerProfileScreen();
  }

  Widget _buildEmptyState(String title, String subtitle, IconData icon) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 64,
              color: AppColors.textTertiary,
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.textTertiary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: _selectedIndex,
      onTap: (index) {
        setState(() {
          _selectedIndex = index;
        });
      },
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.textSecondary,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.search),
          label: 'Browse',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.chat),
          label: 'Chat',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
    );
  }
}
