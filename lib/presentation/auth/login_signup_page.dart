import 'package:responsive_sizer/responsive_sizer.dart';
import '../../services/auth_service.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'dart:ui';
import 'package:flutter/services.dart';
import '../../core/app_export.dart';
import 'package:flutter/material.dart';

/// Login / Sign-Up screen with email-password as well as
/// Google and Facebook OAuth options.
class LoginSignUpPage extends StatefulWidget {
  const LoginSignUpPage({super.key});

  @override
  State<LoginSignUpPage> createState() => _LoginSignUpPageState();
}

class _LoginSignUpPageState extends State<LoginSignUpPage> {
  bool _isLogin = true;
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final AuthService _authService = AuthService();

  // Text field with icon widget
  Widget _buildTextField({
    required TextEditingController controller,
    required IconData icon,
    required String hint,
    required bool obscure,
    TextInputType? keyboardType,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      keyboardType: keyboardType,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.amber),
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white70),
        filled: true,
        fillColor: Colors.black.withAlpha(51),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.white54, width: 1.0),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.white38, width: 1.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.amber, width: 1.5),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
      cursorColor: Colors.amber,
    );
  }

  // Social login button widget
  Widget _buildSocialButton({
    required BuildContext context,
    required Color color,
    required Color textColor,
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(vertical: 0.5.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withAlpha(51)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(26),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: color.withAlpha(39),
          foregroundColor: textColor,
          padding: EdgeInsets.symmetric(vertical: 1.6.h, horizontal: 4.w),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          elevation: 0,
        ),
        icon: FaIcon(icon, size: 2.2.h, color: color),
        label: Text(
          label,
          style: TextStyle(
            fontSize: 15.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        onPressed: onTap,
      ),
    );
  }

  Future<void> _handleEmailAuth() async {
    String email = _emailController.text.trim();
    final String password = _passwordController.text.trim();

    // Validate input
    if (email.isEmpty || password.isEmpty) {
      _showError('Please enter email/phone & password');
      return;
    }

    // Check if input is email or phone
    final bool isEmail = RegExp(r'^[^@]+@[^\s]+\.[^\s]+$').hasMatch(email);
    final bool isPhone = RegExp(r'^[+0-9]').hasMatch(email);

    if (!isEmail && !isPhone) {
      _showError('Please enter a valid email or phone number');
      return;
    }

    if (isPhone) {
      // Handle phone authentication
      try {
        // Add country code if missing (assuming BD +880)
        String phoneNumber = email;
        if (!phoneNumber.startsWith('+')) {
          phoneNumber = phoneNumber.startsWith('0')
              ? '+88$phoneNumber'
              : '+880$phoneNumber';
        }

        await _authService.signInWithPhone(phoneNumber: phoneNumber);
        // OTP verification screen will be shown by AuthService
        return;
      } catch (e) {
        _showError('Invalid phone number or error: ${e.toString()}');
        return;
      }
    } else {
      // Handle email authentication
      try {
        if (_isLogin) {
          await _authService.signInWithEmail(email: email, password: password);
        } else {
          await _authService.signUpWithEmail(email: email, password: password);
        }
        if (mounted) {
          Navigator.of(context).pop(); // back to previous (home) screen
        }
      } catch (e) {
        _showError(e.toString());
      }
    }
  }

  Future<void> _handleGoogleAuth() async {
    try {
      await _authService.signInWithGoogle();
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      _showError(e.toString());
    }
  }

  Future<void> _handleFacebookAuth() async {
    try {
      await _authService.signInWithFacebook();
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      _showError(e.toString());
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style:
              const TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
        ),
        backgroundColor: Colors.red[700],
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.all(10),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        duration: const Duration(seconds: 3),
        action: SnackBarAction(
          label: 'OK',
          textColor: Colors.white,
          onPressed: () {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
          },
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    // Set system UI overlay style
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light.copyWith(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.black,
      systemNavigationBarIconBrightness: Brightness.light,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.black,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF1A1A1A),
              const Color(0xFF0D0D0D),
            ],
            stops: const [0.1, 0.9],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                  ),
                  child: IntrinsicHeight(
                    child: Stack(
                      children: [
                        // Background pattern or image
                        Positioned.fill(
                          child: Opacity(
                            opacity: 0.05,
                            child: Image.asset(
                              'assets/pattern.png',
                              fit: BoxFit.cover,
                              repeat: ImageRepeat.repeat,
                              errorBuilder: (context, error, stackTrace) =>
                                  Container(
                                color: Colors.grey[900]!,
                              ),
                            ),
                          ),
                        ),
                        // Main content
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 4.w,
                            vertical: 2.h,
                          ),
                          child: Container(
                            margin: EdgeInsets.symmetric(vertical: 2.h),
                            padding: EdgeInsets.all(4.w),
                            decoration: BoxDecoration(
                              color: Colors.black.withAlpha(127),
                              borderRadius: BorderRadius.circular(24),
                              border:
                                  Border.all(color: Colors.white12, width: 1),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withAlpha(51),
                                  blurRadius: 15,
                                  spreadRadius: 2,
                                ),
                              ],
                              backgroundBlendMode: BlendMode.overlay,
                            ),
                            child: BackdropFilter(
                              filter:
                                  ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.transparent,
                                  borderRadius: BorderRadius.circular(24),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 4.w,
                                    vertical: 2.h,
                                  ),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      // App logo
                                      Image.asset(
                                        'assets/icons/icon.png',
                                        width: 20.w,
                                        height: 20.w,
                                      ),
                                      SizedBox(height: 2.h),
                                      Text(
                                        'Crime Alert',
                                        style: AppTheme
                                            .darkTheme.textTheme.headlineSmall
                                            ?.copyWith(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: 3.h),
                                      // Email or Phone
                                      _buildTextField(
                                        controller: _emailController,
                                        icon: Icons.alternate_email,
                                        hint: 'Email or Phone Number',
                                        obscure: false,
                                        keyboardType:
                                            TextInputType.emailAddress,
                                      ),
                                      SizedBox(height: 2.h),
                                      // Password
                                      _buildTextField(
                                        controller: _passwordController,
                                        icon: Icons.lock,
                                        hint: 'Password',
                                        obscure: true,
                                      ),
                                      SizedBox(height: 3.h),
                                      Container(
                                        width: double.infinity,
                                        margin: EdgeInsets.only(bottom: 1.h),
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(30),
                                          boxShadow: [
                                            BoxShadow(
                                              color:
                                                  Colors.amber.withAlpha(127),
                                              blurRadius: 10,
                                              spreadRadius: 2,
                                            ),
                                          ],
                                        ),
                                        child: ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.amber,
                                            foregroundColor:
                                                const Color(0xFF1A1A1A),
                                            padding: EdgeInsets.symmetric(
                                                vertical: 1.8.h),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                            ),
                                            elevation: 0,
                                          ),
                                          onPressed: _handleEmailAuth,
                                          child: Text(
                                            _isLogin
                                                ? 'SIGN IN'
                                                : 'CREATE ACCOUNT',
                                            style: TextStyle(
                                              fontSize: 16.sp,
                                              fontWeight: FontWeight.bold,
                                              letterSpacing: 0.5,
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: 2.h),
                                      // Divider with "or" text
                                      Padding(
                                        padding:
                                            EdgeInsets.symmetric(vertical: 1.h),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              child: Divider(
                                                color:
                                                    Colors.white.withAlpha(26),
                                                thickness: 1,
                                                height: 1,
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 3.w),
                                              child: Text(
                                                'OR',
                                                style: TextStyle(
                                                  color: Colors.white
                                                      .withOpacity(0.7),
                                                  fontSize: 12.sp,
                                                  fontWeight: FontWeight.w500,
                                                  letterSpacing: 1.0,
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              child: Divider(
                                                color:
                                                    Colors.white.withAlpha(26),
                                                thickness: 1,
                                                height: 1,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: 2.h),
                                      _buildSocialButton(
                                        context: context,
                                        color: Colors.white,
                                        textColor: Colors.black87,
                                        icon: FontAwesomeIcons.google,
                                        label: 'Continue with Google',
                                        onTap: _handleGoogleAuth,
                                      ),
                                      SizedBox(height: 2.h),
                                      _buildSocialButton(
                                        context: context,
                                        color: const Color(0xFF1877F2),
                                        textColor: Colors.white,
                                        icon: FontAwesomeIcons.facebookF,
                                        label: 'Continue with Facebook',
                                        onTap: _handleFacebookAuth,
                                      ),
                                      SizedBox(height: 2.h),
                                      Container(
                                        margin: EdgeInsets.only(top: 1.h),
                                        child: TextButton(
                                          onPressed: () => setState(
                                              () => _isLogin = !_isLogin),
                                          style: TextButton.styleFrom(
                                            foregroundColor: Colors.amber,
                                            padding: EdgeInsets.symmetric(
                                                vertical: 1.h, horizontal: 3.w),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                            ),
                                          ),
                                          child: Text(
                                            _isLogin
                                                ? "Create New Account"
                                                : 'Already have an account?',
                                            style: TextStyle(
                                              color: Colors.amber,
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w500,
                                              decoration:
                                                  TextDecoration.underline,
                                              decorationColor:
                                                  Colors.amber.withAlpha(127),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
