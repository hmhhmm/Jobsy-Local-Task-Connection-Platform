import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  User? _currentUser;
  bool _isLoading = false;
  String? _error;
  bool _isAuthenticated = false;

  // Getters
  User? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _isAuthenticated;
  bool get isWorker => _currentUser?.userType == UserType.worker;
  bool get isUser => _currentUser?.userType == UserType.user;

  // Auth Service
  final AuthService _authService = AuthService();

  AuthProvider() {
    _initializeAuth();
  }

  Future<void> _initializeAuth() async {
    _setLoading(true);
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('auth_token');
      
      if (token != null) {
        final user = await _authService.getCurrentUser();
        _setCurrentUser(user);
        _setAuthenticated(true);
      }
    } catch (e) {
      _setError('Failed to initialize authentication: $e');
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> login(String email, String password) async {
    _setLoading(true);
    _clearError();
    
    try {
      final result = await _authService.login(email, password);
      _setCurrentUser(result.user);
      _setAuthenticated(true);
      
      // Save token
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('auth_token', result.token);
      
      return true;
    } catch (e) {
      _setError('Login failed: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> register({
    required String email,
    required String password,
    required String name,
    required UserType userType,
    String? phoneNumber,
    String? preferredLanguage,
  }) async {
    _setLoading(true);
    _clearError();
    
    try {
      final result = await _authService.register(
        email: email,
        password: password,
        name: name,
        userType: userType,
        phoneNumber: phoneNumber,
        preferredLanguage: preferredLanguage,
      );
      
      _setCurrentUser(result.user);
      _setAuthenticated(true);
      
      // Save token
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('auth_token', result.token);
      
      return true;
    } catch (e) {
      _setError('Registration failed: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> logout() async {
    _setLoading(true);
    
    try {
      await _authService.logout();
      
      // Clear local storage
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('auth_token');
      
      _setCurrentUser(null);
      _setAuthenticated(false);
    } catch (e) {
      _setError('Logout failed: $e');
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> updateProfile({
    String? name,
    String? phoneNumber,
    String? bio,
    List<String>? skills,
    double? hourlyRate,
    List<String>? certifications,
    String? preferredLanguage,
  }) async {
    if (_currentUser == null) return false;
    
    _setLoading(true);
    _clearError();
    
    try {
      final updatedUser = await _authService.updateProfile(
        userId: _currentUser!.id,
        name: name,
        phoneNumber: phoneNumber,
        bio: bio,
        skills: skills,
        hourlyRate: hourlyRate,
        certifications: certifications,
        preferredLanguage: preferredLanguage,
      );
      
      _setCurrentUser(updatedUser);
      return true;
    } catch (e) {
      _setError('Profile update failed: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> uploadProfileImage(String imagePath) async {
    if (_currentUser == null) return false;
    
    _setLoading(true);
    _clearError();
    
    try {
      final imageUrl = await _authService.uploadProfileImage(
        userId: _currentUser!.id,
        imagePath: imagePath,
      );
      
      _setCurrentUser(_currentUser!.copyWith(profileImageUrl: imageUrl));
      return true;
    } catch (e) {
      _setError('Image upload failed: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> verifyEmail(String verificationCode) async {
    _setLoading(true);
    _clearError();
    
    try {
      final result = await _authService.verifyEmail(verificationCode);
      _setCurrentUser(result);
      return true;
    } catch (e) {
      _setError('Email verification failed: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> requestPasswordReset(String email) async {
    _setLoading(true);
    _clearError();
    
    try {
      await _authService.requestPasswordReset(email);
      return true;
    } catch (e) {
      _setError('Password reset request failed: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> resetPassword(String token, String newPassword) async {
    _setLoading(true);
    _clearError();
    
    try {
      await _authService.resetPassword(token, newPassword);
      return true;
    } catch (e) {
      _setError('Password reset failed: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> completeBackgroundCheck() async {
    if (_currentUser == null || _currentUser!.userType != UserType.worker) {
      return false;
    }
    
    _setLoading(true);
    _clearError();
    
    try {
      final updatedUser = await _authService.completeBackgroundCheck(
        userId: _currentUser!.id,
      );
      
      _setCurrentUser(updatedUser);
      return true;
    } catch (e) {
      _setError('Background check failed: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Private methods for state management
  void _setCurrentUser(User? user) {
    _currentUser = user;
    notifyListeners();
  }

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

  void _setAuthenticated(bool authenticated) {
    _isAuthenticated = authenticated;
    notifyListeners();
  }
}
