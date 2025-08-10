import 'package:flutter/foundation.dart';
import 'dart:math' as math;
import '../models/user_model.dart';

class LocationProvider extends ChangeNotifier {
  Location? _currentLocation;
  List<Location> _nearbyTasks = [];
  List<Location> _nearbyWorkers = [];
  bool _isLoading = false;
  String? _error;
  bool _hasLocationPermission = false;

  // Getters
  Location? get currentLocation => _currentLocation;
  List<Location> get nearbyTasks => _nearbyTasks;
  List<Location> get nearbyWorkers => _nearbyWorkers;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get hasLocationPermission => _hasLocationPermission;

  // Mock data for development
  void initializeLocation() {
    _setLoading(true);
    _clearError();
    
    // Simulate getting current location
    Future.delayed(const Duration(seconds: 1), () {
      _currentLocation = Location(
        latitude: 3.1390,
        longitude: 101.6869,
        address: 'Current Location',
        city: 'Kuala Lumpur',
        state: 'Selangor',
        country: 'Malaysia',
        postalCode: '50000',
      );
      
      _hasLocationPermission = true;
      _setLoading(false);
      notifyListeners();
    });
  }

  void loadNearbyTasks() {
    if (_currentLocation == null) return;
    
    _setLoading(true);
    _clearError();
    
    // Simulate API call
    Future.delayed(const Duration(seconds: 1), () {
      _nearbyTasks = [
        Location(
          latitude: 3.1390,
          longitude: 101.6869,
          address: '123 Main Street',
          city: 'Kuala Lumpur',
          state: 'Selangor',
          country: 'Malaysia',
          postalCode: '50000',
        ),
        Location(
          latitude: 3.1400,
          longitude: 101.6870,
          address: '456 Oak Avenue',
          city: 'Kuala Lumpur',
          state: 'Selangor',
          country: 'Malaysia',
          postalCode: '50100',
        ),
        Location(
          latitude: 3.1380,
          longitude: 101.6868,
          address: '789 Pine Street',
          city: 'Kuala Lumpur',
          state: 'Selangor',
          country: 'Malaysia',
          postalCode: '50200',
        ),
      ];
      
      _setLoading(false);
      notifyListeners();
    });
  }

  void loadNearbyWorkers() {
    if (_currentLocation == null) return;
    
    _setLoading(true);
    _clearError();
    
    // Simulate API call
    Future.delayed(const Duration(seconds: 1), () {
      _nearbyWorkers = [
        Location(
          latitude: 3.1390,
          longitude: 101.6869,
          address: '456 Worker Street',
          city: 'Kuala Lumpur',
          state: 'Selangor',
          country: 'Malaysia',
          postalCode: '50100',
        ),
        Location(
          latitude: 3.1400,
          longitude: 101.6870,
          address: '789 Garden Road',
          city: 'Kuala Lumpur',
          state: 'Selangor',
          country: 'Malaysia',
          postalCode: '50200',
        ),
        Location(
          latitude: 3.1380,
          longitude: 101.6868,
          address: '321 Fix Street',
          city: 'Kuala Lumpur',
          state: 'Selangor',
          country: 'Malaysia',
          postalCode: '50300',
        ),
      ];
      
      _setLoading(false);
      notifyListeners();
    });
  }

  double calculateDistance(Location location1, Location location2) {
    // Haversine formula to calculate distance between two points
    const double earthRadius = 6371; // Earth's radius in kilometers
    
    final double lat1 = location1.latitude * (3.14159 / 180);
    final double lat2 = location2.latitude * (3.14159 / 180);
    final double deltaLat = (location2.latitude - location1.latitude) * (3.14159 / 180);
    final double deltaLon = (location2.longitude - location1.longitude) * (3.14159 / 180);
    
    final double a = math.sin(deltaLat / 2) * math.sin(deltaLat / 2) +
        math.cos(lat1) * math.cos(lat2) * math.sin(deltaLon / 2) * math.sin(deltaLon / 2);
    final double c = 2 * math.atan(math.sqrt(a) / math.sqrt(1 - a));
    
    return earthRadius * c;
  }

  List<Location> getLocationsWithinRadius(List<Location> locations, double radiusKm) {
    if (_currentLocation == null) return [];
    
    return locations.where((location) {
      final distance = calculateDistance(_currentLocation!, location);
      return distance <= radiusKm;
    }).toList();
  }

  Future<bool> updateCurrentLocation() async {
    _setLoading(true);
    _clearError();
    
    try {
      // Simulate location update
      await Future.delayed(const Duration(milliseconds: 500));
      
      _currentLocation = Location(
        latitude: 3.1390 + (DateTime.now().millisecond / 1000000),
        longitude: 101.6869 + (DateTime.now().millisecond / 1000000),
        address: 'Updated Location',
        city: 'Kuala Lumpur',
        state: 'Selangor',
        country: 'Malaysia',
        postalCode: '50000',
      );
      
      _setLoading(false);
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Failed to update location: $e');
      _setLoading(false);
      return false;
    }
  }

  Future<bool> requestLocationPermission() async {
    _setLoading(true);
    _clearError();
    
    try {
      // Simulate permission request
      await Future.delayed(const Duration(seconds: 1));
      
      _hasLocationPermission = true;
      _setLoading(false);
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Location permission denied: $e');
      _setLoading(false);
      return false;
    }
  }

  String formatDistance(double distanceKm) {
    if (distanceKm < 1) {
      return '${(distanceKm * 1000).round()}m';
    } else if (distanceKm < 10) {
      return '${distanceKm.toStringAsFixed(1)}km';
    } else {
      return '${distanceKm.round()}km';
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
