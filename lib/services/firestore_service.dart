
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../models/user_model.dart';
import '../models/book_model.dart';
import '../models/swap_model.dart';
import '../models/chat_model.dart';
import '../models/message_model.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Collection References
  CollectionReference get booksCollection => _firestore.collection('books');
  CollectionReference get swapsCollection => _firestore.collection('swaps');
  CollectionReference get usersCollection => _firestore.collection('users');
  CollectionReference get chatsCollection => _firestore.collection('chats');
  CollectionReference get messagesCollection => _firestore.collection('messages');

  // User Operations
  Future<void> createUser(UserModel user) async {
    await usersCollection.doc(user.uid).set(user.toMap());
  }

  Future<UserModel?> getUser(String uid) async {
    final doc = await usersCollection.doc(uid).get();
    if (doc.exists) {
      return UserModel.fromMap(doc.data()! as Map<String, dynamic>);
    }
    return null;
  }

  Future<void> updateUser(UserModel user) async {
    await usersCollection.doc(user.uid).update(user.toMap());
  }

  // Book CRUD Operations
  Future<String> addBook(Book book) async {
    final docRef = booksCollection.doc();
    final bookWithId = book.copyWith(id: docRef.id);
    await docRef.set(bookWithId.toMap());
    return docRef.id;
  }

  Stream<List<Book>> getBooksStream() {
    return booksCollection
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
        .map((doc) => Book.fromMap(doc.data()! as Map<String, dynamic>, doc.id))
        .toList());
  }

  Stream<List<Book>> getUserBooksStream(String userId) {
    return booksCollection
        .where('ownerId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
        .map((doc) => Book.fromMap(doc.data()! as Map<String, dynamic>, doc.id))
        .toList());
  }

  Future<void> updateBook(Book book) async {
    await booksCollection.doc(book.id).update(book.toMap());
  }

  Future<void> deleteBook(String bookId) async {
    await booksCollection.doc(bookId).delete();
  }

  // Swap Operations
  Future<String> createSwap(Swap swap) async {
    final docRef = swapsCollection.doc();
    final swapWithId = swap.copyWith(id: docRef.id);

    // Create swap
    await docRef.set(swapWithId.toMap());

    // Update book availability
    await booksCollection.doc(swap.bookId).update({
      'isAvailable': false,
      'currentSwapId': docRef.id,
    });

    return docRef.id;
  }

  Stream<List<Swap>> getSwapsForUser(String userId) {
    return swapsCollection
        .where('bookOwnerId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
        .map((doc) => Swap.fromMap(doc.data()! as Map<String, dynamic>, doc.id))
        .toList());
  }

  Stream<List<Swap>> getSwapRequestsForUser(String userId) {
    return swapsCollection
        .where('requesterId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
        .map((doc) => Swap.fromMap(doc.data()! as Map<String, dynamic>, doc.id))
        .toList());
  }

  Future<void> updateSwapStatus(String swapId, SwapStatus status) async {
    try {
      if (kDebugMode) {
        print('Updating swap $swapId to status: $status');
      }

      // First get the current swap data
      final swapDoc = await swapsCollection.doc(swapId).get();
      if (!swapDoc.exists) {
        if (kDebugMode) {
          if (kDebugMode) {
            print('Swap document does not exist: $swapId');
          }
        }
        return;
      }

      final swapData = swapDoc.data()! as Map<String, dynamic>;
      final bookId = swapData['bookId'] as String;

      // Update swap status
      await swapsCollection.doc(swapId).update({
        'status': status.toString().split('.').last,
        'updatedAt': DateTime.now().millisecondsSinceEpoch,
      });

      if (kDebugMode) {
        print('Swap status updated successfully');
      }

      // Handle different statuses
      if (status == SwapStatus.rejected || status == SwapStatus.completed) {
        // Make book available again
        await booksCollection.doc(bookId).update({
          'isAvailable': true,
          'currentSwapId': null,
        });
        if (kDebugMode) {

          print('Book $bookId made available again');
        }
      }

      if (status == SwapStatus.accepted) {
        // Make sure book is not available
        await booksCollection.doc(bookId).update({
          'isAvailable': false,
          'currentSwapId': swapId,
        });

        // Create chat for accepted swap
        await _createChatForSwap(swapId);
        if (kDebugMode) {
          print('Chat created for accepted swap');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error updating swap status: $e');
      }
      rethrow;
    }
  }

  Future<void> _createChatForSwap(String swapId) async {
    try {
      final swapDoc = await swapsCollection.doc(swapId).get();
      final swapData = swapDoc.data()! as Map<String, dynamic>;

      // Check if chat already exists
      final existingChat = await getChatBySwap(swapId);
      if (existingChat != null) {
        if (kDebugMode) {
          print('Chat already exists for swap: $swapId');
        }
        return;
      }

      // Create new chat
      final chat = Chat(
        id: '',
        participant1: swapData['bookOwnerId'] as String,
        participant2: swapData['requesterId'] as String,
        participant1Name: swapData['bookOwnerName'] as String,
        participant2Name: swapData['requesterName'] as String,
        swapId: swapId,
        createdAt: DateTime.now(),
        participants: [swapData['bookOwnerId'] as String, swapData['requesterId'] as String],
      );

      final chatId = await createChat(chat);
      if (kDebugMode) {
        print('Chat created successfully with ID: $chatId');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error creating chat: $e');
      }
      rethrow;
    }
  }

  // Chat Operations
  Future<String> createChat(Chat chat) async {
    final docRef = chatsCollection.doc();
    final chatWithId = chat.copyWith(id: docRef.id);
    await docRef.set(chatWithId.toMap());
    return docRef.id;
  }

  Future<Chat?> getChatBySwap(String swapId) async {
    final query = await chatsCollection.where('swapId', isEqualTo: swapId).get();
    if (query.docs.isNotEmpty) {
      return Chat.fromMap(query.docs.first.data()! as Map<String, dynamic>, query.docs.first.id);
    }
    return null;
  }

  Stream<List<Chat>> getUserChats(String userId) {
    return chatsCollection
        .where('participants', arrayContains: userId)
        .orderBy('lastMessageTime', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
        .map((doc) => Chat.fromMap(doc.data()! as Map<String, dynamic>, doc.id))
        .toList());
  }

  Stream<List<Message>> getChatMessages(String chatId) {
    return messagesCollection
        .where('chatId', isEqualTo: chatId)
        .orderBy('timestamp', descending: false)
        .snapshots()
        .map((snapshot) => snapshot.docs
        .map((doc) => Message.fromMap(doc.data()! as Map<String, dynamic>, doc.id))
        .toList());
  }

  Future<void> sendMessage(Message message) async {
    final docRef = messagesCollection.doc();
    final messageWithId = message.copyWith(id: docRef.id);
    await docRef.set(messageWithId.toMap());

    // Update chat last message
    await chatsCollection.doc(message.chatId).update({
      'lastMessage': message.content,
      'lastMessageTime': message.timestamp.millisecondsSinceEpoch,
    });
  }
}