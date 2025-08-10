import 'package:flutter/foundation.dart';
import '../models/task_model.dart';
import '../models/user_model.dart';

class TaskProvider extends ChangeNotifier {
  List<Task> _userTasks = [];
  List<Task> _availableTasks = [];
  bool _isLoading = false;
  String? _error;

  // Getters
  List<Task> get userTasks => _userTasks;
  List<Task> get availableTasks => _availableTasks;
  bool get isLoading => _isLoading;
  String? get error => _error;

  List<Task> get activeTasks => _userTasks.where((task) => 
    task.status == TaskStatus.open || 
    task.status == TaskStatus.assigned || 
    task.status == TaskStatus.inProgress
  ).toList();

  List<Task> get completedTasks => _userTasks.where((task) => 
    task.status == TaskStatus.completed
  ).toList();

  double get totalSpent {
    return completedTasks.fold(0.0, (sum, task) => sum + task.budget);
  }

  // Add task method
  void addTask(Task task) {
    _userTasks.add(task);
    _availableTasks.add(task);
    notifyListeners();
  }

  // Mock data for development
  void loadUserTasks() {
    _setLoading(true);
    _clearError();
    
    // Simulate API call
    Future.delayed(const Duration(seconds: 1), () {
      _userTasks = [
        Task(
          id: '1',
          title: 'House Cleaning',
          description: 'Need help with regular house cleaning. 2 bedrooms, 1 bathroom, kitchen, and living room.',
          category: 'Cleaning',
          status: TaskStatus.open,
          userId: 'user_1',
          budget: 80.0,
          budgetType: BudgetType.fixed,
          location: Location(
            latitude: 3.1390,
            longitude: 101.6869,
            address: '123 Main Street',
            city: 'Kuala Lumpur',
            state: 'Selangor',
            country: 'Malaysia',
            postalCode: '50000',
          ),
          scheduledDate: DateTime.now().add(const Duration(days: 2)),
          createdAt: DateTime.now().subtract(const Duration(days: 1)),
          updatedAt: DateTime.now().subtract(const Duration(days: 1)),
          requiredSkills: ['Cleaning'],
          isUrgent: false,
        ),
        Task(
          id: '2',
          title: 'Garden Maintenance',
          description: 'Weekly garden maintenance including mowing, trimming, and watering.',
          category: 'Gardening',
          status: TaskStatus.assigned,
          userId: 'user_1',
          workerId: 'worker_1',
          budget: 120.0,
          budgetType: BudgetType.fixed,
          location: Location(
            latitude: 3.1390,
            longitude: 101.6869,
            address: '123 Main Street',
            city: 'Kuala Lumpur',
            state: 'Selangor',
            country: 'Malaysia',
            postalCode: '50000',
          ),
          scheduledDate: DateTime.now().add(const Duration(days: 7)),
          createdAt: DateTime.now().subtract(const Duration(days: 3)),
          updatedAt: DateTime.now().subtract(const Duration(days: 1)),
          requiredSkills: ['Gardening'],
          isRecurring: true,
          recurrencePattern: RecurrencePattern(
            type: RecurrenceType.weekly,
            interval: 1,
          ),
        ),
        Task(
          id: '3',
          title: 'Furniture Assembly',
          description: 'Help assemble IKEA furniture - 2 bookcases and 1 desk.',
          category: 'Handyman',
          status: TaskStatus.completed,
          userId: 'user_1',
          workerId: 'worker_2',
          budget: 60.0,
          budgetType: BudgetType.fixed,
          location: Location(
            latitude: 3.1390,
            longitude: 101.6869,
            address: '123 Main Street',
            city: 'Kuala Lumpur',
            state: 'Selangor',
            country: 'Malaysia',
            postalCode: '50000',
          ),
          scheduledDate: DateTime.now().subtract(const Duration(days: 1)),
          createdAt: DateTime.now().subtract(const Duration(days: 5)),
          updatedAt: DateTime.now().subtract(const Duration(days: 1)),
          requiredSkills: ['Handyman'],
        ),
      ];
      
      _setLoading(false);
      notifyListeners();
    });
  }

