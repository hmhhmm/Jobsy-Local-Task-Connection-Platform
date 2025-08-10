import 'package:hive/hive.dart';
import 'user_model.dart';

part 'task_model.g.dart';

@HiveType(typeId: 3)
class Task extends HiveObject {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String title;
  
  @HiveField(2)
  final String description;
  
  @HiveField(3)
  final String category;
  
  @HiveField(4)
  final TaskStatus status;
  
  @HiveField(5)
  final String userId;
  
  @HiveField(6)
  final String? workerId;
  
  @HiveField(7)
  final double budget;
  
  @HiveField(8)
  final BudgetType budgetType;
  
  @HiveField(9)
  final Location location;
  
  @HiveField(10)
  final DateTime scheduledDate;
  
  @HiveField(11)
  final DateTime createdAt;
  
  @HiveField(12)
  final DateTime updatedAt;
  
  @HiveField(13)
  final List<String> images;
  
  @HiveField(14)
  final List<String> requiredSkills;
  
  @HiveField(15)
  final bool isUrgent;
  
  @HiveField(16)
  final bool isRecurring;
  
  @HiveField(17)
  final RecurrencePattern? recurrencePattern;
  
  @HiveField(18)
  final Map<String, dynamic>? additionalDetails;
  
  @HiveField(19)
  final List<String> appliedWorkers;
  
  @HiveField(20)
  final double? estimatedDuration;
  
  @HiveField(21)
  final String? preferredLanguage;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.status,
    required this.userId,
    this.workerId,
    required this.budget,
    required this.budgetType,
    required this.location,
    required this.scheduledDate,
    required this.createdAt,
    required this.updatedAt,
    this.images = const [],
    this.requiredSkills = const [],
    this.isUrgent = false,
    this.isRecurring = false,
    this.recurrencePattern,
    this.additionalDetails,
    this.appliedWorkers = const [],
    this.estimatedDuration,
    this.preferredLanguage,
  });

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      category: json['category'],
      status: TaskStatus.values.firstWhere(
        (e) => e.toString() == 'TaskStatus.${json['status']}',
      ),
      userId: json['userId'],
      workerId: json['workerId'],
      budget: json['budget'].toDouble(),
      budgetType: BudgetType.values.firstWhere(
        (e) => e.toString() == 'BudgetType.${json['budgetType']}',
      ),
      location: Location.fromJson(json['location']),
      scheduledDate: DateTime.parse(json['scheduledDate']),
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      images: List<String>.from(json['images'] ?? []),
      requiredSkills: List<String>.from(json['requiredSkills'] ?? []),
      isUrgent: json['isUrgent'] ?? false,
      isRecurring: json['isRecurring'] ?? false,
      recurrencePattern: json['recurrencePattern'] != null 
          ? RecurrencePattern.fromJson(json['recurrencePattern'])
          : null,
      additionalDetails: json['additionalDetails'],
      appliedWorkers: List<String>.from(json['appliedWorkers'] ?? []),
      estimatedDuration: json['estimatedDuration']?.toDouble(),
      preferredLanguage: json['preferredLanguage'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'status': status.toString().split('.').last,
      'userId': userId,
      'workerId': workerId,
      'budget': budget,
      'budgetType': budgetType.toString().split('.').last,
      'location': location.toJson(),
      'scheduledDate': scheduledDate.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'images': images,
      'requiredSkills': requiredSkills,
      'isUrgent': isUrgent,
      'isRecurring': isRecurring,
      'recurrencePattern': recurrencePattern?.toJson(),
      'additionalDetails': additionalDetails,
      'appliedWorkers': appliedWorkers,
      'estimatedDuration': estimatedDuration,
      'preferredLanguage': preferredLanguage,
    };
  }

  Task copyWith({
    String? id,
    String? title,
    String? description,
    String? category,
    TaskStatus? status,
    String? userId,
    String? workerId,
    double? budget,
    BudgetType? budgetType,
    Location? location,
    DateTime? scheduledDate,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<String>? images,
    List<String>? requiredSkills,
    bool? isUrgent,
    bool? isRecurring,
    RecurrencePattern? recurrencePattern,
    Map<String, dynamic>? additionalDetails,
    List<String>? appliedWorkers,
    double? estimatedDuration,
    String? preferredLanguage,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      status: status ?? this.status,
      userId: userId ?? this.userId,
      workerId: workerId ?? this.workerId,
      budget: budget ?? this.budget,
      budgetType: budgetType ?? this.budgetType,
      location: location ?? this.location,
      scheduledDate: scheduledDate ?? this.scheduledDate,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      images: images ?? this.images,
      requiredSkills: requiredSkills ?? this.requiredSkills,
      isUrgent: isUrgent ?? this.isUrgent,
      isRecurring: isRecurring ?? this.isRecurring,
      recurrencePattern: recurrencePattern ?? this.recurrencePattern,
      additionalDetails: additionalDetails ?? this.additionalDetails,
      appliedWorkers: appliedWorkers ?? this.appliedWorkers,
      estimatedDuration: estimatedDuration ?? this.estimatedDuration,
      preferredLanguage: preferredLanguage ?? this.preferredLanguage,
    );
  }
}

@HiveType(typeId: 4)
enum TaskStatus {
  @HiveField(0)
  open,
  @HiveField(1)
  assigned,
  @HiveField(2)
  inProgress,
  @HiveField(3)
  completed,
  @HiveField(4)
  cancelled,
  @HiveField(5)
  expired,
}

@HiveType(typeId: 5)
enum BudgetType {
  @HiveField(0)
  fixed,
  @HiveField(1)
  hourly,
  @HiveField(2)
  negotiable,
}

@HiveType(typeId: 6)
class RecurrencePattern {
  @HiveField(0)
  final RecurrenceType type;
  
  @HiveField(1)
  final int interval;
  
  @HiveField(2)
  final List<int>? daysOfWeek;
  
  @HiveField(3)
  final int? dayOfMonth;
  
  @HiveField(4)
  final DateTime? endDate;

  RecurrencePattern({
    required this.type,
    required this.interval,
    this.daysOfWeek,
    this.dayOfMonth,
    this.endDate,
  });

  factory RecurrencePattern.fromJson(Map<String, dynamic> json) {
    return RecurrencePattern(
      type: RecurrenceType.values.firstWhere(
        (e) => e.toString() == 'RecurrenceType.${json['type']}',
      ),
      interval: json['interval'],
      daysOfWeek: json['daysOfWeek'] != null 
          ? List<int>.from(json['daysOfWeek'])
          : null,
      dayOfMonth: json['dayOfMonth'],
      endDate: json['endDate'] != null 
          ? DateTime.parse(json['endDate'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type.toString().split('.').last,
      'interval': interval,
      'daysOfWeek': daysOfWeek,
      'dayOfMonth': dayOfMonth,
      'endDate': endDate?.toIso8601String(),
    };
  }
}

@HiveType(typeId: 7)
enum RecurrenceType {
  @HiveField(0)
  daily,
  @HiveField(1)
  weekly,
  @HiveField(2)
  monthly,
  @HiveField(3)
  yearly,
}
