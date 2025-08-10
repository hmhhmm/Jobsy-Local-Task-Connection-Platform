import 'package:flutter/foundation.dart';

class PaymentProvider extends ChangeNotifier {
  List<Payment> _payments = [];
  bool _isLoading = false;
  String? _error;

  // Getters
  List<Payment> get payments => _payments;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Mock data for development
  void loadPayments() {
    _setLoading(true);
    _clearError();
    
    // Simulate API call
    Future.delayed(const Duration(seconds: 1), () {
      _payments = [
        Payment(
          id: 'payment_1',
          taskId: 'task_1',
          userId: 'user_1',
          workerId: 'worker_1',
          amount: 80.0,
          status: PaymentStatus.pending,
          type: PaymentType.escrow,
          createdAt: DateTime.now().subtract(const Duration(days: 1)),
          updatedAt: DateTime.now().subtract(const Duration(days: 1)),
        ),
        Payment(
          id: 'payment_2',
          taskId: 'task_2',
          userId: 'user_1',
          workerId: 'worker_2',
          amount: 120.0,
          status: PaymentStatus.completed,
          type: PaymentType.escrow,
          createdAt: DateTime.now().subtract(const Duration(days: 3)),
          updatedAt: DateTime.now().subtract(const Duration(days: 1)),
          completedAt: DateTime.now().subtract(const Duration(days: 1)),
        ),
      ];
      
      _setLoading(false);
      notifyListeners();
    });
  }

  Future<bool> createEscrowPayment({
    required String taskId,
    required String workerId,
    required double amount,
  }) async {
    _setLoading(true);
    _clearError();
    
    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));
      
      final newPayment = Payment(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        taskId: taskId,
        userId: 'user_1', // Get from auth provider
        workerId: workerId,
        amount: amount,
        status: PaymentStatus.pending,
        type: PaymentType.escrow,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      
      _payments.insert(0, newPayment);
      
      _setLoading(false);
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Failed to create payment: $e');
      _setLoading(false);
      return false;
    }
  }

  Future<bool> releasePayment(String paymentId) async {
    _setLoading(true);
    _clearError();
    
    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));
      
      final paymentIndex = _payments.indexWhere((payment) => payment.id == paymentId);
      if (paymentIndex != -1) {
        _payments[paymentIndex] = _payments[paymentIndex].copyWith(
          status: PaymentStatus.completed,
          updatedAt: DateTime.now(),
          completedAt: DateTime.now(),
        );
      }
      
      _setLoading(false);
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Failed to release payment: $e');
      _setLoading(false);
      return false;
    }
  }

  Future<bool> refundPayment(String paymentId) async {
    _setLoading(true);
    _clearError();
    
    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));
      
      final paymentIndex = _payments.indexWhere((payment) => payment.id == paymentId);
      if (paymentIndex != -1) {
        _payments[paymentIndex] = _payments[paymentIndex].copyWith(
          status: PaymentStatus.refunded,
          updatedAt: DateTime.now(),
        );
      }
      
      _setLoading(false);
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Failed to refund payment: $e');
      _setLoading(false);
      return false;
    }
  }

  Future<bool> disputePayment(String paymentId, String reason) async {
    _setLoading(true);
    _clearError();
    
    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));
      
      final paymentIndex = _payments.indexWhere((payment) => payment.id == paymentId);
      if (paymentIndex != -1) {
        _payments[paymentIndex] = _payments[paymentIndex].copyWith(
          status: PaymentStatus.disputed,
          updatedAt: DateTime.now(),
        );
      }
      
      _setLoading(false);
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Failed to dispute payment: $e');
      _setLoading(false);
      return false;
    }
  }

  double get totalSpent {
    return _payments
        .where((payment) => payment.status == PaymentStatus.completed)
        .fold(0.0, (sum, payment) => sum + payment.amount);
  }

  double get pendingAmount {
    return _payments
        .where((payment) => payment.status == PaymentStatus.pending)
        .fold(0.0, (sum, payment) => sum + payment.amount);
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

class Payment {
  final String id;
  final String taskId;
  final String userId;
  final String workerId;
  final double amount;
  final PaymentStatus status;
  final PaymentType type;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? completedAt;

  Payment({
    required this.id,
    required this.taskId,
    required this.userId,
    required this.workerId,
    required this.amount,
    required this.status,
    required this.type,
    required this.createdAt,
    required this.updatedAt,
    this.completedAt,
  });

  Payment copyWith({
    String? id,
    String? taskId,
    String? userId,
    String? workerId,
    double? amount,
    PaymentStatus? status,
    PaymentType? type,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? completedAt,
  }) {
    return Payment(
      id: id ?? this.id,
      taskId: taskId ?? this.taskId,
      userId: userId ?? this.userId,
      workerId: workerId ?? this.workerId,
      amount: amount ?? this.amount,
      status: status ?? this.status,
      type: type ?? this.type,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      completedAt: completedAt ?? this.completedAt,
    );
  }
}

enum PaymentStatus {
  pending,
  completed,
  failed,
  refunded,
  disputed,
}

enum PaymentType {
  escrow,
  direct,
  subscription,
}
