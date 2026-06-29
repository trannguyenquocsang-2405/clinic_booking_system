import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../logics/auth/providers/auth_provider.dart';
import '../../../logics/user/providers/user_provider.dart';
import '../../../logics/doctor/providers/category_provider.dart';
import '../home/home_page.dart';
import '../doctors/doctor_dashboard_page.dart';
import '../welcome/onboarding_page.dart';
import '../welcome/welcome_page.dart';
import '../../../dashboard.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    // 1. Animation chuẩn: Subtle scale (0.95 -> 1.0)
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _scaleAnimation = Tween<double>(begin: 0.95, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );
    _controller.forward();

    // 2. Chạy logic khởi tạo
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startApp();
    });
  }

  Future<void> _startApp() async {
    final startTime = DateTime.now();
    Widget nextScreen;
    
    try {
      final authProvider = context.read<AuthProvider>();
      if (authProvider.currentUser == null) {
         // Fallback since checkAuthStatus is missing or different, but we can assume getCurrentUser is needed.
         await authProvider.getCurrentUserUseCase.call();
      }
      final user = authProvider.currentUser;

      if (user != null) {
        final userProvider = context.read<UserProvider>();
        await userProvider.fetchUserData(user.id);
        final userData = userProvider.userData ?? {};
        final role = userData['role'] as String? ?? 'patient';

        if (role.toLowerCase() == 'doctor' || role == 'Bác sĩ') {
          nextScreen = const DoctorDashboardPage();
        } else {
          // Fetch categories
          final categoryProvider = context.read<CategoryProvider>();
          await categoryProvider.fetchCategories().timeout(const Duration(seconds: 2));
          
          final bool isOnboardingNeeded = userData['is_onboarding_needed'] == true;
          final bool isProfileIncomplete = !_isProfileComplete(userData);

          if (isOnboardingNeeded || isProfileIncomplete) {
            nextScreen = const OnboardingPage();
          } else {
            nextScreen = const MainScreen();
          }
        }
      } else {
        nextScreen = const WelcomePage();
      }
    } catch (e) {
      debugPrint('⚠️ Startup Error (Failsafe): $e');
      nextScreen = const WelcomePage(); // Fallback về Welcome nếu lỗi
    }

    final elapsed = DateTime.now().difference(startTime);
    if (elapsed < const Duration(milliseconds: 800)) {
      await Future.delayed(const Duration(milliseconds: 800) - elapsed);
    }

    if (!mounted) return;

    // 3. Chuyển sang màn hình tiếp theo với Fade Transition cao cấp (350ms)
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => nextScreen,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 350),
      ),
    );
  }

  bool _isProfileComplete(Map<String, dynamic> userData) {
    final role = userData['role'] as String? ?? '';
    final displayName = userData['displayName'] as String? ?? '';
    final dob = userData['dateOfBirth'] as String? ?? '';
    final address = userData['address'] as Map? ?? {};
    final province = address['province'] as String? ?? '';
    final district = address['district'] as String? ?? '';
    final street = address['street'] as String? ?? '';

    return role != 'UNASSIGNED' &&
        displayName.isNotEmpty &&
        dob.isNotEmpty &&
        province.isNotEmpty &&
        district.isNotEmpty &&
        street.isNotEmpty;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFE8F5E9), Colors.white],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(flex: 3),
            // Logo Team (Animated)
            ScaleTransition(
              scale: _scaleAnimation,
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.greenAccent.withOpacity(0.2),
                      blurRadius: 30,
                      spreadRadius: 10,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.health_and_safety_rounded,
                  size: 80,
                  color: Colors.greenAccent,
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'STL HEALTHCARE',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                letterSpacing: 3,
                color: Color(0xFF1B5E20),
              ),
            ),
            const Spacer(flex: 2),
            // Indeterminate Loading (Honest UI)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 80),
              child: Column(
                children: [
                  const ClipRRect(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                    child: LinearProgressIndicator(
                      backgroundColor: Color(0xFFF1F8E9),
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.greenAccent),
                      minHeight: 2,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Đang tối ưu hệ thống...',
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey[500],
                      letterSpacing: 1.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(flex: 1),
          ],
        ),
      ),
    );
  }
}
