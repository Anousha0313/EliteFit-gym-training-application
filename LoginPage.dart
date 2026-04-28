import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:newproject/TrainerPage.dart';
import 'package:newproject/SignupPage.dart';
import 'ModeSelectionPage.dart';
import 'WelcomePage.dart';

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController    = TextEditingController();
  final passwordController = TextEditingController();
  bool _isLoading = false;

  // ── Same color system as WelcomePage ─────────────────────────────────────
  static const Color bgDeep        = Color(0xFF08060F);
  static const Color bgMid         = Color(0xFF100D1E);
  static const Color surfaceCard   = Color(0xFF1A1630);
  static const Color surfaceBorder = Color(0xFF2E2850);
  static const Color primaryPurple = Color(0xFF7C3AED);
  static const Color brightPurple  = Color(0xFF9F6FF5);
  static const Color accentViolet  = Color(0xFFB794F4);
  static const Color accentWhite   = Color(0xFFF8F5FF);
  static const Color mutedLavender = Color(0xFF8B7FC7);
  static const Color dimPurple     = Color(0xFF4A3E7A);
  static const Color logoGold      = Color(0xFFFFD700);
  static const Color logoDeepPurp  = Color(0xFF4834D4);

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void loginUser() async {
    final email    = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please fill in both fields'),
          backgroundColor: Colors.red.shade600,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }
    setState(() => _isLoading = true);
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => ModeSelectionPage()),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Login failed: ${e.toString()}'),
            backgroundColor: Colors.red.shade600,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _handleBackButton() {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => WelcomePage()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: BackButton(
          color: accentWhite,
          onPressed: _isLoading ? null : _handleBackButton,
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [bgDeep, bgMid, Color(0xFF130F28), bgDeep],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            stops: [0.0, 0.3, 0.7, 1.0],
          ),
        ),
        child: Stack(
          children: [
            // Top purple ambient glow — matches WelcomePage
            Positioned(
              top: -100,
              left: MediaQuery.of(context).size.width * 0.5 - 160,
              child: Container(
                width: 320,
                height: 320,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      primaryPurple.withOpacity(0.18),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            // Bottom-right teal glow
            Positioned(
              bottom: -80,
              right: -60,
              child: Container(
                width: 260,
                height: 260,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      Color(0xFF00D4FF).withOpacity(0.07),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            // Main content
            SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: 28, vertical: 40),
                  child: Column(
                    children: [
                      // Icon — matches WelcomePage gold accent
                      Hero(
                        tag: 'app_logo',
                        child: Container(
                          width: 88,
                          height: 88,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [primaryPurple, logoDeepPurp],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: primaryPurple.withOpacity(0.5),
                                blurRadius: 28,
                                spreadRadius: 4,
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.lock_open_rounded,
                            size: 42,
                            color: logoGold,
                          ),
                        ),
                      ),
                      SizedBox(height: 12),

                      // Brand label
                      Text(
                        "ELITEFIT",
                        style: TextStyle(
                          fontSize: 11,
                          color: accentViolet,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 5.0,
                        ),
                      ),
                      SizedBox(height: 10),

                      // Title
                      ShaderMask(
                        shaderCallback: (bounds) => LinearGradient(
                          colors: [accentWhite, accentViolet, brightPurple, accentWhite],
                        ).createShader(bounds),
                        child: Text(
                          "Welcome Back",
                          style: TextStyle(
                            fontSize: 32,
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        "Login to continue your journey",
                        style: TextStyle(
                          fontSize: 14,
                          color: mutedLavender,
                          fontWeight: FontWeight.w400,
                          letterSpacing: 0.3,
                        ),
                      ),
                      SizedBox(height: 40),

                      // Email Field
                      buildInputField(
                        "Email",
                        emailController,
                        false,
                        Icons.email_outlined,
                      ),
                      SizedBox(height: 16),

                      // Password Field
                      buildInputField(
                        "Password",
                        passwordController,
                        true,
                        Icons.lock_outline_rounded,
                      ),
                      SizedBox(height: 32),

                      // Login Button
                      SizedBox(
                        width: double.infinity,
                        child: GestureDetector(
                          onTap: _isLoading ? null : loginUser,
                          child: AnimatedContainer(
                            duration: Duration(milliseconds: 300),
                            padding: EdgeInsets.symmetric(vertical: 18),
                            decoration: BoxDecoration(
                              gradient: _isLoading
                                  ? LinearGradient(
                                  colors: [surfaceCard, surfaceCard])
                                  : LinearGradient(
                                colors: [
                                  primaryPurple,
                                  Color(0xFF5B21B6),
                                  logoDeepPurp,
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: _isLoading
                                  ? []
                                  : [
                                BoxShadow(
                                  color: primaryPurple.withOpacity(0.5),
                                  blurRadius: 24,
                                  spreadRadius: 2,
                                  offset: Offset(0, 8),
                                ),
                              ],
                            ),
                            child: _isLoading
                                ? Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor:
                                    AlwaysStoppedAnimation<Color>(
                                        accentViolet),
                                  ),
                                ),
                                SizedBox(width: 12),
                                Text(
                                  "Logging in...",
                                  style: TextStyle(
                                    color: mutedLavender,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 1.0,
                                  ),
                                ),
                              ],
                            )
                                : Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.login_rounded,
                                    color: Colors.white, size: 20),
                                SizedBox(width: 10),
                                Text(
                                  "LOGIN",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 2.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 20),

                      // Sign Up link
                      GestureDetector(
                        onTap: _isLoading
                            ? null
                            : () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => SignupPage()),
                        ),
                        child: RichText(
                          text: TextSpan(
                            text: "Don't have an account?  ",
                            style: TextStyle(
                              color: mutedLavender,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                            children: [
                              TextSpan(
                                text: "Sign Up",
                                style: TextStyle(
                                  color: _isLoading
                                      ? dimPurple
                                      : brightPurple,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  decoration: TextDecoration.underline,
                                  decorationColor: brightPurple,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildInputField(
      String label,
      TextEditingController controller,
      bool obscure,
      IconData icon,
      ) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      enabled: !_isLoading,
      style: TextStyle(
        color: _isLoading ? mutedLavender : accentWhite,
        fontSize: 15,
      ),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(
          color: _isLoading ? dimPurple : mutedLavender,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        prefixIcon: Icon(
          icon,
          color: _isLoading ? dimPurple : accentViolet,
          size: 20,
        ),
        filled: true,
        fillColor: _isLoading
            ? surfaceCard.withOpacity(0.5)
            : surfaceCard,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: surfaceBorder, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: brightPurple, width: 2),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: dimPurple.withOpacity(0.3), width: 1),
        ),
      ),
    );
  }
}