import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../app_state.dart';
// Reuses NeonColors, GalaxyBackground and FloatingParticles from the login screen.
import 'login_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  void _handleSafeExit(BuildContext context) {
    // Clear session and return to a blank/neutral screen immediately.
    Provider.of<AppState>(context, listen: false).logout();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Safe Exit triggered: Redirecting to search...'),
        backgroundColor: NeonColors.green,
      ),
    );
    // In a real browser app, we'd do window.open('https://www.google.com', '_self')
  }

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppState>(context);

    return Scaffold(
      // 1) Gradient background instead of solid color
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
            SafeArea(
              child: Stack(
                children: [
                  SingleChildScrollView(
                    child: Center(
                      child: Container(
                        constraints: const BoxConstraints(maxWidth: 1200),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 32,
                        ),
                        // FadeIn + SlideUp entrance, 800ms (no extra package needed)
                        child: _FadeSlideIn(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              // Top space so content doesn't sit under the exit button.
                              const SizedBox(height: 36),
                              _buildHeroCard(context, state),
                              const SizedBox(height: 20),
                              _buildTrustBadges(),
                              const SizedBox(height: 20),
                              _buildBentoGrid(),
                              const SizedBox(height: 20),
                              _buildSosCard(context, state),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Always-visible quick exit control, pinned above scroll content.
                  Positioned(
                    top: 8,
                    right: 8,
                    child: _buildQuickExit(context),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ─────────────────────────────────────────────
  /// Hero glass card
  /// ─────────────────────────────────────────────
  Widget _buildHeroCard(BuildContext context, AppState state) {
    return _GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 44,
                width: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [
                      NeonColors.blue,
                      NeonColors.purple,
                      NeonColors.pink,
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: NeonColors.purple.withOpacity(.5),
                      blurRadius: 20,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: const Icon(Icons.shield_rounded,
                    color: Colors.white, size: 24),
              ),
              const SizedBox(width: 12),
              Text(
                'Safe Guard',
                style: GoogleFonts.poppins(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            'You are not alone.\nYour safety is our priority.',
            style: GoogleFonts.poppins(
              fontSize: 34,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'A secure portal for reporting, legal guidance, and immediate assistance. '
            'Every step is private, calm, and designed to protect your identity.',
            style: GoogleFonts.poppins(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 24),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Gradient primary button — same as login button style
              _GradientButton(
                label: 'Continue anonymously',
                onTap: () {
                  state.continueAnonymously();
                  Navigator.pushNamed(context, '/dashboard');
                },
              ),
              const SizedBox(height: 12),
              // Glass secondary button — same style as Google/Microsoft buttons
              _GlassButton(
                label: 'Log in / Register',
                onTap: () => Navigator.pushNamed(context, '/login'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// ─────────────────────────────────────────────
  /// Trust badges
  /// ─────────────────────────────────────────────
  Widget _buildTrustBadges() {
    return const Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        _TrustBadge(icon: Icons.lock, label: 'Encrypted and private'),
        _TrustBadge(icon: Icons.gavel, label: 'Verified legal support'),
        _TrustBadge(icon: Icons.verified_user, label: 'Zero-log policy'),
      ],
    );
  }

  /// ─────────────────────────────────────────────
  /// Bento grid
  /// ─────────────────────────────────────────────
  Widget _buildBentoGrid() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.2,
      children: const [
        _BentoCard(
          title: 'Anonymous reporting',
          description: 'Submit incidents in a calm and protected way.',
          icon: Icons.policy_rounded,
          accent: NeonColors.blue,
        ),
        _BentoCard(
          title: 'Legal readiness',
          description: 'Connect with advocates and legal guidance.',
          icon: Icons.balance_rounded,
          accent: NeonColors.purple,
        ),
        _BentoCard(
          title: 'Emergency care',
          description: 'Reach police help and urgent support quickly.',
          icon: Icons.emergency_rounded,
          accent: NeonColors.pink,
        ),
        _BentoCard(
          title: 'Community care',
          description: 'Stay connected to trusted contacts and help posts.',
          icon: Icons.group_rounded,
          accent: NeonColors.cyan,
        ),
      ],
    );
  }

  /// ─────────────────────────────────────────────
  /// SOS card — pink/red neon emergency style
  /// ─────────────────────────────────────────────
  Widget _buildSosCard(BuildContext context, AppState state) {
    return _GlassCard(
      glowColor: NeonColors.pink,
      borderColor: NeonColors.pink.withOpacity(.35),
      child: Row(
        children: [
          Container(
            height: 52,
            width: 52,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: NeonColors.pink.withOpacity(.15),
              boxShadow: [
                BoxShadow(
                  color: NeonColors.pink.withOpacity(.35),
                  blurRadius: 30,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: const Icon(Icons.sos_rounded,
                color: NeonColors.pink, size: 30),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Immediate danger?',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'If you are in immediate danger, trigger the emergency route and reach help swiftly.',
                  style: GoogleFonts.poppins(
                      color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            width: 90,
            child: _GradientButton(
              label: 'SOS',
              height: 48,
              colors: const [NeonColors.pink, Color(0xffEF4444)],
              glowColor: NeonColors.pink,
              onTap: () {
                state.activateSos();
                Navigator.pushNamed(context, '/dashboard');
              },
            ),
          ),
        ],
      ),
    );
  }

  /// ─────────────────────────────────────────────
  /// Quick exit pill
  /// ─────────────────────────────────────────────
  Widget _buildQuickExit(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () => _handleSafeExit(context),
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(.08),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.white.withOpacity(.12)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.exit_to_app_rounded,
                      size: 18, color: Colors.white70),
                  const SizedBox(width: 6),
                  Text(
                    'Quick exit',
                    style: GoogleFonts.poppins(
                      color: Colors.white70,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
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

/// ─────────────────────────────────────────────
/// Glassmorphism card — same recipe as login.dart
/// ─────────────────────────────────────────────
class _GlassCard extends StatelessWidget {
  final Widget child;
  final Color glowColor;
  final Color? borderColor;

  const _GlassCard({
    required this.child,
    this.glowColor = Colors.purple,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(.08),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: borderColor ?? Colors.white.withOpacity(.12),
            ),
            boxShadow: [
              BoxShadow(
                color: glowColor.withOpacity(.20),
                blurRadius: 50,
                spreadRadius: 5,
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

/// ─────────────────────────────────────────────
/// Gradient primary button — same as login button
/// ─────────────────────────────────────────────
class _GradientButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final double height;
  final List<Color> colors;
  final Color glowColor;

  const _GradientButton({
    required this.label,
    required this.onTap,
    this.height = 58,
    this.colors = const [
      Color(0xff3B82F6),
      Color(0xff8B5CF6),
      Color(0xffEC4899),
    ],
    this.glowColor = const Color(0xff8B5CF6),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: LinearGradient(colors: colors),
        boxShadow: [
          BoxShadow(
            color: glowColor.withOpacity(.5),
            blurRadius: 20,
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Center(
            child: Text(
              label,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// ─────────────────────────────────────────────
/// Glass secondary button — same as Google/Microsoft buttons
/// ─────────────────────────────────────────────
class _GlassButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _GlassButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          height: 56,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(.06),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.white.withOpacity(.12)),
          ),
          child: Center(
            child: Text(
              label,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// ─────────────────────────────────────────────
/// Trust badge
/// ─────────────────────────────────────────────
class _TrustBadge extends StatelessWidget {
  final IconData icon;
  final String label;

  const _TrustBadge({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.06),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withOpacity(.12)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: NeonColors.cyan, size: 18),
          const SizedBox(width: 8),
          Text(
            label,
            style: GoogleFonts.poppins(
              color: Colors.white70,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

/// ─────────────────────────────────────────────
/// Bento card — glass style with neon accent icon
/// ─────────────────────────────────────────────
class _BentoCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final Color accent;

  const _BentoCard({
    required this.title,
    required this.description,
    required this.icon,
    this.accent = NeonColors.purple,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(.08),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: Colors.white.withOpacity(.12)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: accent.withOpacity(.15),
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: accent.withOpacity(.35),
                      blurRadius: 20,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: Icon(icon, color: accent, size: 24),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                description,
                style: GoogleFonts.poppins(
                  color: Colors.white70,
                  fontSize: 12.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// ─────────────────────────────────────────────
/// FadeIn + SlideUp entrance (800ms, no package needed)
/// ─────────────────────────────────────────────
class _FadeSlideIn extends StatelessWidget {
  final Widget child;

  const _FadeSlideIn({required this.child});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeOut,
      builder: (context, value, animatedChild) => Opacity(
        opacity: value,
        child: Transform.translate(
          offset: Offset(0, 40 * (1 - value)),
          child: animatedChild,
        ),
      ),
      child: child,
    );
  }
}