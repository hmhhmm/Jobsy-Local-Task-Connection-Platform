import 'package:flutter/foundation.dart';
import '../models/user_model.dart';

class WorkerProvider extends ChangeNotifier {
  List<User> _workers = [];
  List<User> _recommendedWorkers = [];
  bool _isLoading = false;
  String? _error;

  // Getters
  List<User> get workers => _workers;
  List<User> get recommendedWorkers => _recommendedWorkers;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Add worker method
  void addWorker(User worker) {
    _workers.add(worker);
    notifyListeners();
  }

  // Mock data for development
  void loadWorkers() {
    _setLoading(true);
    _clearError();
    
    // Simulate API call
    Future.delayed(const Duration(seconds: 1), () {
      _workers = [
        User(
          id: 'worker_1',
          email: 'john.doe@example.com',
          name: 'John Doe',
          userType: UserType.worker,
          createdAt: DateTime.now().subtract(const Duration(days: 365)),
          updatedAt: DateTime.now(),
          isVerified: true,
          rating: 4.8,
          totalReviews: 127,
          bio: 'Professional cleaner with 5+ years of experience. Specialized in deep cleaning and eco-friendly products.',
          skills: ['Cleaning', 'Deep Cleaning', 'Eco-friendly'],
          location: Location(
            latitude: 3.1390,
            longitude: 101.6869,
            address: '456 Worker Street',
            city: 'Kuala Lumpur',
            state: 'Selangor',
            country: 'Malaysia',
            postalCode: '50100',
          ),
          hourlyRate: 25.0,
          certifications: ['Professional Cleaning Certificate'],
          backgroundCheckCompleted: true,
        ),
        User(
          id: 'worker_2',
          email: 'sarah.garden@example.com',
          name: 'Sarah Garden',
          userType: UserType.worker,
          createdAt: DateTime.now().subtract(const Duration(days: 180)),
          updatedAt: DateTime.now(),
          isVerified: true,
          rating: 4.9,
          totalReviews: 89,
          bio: 'Landscape designer and gardener. Creating beautiful outdoor spaces for over 3 years.',
          skills: ['Gardening', 'Landscaping', 'Plant Care'],
          location: Location(
            latitude: 3.1390,
            longitude: 101.6869,
            address: '789 Garden Road',
            city: 'Kuala Lumpur',
            state: 'Selangor',
            country: 'Malaysia',
            postalCode: '50200',
          ),
          hourlyRate: 35.0,
          certifications: ['Landscape Design Certificate', 'Horticulture Diploma'],
          backgroundCheckCompleted: true,
        ),
        User(
          id: 'worker_3',
          email: 'mike.handyman@example.com',
          name: 'Mike Handyman',
          userType: UserType.worker,
          createdAt: DateTime.now().subtract(const Duration(days: 90)),
          updatedAt: DateTime.now(),
          isVerified: false,
          rating: 4.6,
          totalReviews: 45,
          bio: 'Skilled handyman for all your repair and assembly needs. Quick and reliable service.',
          skills: ['Handyman', 'Furniture Assembly', 'Repairs'],
          location: Location(
            latitude: 3.1390,
            longitude: 101.6869,
            address: '321 Fix Street',
            city: 'Kuala Lumpur',
            state: 'Selangor',
            country: 'Malaysia',
            postalCode: '50300',
          ),
          hourlyRate: 30.0,
          backgroundCheckCompleted: false,
        ),
      ];
      
      _setLoading(false);
      notifyListeners();
    });
  }

  void loadRecommendedWorkers() {
    _setLoading(true);
    _clearError();
    
    // Simulate API call
    Future.delayed(const Duration(seconds: 1), () {
      _recommendedWorkers = _workers.where((worker) => 
        worker.isVerified && worker.rating != null && worker.rating! >= 4.5
      ).toList();
      
      _setLoading(false);
      notifyListeners();
    });
  }

  List<User> searchWorkers({
    String? query,
    List<String>? skills,
    double? minRating,
    double? maxHourlyRate,
    String? location,
  }) {
    return _workers.where((worker) {
      // Query filter
      if (query != null && query.isNotEmpty) {
        final searchQuery = query.toLowerCase();
        if (!worker.name.toLowerCase().contains(searchQuery) &&
            !(worker.bio?.toLowerCase().contains(searchQuery) ?? false) &&
            !worker.skills.any((skill) => skill.toLowerCase().contains(searchQuery))) {
          return false;
        }
      }
      
      // Skills filter
      if (skills != null && skills.isNotEmpty) {
        if (!skills.any((skill) => worker.skills.contains(skill))) {
          return false;
        }
      }
      
      // Rating filter
      if (minRating != null && (worker.rating ?? 0) < minRating) {
        return false;
      }
      
      // Hourly rate filter
      if (maxHourlyRate != null && (worker.hourlyRate ?? 0) > maxHourlyRate) {
        return false;
      }
      
      // Location filter
      if (location != null && location.isNotEmpty) {
        if (worker.location?.city.toLowerCase() != location.toLowerCase()) {
          return false;
        }
      }
      
      return true;
    }).toList();
  }

  User? getWorkerById(String workerId) {
    try {
      return _workers.firstWhere((worker) => worker.id == workerId);
    } catch (e) {
      return null;
    }
  }

  Future<bool> updateWorkerProfile({
    required String workerId,
    String? name,
    String? bio,
    List<String>? skills,
    double? hourlyRate,
    List<String>? certifications,
  }) async {
    _setLoading(true);
    _clearError();
    
    try {
      // Simulate API call
      await Future.delayed(const Duration(milliseconds: 500));
      
      final workerIndex = _workers.indexWhere((worker) => worker.id == workerId);
      if (workerIndex != -1) {
        _workers[workerIndex] = _workers[workerIndex].copyWith(
          name: name,
          bio: bio,
          skills: skills,
          hourlyRate: hourlyRate,
          certifications: certifications,
          updatedAt: DateTime.now(),
        );
      }
      
      _setLoading(false);
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Failed to update worker profile: $e');
      _setLoading(false);
      return false;
    }
  }

  Future<bool> uploadWorkerCertification(String workerId, String certificationPath) async {
    _setLoading(true);
    _clearError();
    
    try {
      // Simulate API call
      await Future.delayed(const Duration(milliseconds: 1000));
      
      final workerIndex = _workers.indexWhere((worker) => worker.id == workerId);
      if (workerIndex != -1) {
        final currentCertifications = List<String>.from(_workers[workerIndex].certifications);
        currentCertifications.add('New Certification');
        
        _workers[workerIndex] = _workers[workerIndex].copyWith(
          certifications: currentCertifications,
          updatedAt: DateTime.now(),
        );
      }
      
      _setLoading(false);
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Failed to upload certification: $e');
      _setLoading(false);
      return false;
    }
  }

  Future<bool> completeBackgroundCheck(String workerId) async {
    _setLoading(true);
    _clearError();
    
    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));
      
      final workerIndex = _workers.indexWhere((worker) => worker.id == workerId);
      if (workerIndex != -1) {
        _workers[workerIndex] = _workers[workerIndex].copyWith(
          backgroundCheckCompleted: true,
          updatedAt: DateTime.now(),
        );
      }
      
      _setLoading(false);
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Background check failed: $e');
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
