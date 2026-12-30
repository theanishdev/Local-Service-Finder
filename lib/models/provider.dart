import 'package:uuid/uuid.dart';

enum ServiceCategory {
  electrician('Electrician', '⚡'),
  plumber('Plumber', '🔧'),
  acRepair('AC Repair', '❄️'),
  cleaning('Cleaning', '🧹'),
  mechanic('Mechanic', '🔩'),
  medical('Medical', '🏥');

  final String label;
  final String emoji;
  const ServiceCategory(this.label, this.emoji);
}

class ServiceProvider {
  final String id;
  final String name;
  final String avatarUrl;
  final ServiceCategory category;
  final double rating;
  final int reviewCount;
  final double distanceKm;
  final int startingPrice;
  final String bio;
  final List<String> services;
  final List<Review> reviews;
  final String phone;
  final bool isAvailable;

  ServiceProvider({
    String? id,
    required this.name,
    required this.avatarUrl,
    required this.category,
    required this.rating,
    required this.reviewCount,
    required this.distanceKm,
    required this.startingPrice,
    required this.bio,
    required this.services,
    required this.reviews,
    required this.phone,
    this.isAvailable = true,
  }) : id = id ?? const Uuid().v4();
}

class Review {
  final String id;
  final String userName;
  final int rating;
  final String comment;
  final DateTime date;

  Review({
    String? id,
    required this.userName,
    required this.rating,
    required this.comment,
    DateTime? date,
  }) : id = id ?? const Uuid().v4(),
       date = date ?? DateTime.now();
}