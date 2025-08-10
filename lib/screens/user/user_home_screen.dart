import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../providers/auth_provider.dart';
import '../../providers/task_provider.dart';
import '../../providers/worker_provider.dart';
import '../../widgets/task_card.dart';
import '../../widgets/worker_card.dart';
import '../../models/task_model.dart';
import '../../models/user_model.dart';
import '../../screens/user/user_profile_screen.dart';

class UserHomeScreen extends StatefulWidget {
  const UserHomeScreen({super.key});

  @override
  State<UserHomeScreen> createState() => _UserHomeScreenState();
}

class _UserHomeScreenState extends State<UserHomeScreen> {
  int _selectedIndex = 0;
  String _selectedCategory = 'Assembly';
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, dynamic>> _categories = [
    {'name': 'Assembly', 'icon': Icons.build, 'color': Colors.blue},
    {'name': 'Mounting', 'icon': Icons.handyman, 'color': Colors.orange},
    {'name': 'Moving', 'icon': Icons.local_shipping, 'color': Colors.green},
    {'name': 'Cleaning', 'icon': Icons.cleaning_services, 'color': Colors.purple},
    {'name': 'Gardening', 'icon': Icons.eco, 'color': Colors.teal},
    {'name': 'Handyman', 'icon': Icons.handyman, 'color': Colors.red},
    {'name': 'Pet Care', 'icon': Icons.pets, 'color': Colors.pink},
    {'name': 'Cooking', 'icon': Icons.restaurant, 'color': Colors.amber},
  ];

  final Map<String, List<String>> _subCategories = {
    'Assembly': ['General Furniture Assembly', 'IKEA Assembly', 'Crib Assembly', 'PAX Assembly', 'Bookshelf Assembly', 'Desk Assembly'],
    'Mounting': ['TV Mounting', 'Picture Hanging', 'Shelves Installation', 'Mirror Mounting', 'Curtain Rails', 'Light Fixtures'],
    'Moving': ['Furniture Moving', 'Packing Services', 'Loading/Unloading', 'Storage Moving', 'Office Moving', 'Apartment Moving'],
    'Cleaning': ['House Cleaning', 'Deep Cleaning', 'Kitchen Cleaning', 'Bathroom Cleaning', 'Window Cleaning', 'Carpet Cleaning'],
    'Gardening': ['Lawn Mowing', 'Garden Maintenance', 'Plant Care', 'Landscaping', 'Tree Trimming', 'Weed Control'],
    'Handyman': ['Minor Repairs', 'Furniture Repair', 'Door Repair', 'Window Repair', 'Plumbing', 'Electrical'],
    'Pet Care': ['Pet Sitting', 'Dog Walking', 'Pet Grooming', 'Pet Feeding', 'Pet Training', 'Vet Transport'],
    'Cooking': ['Meal Preparation', 'Catering', 'Cooking Classes', 'Recipe Planning', 'Dietary Meals', 'Party Food'],
  };

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    // Load mock data for demonstration
    final taskProvider = context.read<TaskProvider>();
    final workerProvider = context.read<WorkerProvider>();
    
    // Add some mock tasks
    taskProvider.addTask(Task(
      id: '1',
      title: 'House Cleaning',
      description: 'Need help with general house cleaning',
      budget: 50.0,
      budgetType: BudgetType.fixed,
      userId: 'user_1',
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
      id: '2',
      title: 'Garden Maintenance',
      description: 'Help with garden maintenance and landscaping',
      budget: 80.0,
      budgetType: BudgetType.fixed,
      userId: 'user_1',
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
      status: TaskStatus.inProgress,
      scheduledDate: DateTime.now().add(const Duration(days: 2)),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ));

