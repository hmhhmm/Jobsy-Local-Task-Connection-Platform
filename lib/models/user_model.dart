import 'package:hive/hive.dart';

part 'user_model.g.dart';

@HiveType(typeId: 0)
class User extends HiveObject {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String email;
  
  @HiveField(2)
  final String name;
  
  @HiveField(3)
  final String? phoneNumber;
  
  @HiveField(4)
  final String? profileImageUrl;
  
  @HiveField(5)
  final UserType userType;
  
  @HiveField(6)
  final DateTime createdAt;
  
  @HiveField(7)
  final DateTime updatedAt;
  
  @HiveField(8)
  final bool isVerified;
  
  @HiveField(9)
  final bool isPremium;
  
  @HiveField(10)
  final double? rating;
  
  @HiveField(11)
  final int totalReviews;
  
  @HiveField(12)
  final String? bio;
  
  @HiveField(13)
  final List<String> skills;
  
  @HiveField(14)
  final Location? location;
  
  @HiveField(15)
  final double? hourlyRate;
  
  @HiveField(16)
  final List<String> certifications;
  
  @HiveField(17)
  final bool backgroundCheckCompleted;
  
  @HiveField(18)
  final String? preferredLanguage;
  
  @HiveField(19)
  final Map<String, dynamic>? preferences;

  User({
    required this.id,
    required this.email,
    required this.name,
    this.phoneNumber,
    this.profileImageUrl,
    required this.userType,
    required this.createdAt,
    required this.updatedAt,
    this.isVerified = false,
    this.isPremium = false,
    this.rating,
    this.totalReviews = 0,
    this.bio,
    this.skills = const [],
    this.location,
    this.hourlyRate,
    this.certifications = const [],
    this.backgroundCheckCompleted = false,
    this.preferredLanguage,
    this.preferences,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      email: json['email'],
      name: json['name'],
      phoneNumber: json['phoneNumber'],
      profileImageUrl: json['profileImageUrl'],
      userType: UserType.values.firstWhere(
        (e) => e.toString() == 'UserType.${json['userType']}',
      ),
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      isVerified: json['isVerified'] ?? false,
      isPremium: json['isPremium'] ?? false,
      rating: json['rating']?.toDouble(),
      totalReviews: json['totalReviews'] ?? 0,
      bio: json['bio'],
      skills: List<String>.from(json['skills'] ?? []),
      location: json['location'] != null 
          ? Location.fromJson(json['location']) 
          : null,
      hourlyRate: json['hourlyRate']?.toDouble(),
      certifications: List<String>.from(json['certifications'] ?? []),
      backgroundCheckCompleted: json['backgroundCheckCompleted'] ?? false,
      preferredLanguage: json['preferredLanguage'],
      preferences: json['preferences'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'phoneNumber': phoneNumber,
      'profileImageUrl': profileImageUrl,
      'userType': userType.toString().split('.').last,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'isVerified': isVerified,
      'isPremium': isPremium,
      'rating': rating,
      'totalReviews': totalReviews,
      'bio': bio,
      'skills': skills,
      'location': location?.toJson(),
      'hourlyRate': hourlyRate,
      'certifications': certifications,
      'backgroundCheckCompleted': backgroundCheckCompleted,
      'preferredLanguage': preferredLanguage,
      'preferences': preferences,
    };
  }

  User copyWith({
    String? id,
    String? email,
    String? name,
    String? phoneNumber,
    String? profileImageUrl,
    UserType? userType,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isVerified,
    bool? isPremium,
    double? rating,
    int? totalReviews,
    String? bio,
    List<String>? skills,
    Location? location,
    double? hourlyRate,
    List<String>? certifications,
    bool? backgroundCheckCompleted,
    String? preferredLanguage,
    Map<String, dynamic>? preferences,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      userType: userType ?? this.userType,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isVerified: isVerified ?? this.isVerified,
      isPremium: isPremium ?? this.isPremium,
      rating: rating ?? this.rating,
      totalReviews: totalReviews ?? this.totalReviews,
      bio: bio ?? this.bio,
      skills: skills ?? this.skills,
      location: location ?? this.location,
      hourlyRate: hourlyRate ?? this.hourlyRate,
      certifications: certifications ?? this.certifications,
      backgroundCheckCompleted: backgroundCheckCompleted ?? this.backgroundCheckCompleted,
      preferredLanguage: preferredLanguage ?? this.preferredLanguage,
      preferences: preferences ?? this.preferences,
    );
  }
}

@HiveType(typeId: 1)
enum UserType {
  @HiveField(0)
  user,
  @HiveField(1)
  worker,
}

@HiveType(typeId: 2)
class Location {
  @HiveField(0)
  final double latitude;
  
  @HiveField(1)
  final double longitude;
  
  @HiveField(2)
  final String address;
  
  @HiveField(3)
  final String city;
  
  @HiveField(4)
  final String state;
  
  @HiveField(5)
  final String country;
  
  @HiveField(6)
  final String postalCode;

  Location({
    required this.latitude,
    required this.longitude,
    required this.address,
    required this.city,
    required this.state,
    required this.country,
    required this.postalCode,
  });

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      latitude: json['latitude'].toDouble(),
      longitude: json['longitude'].toDouble(),
      address: json['address'],
      city: json['city'],
      state: json['state'],
      country: json['country'],
      postalCode: json['postalCode'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'latitude': latitude,
      'longitude': longitude,
      'address': address,
      'city': city,
      'state': state,
      'country': country,
      'postalCode': postalCode,
    };
  }
}
