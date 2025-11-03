import 'package:flutter/foundation.dart';
import '../services/firestore_service.dart';
import '../models/swap_model.dart';

class SwapProvider with ChangeNotifier {
  final FirestoreService _firestoreService;
  String? _currentUserId;

  List<Swap> _receivedSwaps = [];
  List<Swap> _sentSwaps = [];
  bool _isLoading = false;
  String? _error;
  bool _isInitialized = false;

  SwapProvider(this._firestoreService);

  List<Swap> get receivedSwaps => _receivedSwaps;
  List<Swap> get sentSwaps => _sentSwaps;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> initialize(String userId) async {
    if (_isInitialized) return;

    _isLoading = true;
    _isInitialized = true;
    _currentUserId = userId;
    notifyListeners();

    try {
      // Listen to received swaps (where user is book owner)
      _firestoreService.getSwapsForUser(userId).listen((swaps) {
        _receivedSwaps = swaps;
        _isLoading = false;
        notifyListeners();
      }, onError: (error) {
        _error = error.toString();
        _isLoading = false;
        notifyListeners();
      });

      // Listen to sent swaps (where user is requester)
      _firestoreService.getSwapRequestsForUser(userId).listen((swaps) {
        _sentSwaps = swaps;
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

  Future<void> createSwap({
    required String bookId,
    required String bookTitle,
    required String bookOwnerId,
    required String bookOwnerName,
    required String requesterName,
  }) async {
    if (_currentUserId == null) {
      throw Exception('User not initialized');
    }

    _isLoading = true;
    notifyListeners();

    try {
      final swap = Swap(
        id: '',
        bookId: bookId,
        bookTitle: bookTitle,
        bookOwnerId: bookOwnerId,
        bookOwnerName: bookOwnerName,
        requesterId: _currentUserId!,
        requesterName: requesterName,
        status: SwapStatus.pending,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await _firestoreService.createSwap(swap);

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  Future<void> updateSwapStatus(String swapId, SwapStatus status) async {
    _isLoading = true;
    notifyListeners();

    try {
      if (kDebugMode) {
        print('SwapProvider: Updating swap $swapId to $status');
      }
      await _firestoreService.updateSwapStatus(swapId, status);

      // Update local state immediately
      _updateLocalSwapStatus(swapId, status);

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  void _updateLocalSwapStatus(String swapId, SwapStatus status) {
    // Update in received swaps
    final receivedIndex = _receivedSwaps.indexWhere((swap) => swap.id == swapId);
    if (receivedIndex != -1) {
      _receivedSwaps[receivedIndex] = _receivedSwaps[receivedIndex].copyWith(
        status: status,
        updatedAt: DateTime.now(),
      );
    }

    // Update in sent swaps
    final sentIndex = _sentSwaps.indexWhere((swap) => swap.id == swapId);
    if (sentIndex != -1) {
      _sentSwaps[sentIndex] = _sentSwaps[sentIndex].copyWith(
        status: status,
        updatedAt: DateTime.now(),
      );
    }
  }

  Swap? getSwapById(String swapId) {
    try {
      final receivedSwap = _receivedSwaps.firstWhere((swap) => swap.id == swapId);
      return receivedSwap;
    } catch (e) {
      // Not found in received swaps
    }

    try {
      final sentSwap = _sentSwaps.firstWhere((swap) => swap.id == swapId);
      return sentSwap;
    } catch (e) {
      // Not found in sent swaps
    }

    return null;
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}