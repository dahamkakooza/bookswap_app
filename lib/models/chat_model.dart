
// import 'package:cloud_firestore/cloud_firestore.dart';

class Chat {
  final String id;
  final String participant1;
  final String participant2;
  final String participant1Name;
  final String participant2Name;
  final String swapId;
  final DateTime createdAt;
  final String? lastMessage;
  final DateTime? lastMessageTime;
  final List<String> participants;

  Chat({
    required this.id,
    required this.participant1,
    required this.participant2,
    required this.participant1Name,
    required this.participant2Name,
    required this.swapId,
    required this.createdAt,
    this.lastMessage,
    this.lastMessageTime,
    required this.participants,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'participant1': participant1,
      'participant2': participant2,
      'participant1Name': participant1Name,
      'participant2Name': participant2Name,
      'participants': participants,
      'swapId': swapId,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'lastMessage': lastMessage,
      'lastMessageTime': lastMessageTime?.millisecondsSinceEpoch,
    };
  }

  static Chat fromMap(Map<String, dynamic> map, String chatId) {
    return Chat(
      id: chatId,
      participant1: map['participant1'] as String,
      participant2: map['participant2'] as String,
      participant1Name: map['participant1Name'] as String,
      participant2Name: map['participant2Name'] as String,
      swapId: map['swapId'] as String,
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt'] as int),
      lastMessage: map['lastMessage'] as String?,
      lastMessageTime: map['lastMessageTime'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['lastMessageTime'] as int)
          : null,
      participants: List<String>.from(map['participants'] as List),
    );
  }

  Chat copyWith({
    String? id,
    String? participant1,
    String? participant2,
    String? participant1Name,
    String? participant2Name,
    String? swapId,
    DateTime? createdAt,
    String? lastMessage,
    DateTime? lastMessageTime,
    List<String>? participants,
  }) {
    return Chat(
      id: id ?? this.id,
      participant1: participant1 ?? this.participant1,
      participant2: participant2 ?? this.participant2,
      participant1Name: participant1Name ?? this.participant1Name,
      participant2Name: participant2Name ?? this.participant2Name,
      swapId: swapId ?? this.swapId,
      createdAt: createdAt ?? this.createdAt,
      lastMessage: lastMessage ?? this.lastMessage,
      lastMessageTime: lastMessageTime ?? this.lastMessageTime,
      participants: participants ?? this.participants,
    );
  }

  // Helper method to get the other participant's ID
  String getOtherParticipant(String currentUserId) {
    return participant1 == currentUserId ? participant2 : participant1;
  }

  // Helper method to get the other participant's name
  String getOtherParticipantName(String currentUserId) {
    return participant1 == currentUserId ? participant2Name : participant1Name;
  }
}