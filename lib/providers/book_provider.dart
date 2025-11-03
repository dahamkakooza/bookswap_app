import 'package:flutter/material.dart';
import '../services/firestore_service.dart';
import '../models/book_model.dart';

class BookProvider with ChangeNotifier {
  final FirestoreService _firestoreService;

  List<Book> _books = [];
  List<Book> _myBooks = [];
  bool _isLoading = false;
  String? _error;

  BookProvider(this._firestoreService);

  List<Book> get books => _books;
  List<Book> get myBooks => _myBooks;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> initialize(String userId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _firestoreService.getBooksStream().listen((books) {
        _books = books;
        _myBooks = books.where((book) => book.ownerId == userId).toList();
        _isLoading = false;
        notifyListeners();
      }, onError: (error) {
        _error = error.toString();
        _isLoading = false;
        notifyListeners();
      });
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<String> addBook(Book book) async {
    _isLoading = true;
    notifyListeners();

    try {
      final bookId = await _firestoreService.addBook(book);
      _isLoading = false;
      notifyListeners();
      return bookId;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  Future<void> updateBook(Book book) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _firestoreService.updateBook(book);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  Future<void> deleteBook(Book book) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _firestoreService.deleteBook(book.id!);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}