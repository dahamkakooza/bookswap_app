
import 'package:flutter/foundation.dart';
import '../services/firestore_service.dart';
import '../models/chat_model.dart';
import '../models/message_model.dart';

class ChatProvider with ChangeNotifier {
  final FirestoreService _firestoreService;
  String? _currentUserId;

  List<Chat> _chats = [];
  List<Message> _currentChatMessages = [];
  bool _isLoading = false;
  bool _isInitialized = false;

  ChatProvider(this._firestoreService);

  // Getters
  List<Chat> get chats => _chats;
  List<Message> get currentChatMessages => _currentChatMessages;
  bool get isLoading => _isLoading;
  bool get isInitialized => _isInitialized;

  // Initialize with user ID
  void initialize(String userId) {
    if (_isInitialized) return;

    _currentUserId = userId;
    _isInitialized = true;
    _loadUserChats();
  }

  // Load user chats
  void _loadUserChats() {
    if (_currentUserId == null) return;

    _isLoading = true;
    notifyListeners();

    _firestoreService.getUserChats(_currentUserId!).listen((chats) {
      _chats = chats;
      _isLoading = false;
      notifyListeners();
    }, onError: (error) {
      _isLoading = false;
      notifyListeners();
    });
  }

  // Load messages for a specific chat
  void loadChatMessages(String chatId) {
    _currentChatMessages = [];
    notifyListeners();

    _firestoreService.getChatMessages(chatId).listen((messages) {
      _currentChatMessages = messages;
      notifyListeners();
    });
  }

  // Send a message
  Future<void> sendMessage({
    required String chatId,
    required String content,
    MessageType type = MessageType.text,
  }) async {
    if (_currentUserId == null) return;

    final message = Message(
      id: '',
      chatId: chatId,
      senderId: _currentUserId!,
      content: content,
      timestamp: DateTime.now(),
      type: type,
    );

    await _firestoreService.sendMessage(message);
  }

  // Create a new chat (if it doesn't exist)
  Future<String?> createChat({
    required String participant1,
    required String participant2,
    required String participant1Name,
    required String participant2Name,
    required String swapId,
  }) async {
    try {
      // Check if chat already exists for this swap
      final existingChat = await _firestoreService.getChatBySwap(swapId);
      if (existingChat != null) {
        return existingChat.id;
      }

      // Create new chat
      final chat = Chat(
        id: '',
        participant1: participant1,
        participant2: participant2,
        participant1Name: participant1Name,
        participant2Name: participant2Name,
        swapId: swapId,
        createdAt: DateTime.now(),
        participants: [participant1, participant2],
      );

      return await _firestoreService.createChat(chat);
    } catch (e) {
      if (kDebugMode) {
        print('Error creating chat: $e');
      }
      return null;
    }
  }

  // Clear current chat messages
  void clearCurrentChat() {
    _currentChatMessages = [];
    notifyListeners();
  }

  // Get chat by ID
  Chat? getChatById(String chatId) {
    try {
      return _chats.firstWhere((chat) => chat.id == chatId);
    } catch (e) {
      return null;
    }
  }

  // Get chat by swap ID
  Chat? getChatBySwapId(String swapId) {
    try {
      return _chats.firstWhere((chat) => chat.swapId == swapId);
    } catch (e) {
      return null;
    }
  }

  // Refresh chats
  void refreshChats() {
    if (_currentUserId != null) {
      _loadUserChats();
    }
  }
}