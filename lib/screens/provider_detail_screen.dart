import 'package:flutter/material.dart';
import '../models/provider.dart';
import '../models/booking.dart';
import '../services/storage_service.dart';
import '../utils/app_theme.dart';
import '../utils/animations.dart';
import '../widgets/glass_widgets.dart';
import 'chat_screen.dart';

class ProviderDetailScreen extends StatefulWidget {
  final ServiceProvider provider;
  const ProviderDetailScreen({super.key, required this.provider});

  @override
  State<ProviderDetailScreen> createState() => _ProviderDetailScreenState();
}

class _ProviderDetailScreenState extends State<ProviderDetailScreen> {
  void _openBookingSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => BookingBottomSheet(provider: widget.provider),
    );
  }

  void _callProvider() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Call ${widget.provider.name}'),
        content: Text('Calling ${widget.provider.phone}...'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('End Call', style: TextStyle(color: AppTheme.errorRed)),
          ),
        ],
      ),
    );
  }

  void _chatProvider() {
    Navigator.of(context).push(
      AppRoutes.fadeSlideRoute(ChatScreen(provider: widget.provider)),
    );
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
                    const Spacer(),
                    const Text(
                      'Provider Profile',
                      style: TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    const SizedBox(width: 48),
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
                              radius: 40,
                              backgroundColor: AppTheme.glassSurface,
                              backgroundImage: NetworkImage(widget.provider.avatarUrl),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.provider.name,
                                    style: const TextStyle(
                                      color: AppTheme.textPrimary,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${widget.provider.category.emoji} ${widget.provider.category.label}',
                                    style: const TextStyle(
                                      color: AppTheme.primaryTeal,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    children: [
                                      const Icon(Icons.star_rounded, color: AppTheme.accentAmber, size: 18),
                                      const SizedBox(width: 4),
                                      Text(
                                        '${widget.provider.rating}',
                                        style: const TextStyle(
                                          color: AppTheme.textPrimary,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        ' (${widget.provider.reviewCount} reviews)',
                                        style: const TextStyle(color: AppTheme.textHint, fontSize: 12),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: GlassButton(
                              onPressed: _callProvider,
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.phone_rounded, size: 18),
                                  SizedBox(width: 8),
                                  Text('Call'),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: GlassButton(
                              onPressed: _chatProvider,
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.chat_bubble_rounded, size: 18),
                                  SizedBox(width: 8),
                                  Text('Chat'),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'About',
                        style: TextStyle(
                          color: AppTheme.textPrimary,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      GlassCard(
                        child: Text(
                          widget.provider.bio,
                          style: const TextStyle(color: AppTheme.textSecondary, height: 1.5),
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Services Offered',
                        style: TextStyle(
                          color: AppTheme.textPrimary,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: widget.provider.services.map((service) {
                          return GlassBadge(text: service, color: AppTheme.primaryTeal);
                        }).toList(),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Customer Reviews',
                        style: TextStyle(
                          color: AppTheme.textPrimary,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ...widget.provider.reviews.map((review) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: GlassCard(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      review.userName,
                                      style: const TextStyle(
                                        color: AppTheme.textPrimary,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Row(
                                      children: List.generate(
                                        review.rating,
                                        (_) => const Icon(Icons.star_rounded, color: AppTheme.accentAmber, size: 14),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  review.comment,
                                  style: const TextStyle(color: AppTheme.textSecondary),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: GlassButton(
                  fullWidth: true,
                  onPressed: _openBookingSheet,
                  child: Text('Book Now (₹${widget.provider.startingPrice} onwards)'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class BookingBottomSheet extends StatefulWidget {
  final ServiceProvider provider;
  const BookingBottomSheet({super.key, required this.provider});

  @override
  State<BookingBottomSheet> createState() => _BookingBottomSheetState();
}

class _BookingBottomSheetState extends State<BookingBottomSheet> {
  DateTime _selectedDate = DateTime.now().add(const Duration(days: 1));
  String _selectedTimeSlot = '10:00 AM - 12:00 PM';
  final _addressCtrl = TextEditingController(text: 'Flat 402, Sunshine Apartments, New Delhi');
  bool _isLoading = false;

  final List<String> _timeSlots = [
    '09:00 AM - 11:00 AM',
    '10:00 AM - 12:00 PM',
    '02:00 PM - 04:00 PM',
    '04:00 PM - 06:00 PM',
  ];

  Future<void> _confirmBooking() async {
    setState(() => _isLoading = true);
    final storage = StorageService.instance;
    await storage.init();
    final username = storage.getCurrentUser();
    final user = storage.getUser(username ?? '');
    if (user == null) return;

    final booking = Booking(
      userId: user.id,
      providerId: widget.provider.id,
      serviceType: widget.provider.category,
      bookingDate: _selectedDate,
      timeSlot: _selectedTimeSlot,
      address: _addressCtrl.text,
      status: BookingStatus.requested,
    );

    await storage.addBooking(booking);
    setState(() => _isLoading = false);
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Service booked successfully!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GlassBottomSheet(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Confirm Booking',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Service: ${widget.provider.category.label} with ${widget.provider.name}',
            style: const TextStyle(color: AppTheme.textSecondary, fontSize: 16),
          ),
          const SizedBox(height: 16),
          GlassInputField(
            controller: _addressCtrl,
            label: 'Service Address',
            hint: 'Enter your full address',
            maxLines: 2,
          ),
          const SizedBox(height: 16),
          const Text(
            'Select Time Slot',
            style: TextStyle(color: AppTheme.textSecondary, fontSize: 13, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            initialValue: _selectedTimeSlot,
            dropdownColor: AppTheme.backgroundStart,
            style: const TextStyle(color: AppTheme.textPrimary),
            decoration: InputDecoration(
              filled: true,
              fillColor: AppTheme.inputBackground,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: AppTheme.glassBorder),
              ),
            ),
            items: _timeSlots.map((slot) {
              return DropdownMenuItem(value: slot, child: Text(slot));
            }).toList(),
            onChanged: (v) => setState(() => _selectedTimeSlot = v!),
          ),
          const SizedBox(height: 24),
          GlassButton(
            fullWidth: true,
            onPressed: _isLoading ? null : _confirmBooking,
            isLoading: _isLoading,
            child: const Text('Confirm & Book'),
          ),
        ],
      ),
    );
  }
}
