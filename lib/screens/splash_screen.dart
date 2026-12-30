import 'package:flutter/material.dart';
import '../services/storage_service.dart';
import '../utils/animations.dart';
import '../utils/app_theme.dart';
import '../widgets/glass_widgets.dart';
import 'signup_screen.dart';
import 'dashboard_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Delay and then navigate to Auth Choice Screen
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          AppRoutes.fadeSlideRoute(const AuthChoiceScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppGradients.background,
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              PulsingRing(
                size: 120,
                color: AppTheme.primaryTeal,
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: AppGradients.primary,
                  ),
                  child: const Icon(
                    Icons.handyman_rounded,
                    size: 60,
                    color: AppTheme.darkSurface,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'HelpNearby',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Local Service Finder',
                style: TextStyle(
                  fontSize: 16,
                  color: AppTheme.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AuthChoiceScreen extends StatelessWidget {
  const AuthChoiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundStart,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: GlassCard(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: AppGradients.primary,
                    ),
                    child: const Icon(
                      Icons.handyman_rounded,
                      size: 40,
                      color: AppTheme.darkSurface,
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'HelpNearby',
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Local Service Finder',
                    style: TextStyle(
                      fontSize: 18,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 40),
                  GlassButton(
                    fullWidth: true,
                    child: const Text('Login'),
                    onPressed: () {
                      Navigator.of(context).push(
                        AppRoutes.fadeSlideRoute(const LoginScreen()),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  GlassButton(
                    fullWidth: true,
                    child: const Text('Create Account'),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
                    ),
                    textColor: AppTheme.primaryTeal,
                    onPressed: () {
                      Navigator.of(context).push(
                        AppRoutes.fadeSlideRoute(const SignupScreen()),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _usernameCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _isLoading = false;

  void _login() async {
    setState(() => _isLoading = true);
    final storage = StorageService.instance;
    await storage.init();
    final user = storage.getUser(_usernameCtrl.text.trim());
    if (user == null || user.password != _passwordCtrl.text) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Invalid credentials')));
      setState(() => _isLoading = false);
      return;
    }
    await storage.setCurrentUser(user.username);
    if (mounted) {
      Navigator.of(context).pushReplacement(
        AppRoutes.fadeSlideRoute(const DashboardScreen()),
      );
    }
  }

  void _autofillDemo() {
    setState(() {
      _usernameCtrl.text = 'demouser025';
      _passwordCtrl.text = '7877@Anish';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundStart,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: GlassCard(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Welcome Back', style: TextStyle(fontSize: 28, color: AppTheme.textPrimary, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  const Text('Login to your account', style: TextStyle(color: AppTheme.textSecondary)),
                  const SizedBox(height: 24),
                  GlassInputField(
                    controller: _usernameCtrl,
                    label: 'Username',
                    hint: 'Enter username',
                  ),
                  const SizedBox(height: 16),
                  GlassInputField(
                    controller: _passwordCtrl,
                    label: 'Password',
                    hint: 'Enter password',
                    obscureText: true,
                  ),
                  const SizedBox(height: 24),
                  GlassButton(
                    fullWidth: true,
                    isLoading: _isLoading,
                    onPressed: _login,
                    child: const Text('Login'),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GlassBadge(
                        text: 'Demo Credentials',
                        color: AppTheme.accentAmber,
                      ),
                      TextButton(
                        onPressed: _autofillDemo,
                        child: const Text(
                          'Autofill',
                          style: TextStyle(color: AppTheme.primaryTeal),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('New?', style: TextStyle(color: AppTheme.textHint)),
                      const SizedBox(width: 4),
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).push(
                            AppRoutes.fadeSlideRoute(const SignupScreen()),
                          );
                        },
                        child: const Text(
                          'Signup',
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
    _usernameCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }
}