    // Add completed tasks
    taskProvider.addTask(Task(
      id: '3',
      title: 'Furniture Assembly',
      description: 'Assemble IKEA furniture - 2 bookcases and 1 desk',
      budget: 60.0,
      budgetType: BudgetType.fixed,
      userId: 'user_1',
      location: Location(
        latitude: 3.1390,
        longitude: 101.6869,
        address: 'Kuala Lumpur, Malaysia',
        city: 'Kuala Lumpur',
        state: 'Selangor',
        country: 'Malaysia',
        postalCode: '50000',
      ),
      category: 'Assembly',
      status: TaskStatus.completed,
      scheduledDate: DateTime.now().subtract(const Duration(days: 3)),
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
      updatedAt: DateTime.now().subtract(const Duration(days: 1)),
    ));

    taskProvider.addTask(Task(
      id: '4',
      title: 'Pet Sitting',
      description: 'Take care of my dog for the weekend',
      budget: 100.0,
      budgetType: BudgetType.fixed,
      userId: 'user_1',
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
      status: TaskStatus.completed,
      scheduledDate: DateTime.now().subtract(const Duration(days: 7)),
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
      updatedAt: DateTime.now().subtract(const Duration(days: 6)),
    ));

    taskProvider.addTask(Task(
      id: '5',
      title: 'Handyman Work',
      description: 'Minor repairs around the house',
      budget: 75.0,
      budgetType: BudgetType.fixed,
      userId: 'user_1',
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
      status: TaskStatus.completed,
      scheduledDate: DateTime.now().subtract(const Duration(days: 14)),
      createdAt: DateTime.now().subtract(const Duration(days: 16)),
      updatedAt: DateTime.now().subtract(const Duration(days: 13)),
    ));

    // Add some mock workers
    workerProvider.addWorker(User(
      id: 'worker1',
      email: 'john@example.com',
      name: 'John Smith',
      userType: UserType.worker,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      rating: 4.8,
      totalReviews: 25,
      skills: ['Cleaning', 'Gardening', 'Handyman'],
      hourlyRate: 25.0,
      isVerified: true,
      bio: 'Experienced handyman with 5+ years of experience',
    ));