  void loadAvailableTasks() {
    _setLoading(true);
    _clearError();
    
    // Simulate API call
    Future.delayed(const Duration(seconds: 1), () {
      _availableTasks = [
        Task(
          id: '4',
          title: 'Deep House Cleaning',
          description: 'Deep cleaning service needed for 3-bedroom apartment.',
          category: 'Cleaning',
          status: TaskStatus.open,
          userId: 'user_2',
          budget: 150.0,
          budgetType: BudgetType.fixed,
          location: Location(
            latitude: 3.1390,
            longitude: 101.6869,
            address: '456 Oak Avenue',
            city: 'Kuala Lumpur',
            state: 'Selangor',
            country: 'Malaysia',
            postalCode: '50100',
          ),
          scheduledDate: DateTime.now().add(const Duration(days: 1)),
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
          requiredSkills: ['Cleaning'],
          isUrgent: true,
        ),
        Task(
          id: '5',
          title: 'Landscape Design',
          description: 'Design and implement a new garden landscape.',
          category: 'Gardening',
          status: TaskStatus.open,
          userId: 'user_3',
          budget: 500.0,
          budgetType: BudgetType.fixed,
          location: Location(
            latitude: 3.1390,
            longitude: 101.6869,
            address: '789 Pine Street',
            city: 'Kuala Lumpur',
            state: 'Selangor',
            country: 'Malaysia',
            postalCode: '50200',
          ),
          scheduledDate: DateTime.now().add(const Duration(days: 14)),
          createdAt: DateTime.now().subtract(const Duration(days: 2)),
          updatedAt: DateTime.now().subtract(const Duration(days: 2)),
          requiredSkills: ['Gardening', 'Landscaping'],
        ),
      ];
      
      _setLoading(false);
      notifyListeners();
    });
  }

  Future<bool> createTask({
    required String title,
    required String description,
    required String category,
    required double budget,
    required BudgetType budgetType,
    required Location location,
    required DateTime scheduledDate,
    List<String> requiredSkills = const [],
    bool isUrgent = false,
    bool isRecurring = false,
    RecurrencePattern? recurrencePattern,
    List<String> images = const [],
    double? estimatedDuration,
  }) async {
    _setLoading(true);
    _clearError();
    
    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));
      
      final newTask = Task(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: title,
        description: description,
        category: category,
        status: TaskStatus.open,
        userId: 'user_1', // Get from auth provider
        budget: budget,
        budgetType: budgetType,
        location: location,
        scheduledDate: scheduledDate,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        requiredSkills: requiredSkills,
        isUrgent: isUrgent,
        isRecurring: isRecurring,
        recurrencePattern: recurrencePattern,
        images: images,
        estimatedDuration: estimatedDuration,
      );
      
      _userTasks.insert(0, newTask);
      _setLoading(false);
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Failed to create task: $e');
      _setLoading(false);
      return false;
    }
  }

  Future<bool> updateTaskStatus(String taskId, TaskStatus status) async {
    _setLoading(true);
    _clearError();
    
    try {
      // Simulate API call
      await Future.delayed(const Duration(milliseconds: 500));
      
      final taskIndex = _userTasks.indexWhere((task) => task.id == taskId);
      if (taskIndex != -1) {
        _userTasks[taskIndex] = _userTasks[taskIndex].copyWith(
          status: status,
          updatedAt: DateTime.now(),
        );
      }
      
      _setLoading(false);
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Failed to update task status: $e');
      _setLoading(false);
      return false;
    }
  }

  Future<bool> assignWorker(String taskId, String workerId) async {
    _setLoading(true);
    _clearError();
    
    try {
      // Simulate API call
      await Future.delayed(const Duration(milliseconds: 500));
      
      final taskIndex = _userTasks.indexWhere((task) => task.id == taskId);
      if (taskIndex != -1) {
        _userTasks[taskIndex] = _userTasks[taskIndex].copyWith(
          workerId: workerId,
          status: TaskStatus.assigned,
          updatedAt: DateTime.now(),
        );
      }
      
      _setLoading(false);
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Failed to assign worker: $e');
      _setLoading(false);
      return false;
    }
  }

  Future<bool> applyForTask(String taskId, String workerId) async {
    _setLoading(true);
    _clearError();
    
    try {
      // Simulate API call
      await Future.delayed(const Duration(milliseconds: 500));
      
      final taskIndex = _availableTasks.indexWhere((task) => task.id == taskId);
      if (taskIndex != -1) {
        final currentTask = _availableTasks[taskIndex];
        final updatedAppliedWorkers = List<String>.from(currentTask.appliedWorkers)
          ..add(workerId);
        
        _availableTasks[taskIndex] = currentTask.copyWith(
          appliedWorkers: updatedAppliedWorkers,
          updatedAt: DateTime.now(),
        );
      }
      
      _setLoading(false);
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Failed to apply for task: $e');
      _setLoading(false);
      return false;
    }
  }

  // Private methods for state management
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String? error) {
    _error = error;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
    notifyListeners();
  }
}
