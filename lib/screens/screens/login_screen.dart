import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const KhabarApp());
}

class KhabarApp extends StatelessWidget {
  const KhabarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Khabar',
      theme: ThemeData(
        primaryColor: const Color(0xFF6D28D9), // Royal Purple
        colorScheme: const ColorScheme.light(
          primary: Color(0xFF6D28D9), // Royal Purple
          secondary: Color(0xFFEC4899), // Hot Pink
          tertiary: Color(0xFF14B8A6), // Teal
        ),
      ),
      home: const LoginScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with TickerProviderStateMixin {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isPasswordVisible = false;
  bool _rememberMe = false;
  bool _isLoading = false;

  // Focus nodes for better input handling
  final FocusNode _phoneFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();

  // Animation controllers for youthful effects
  late AnimationController _buttonAnimationController;
  late AnimationController _floatingAnimationController;
  late AnimationController _logoAnimationController;

  late Animation<double> _buttonScaleAnimation;
  late Animation<double> _floatingAnimation;
  late Animation<double> _logoRotationAnimation;

  @override
  void initState() {
    super.initState();

    // Button press animation
    _buttonAnimationController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _buttonScaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _buttonAnimationController,
      curve: Curves.easeInOut,
    ));

    // Floating animation for stats
    _floatingAnimationController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);
    _floatingAnimation = Tween<double>(
      begin: 0.0,
      end: 10.0,
    ).animate(CurvedAnimation(
      parent: _floatingAnimationController,
      curve: Curves.easeInOut,
    ));

    // Logo rotation animation
    _logoAnimationController = AnimationController(
      duration: const Duration(seconds: 20),
      vsync: this,
    )..repeat();
    _logoRotationAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoAnimationController,
      curve: Curves.linear,
    ));
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    _phoneFocus.dispose();
    _passwordFocus.dispose();
    _buttonAnimationController.dispose();
    _floatingAnimationController.dispose();
    _logoAnimationController.dispose();
    super.dispose();
  }

  // Dynamic password strength with youthful colors
  String _getPasswordStrength(String password) {
    if (password.isEmpty) return '';
    if (password.length < 6) return 'Weak 😕';
    if (password.length < 10) return 'Good 😊';
    return 'Strong 🔥';
  }

  Color _getPasswordStrengthColor(String strength) {
    if (strength.contains('Weak')) return Colors.red;
    if (strength.contains('Good')) return const Color(0xFFEC4899); // Hot Pink
    if (strength.contains('Strong')) return const Color(0xFF14B8A6); // Teal
    return Colors.transparent;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3E8FF), // Soft Lavender
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Top Purple Section with Animated Gradient
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(vertical: 50, horizontal: 30),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF6D28D9), // Royal Purple
                      Color(0xFF8B5CF6), // Lighter Purple
                      Color(0xFFEC4899), // Hot Pink
                    ],
                    stops: [0.0, 0.6, 1.0],
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(50),
                    bottomRight: Radius.circular(50),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 20,
                      offset: Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Animated Khabar Logo
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        RotationTransition(
                          turns: _logoRotationAnimation,
                          child: Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFF14B8A6), // Teal
                                  Colors.white,
                                ],
                              ),
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.white.withOpacity(0.3),
                                  blurRadius: 15,
                                  spreadRadius: 3,
                                ),
                              ],
                            ),
                            child: const Center(
                              child: Text(
                                'K',
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w900,
                                  color: Color(0xFF6D28D9), // Royal Purple
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 15),
                        const Text(
                          'Khabar',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 36,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -1,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 40),

                    // Connect with India with fun emojis
                    const Text(
                      'Connect with',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'India',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(width: 12),
                        Text(
                          '🇮🇳✨',
                          style: TextStyle(fontSize: 32),
                        ),
                      ],
                    ),

                    const SizedBox(height: 25),

                    // Fun tagline
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: const Text(
                        'Super Fast • Ultra Secure • Totally Fun! 🚀',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    const SizedBox(height: 35),

                    // Animated Stats Row
                    AnimatedBuilder(
                      animation: _floatingAnimation,
                      builder: (context, child) {
                        return Transform.translate(
                          offset: Offset(0, _floatingAnimation.value),
                          child: Container(
                            padding: const EdgeInsets.all(25),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Colors.white.withOpacity(0.2),
                                  const Color(0xFF14B8A6)
                                      .withOpacity(0.3), // Teal
                                ],
                              ),
                              borderRadius: BorderRadius.circular(25),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.3),
                                width: 1.5,
                              ),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Column(
                                  children: [
                                    Text(
                                      '50M+',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 24,
                                        fontWeight: FontWeight.w900,
                                      ),
                                    ),
                                    Text(
                                      'Cool Users 😎',
                                      style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                                Column(
                                  children: [
                                    Text(
                                      '99.9%',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 24,
                                        fontWeight: FontWeight.w900,
                                      ),
                                    ),
                                    Text(
                                      'Always On ⚡',
                                      style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                                Column(
                                  children: [
                                    Icon(
                                      Icons.security_rounded,
                                      color: Colors.white,
                                      size: 28,
                                    ),
                                    Text(
                                      'Fort Knox 🔒',
                                      style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),

              // Login Form Section with Modern Design
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Welcome back with gradient text effect
                    ShaderMask(
                      shaderCallback: (bounds) => const LinearGradient(
                        colors: [
                          Color(0xFF6D28D9), // Royal Purple
                          Color(0xFFEC4899), // Hot Pink
                        ],
                      ).createShader(bounds),
                      child: const Text(
                        'Welcome back! 👋',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      'Ready to chat with your squad? Let\'s go! 💬',
                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xFF6B7280),
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 40),

                    // Phone Field with Modern Design (FIXED)
                    const Text(
                      'Phone or Khabar ID 📱',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF6D28D9), // Royal Purple
                      ),
                    ),

                    const SizedBox(height: 12),

                    // FIXED: Wrap with Padding instead of using padding in BoxDecoration
                    Padding(
                      padding: _phoneFocus.hasFocus
                          ? const EdgeInsets.all(2)
                          : EdgeInsets.zero,
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: _phoneFocus.hasFocus
                              ? const LinearGradient(
                                  colors: [
                                    Color(0xFF6D28D9), // Royal Purple
                                    Color(0xFFEC4899), // Hot Pink
                                  ],
                                )
                              : null,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: [
                              BoxShadow(
                                color: _phoneFocus.hasFocus
                                    ? const Color(0xFF6D28D9).withOpacity(0.3)
                                    : Colors.black.withOpacity(0.1),
                                blurRadius: _phoneFocus.hasFocus ? 15 : 8,
                                spreadRadius: _phoneFocus.hasFocus ? 3 : 1,
                              ),
                            ],
                          ),
                          child: TextField(
                            controller: _phoneController,
                            focusNode: _phoneFocus,
                            keyboardType: TextInputType.phone,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                            decoration: const InputDecoration(
                              hintText: 'Enter your phone or Khabar ID',
                              hintStyle: TextStyle(
                                color: Color(0xFF9CA3AF),
                                fontWeight: FontWeight.w500,
                              ),
                              prefixIcon: Icon(
                                Icons.phone_android_rounded,
                                color: Color(0xFF14B8A6), // Teal
                                size: 24,
                              ),
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(
                                vertical: 20,
                                horizontal: 20,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 25),

                    // Password Field with Strength Meter (FIXED)
                    const Text(
                      'Password 🔐',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF6D28D9), // Royal Purple
                      ),
                    ),

                    const SizedBox(height: 12),

                    // FIXED: Wrap with Padding instead of using padding in BoxDecoration
                    Padding(
                      padding: _passwordFocus.hasFocus
                          ? const EdgeInsets.all(2)
                          : EdgeInsets.zero,
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: _passwordFocus.hasFocus
                              ? const LinearGradient(
                                  colors: [
                                    Color(0xFFEC4899), // Hot Pink
                                    Color(0xFF14B8A6), // Teal
                                  ],
                                )
                              : null,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: [
                              BoxShadow(
                                color: _passwordFocus.hasFocus
                                    ? const Color(0xFFEC4899).withOpacity(0.3)
                                    : Colors.black.withOpacity(0.1),
                                blurRadius: _passwordFocus.hasFocus ? 15 : 8,
                                spreadRadius: _passwordFocus.hasFocus ? 3 : 1,
                              ),
                            ],
                          ),
                          child: TextField(
                            controller: _passwordController,
                            focusNode: _passwordFocus,
                            obscureText: !_isPasswordVisible,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                            onChanged: (value) {
                              setState(() {}); // Update password strength
                            },
                            decoration: InputDecoration(
                              hintText: 'Enter your super secret password',
                              hintStyle: const TextStyle(
                                color: Color(0xFF9CA3AF),
                                fontWeight: FontWeight.w500,
                              ),
                              prefixIcon: const Icon(
                                Icons.lock_rounded,
                                color: Color(0xFF6D28D9), // Royal Purple
                                size: 24,
                              ),
                              suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    _isPasswordVisible = !_isPasswordVisible;
                                  });
                                  HapticFeedback.lightImpact();
                                },
                                icon: Icon(
                                  _isPasswordVisible
                                      ? Icons.visibility_off_rounded
                                      : Icons.visibility_rounded,
                                  color: const Color(0xFFEC4899), // Hot Pink
                                ),
                              ),
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.symmetric(
                                vertical: 20,
                                horizontal: 20,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    // Password Strength Indicator with Fun Emojis
                    if (_passwordController.text.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: _getPasswordStrengthColor(
                            _getPasswordStrength(_passwordController.text),
                          ).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Text(
                              'Password Strength: ',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[600],
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              _getPasswordStrength(_passwordController.text),
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: _getPasswordStrengthColor(
                                  _getPasswordStrength(
                                      _passwordController.text),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],

                    const SizedBox(height: 25),

                    // Remember Me & Forgot Password with Modern Style
                    Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            gradient: _rememberMe
                                ? const LinearGradient(
                                    colors: [
                                      Color(0xFF6D28D9), // Royal Purple
                                      Color(0xFFEC4899), // Hot Pink
                                    ],
                                  )
                                : null,
                            borderRadius: BorderRadius.circular(6),
                            border: !_rememberMe
                                ? Border.all(color: Colors.grey[300]!, width: 2)
                                : null,
                          ),
                          child: Checkbox(
                            value: _rememberMe,
                            onChanged: (value) {
                              setState(() {
                                _rememberMe = value ?? false;
                              });
                              HapticFeedback.lightImpact();
                            },
                            activeColor: Colors.transparent,
                            checkColor: Colors.white,
                            side: BorderSide.none,
                          ),
                        ),
                        const Text(
                          'Remember me 💭',
                          style: TextStyle(
                            color: Color(0xFF6B7280),
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Spacer(),
                        TextButton(
                          onPressed: () {
                            print('Forgot password');
                          },
                          child: const Text(
                            'Forgot password? 🤔',
                            style: TextStyle(
                              color: Color(0xFFEC4899), // Hot Pink
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 35),

                    // Super Animated Sign In Button
                    ScaleTransition(
                      scale: _buttonScaleAnimation,
                      child: Container(
                        width: double.infinity,
                        height: 60,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xFF6D28D9), // Royal Purple
                              Color(0xFFEC4899), // Hot Pink
                              Color(0xFF14B8A6), // Teal
                            ],
                          ),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF6D28D9).withOpacity(0.4),
                              blurRadius: 20,
                              spreadRadius: 2,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: ElevatedButton(
                          onPressed: _isLoading
                              ? null
                              : () async {
                                  _buttonAnimationController.forward();
                                  await Future.delayed(
                                      const Duration(milliseconds: 150));
                                  _buttonAnimationController.reverse();

                                  setState(() {
                                    _isLoading = true;
                                  });

                                  // Simulate login process
                                  await Future.delayed(
                                      const Duration(seconds: 2));

                                  setState(() {
                                    _isLoading = false;
                                  });

                                  HapticFeedback.mediumImpact();
                                  print('Sign in pressed');
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          child: _isLoading
                              ? const SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.5,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                        Colors.white),
                                  ),
                                )
                              : const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.rocket_launch_rounded,
                                      color: Colors.white,
                                      size: 24,
                                    ),
                                    SizedBox(width: 12),
                                    Text(
                                      'LET\'S GO! 🚀',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w900,
                                        letterSpacing: 1.2,
                                      ),
                                    ),
                                  ],
                                ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    // Biometric Login with Fun Style
                    Center(
                      child: Container(
                        decoration: BoxDecoration(
                          color:
                              const Color(0xFF14B8A6).withOpacity(0.1), // Teal
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: TextButton.icon(
                          onPressed: () {
                            HapticFeedback.lightImpact();
                            print('Biometric login');
                          },
                          icon: const Icon(
                            Icons.fingerprint_rounded,
                            color: Color(0xFF14B8A6), // Teal
                            size: 28,
                          ),
                          label: const Text(
                            'Quick Login with Touch ID 👆',
                            style: TextStyle(
                              color: Color(0xFF14B8A6), // Teal
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    // Modern Divider
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 2,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  Colors.transparent,
                                  Color(0xFFE5E7EB),
                                  Colors.transparent,
                                ],
                              ),
                              borderRadius: BorderRadius.circular(1),
                            ),
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20),
                          child: Text(
                            'or connect with 🌟',
                            style: TextStyle(
                              color: Color(0xFF6B7280),
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            height: 2,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  Colors.transparent,
                                  Color(0xFFE5E7EB),
                                  Colors.transparent,
                                ],
                              ),
                              borderRadius: BorderRadius.circular(1),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    // Social Login Buttons with Modern Style
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 56,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: const Color(0xFFE5E7EB),
                                width: 1.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 10,
                                  spreadRadius: 1,
                                ),
                              ],
                            ),
                            child: OutlinedButton.icon(
                              onPressed: () {
                                HapticFeedback.lightImpact();
                                print('Google sign in');
                              },
                              icon: const Icon(
                                Icons.g_mobiledata_rounded,
                                color: Color(0xFF4285F4),
                                size: 32,
                              ),
                              label: const Text(
                                'Google',
                                style: TextStyle(
                                  color: Color(0xFF374151),
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16,
                                ),
                              ),
                              style: OutlinedButton.styleFrom(
                                side: BorderSide.none,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: Container(
                            height: 56,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: const Color(0xFFE5E7EB),
                                width: 1.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 10,
                                  spreadRadius: 1,
                                ),
                              ],
                            ),
                            child: OutlinedButton.icon(
                              onPressed: () {
                                HapticFeedback.lightImpact();
                                print('Facebook sign in');
                              },
                              icon: const Icon(
                                Icons.facebook_rounded,
                                color: Color(0xFF1877F2),
                                size: 28,
                              ),
                              label: const Text(
                                'Facebook',
                                style: TextStyle(
                                  color: Color(0xFF374151),
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16,
                                ),
                              ),
                              style: OutlinedButton.styleFrom(
                                side: BorderSide.none,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
