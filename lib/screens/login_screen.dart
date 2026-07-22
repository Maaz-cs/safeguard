import 'dart:math';
import 'dart:ui';

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../app_state.dart';

/// ─────────────────────────────────────────────
/// 11) Neon Color Palette
/// ─────────────────────────────────────────────
class NeonColors {
  static const background = Color(0xff0F172A);
  static const surface = Color(0xff111827);
  static const purple = Color(0xff8B5CF6);
  static const pink = Color(0xffEC4899);
  static const blue = Color(0xff3B82F6);
  static const cyan = Color(0xff06B6D4);
  static const green = Color(0xff22C55E);
  static const white = Colors.white;
  static const fieldFill = Color(0xff1A2035);
}

/// ─────────────────────────────────────────────
/// Login Screen
/// ─────────────────────────────────────────────
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onLogin() {
    if (_formKey.currentState?.validate() ?? false) {
      Provider.of<AppState>(context, listen: false).login(
        email: _emailController.text.trim(),
      );

      Navigator.pushNamedAndRemoveUntil(context, '/dashboard', (route) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1) Background — gradient container instead of solid color
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xff0F172A),
              Color(0xff111827),
              Color(0xff1E1B4B),
              Color(0xff0F172A),
            ],
          ),
        ),
        child: Stack(
          children: [
            const GalaxyBackground(),
            const FloatingParticles(),
            Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 40,
                ),
                // 10) Screen Animation — FadeIn + SlideUp, 800ms
                child: FadeInUp(
                  duration: const Duration(milliseconds: 800),
                  child: _buildGlassCard(context),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ─────────────────────────────────────────────
  /// 2) Glassmorphism Card
  /// ─────────────────────────────────────────────
  Widget _buildGlassCard(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          width: 420,
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(.08),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: Colors.white.withOpacity(.12)),
            boxShadow: [
              BoxShadow(
                color: Colors.purple.withOpacity(.20),
                blurRadius: 50,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildLogo(),
                const SizedBox(height: 24),
                _buildHeader(),
                const SizedBox(height: 28),
                _buildSocialButtons(),
                const SizedBox(height: 24),
                _buildDivider(),
                const SizedBox(height: 24),
                _buildEmailField(),
                const SizedBox(height: 16),
                _buildPasswordField(),
                const SizedBox(height: 10),
                _buildForgotPassword(),
                const SizedBox(height: 24),
                _buildLoginButton(),
                const SizedBox(height: 16),
                _buildWhatsAppButton(),
                const SizedBox(height: 24),
                _buildSignUpRow(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Container(
      height: 72,
      width: 72,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          colors: [NeonColors.blue, NeonColors.purple, NeonColors.pink],
        ),
        boxShadow: [
          // 12) Neon glow
          BoxShadow(
            color: NeonColors.purple.withOpacity(.5),
            blurRadius: 30,
            spreadRadius: 2,
          ),
        ],
      ),
      child: const Icon(Icons.shield_rounded, color: Colors.white, size: 36),
    );
  }

  /// ─────────────────────────────────────────────
  /// 3) Typography — Poppins
  /// ─────────────────────────────────────────────
  Widget _buildHeader() {
    return Column(
      children: [
        Text(
          'Welcome Back',
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            fontSize: 34,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Sign in to your account',
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(color: Colors.white70),
        ),
      ],
    );
  }

  /// ─────────────────────────────────────────────
  /// 7) Google / Microsoft Buttons
  /// ─────────────────────────────────────────────
  Widget _buildSocialButtons() {
    return Row(
      children: [
        Expanded(child: _socialButton(label: 'Google', icon: Icons.g_mobiledata_rounded, onTap: () {})),
        const SizedBox(width: 14),
        Expanded(child: _socialButton(label: 'Microsoft', icon: Icons.window_rounded, onTap: () {})),
      ],
    );
  }

  Widget _socialButton({
    required String label,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          height: 48,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(.06),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.white.withOpacity(.12)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: Colors.white, size: 22),
              const SizedBox(width: 8),
              Text(
                label,
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Row(
      children: [
        Expanded(child: Divider(color: Colors.white.withOpacity(.15))),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'or continue with email',
            style: GoogleFonts.poppins(color: Colors.white54, fontSize: 12),
          ),
        ),
        Expanded(child: Divider(color: Colors.white.withOpacity(.15))),
      ],
    );
  }

  /// ─────────────────────────────────────────────
  /// 4) TextFields
  /// ─────────────────────────────────────────────
  InputDecoration _fieldDecoration({
    required String hint,
    required IconData icon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: GoogleFonts.poppins(color: Colors.white38, fontSize: 14),
      prefixIcon: Icon(icon, color: Colors.white54, size: 20),
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: NeonColors.fieldFill,
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Colors.white10),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xff8B5CF6), width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: NeonColors.pink),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: NeonColors.pink, width: 2),
      ),
    );
  }

  Widget _buildEmailField() {
    return TextFormField(
      controller: _emailController,
      keyboardType: TextInputType.emailAddress,
      style: GoogleFonts.poppins(color: Colors.white),
      cursorColor: NeonColors.purple,
      decoration: _fieldDecoration(
        hint: 'Email',
        icon: Icons.mail_outline_rounded,
      ),
      validator: (v) {
        if (v == null || v.trim().isEmpty) return 'Email is required';
        if (!v.contains('@')) return 'Enter a valid email';
        return null;
      },
    );
  }

  Widget _buildPasswordField() {
    return TextFormField(
      controller: _passwordController,
      obscureText: _obscurePassword,
      style: GoogleFonts.poppins(color: Colors.white),
      cursorColor: NeonColors.purple,
      decoration: _fieldDecoration(
        hint: 'Password',
        icon: Icons.lock_outline_rounded,
        suffixIcon: IconButton(
          icon: Icon(
            _obscurePassword
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
            color: Colors.white54,
            size: 20,
          ),
          onPressed: () =>
              setState(() => _obscurePassword = !_obscurePassword),
        ),
      ),
      validator: (v) {
        if (v == null || v.isEmpty) return 'Password is required';
        return null;
      },
    );
  }

  Widget _buildForgotPassword() {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: () {},
        child: Text(
          'Forgot Password?',
          style: GoogleFonts.poppins(
            color: NeonColors.cyan,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  /// ─────────────────────────────────────────────
  /// 5) Login Button — gradient + neon glow
  /// ─────────────────────────────────────────────
  Widget _buildLoginButton() {
    return Container(
      height: 58,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: const LinearGradient(
          colors: [
            Color(0xff3B82F6),
            Color(0xff8B5CF6),
            Color(0xffEC4899),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xff8B5CF6).withOpacity(.5),
            blurRadius: 20,
          ),
          // 12) Extra neon glow
          BoxShadow(
            color: const Color(0xffEC4899).withOpacity(.35),
            blurRadius: 30,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: _onLogin,
          borderRadius: BorderRadius.circular(14),
          child: Center(
            child: Text(
              'Login',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// ─────────────────────────────────────────────
  /// 6) WhatsApp Button
  /// ─────────────────────────────────────────────
  Widget _buildWhatsAppButton() {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: NeonColors.green,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: NeonColors.green.withOpacity(.35),
            blurRadius: 20,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(14),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.chat_rounded, color: Colors.white, size: 22),
              const SizedBox(width: 10),
              Text(
                'Continue with WhatsApp',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSignUpRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Don't have an account? ",
          style: GoogleFonts.poppins(color: Colors.white54, fontSize: 13),
        ),
        GestureDetector(
          onTap: () {},
          child: Text(
            'Sign Up',
            style: GoogleFonts.poppins(
              color: NeonColors.purple,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

/// ─────────────────────────────────────────────
/// 8) Cosmic Background — glow circles
/// ─────────────────────────────────────────────
class GalaxyBackground extends StatelessWidget {
  const GalaxyBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Cyan glow — top left
        Positioned(
          left: -120,
          top: -120,
          child: Container(
            height: 260,
            width: 260,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [Color(0xff06B6D4), Colors.transparent],
              ),
            ),
          ),
        ),
        // Purple glow — bottom right
        Positioned(
          right: -120,
          bottom: -120,
          child: Container(
            height: 300,
            width: 300,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  NeonColors.purple.withOpacity(.6),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
        // Pink glow — bottom left
        Positioned(
          left: -100,
          bottom: -80,
          child: Container(
            height: 240,
            width: 240,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  NeonColors.pink.withOpacity(.5),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// ─────────────────────────────────────────────
/// 9) Floating Particles — ~50 twinkling stars
/// ─────────────────────────────────────────────
class FloatingParticles extends StatefulWidget {
  const FloatingParticles({super.key, this.particleCount = 50});

  final int particleCount;

  @override
  State<FloatingParticles> createState() => _FloatingParticlesState();
}

class _FloatingParticlesState extends State<FloatingParticles>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final List<_Particle> _particles;
  final _random = Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _particles = List.generate(widget.particleCount, (index) {
      return _Particle(
        dx: _random.nextDouble(),
        dy: _random.nextDouble(),
        size: 1.5 + _random.nextDouble() * 1.5,
        phase: _random.nextDouble(),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return Stack(
            children: _particles.map((p) {
              // Twinkle: opacity oscillates, offset per-particle by phase
              final t = (_controller.value + p.phase) % 1.0;
              final opacity = 0.2 + 0.8 * (0.5 - (t - 0.5).abs()) * 2;

              return Positioned(
                left: p.dx * size.width,
                top: p.dy * size.height,
                child: Opacity(
                  opacity: opacity.clamp(0.0, 1.0),
                  child: Container(
                    height: p.size,
                    width: p.size,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}

class _Particle {
  const _Particle({
    required this.dx,
    required this.dy,
    required this.size,
    required this.phase,
  });

  final double dx;
  final double dy;
  final double size;
  final double phase;
}