    workerProvider.addWorker(User(
      id: 'worker2',
      email: 'sarah@example.com',
      name: 'Sarah Johnson',
      userType: UserType.worker,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      rating: 4.9,
      totalReviews: 42,
      skills: ['Cleaning', 'Cooking', 'Pet Care'],
      hourlyRate: 30.0,
      isVerified: true,
      bio: 'Professional cleaner and pet sitter',
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: _buildBody(),
      bottomNavigationBar: _buildBottomNavigationBar(),
      floatingActionButton: _buildFloatingActionButton(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      title: Text(
        'JOBSY',
        style: Theme.of(context).textTheme.headlineSmall!.copyWith(
          fontWeight: FontWeight.w600,
          color: AppColors.primary,
        ),
      ),
    );
  }

  Widget _buildBody() {
    switch (_selectedIndex) {
      case 0:
        return _buildHomeTab();
      case 1:
        return _buildTasksTab();
      case 2:
        return _buildChatTab();
      case 3:
        return _buildProfileTab();
      default:
        return _buildHomeTab();
    }
  }

  Widget _buildHomeTab() {
    return Consumer<TaskProvider>(
      builder: (context, taskProvider, child) {
        return RefreshIndicator(
          onRefresh: () async => _loadData(),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSearchBar(),
                const SizedBox(height: 24),
                _buildCategoryNavigation(),
                const SizedBox(height: 16),
                _buildSubCategories(),
                const SizedBox(height: 24),
                _buildCategoryDescription(),
                const SizedBox(height: 24),
                _buildRecentTasks(taskProvider),
                const SizedBox(height: 24),
                _buildAvailableWorkers(),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: _searchController,
        decoration: const InputDecoration(
          hintText: 'What do you need help with?',
          hintStyle: TextStyle(color: Colors.grey),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          prefixIcon: Icon(Icons.search, color: Colors.grey),
        ),
      ),
    );
  }

  Widget _buildCategoryNavigation() {
    return SizedBox(
      height: 80,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final category = _categories[index];
          final isSelected = category['name'] == _selectedCategory;
          
          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedCategory = category['name'];
              });
            },
            child: Container(
              width: 80,
              margin: const EdgeInsets.only(right: 12),
              child: Column(
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: isSelected ? category['color'].withOpacity(0.2) : Colors.grey[100],
                      borderRadius: BorderRadius.circular(12),
                      border: isSelected ? Border.all(color: category['color'], width: 2) : null,
                    ),
                    child: Icon(
                      category['icon'],
                      color: isSelected ? category['color'] : Colors.grey[600],
                      size: 24,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    category['name'],
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                      color: isSelected ? category['color'] : Colors.grey[600],
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSubCategories() {
    final subCats = _subCategories[_selectedCategory] ?? [];
    
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: subCats.map((subCat) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: Text(
            subCat,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.grey,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        );
      }).toList(),
    );
  }

  Widget _buildCategoryDescription() {
    final descriptions = {
      'Assembly': [
        'Assemble or disassemble furniture items by unboxing, building, and any cleanup.',
        'Now Trending: Curved sofas, computer desks, and sustainable materials.',
      ],
      'Mounting': [
        'Mount and install various items safely and securely on walls and surfaces.',
        'Popular: TV mounting, picture hanging, and shelf installation.',
      ],
      'Moving': [
        'Professional moving services for furniture, boxes, and entire homes.',
        'Services include packing, loading, transportation, and unloading.',
      ],
      'Cleaning': [
        'Professional cleaning services for homes, offices, and special occasions.',
        'Deep cleaning, regular maintenance, and eco-friendly options available.',
      ],
      'Gardening': [
        'Complete garden maintenance including mowing, trimming, and plant care.',
        'Landscaping, seasonal cleanup, and sustainable gardening practices.',
      ],
      'Handyman': [
        'Skilled repairs and maintenance for home and office equipment.',
        'Quick fixes, furniture repair, and preventive maintenance services.',
      ],
      'Pet Care': [
        'Comprehensive pet care including sitting, walking, and grooming.',
        'Professional pet care with experience in various animals and breeds.',
      ],
      'Cooking': [
        'Professional cooking services for meals, parties, and special occasions.',
        'Custom meal preparation, dietary accommodations, and cooking classes.',
      ],
    };

    final desc = descriptions[_selectedCategory] ?? ['', ''];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.check_circle, color: Colors.green, size: 16),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                desc[0],
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.check_circle, color: Colors.green, size: 16),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                desc[1],
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }



  Widget _buildRecentTasks(TaskProvider taskProvider) {
    final recentTasks = taskProvider.userTasks.take(3).toList();
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Recent Tasks',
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
        if (recentTasks.isEmpty)
          _buildEmptyState(
            'No tasks yet',
            'Post your first task to get started',
            Icons.assignment_outlined,
          )
        else
          ...recentTasks.map((task) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: TaskCard(task: task),
          )),
      ],
    );
  }

  Widget _buildAvailableWorkers() {
    return Consumer<WorkerProvider>(
      builder: (context, workerProvider, child) {
        final workers = workerProvider.workers.take(3).toList();
        
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Available Workers',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                TextButton(
                  onPressed: () => context.go('/user/workers'),
                  child: const Text('View All'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (workers.isEmpty)
              _buildEmptyState(
                'No workers available',
                'Check back later for available workers',
                Icons.people_outline,
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: workers.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: WorkerCard(
                      worker: workers[index],
                      onTap: () => context.go('/user/worker/${workers[index].id}'),
                    ),
                  );
                },
              ),
          ],
        );
      },
    );
  }

  Widget _buildTasksTab() {
    return Consumer<TaskProvider>(
      builder: (context, taskProvider, child) {
        final inProgressTasks = taskProvider.userTasks.where((task) => 
          task.status == TaskStatus.inProgress || task.status == TaskStatus.assigned
        ).toList();
        final completedTasks = taskProvider.userTasks.where((task) => 
          task.status == TaskStatus.completed
        ).toList();
        
        return RefreshIndicator(
          onRefresh: () async => _loadData(),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // In Progress Tasks
                if (inProgressTasks.isNotEmpty) ...[
                  Text(
                    'In Progress',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...inProgressTasks.map((task) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: TaskCard(
                      task: task,
                      onTap: () => context.go('/user/task/${task.id}'),
                    ),
                  )),
                  const SizedBox(height: 24),
                ],
                
                // Completed Tasks
                if (completedTasks.isNotEmpty) ...[
                  Text(
                    'Completed',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...completedTasks.map((task) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: TaskCard(
                      task: task,
                      onTap: () => context.go('/user/task/${task.id}'),
                    ),
                  )),
                ],
                
                // Empty State
                if (inProgressTasks.isEmpty && completedTasks.isEmpty)
                  _buildEmptyState(
                    'No tasks yet',
                    'Post your first task to get started',
                    Icons.assignment_outlined,
                  ),
              ],
            ),
          ),
        );
      },
    );
  }



  Widget _buildChatTab() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chats'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textInverse,
      ),
      body: _buildChatList(),
    );
  }

  Widget _buildChatList() {
    // Mock chat data
    final chats = [
      {
        'id': 'chat1',
        'workerName': 'John Smith',
        'workerId': 'worker1',
        'lastMessage': 'I can start the cleaning tomorrow at 10 AM.',
        'timestamp': DateTime.now().subtract(const Duration(minutes: 5)),
        'unreadCount': 1,
      },
      {
        'id': 'chat2',
        'workerName': 'Sarah Johnson',
        'workerId': 'worker2',
        'lastMessage': 'What\'s your budget for the garden work?',
        'timestamp': DateTime.now().subtract(const Duration(hours: 2)),
        'unreadCount': 0,
      },
      {
        'id': 'chat3',
        'workerName': 'Mike Handyman',
        'workerId': 'worker3',
        'lastMessage': 'I\'ll bring all the necessary tools.',
        'timestamp': DateTime.now().subtract(const Duration(days: 1)),
        'unreadCount': 2,
      },
    ];

    if (chats.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.chat_bubble_outline,
              size: 64,
              color: AppColors.textTertiary,
            ),
            SizedBox(height: 16),
            Text(
              'No chats yet',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Start a conversation with workers',
              style: TextStyle(
                color: AppColors.textTertiary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: chats.length,
      itemBuilder: (context, index) {
        final chat = chats[index];
        return _buildChatItem(chat);
      },
    );
  }

  Widget _buildChatItem(Map<String, dynamic> chat) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppColors.primary,
          child: Text(
            chat['workerName'].substring(0, 1).toUpperCase(),
            style: const TextStyle(
              color: AppColors.textInverse,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        title: Text(
          chat['workerName'],
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              chat['lastMessage'],
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              _formatChatTime(chat['timestamp']),
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textTertiary,
              ),
            ),
          ],
        ),
        trailing: chat['unreadCount'] > 0
            ? Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  chat['unreadCount'].toString(),
                  style: const TextStyle(
                    color: AppColors.textInverse,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )
            : null,
        onTap: () => context.go('/user/chat/${chat['id']}'),
      ),
    );
  }

  String _formatChatTime(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }

  Widget _buildProfileTab() {
    return const UserProfileScreen();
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
          icon: Icon(Icons.assignment),
          label: 'Tasks',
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

  Widget _buildFloatingActionButton() {
    return FloatingActionButton.extended(
      onPressed: () => context.go('/user/post-task'),
      icon: const Icon(Icons.add),
      label: const Text('Post Task'),
      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.textInverse,
    );
  }
}
