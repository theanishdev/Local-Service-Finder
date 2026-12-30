import 'package:flutter/material.dart';
import '../models/booking.dart';
import '../models/provider.dart';
import '../services/storage_service.dart';
import '../services/mock_data_service.dart';
import '../utils/app_theme.dart';
import '../utils/animations.dart';
import '../widgets/glass_widgets.dart';

class BookingsScreen extends StatefulWidget {
  const BookingsScreen({super.key});

  @override
  State<BookingsScreen> createState() => _BookingsScreenState();
}

class _BookingsScreenState extends State<BookingsScreen> {
  List<Booking> _bookings = [];

  @override
  void initState() {
    super.initState();
    _loadBookings();
  }

  Future<void> _loadBookings() async {
    final storage = StorageService.instance;
    await storage.init();
    final username = storage.getCurrentUser();
    final user = storage.getUser(username ?? '');
    if (user != null) {
      final bookings = storage.getBookingsForUser(user.id);
      setState(() => _bookings = bookings);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: RefreshIndicator(
        onRefresh: _loadBookings,
        child: _bookings.isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.calendar_month_outlined, size: 64, color: AppTheme.textHint),
                    const SizedBox(height: 16),
                    const Text(
                      'No bookings yet',
                      style: TextStyle(color: AppTheme.textPrimary, fontSize: 18),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Book a service to see it here',
                      style: TextStyle(color: AppTheme.textSecondary),
                    ),
                  ],
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.all(20),
                itemCount: _bookings.length,
                itemBuilder: (context, index) {
                  final booking = _bookings[index];
                  final provider = MockDataService.getProviderById(booking.providerId);
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: GlassCard(
                      onTap: () {
                        Navigator.of(context).push(
                          AppRoutes.fadeSlideRoute(
                            BookingDetailScreen(booking: booking, provider: provider),
                          ),
                        );
                      },
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 28,
                            backgroundColor: AppTheme.glassSurface,
                            backgroundImage: provider != null
                                ? NetworkImage(provider.avatarUrl)
                                : null,
                            child: provider == null
                                ? const Icon(Icons.person, color: AppTheme.textHint)
                                : null,
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      provider?.name ?? 'Provider',
                                      style: const TextStyle(
                                        color: AppTheme.textPrimary,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    StatusIndicator(status: booking.status, size: 10),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${booking.serviceType.emoji} ${booking.serviceType.label}',
                                  style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${booking.bookingDate.day}/${booking.bookingDate.month}/${booking.bookingDate.year} • ${booking.timeSlot}',
                                  style: const TextStyle(color: AppTheme.textHint, fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            booking.status.label,
                            style: TextStyle(
                              color: _getStatusColor(booking.status),
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }

  Color _getStatusColor(BookingStatus status) {
    switch (status) {
      case BookingStatus.requested:
        return AppTheme.primaryCyan;
      case BookingStatus.accepted:
        return AppTheme.primaryTeal;
      case BookingStatus.onTheWay:
        return AppTheme.primaryTeal;
      case BookingStatus.completed:
        return AppTheme.successGreen;
      case BookingStatus.cancelled:
        return AppTheme.errorRed;
    }
  }
}

class BookingDetailScreen extends StatefulWidget {
  final Booking booking;
  final ServiceProvider? provider;
  const BookingDetailScreen({super.key, required this.booking, this.provider});

  @override
  State<BookingDetailScreen> createState() => _BookingDetailScreenState();
}

class _BookingDetailScreenState extends State<BookingDetailScreen> {
  late Booking _booking;

  @override
  void initState() {
    super.initState();
    _booking = widget.booking;
  }

  Future<void> _updateStatus(BookingStatus newStatus) async {
    final storage = StorageService.instance;
    await storage.init();
    _booking = _booking.copyWith(status: newStatus, updatedAt: DateTime.now());
    await storage.updateBooking(_booking);
    setState(() {});
  }

  Future<void> _completeBooking(PaymentMethod payment, int rating, String review) async {
    final storage = StorageService.instance;
    await storage.init();
    _booking = _booking.copyWith(
      status: BookingStatus.completed,
      paymentMethod: payment,
      rating: rating,
      review: review,
      updatedAt: DateTime.now(),
    );
    await storage.updateBooking(_booking);
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Service completed! Thank you for your review.')),
    );
  }

  void _showCompleteDialog() {
    PaymentMethod? selectedPayment;
    int? selectedRating;
    final reviewCtrl = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => GlassBottomSheet(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Complete Service',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppTheme.textPrimary),
              ),
              const SizedBox(height: 20),
              const Text(
                'Payment Method',
                style: TextStyle(color: AppTheme.textSecondary, fontSize: 13, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: PaymentMethod.values.map((pm) {
                  final isSelected = selectedPayment == pm;
                  return GestureDetector(
                    onTap: () => setState(() => selectedPayment = pm),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                        color: isSelected ? AppTheme.primaryTeal.withValues(alpha: 0.2) : AppTheme.glassSurface,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isSelected ? AppTheme.primaryTeal : AppTheme.glassBorder,
                        ),
                      ),
                      child: Text(
                        '${pm.emoji} ${pm.label}',
                        style: TextStyle(
                          color: isSelected ? AppTheme.primaryTeal : AppTheme.textPrimary,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
              const Text(
                'Rate Your Experience',
                style: TextStyle(color: AppTheme.textSecondary, fontSize: 13, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  return GestureDetector(
                    onTap: () => setState(() => selectedRating = index + 1),
                    child: Icon(
                      Icons.star_rounded,
                      size: 32,
                      color: selectedRating != null && index < selectedRating!
                          ? AppTheme.accentAmber
                          : AppTheme.textHint,
                    ),
                  );
                }),
              ),
              const SizedBox(height: 20),
              GlassInputField(
                controller: reviewCtrl,
                label: 'Review (Optional)',
                hint: 'Share your experience...',
                maxLines: 3,
              ),
              const SizedBox(height: 20),
              GlassButton(
                fullWidth: true,
                onPressed: selectedPayment != null && selectedRating != null
                    ? () {
                        _completeBooking(selectedPayment!, selectedRating!, reviewCtrl.text);
                        Navigator.pop(context);
                      }
                    : null,
                child: const Text('Submit & Complete'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showTracking() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => GlassBottomSheet(
        maxHeight: 0.7,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Service Tracking',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppTheme.textPrimary),
            ),
            const SizedBox(height: 20),
            ...BookingStatus.values.map((status) {
              final isActive = _booking.status.index >= status.index;
              final isCurrent = _booking.status == status;
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Row(
                  children: [
                    StatusIndicator(status: status, size: 16),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            status.label,
                            style: TextStyle(
                              color: isActive ? AppTheme.textPrimary : AppTheme.textHint,
                              fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
                            ),
                          ),
                          Text(
                            _getStatusTime(status),
                            style: const TextStyle(color: AppTheme.textHint, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  String _getStatusTime(BookingStatus status) {
    switch (status) {
      case BookingStatus.requested:
        return 'Requested at ${_booking.createdAt.hour}:${_booking.createdAt.minute.toString().padLeft(2, '0')}';
      case BookingStatus.accepted:
        return _booking.updatedAt != null
            ? 'Accepted at ${_booking.updatedAt!.hour}:${_booking.updatedAt!.minute.toString().padLeft(2, '0')}'
            : 'Pending acceptance';
      case BookingStatus.onTheWay:
        return 'En route to your location';
      case BookingStatus.completed:
        return _booking.updatedAt != null
            ? 'Completed at ${_booking.updatedAt!.hour}:${_booking.updatedAt!.minute.toString().padLeft(2, '0')}'
            : 'Completed';
      case BookingStatus.cancelled:
        return 'Cancelled';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppGradients.background),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_rounded, color: AppTheme.textPrimary),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const Text(
                      'Booking Details',
                      style: TextStyle(color: AppTheme.textPrimary, fontSize: 18, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GlassCard(
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 32,
                              backgroundImage: widget.provider != null
                                  ? NetworkImage(widget.provider!.avatarUrl)
                                  : null,
                              backgroundColor: AppTheme.glassSurface,
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.provider?.name ?? 'Provider',
                                    style: const TextStyle(
                                      color: AppTheme.textPrimary,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    '${_booking.serviceType.emoji} ${_booking.serviceType.label}',
                                    style: const TextStyle(color: AppTheme.textSecondary),
                                  ),
                                  Row(
                                    children: [
                                      StatusIndicator(status: _booking.status, size: 10),
                                      const SizedBox(width: 8),
                                      Text(
                                        _booking.status.label,
                                        style: TextStyle(
                                          color: _getStatusColor(_booking.status),
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      GlassCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Service Details',
                              style: TextStyle(color: AppTheme.textPrimary, fontSize: 16, fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 12),
                            _detailRow('Date', '${_booking.bookingDate.day}/${_booking.bookingDate.month}/${_booking.bookingDate.year}'),
                            _detailRow('Time Slot', _booking.timeSlot),
                            _detailRow('Address', _booking.address),
                            _detailRow('Service', '${_booking.serviceType.emoji} ${_booking.serviceType.label}'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      if (_booking.status != BookingStatus.completed && _booking.status != BookingStatus.cancelled) ...[
                        Row(
                          children: [
                            Expanded(
                              child: GlassButton(
                                fullWidth: true,
                                gradient: const LinearGradient(colors: [AppTheme.successGreen, Color(0xFF16A34A)]),
                                onPressed: () {
                                  if (_booking.status == BookingStatus.requested) {
                                    _updateStatus(BookingStatus.accepted);
                                  } else if (_booking.status == BookingStatus.accepted) {
                                    _updateStatus(BookingStatus.onTheWay);
                                  } else if (_booking.status == BookingStatus.onTheWay) {
                                    _showCompleteDialog();
                                  }
                                },
                                child: Text(_getNextActionLabel()),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: GlassButton(
                                fullWidth: true,
                                gradient: const LinearGradient(colors: [AppTheme.errorRed, Color(0xFFDC2626)]),
                                onPressed: () {
                                  _updateStatus(BookingStatus.cancelled);
                                },
                                child: const Text('Cancel'),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        GlassButton(
                          fullWidth: true,
                          onPressed: _showTracking,
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.location_on_rounded, size: 18),
                              SizedBox(width: 8),
                              Text('Track Service'),
                            ],
                          ),
                        ),
                      ] else if (_booking.status == BookingStatus.completed) ...[
                        GlassCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Completion Details',
                                style: TextStyle(color: AppTheme.textPrimary, fontSize: 16, fontWeight: FontWeight.w600),
                              ),
                              const SizedBox(height: 12),
                              _detailRow('Payment', '${_booking.paymentMethod?.emoji ?? ''} ${_booking.paymentMethod?.label ?? 'N/A'}'),
                              _detailRow('Rating', '${'⭐' * (_booking.rating ?? 0)}'),
                              _detailRow('Review', _booking.review ?? 'No review'),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getStatusColor(BookingStatus status) {
    switch (status) {
      case BookingStatus.requested:
        return AppTheme.primaryCyan;
      case BookingStatus.accepted:
        return AppTheme.primaryTeal;
      case BookingStatus.onTheWay:
        return AppTheme.primaryTeal;
      case BookingStatus.completed:
        return AppTheme.successGreen;
      case BookingStatus.cancelled:
        return AppTheme.errorRed;
    }
  }

  String _getNextActionLabel() {
    switch (_booking.status) {
      case BookingStatus.requested:
        return 'Accept Booking';
      case BookingStatus.accepted:
        return 'Start Service';
      case BookingStatus.onTheWay:
        return 'Complete Service';
      default:
        return 'Action';
    }
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              label,
              style: const TextStyle(color: AppTheme.textSecondary, fontSize: 14),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(color: AppTheme.textPrimary, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}