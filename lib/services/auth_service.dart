import '../models/user_model.dart';

class AuthService {
  // Mock API base URL
  static const String baseUrl = 'https://api.jobsy.com';

  Future<AuthResult> login(String email, String password) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    
    // Mock response
    return AuthResult(
      user: User(
        id: 'user_1',
        email: email,
        name: 'John User',
        userType: UserType.user,
        createdAt: DateTime.now().subtract(const Duration(days: 30)),
        updatedAt: DateTime.now(),
        isVerified: true,
        rating: 4.8,
        totalReviews: 15,
        location: Location(
          latitude: 3.1390,
          longitude: 101.6869,
          address: '123 User Street',
          city: 'Kuala Lumpur',
          state: 'Selangor',
          country: 'Malaysia',
          postalCode: '50000',
        ),
      ),
      token: 'mock_jwt_token_${DateTime.now().millisecondsSinceEpoch}',
    );
  }

  Future<AuthResult> register({
    required String email,
    required String password,
    required String name,
    required UserType userType,
    String? phoneNumber,
    String? preferredLanguage,
  }) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    
    // Mock response
    return AuthResult(
      user: User(
        id: 'user_${DateTime.now().millisecondsSinceEpoch}',
        email: email,
        name: name,
        userType: userType,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        phoneNumber: phoneNumber,
        preferredLanguage: preferredLanguage,
        location: Location(
          latitude: 3.1390,
          longitude: 101.6869,
          address: 'New User Address',
          city: 'Kuala Lumpur',
          state: 'Selangor',
          country: 'Malaysia',
          postalCode: '50000',
        ),
      ),
      token: 'mock_jwt_token_${DateTime.now().millisecondsSinceEpoch}',
    );
  }

  Future<void> logout() async {
    // Simulate API call
    await Future.delayed(const Duration(milliseconds: 500));
    
    // Clear token on server side
  }

  Future<User> getCurrentUser() async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    
    // Mock response
    return User(
      id: 'user_1',
      email: 'user@example.com',
      name: 'John User',
      userType: UserType.user,
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      updatedAt: DateTime.now(),
      isVerified: true,
      rating: 4.8,
      totalReviews: 15,
      location: Location(
        latitude: 3.1390,
        longitude: 101.6869,
        address: '123 User Street',
        city: 'Kuala Lumpur',
        state: 'Selangor',
        country: 'Malaysia',
        postalCode: '50000',
      ),
    );
  }

  Future<User> updateProfile({
    required String userId,
    String? name,
    String? phoneNumber,
    String? bio,
    List<String>? skills,
    double? hourlyRate,
    List<String>? certifications,
    String? preferredLanguage,
  }) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    
    // Mock response
    return User(
      id: userId,
      email: 'user@example.com',
      name: name ?? 'John User',
      userType: UserType.worker,
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      updatedAt: DateTime.now(),
      phoneNumber: phoneNumber,
      bio: bio,
      skills: skills ?? [],
      hourlyRate: hourlyRate,
      certifications: certifications ?? [],
      preferredLanguage: preferredLanguage,
      location: Location(
        latitude: 3.1390,
        longitude: 101.6869,
        address: '123 User Street',
        city: 'Kuala Lumpur',
        state: 'Selangor',
        country: 'Malaysia',
        postalCode: '50000',
      ),
    );
  }

  Future<String> uploadProfileImage({
    required String userId,
    required String imagePath,
  }) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));
    
    // Mock response
    return 'https://api.jobsy.com/images/profile_$userId.jpg';
  }

  Future<User> verifyEmail(String verificationCode) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    
    // Mock response
    return User(
      id: 'user_1',
      email: 'user@example.com',
      name: 'John User',
      userType: UserType.user,
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      updatedAt: DateTime.now(),
      isVerified: true,
      location: Location(
        latitude: 3.1390,
        longitude: 101.6869,
        address: '123 User Street',
        city: 'Kuala Lumpur',
        state: 'Selangor',
        country: 'Malaysia',
        postalCode: '50000',
      ),
    );
  }

  Future<void> requestPasswordReset(String email) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    
    // Send reset email
  }

  Future<void> resetPassword(String token, String newPassword) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    
    // Update password
  }

  Future<User> completeBackgroundCheck({required String userId}) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));
    
    // Mock response
    return User(
      id: userId,
      email: 'user@example.com',
      name: 'John User',
      userType: UserType.worker,
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      updatedAt: DateTime.now(),
      backgroundCheckCompleted: true,
      location: Location(
        latitude: 3.1390,
        longitude: 101.6869,
        address: '123 User Street',
        city: 'Kuala Lumpur',
        state: 'Selangor',
        country: 'Malaysia',
        postalCode: '50000',
      ),
    );
  }
}

class AuthResult {
  final User user;
  final String token;

  AuthResult({
    required this.user,
    required this.token,
  });
}
