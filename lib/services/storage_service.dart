import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import '../models/booking.dart';
import '../models/provider.dart';

class StorageService {
  static const String _usersKey = 'users';
  static const String _bookingsKey = 'bookings';
  static const String _currentUserKey = 'current_user';
  static const String _isFirstLaunchKey = 'is_first_launch';

  static StorageService? _instance;
  static StorageService get instance => _instance ??= StorageService._();
  StorageService._();

  SharedPreferences? _prefs;
  Map<String, User> _usersCache = {};
  List<Booking> _bookingsCache = [];
  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;
    _prefs = await SharedPreferences.getInstance();
    await _loadUsers();
    await _loadBookings();
    await _seedDefaultUsersIfNeeded();
    _initialized = true;
  }

  Future<void> _loadUsers() async {
    final usersJson = _prefs?.getString(_usersKey);
    if (usersJson != null) {
      final List<dynamic> usersList = jsonDecode(usersJson);
      _usersCache = {
        for (var u in usersList) User.fromJson(u).username: User.fromJson(u)
      };
    }
  }

  Future<void> _saveUsers() async {
    final usersList = _usersCache.values.map((u) => u.toJson()).toList();
    await _prefs?.setString(_usersKey, jsonEncode(usersList));
  }

  Future<void> _loadBookings() async {
    final bookingsJson = _prefs?.getString(_bookingsKey);
    if (bookingsJson != null) {
      final List<dynamic> bookingsList = jsonDecode(bookingsJson);
      _bookingsCache = bookingsList.map((b) => Booking.fromJson(b)).toList();
    }
  }

  Future<void> _saveBookings() async {
    final bookingsList = _bookingsCache.map((b) => b.toJson()).toList();
    await _prefs?.setString(_bookingsKey, jsonEncode(bookingsList));
  }

  Future<void> _seedDefaultUsersIfNeeded() async {
    final isFirstLaunch = _prefs?.getBool(_isFirstLaunchKey) ?? true;
    if (isFirstLaunch) {
      // Default user 1 - credentials shown on login screen
      final user1 = User(
        username: 'demouser025',
        email: 'demo@helpnearby.com',
        phone: '9876543210',
        countryCode: '+91',
        password: '7877@Anish',
        isEmailVerified: true,
        isPhoneVerified: true,
      );

      // Default user 2 - hidden credentials
      final user2 = User(
        username: 'anishsain025',
        email: 'anish@helpnearby.com',
        phone: '9123456780',
        countryCode: '+91',
        password: '9649@Anish',
        isEmailVerified: true,
        isPhoneVerified: true,
      );

      _usersCache[user1.username] = user1;
      _usersCache[user2.username] = user2;
      await _saveUsers();
      await _prefs?.setBool(_isFirstLaunchKey, false);
    }
  }

  // User operations
  User? getUser(String username) => _usersCache[username];

  bool userExists(String username) => _usersCache.containsKey(username);

  Future<bool> registerUser(User user) async {
    if (_usersCache.containsKey(user.username)) return false;
    _usersCache[user.username] = user;
    await _saveUsers();
    return true;
  }

  Future<bool> updateUser(User user) async {
    if (!_usersCache.containsKey(user.username)) return false;
    _usersCache[user.username] = user;
    await _saveUsers();
    return true;
  }

  Future<void> setCurrentUser(String username) async {
    await _prefs?.setString(_currentUserKey, username);
  }

  String? getCurrentUser() => _prefs?.getString(_currentUserKey);

  Future<void> clearCurrentUser() async {
    await _prefs?.remove(_currentUserKey);
  }

  // Booking operations
  List<Booking> getBookingsForUser(String userId) {
    return _bookingsCache.where((b) => b.userId == userId).toList();
  }

  Future<void> addBooking(Booking booking) async {
    _bookingsCache.add(booking);
    await _saveBookings();
  }

  Future<void> updateBooking(Booking booking) async {
    final index = _bookingsCache.indexWhere((b) => b.id == booking.id);
    if (index != -1) {
      _bookingsCache[index] = booking;
      await _saveBookings();
    }
  }

  Booking? getBooking(String bookingId) {
    try {
      return _bookingsCache.firstWhere((b) => b.id == bookingId);
    } catch (_) {
      return null;
    }
  }
}

// Extension to add toJson for Booking
extension BookingJson on Booking {
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'providerId': providerId,
      'serviceType': serviceType.name,
      'bookingDate': bookingDate.toIso8601String(),
      'timeSlot': timeSlot,
      'address': address,
      'status': status.name,
      'paymentMethod': paymentMethod?.name,
      'rating': rating,
      'review': review,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  static Booking fromJson(Map<String, dynamic> json) {
    return Booking(
      id: json['id'],
      userId: json['userId'],
      providerId: json['providerId'],
      serviceType: ServiceCategory.values.firstWhere(
        (e) => e.name == json['serviceType'],
      ),
      bookingDate: DateTime.parse(json['bookingDate']),
      timeSlot: json['timeSlot'],
      address: json['address'],
      status: BookingStatus.values.firstWhere(
        (e) => e.name == json['status'],
      ),
      paymentMethod: json['paymentMethod'] != null
          ? PaymentMethod.values.firstWhere((e) => e.name == json['paymentMethod'])
          : null,
      rating: json['rating'],
      review: json['review'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
    );
  }
}