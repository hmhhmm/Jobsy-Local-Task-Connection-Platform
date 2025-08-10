import 'package:flutter/foundation.dart';

class ChatProvider extends ChangeNotifier {
  List<Chat> _chats = [];
  List<Message> _currentChatMessages = [];
  bool _isLoading = false;
  String? _error;

  // Getters
  List<Chat> get chats => _chats;
  List<Message> get currentChatMessages => _currentChatMessages;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Mock data for development
  void loadChats() {
    _setLoading(true);
    _clearError();
    
    // Simulate API call
    Future.delayed(const Duration(seconds: 1), () {
      _chats = [
        Chat(
          id: 'chat_1',
          taskId: 'task_1',
          userId: 'user_1',
          workerId: 'worker_1',
          taskTitle: 'House Cleaning',
          workerName: 'John Doe',
          lastMessage: 'I can start tomorrow at 2 PM. Is that okay?',
          lastMessageTime: DateTime.now().subtract(const Duration(minutes: 30)),
          unreadCount: 1,
        ),
        Chat(
          id: 'chat_2',
          taskId: 'task_2',
          userId: 'user_1',
          workerId: 'worker_2',
          taskTitle: 'Garden Maintenance',
          workerName: 'Sarah Garden',
          lastMessage: 'Perfect! I\'ll bring my own tools.',
          lastMessageTime: DateTime.now().subtract(const Duration(hours: 2)),
          unreadCount: 0,
        ),
      ];
      
      _setLoading(false);
      notifyListeners();
    });
  }

  void loadChatMessages(String chatId) {
    _setLoading(true);
    _clearError();
    
    // Simulate API call
    Future.delayed(const Duration(seconds: 1), () {
      _currentChatMessages = [
        Message(
          id: 'msg_1',
          chatId: chatId,
          senderId: 'worker_1',
          senderName: 'John Doe',
          content: 'Hi! I saw your cleaning task. I\'m available tomorrow.',
          timestamp: DateTime.now().subtract(const Duration(hours: 1)),
          isFromWorker: true,
        ),
        Message(
          id: 'msg_2',
          chatId: chatId,
          senderId: 'user_1',
          senderName: 'You',
          content: 'Great! What time works for you?',
          timestamp: DateTime.now().subtract(const Duration(minutes: 45)),
          isFromWorker: false,
        ),
        Message(
          id: 'msg_3',
          chatId: chatId,
          senderId: 'worker_1',
          senderName: 'John Doe',
          content: 'I can start tomorrow at 2 PM. Is that okay?',
          timestamp: DateTime.now().subtract(const Duration(minutes: 30)),
          isFromWorker: true,
        ),
      ];
      
      _setLoading(false);
      notifyListeners();
    });
  }

  Future<bool> sendMessage(String chatId, String content) async {
    _setLoading(true);
    _clearError();
    
    try {
      // Simulate API call
      await Future.delayed(const Duration(milliseconds: 500));
      
      final newMessage = Message(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        chatId: chatId,
        senderId: 'user_1', // Get from auth provider
        senderName: 'You',
        content: content,
        timestamp: DateTime.now(),
        isFromWorker: false,
      );
      
      _currentChatMessages.add(newMessage);
      
      // Update last message in chat list
      final chatIndex = _chats.indexWhere((chat) => chat.id == chatId);
      if (chatIndex != -1) {
        _chats[chatIndex] = _chats[chatIndex].copyWith(
          lastMessage: content,
          lastMessageTime: DateTime.now(),
        );
      }
      
      _setLoading(false);
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Failed to send message: $e');
      _setLoading(false);
      return false;
    }
  }

  Future<bool> createChat(String taskId, String workerId) async {
    _setLoading(true);
    _clearError();
    
    try {
      // Simulate API call
      await Future.delayed(const Duration(milliseconds: 500));
      
      final newChat = Chat(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        taskId: taskId,
        userId: 'user_1', // Get from auth provider
        workerId: workerId,
        taskTitle: 'New Task', // Get from task provider
        workerName: 'Worker Name', // Get from worker provider
        lastMessage: '',
        lastMessageTime: DateTime.now(),
        unreadCount: 0,
      );
      
      _chats.insert(0, newChat);
      
      _setLoading(false);
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Failed to create chat: $e');
      _setLoading(false);
      return false;
    }
  }

  void markChatAsRead(String chatId) {
    final chatIndex = _chats.indexWhere((chat) => chat.id == chatId);
    if (chatIndex != -1) {
      _chats[chatIndex] = _chats[chatIndex].copyWith(unreadCount: 0);
      notifyListeners();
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

class Chat {
  final String id;
  final String taskId;
  final String userId;
  final String workerId;
  final String taskTitle;
  final String workerName;
  final String lastMessage;
  final DateTime lastMessageTime;
  final int unreadCount;

  Chat({
    required this.id,
    required this.taskId,
    required this.userId,
    required this.workerId,
    required this.taskTitle,
    required this.workerName,
    required this.lastMessage,
    required this.lastMessageTime,
    this.unreadCount = 0,
  });

  Chat copyWith({
    String? id,
    String? taskId,
    String? userId,
    String? workerId,
    String? taskTitle,
    String? workerName,
    String? lastMessage,
    DateTime? lastMessageTime,
    int? unreadCount,
  }) {
    return Chat(
      id: id ?? this.id,
      taskId: taskId ?? this.taskId,
      userId: userId ?? this.userId,
      workerId: workerId ?? this.workerId,
      taskTitle: taskTitle ?? this.taskTitle,
      workerName: workerName ?? this.workerName,
      lastMessage: lastMessage ?? this.lastMessage,
      lastMessageTime: lastMessageTime ?? this.lastMessageTime,
      unreadCount: unreadCount ?? this.unreadCount,
    );
  }
}

class Message {
  final String id;
  final String chatId;
  final String senderId;
  final String senderName;
  final String content;
  final DateTime timestamp;
  final bool isFromWorker;

  Message({
    required this.id,
    required this.chatId,
    required this.senderId,
    required this.senderName,
    required this.content,
    required this.timestamp,
    required this.isFromWorker,
  });
}
