import 'package:uuid/uuid.dart';
import 'provider.dart';

enum BookingStatus {
  requested('Requested', '📋'),
  accepted('Accepted', '✅'),
  onTheWay('On the Way', '🚗'),
  completed('Completed', '🎉'),
  cancelled('Cancelled', '❌');

  final String label;
  final String emoji;
  const BookingStatus(this.label, this.emoji);
}

enum PaymentMethod {
  upi('UPI', '📱'),
  cash('Cash', '💵'),
  card('Card', '💳');

  final String label;
  final String emoji;
  const PaymentMethod(this.label, this.emoji);
}

class Booking {
  final String id;
  final String userId;
  final String providerId;
  final ServiceCategory serviceType;
  final DateTime bookingDate;
  final String timeSlot;
  final String address;
  final BookingStatus status;
  final PaymentMethod? paymentMethod;
  final int? rating;
  final String? review;
  final DateTime createdAt;
  final DateTime? updatedAt;

  Booking({
    String? id,
    required this.userId,
    required this.providerId,
    required this.serviceType,
    required this.bookingDate,
    required this.timeSlot,
    required this.address,
    this.status = BookingStatus.requested,
    this.paymentMethod,
    this.rating,
    this.review,
    DateTime? createdAt,
    this.updatedAt,
  }) : id = id ?? const Uuid().v4(),
       createdAt = createdAt ?? DateTime.now();

  Booking copyWith({
    BookingStatus? status,
    PaymentMethod? paymentMethod,
    int? rating,
    String? review,
    DateTime? updatedAt,
  }) {
    return Booking(
      id: id,
      userId: userId,
      providerId: providerId,
      serviceType: serviceType,
      bookingDate: bookingDate,
      timeSlot: timeSlot,
      address: address,
      status: status ?? this.status,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      rating: rating ?? this.rating,
      review: review ?? this.review,
      createdAt: createdAt,
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }

  factory Booking.fromJson(Map<String, dynamic> json) {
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