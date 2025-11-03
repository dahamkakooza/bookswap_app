// import 'package:cloud_firestore/cloud_firestore.dart';

enum SwapStatus {
  pending,
  accepted,
  rejected,
  completed,
}

class Swap {
  final String id;
  final String bookId;
  final String bookTitle;
  final String bookOwnerId;
  final String bookOwnerName;
  final String requesterId;
  final String requesterName;
  final SwapStatus status;
  final DateTime createdAt;
  final DateTime updatedAt;

  Swap({
    required this.id,
    required this.bookId,
    required this.bookTitle,
    required this.bookOwnerId,
    required this.bookOwnerName,
    required this.requesterId,
    required this.requesterName,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'bookId': bookId,
      'bookTitle': bookTitle,
      'bookOwnerId': bookOwnerId,
      'bookOwnerName': bookOwnerName,
      'requesterId': requesterId,
      'requesterName': requesterName,
      'status': status.toString().split('.').last,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'updatedAt': updatedAt.millisecondsSinceEpoch,
    };
  }

  static Swap fromMap(Map<String, dynamic> map, String id) {
    return Swap(
      id: id,
      bookId: map['bookId'] as String,
      bookTitle: map['bookTitle'] as String,
      bookOwnerId: map['bookOwnerId'] as String,
      bookOwnerName: map['bookOwnerName'] as String,
      requesterId: map['requesterId'] as String,
      requesterName: map['requesterName'] as String,
      status: SwapStatus.values.firstWhere(
            (e) => e.toString().split('.').last == map['status'],
        orElse: () => SwapStatus.pending,
      ),
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt'] as int),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(map['updatedAt'] as int),
    );
  }

  Swap copyWith({
    String? id,
    String? bookId,
    String? bookTitle,
    String? bookOwnerId,
    String? bookOwnerName,
    String? requesterId,
    String? requesterName,
    SwapStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Swap(
      id: id ?? this.id,
      bookId: bookId ?? this.bookId,
      bookTitle: bookTitle ?? this.bookTitle,
      bookOwnerId: bookOwnerId ?? this.bookOwnerId,
      bookOwnerName: bookOwnerName ?? this.bookOwnerName,
      requesterId: requesterId ?? this.requesterId,
      requesterName: requesterName ?? this.requesterName,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  String toString() {
    return 'Swap(id: $id, bookTitle: $bookTitle, status: $status)';
  }
}