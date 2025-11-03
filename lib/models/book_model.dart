class Book {
  final String? id;
  final String title;
  final String author;
  final String condition;
  final String description;
  final String ownerId;
  final String ownerName;
  final String? imageUrl;
  final DateTime createdAt;
  final bool isAvailable;
  final String? currentSwapId;

  Book({
    this.id,
    required this.title,
    required this.author,
    required this.condition,
    required this.description,
    required this.ownerId,
    required this.ownerName,
    this.imageUrl,
    required this.createdAt,
    this.isAvailable = true,
    this.currentSwapId,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'author': author,
      'condition': condition,
      'description': description,
      'ownerId': ownerId,
      'ownerName': ownerName,
      'imageUrl': imageUrl,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'isAvailable': isAvailable,
      'currentSwapId': currentSwapId,
    };
  }

  static Book fromMap(Map<String, dynamic> map, String id) {
    return Book(
      id: id,
      title: map['title'],
      author: map['author'],
      condition: map['condition'],
      description: map['description'],
      ownerId: map['ownerId'],
      ownerName: map['ownerName'],
      imageUrl: map['imageUrl'],
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt']),
      isAvailable: map['isAvailable'] ?? true,
      currentSwapId: map['currentSwapId'],
    );
  }

  Book copyWith({
    String? id,
    String? title,
    String? author,
    String? condition,
    String? description,
    String? ownerId,
    String? ownerName,
    String? imageUrl,
    DateTime? createdAt,
    bool? isAvailable,
    String? currentSwapId,
  }) {
    return Book(
      id: id ?? this.id,
      title: title ?? this.title,
      author: author ?? this.author,
      condition: condition ?? this.condition,
      description: description ?? this.description,
      ownerId: ownerId ?? this.ownerId,
      ownerName: ownerName ?? this.ownerName,
      imageUrl: imageUrl ?? this.imageUrl,
      createdAt: createdAt ?? this.createdAt,
      isAvailable: isAvailable ?? this.isAvailable,
      currentSwapId: currentSwapId ?? this.currentSwapId,
    );
  }
}