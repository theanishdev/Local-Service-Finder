import 'package:flutter/foundation.dart';
import '../models/user.dart';
import '../models/provider.dart';
import '../models/booking.dart';
import '../services/storage_service.dart';
import '../services/mock_data_service.dart';

class AppState extends ChangeNotifier {
  User? _currentUser;
  List<ServiceProvider> _providers = [];
  List<Booking> _bookings = [];

  User? get currentUser => _currentUser;
  List<ServiceProvider> get providers => _providers;
  List<Booking> get bookings => _bookings;

  Future<void> loadInitialData() async {
    final storage = StorageService.instance;
    await storage.init();
    final username = storage.getCurrentUser();
    if (username != null) {
      _currentUser = storage.getUser(username);
    }
    _providers = MockDataService.getProviders();
    if (_currentUser != null) {
      _bookings = storage.getBookingsForUser(_currentUser!.id);
    }
    notifyListeners();
  }

  Future<void> login(String username) async {
    final storage = StorageService.instance;
    await storage.init();
    _currentUser = storage.getUser(username);
    await storage.setCurrentUser(username);
    _bookings = storage.getBookingsForUser(_currentUser!.id);
    notifyListeners();
  }

  Future<void> logout() async {
    final storage = StorageService.instance;
    await storage.clearCurrentUser();
    _currentUser = null;
    _bookings = [];
    notifyListeners();
  }

  Future<void> addBooking(Booking booking) async {
    final storage = StorageService.instance;
    await storage.addBooking(booking);
    if (_currentUser != null && booking.userId == _currentUser!.id) {
      _bookings.add(booking);
      notifyListeners();
    }
  }

  Future<void> updateBooking(Booking booking) async {
    final storage = StorageService.instance;
    await storage.updateBooking(booking);
    final index = _bookings.indexWhere((b) => b.id == booking.id);
    if (index != -1) {
      _bookings[index] = booking;
      notifyListeners();
    }
  }
}