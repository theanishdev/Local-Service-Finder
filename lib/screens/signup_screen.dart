import 'dart:async';
import 'package:flutter/material.dart';
import '../models/user.dart';
import '../models/country.dart';
import '../services/storage_service.dart';
import '../utils/app_theme.dart';
import '../utils/animations.dart';
import '../widgets/glass_widgets.dart';
import 'dashboard_screen.dart';

const String _validOtp = '112233';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _confirmPasswordCtrl = TextEditingController();
  final _otpEmailCtrl = TextEditingController();
  final _otpPhoneCtrl = TextEditingController();

  Country _selectedCountry = countries.firstWhere((c) => c.code == 'IN');
  bool _isEmailVerified = false;
  bool _isPhoneVerified = false;
  bool _showEmailOtp = false;
  bool _showPhoneOtp = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _isLoading = false;
  Timer? _timer;
  int _emailResendSeconds = 30;
  int _phoneResendSeconds = 30;

  @override
  void initState() {
    super.initState();
    _startEmailTimer();
    _startPhoneTimer();
  }

  void _startEmailTimer() {
    _timer?.cancel();
    _emailResendSeconds = 30;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_emailResendSeconds > 0) {
        setState(() => _emailResendSeconds--);
      } else {
        timer.cancel();
      }
    });
  }

  void _startPhoneTimer() {
    _timer?.cancel();
    _phoneResendSeconds = 30;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_phoneResendSeconds > 0) {
        setState(() => _phoneResendSeconds--);
      } else {
        timer.cancel();
      }
    });
  }

  void _verifyEmail() {
    if (_emailCtrl.text.isEmpty || !_emailCtrl.text.contains('@')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid email')),
      );
      return;
    }
    setState(() => _showEmailOtp = true);
  }

  void _verifyPhone() {
    if (_phoneCtrl.text.isEmpty || _phoneCtrl.text.length < 5) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid phone number')),
      );
      return;
    }
    setState(() => _showPhoneOtp = true);
  }

  void _submitEmailOtp() {
    if (_otpEmailCtrl.text == _validOtp) {
      setState(() => _isEmailVerified = true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid OTP. Try 112233')),
      );
    }
  }

  void _submitPhoneOtp() {
    if (_otpPhoneCtrl.text == _validOtp) {
      setState(() => _isPhoneVerified = true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid OTP. Try 112233')),
      );
    }
  }

  void _showCountryPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => GlassBottomSheet(
        child: Column(
          children: [
            const Text(
              'Select Country',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 400,
              child: ListView.builder(
                itemCount: countries.length,
                itemBuilder: (context, index) {
                  final country = countries[index];
                  final isSelected = country.code == _selectedCountry.code;
                  return ListTile(
                    leading: Text(country.flag, style: const TextStyle(fontSize: 24)),
                    title: Text(
                      country.name,
                      style: const TextStyle(color: AppTheme.textPrimary),
                    ),
                    trailing: Text(
                      country.dialCode,
                      style: const TextStyle(color: AppTheme.textSecondary),
                    ),
                    tileColor: isSelected
                        ? AppTheme.primaryTeal.withValues(alpha: 0.15)
                        : Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(
                        color: isSelected
                            ? AppTheme.primaryTeal.withValues(alpha: 0.4)
                            : Colors.transparent,
                      ),
                    ),
                    onTap: () {
                      setState(() => _selectedCountry = country);
                      Navigator.pop(context);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _signup() async {
    if (!_formKey.currentState!.validate()) return;
    if (!_isEmailVerified || !_isPhoneVerified) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please verify both email and phone')),
      );
      return;
    }
    setState(() => _isLoading = true);
    final storage = StorageService.instance;
    await storage.init();
    if (storage.userExists(_usernameCtrl.text.trim())) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Username already exists')),
      );
      setState(() => _isLoading = false);
      return;
    }
    final user = User(
      username: _usernameCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      phone: _phoneCtrl.text.trim(),
      countryCode: _selectedCountry.dialCode,
      password: _passwordCtrl.text,
      isEmailVerified: true,
      isPhoneVerified: true,
    );
    await storage.registerUser(user);
    await storage.setCurrentUser(user.username);
    Navigator.of(context).pushReplacement(
      AppRoutes.fadeSlideRoute(const DashboardScreen()),
    );
  }

  bool get _canSubmit {
    return _usernameCtrl.text.trim().isNotEmpty &&
        _isEmailVerified &&
        _isPhoneVerified &&
        _passwordCtrl.text.isNotEmpty &&
        _passwordCtrl.text == _confirmPasswordCtrl.text;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundStart,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Create Account',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  GlassInputField(
                    controller: _usernameCtrl,
                    label: 'Username',
                    hint: 'Choose a unique username',
                    validator: (v) =>
                        v == null || v.isEmpty ? 'Username is required' : null,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: GlassInputField(
                          controller: _emailCtrl,
                          label: 'Email',
                          hint: 'your@email.com',
                          keyboardType: TextInputType.emailAddress,
                          enabled: !_isEmailVerified,
                          validator: (v) =>
                              v == null || !v.contains('@') ? 'Invalid email' : null,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: GlassButton(
                          onPressed: _isEmailVerified ? null : _verifyEmail,
                          child: const Text('Verify'),
                        ),
                      ),
                    ],
                  ),
                  AnimatedSwitcherContainer(
                    child: _showEmailOtp
                        ? Column(
                            children: [
                              const SizedBox(height: 12),
                              GlassInputField(
                                controller: _otpEmailCtrl,
                                label: 'Enter OTP',
                                hint: '6-digit OTP',
                                keyboardType: TextInputType.number,
                              ),
                              const SizedBox(height: 8),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    _emailResendSeconds > 0
                                        ? 'Resend in $_emailResendSeconds s'
                                        : 'Resend OTP',
                                    style: const TextStyle(
                                      color: AppTheme.textHint,
                                      fontSize: 12,
                                    ),
                                  ),
                                  GlassButton(
                                    onPressed: _submitEmailOtp,
                                    child: const Text('Submit'),
                                  ),
                                ],
                              ),
                            ],
                          )
                        : const SizedBox.shrink(),
                  ),
                  if (_isEmailVerified) ...[
                    const SizedBox(height: 8),
                    const VerificationBadge(verified: true, label: 'Email Verified'),
                  ],
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: GestureDetector(
                          onTap: _showCountryPicker,
                          child: AbsorbPointer(
                            child: GlassInputField(
                              controller: TextEditingController(
                                text:
                                    '${_selectedCountry.flag} ${_selectedCountry.dialCode}',
                              ),
                              label: 'Country Code',
                              readOnly: true,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        flex: 3,
                        child: GlassInputField(
                          controller: _phoneCtrl,
                          label: 'Mobile Number',
                          hint: 'Enter phone number',
                          keyboardType: TextInputType.phone,
                          enabled: !_isPhoneVerified,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: GlassButton(
                          onPressed: _isPhoneVerified ? null : _verifyPhone,
                          child: const Text('Verify'),
                        ),
                      ),
                    ],
                  ),
                  AnimatedSwitcherContainer(
                    child: _showPhoneOtp
                        ? Column(
                            children: [
                              const SizedBox(height: 12),
                              GlassInputField(
                                controller: _otpPhoneCtrl,
                                label: 'Enter OTP',
                                hint: '6-digit OTP',
                                keyboardType: TextInputType.number,
                              ),
                              const SizedBox(height: 8),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    _phoneResendSeconds > 0
                                        ? 'Resend in $_phoneResendSeconds s'
                                        : 'Resend OTP',
                                    style: const TextStyle(
                                      color: AppTheme.textHint,
                                      fontSize: 12,
                                    ),
                                  ),
                                  GlassButton(
                                    onPressed: _submitPhoneOtp,
                                    child: const Text('Submit'),
                                  ),
                                ],
                              ),
                            ],
                          )
                        : const SizedBox.shrink(),
                  ),
                  if (_isPhoneVerified) ...[
                    const SizedBox(height: 8),
                    const VerificationBadge(verified: true, label: 'Phone Verified'),
                  ],
                  const SizedBox(height: 16),
                  GlassInputField(
                    controller: _passwordCtrl,
                    label: 'Password',
                    hint: 'Create a password',
                    obscureText: _obscurePassword,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: AppTheme.textHint,
                      ),
                      onPressed: () =>
                          setState(() => _obscurePassword = !_obscurePassword),
                    ),
                    validator: (v) =>
                        v == null || v.length < 6 ? 'Min 6 characters' : null,
                  ),
                  const SizedBox(height: 12),
                  GlassInputField(
                    controller: _confirmPasswordCtrl,
                    label: 'Confirm Password',
                    hint: 'Re-enter password',
                    obscureText: _obscureConfirmPassword,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscureConfirmPassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: AppTheme.textHint,
                      ),
                      onPressed: () => setState(
                        () => _obscureConfirmPassword = !_obscureConfirmPassword,
                      ),
                    ),
                    validator: (v) =>
                        v != _passwordCtrl.text ? 'Passwords do not match' : null,
                  ),
                  const SizedBox(height: 24),
                  GlassButton(
                    fullWidth: true,
                    onPressed: _canSubmit ? _signup : null,
                    isLoading: _isLoading,
                    child: const Text('Create Account'),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Already have an account? ',
                        style: TextStyle(color: AppTheme.textHint),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text(
                          'Login',
                          style: TextStyle(color: AppTheme.primaryTeal),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _usernameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmPasswordCtrl.dispose();
    _otpEmailCtrl.dispose();
    _otpPhoneCtrl.dispose();
    super.dispose();
  }
}