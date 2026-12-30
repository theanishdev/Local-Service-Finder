import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/storage_service.dart';
import '../utils/app_theme.dart';
import '../widgets/glass_widgets.dart';
import 'splash_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  User? _user;
  int _totalBookings = 0;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final storage = StorageService.instance;
    await storage.init();
    final username = storage.getCurrentUser();
    if (username != null) {
      final user = storage.getUser(username);
      if (user != null) {
        final bookings = storage.getBookingsForUser(user.id);
        setState(() {
          _user = user;
          _totalBookings = bookings.length;
        });
      }
    }
  }

  Future<void> _logout() async {
    final storage = StorageService.instance;
    await storage.clearCurrentUser();
    if (mounted) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const AuthChoiceScreen()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Profile',
              style: TextStyle(
                color: AppTheme.textPrimary,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            if (_user != null) ...[
              GlassCard(
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: AppTheme.glassSurface,
                      child: Text(
                        _user!.username.substring(0, 1).toUpperCase(),
                        style: const TextStyle(
                          color: AppTheme.textPrimary,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _user!.username,
                            style: const TextStyle(
                              color: AppTheme.textPrimary,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Member since ${_user!.createdAt.day}/${_user!.createdAt.month}/${_user!.createdAt.year}',
                            style: const TextStyle(color: AppTheme.textHint, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Account Information',
                      style: TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _infoRow('Username', _user!.username, Icons.person_outline_rounded),
                    const Divider(color: AppTheme.glassBorder, height: 24),
                    _infoRow('Email', _user!.email, Icons.email_outlined, badge: _user!.isEmailVerified ? 'Verified' : null),
                    const Divider(color: AppTheme.glassBorder, height: 24),
                    _infoRow('Phone', '${_user!.countryCode} ${_user!.phone}', Icons.phone_outlined, badge: _user!.isPhoneVerified ? 'Verified' : null),
                    const Divider(color: AppTheme.glassBorder, height: 24),
                    _infoRow('Total Bookings', '$_totalBookings', Icons.calendar_month_outlined),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              GlassButton(
                fullWidth: true,
                gradient: const LinearGradient(colors: [AppTheme.errorRed, Color(0xFFDC2626)]),
                onPressed: _logout,
                child: const Text('Logout'),
              ),
            ] else ...[
              const Center(
                child: CircularProgressIndicator(),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value, IconData icon, {String? badge}) {
    return Row(
      children: [
        Icon(icon, color: AppTheme.textSecondary, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(color: AppTheme.textHint, fontSize: 12),
              ),
              Text(
                value,
                style: const TextStyle(color: AppTheme.textPrimary, fontSize: 15, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
        if (badge != null)
          GlassBadge(text: badge, color: AppTheme.successGreen),
      ],
    );
  }
}
