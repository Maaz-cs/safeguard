// lib/widgets/neon_components.dart
//
// Shared "neon galaxy glassmorphism" design system for Safe Guard.
// Every restyled screen imports this file instead of guardian_components.dart.

import 'dart:math';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// ─────────────────────────────────────────────
/// Neon Color Palette
/// ─────────────────────────────────────────────
class NeonColors {
  static const background = Color(0xff0F172A);
  static const surface = Color(0xff111827);
  static const purple = Color(0xff8B5CF6);
  static const pink = Color(0xffEC4899);
  static const blue = Color(0xff3B82F6);
  static const cyan = Color(0xff06B6D4);
  static const green = Color(0xff22C55E);
  static const red = Color(0xffEF4444);
  static const white = Colors.white;
  static const fieldFill = Color(0xff1A2035);
}

/// ─────────────────────────────────────────────
/// Galaxy glow circles background
/// ─────────────────────────────────────────────
class GalaxyBackground extends StatelessWidget {
  const GalaxyBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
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
/// Twinkling floating particles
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

/// ─────────────────────────────────────────────
/// FadeIn + SlideUp entrance (800ms, no package)
/// ─────────────────────────────────────────────
class FadeSlideIn extends StatelessWidget {
  final Widget child;

  const FadeSlideIn({super.key, required this.child});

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

/// ─────────────────────────────────────────────
/// Page scaffold: gradient bg + galaxy + particles + header
/// ─────────────────────────────────────────────
class NeonPageScaffold extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget body;
  final VoidCallback? safeAction;
  final bool showBackButton;
  final Widget? bottomBar;

  const NeonPageScaffold({
    super.key,
    required this.title,
    this.subtitle,
    required this.body,
    this.safeAction,
    this.showBackButton = true,
    this.bottomBar,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: bottomBar,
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
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                    child: Row(
                      children: [
                        if (showBackButton && Navigator.canPop(context)) ...[
                          _GlassIconButton(
                            icon: Icons.arrow_back_ios_new_rounded,
                            onTap: () => Navigator.pop(context),
                          ),
                          const SizedBox(width: 12),
                        ],
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                title,
                                style: GoogleFonts.poppins(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                              if (subtitle != null)
                                Text(
                                  subtitle!,
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    color: Colors.white54,
                                  ),
                                ),
                            ],
                          ),
                        ),
                        if (safeAction != null) ...[
                          const SizedBox(width: 12),
                          _SafeExitPill(onTap: safeAction!),
                        ],
                      ],
                    ),
                  ),
                  Expanded(child: FadeSlideIn(child: body)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GlassIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _GlassIconButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          height: 38,
          width: 38,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(.06),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white.withOpacity(.12)),
          ),
          child: Icon(icon, color: Colors.white, size: 17),
        ),
      ),
    );
  }
}

class _SafeExitPill extends StatelessWidget {
  final VoidCallback onTap;

  const _SafeExitPill({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(.08),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.white.withOpacity(.12)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.shield_outlined,
                  size: 16, color: Colors.white70),
              const SizedBox(width: 6),
              Text(
                'Safe exit',
                style: GoogleFonts.poppins(
                  color: Colors.white70,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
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
/// Glassmorphism card
/// ─────────────────────────────────────────────
class NeonCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final Color glow;
  final Color? borderColor;
  final EdgeInsetsGeometry padding;

  const NeonCard({
    super.key,
    required this.child,
    this.onTap,
    this.glow = NeonColors.purple,
    this.borderColor,
    this.padding = const EdgeInsets.all(20),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: glow.withOpacity(.18),
            blurRadius: 30,
            spreadRadius: 2,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(22),
              child: Container(
                width: double.infinity,
                padding: padding,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(.08),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                    color: borderColor ?? Colors.white.withOpacity(.12),
                  ),
                ),
                child: child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// ─────────────────────────────────────────────
/// Input decoration + text field
/// ─────────────────────────────────────────────
InputDecoration neonInputDecoration({
  String? hint,
  IconData? icon,
  Widget? suffixIcon,
}) {
  return InputDecoration(
    hintText: hint,
    hintStyle: GoogleFonts.poppins(color: Colors.white38, fontSize: 14),
    prefixIcon:
        icon != null ? Icon(icon, color: Colors.white54, size: 20) : null,
    suffixIcon: suffixIcon,
    filled: true,
    fillColor: NeonColors.fieldFill,
    contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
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
    errorStyle: GoogleFonts.poppins(color: NeonColors.pink, fontSize: 11),
  );
}

class NeonTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String? hint;
  final IconData? icon;
  final int maxLines;
  final bool obscureText;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;

  const NeonTextField({
    super.key,
    required this.controller,
    required this.label,
    this.hint,
    this.icon,
    this.maxLines = 1,
    this.obscureText = false,
    this.suffixIcon,
    this.keyboardType,
    this.validator,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            color: Colors.white70,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          obscureText: obscureText,
          keyboardType: keyboardType,
          validator: validator,
          onChanged: onChanged,
          style: GoogleFonts.poppins(color: Colors.white, fontSize: 14),
          cursorColor: NeonColors.purple,
          decoration: neonInputDecoration(
            hint: hint,
            icon: icon,
            suffixIcon: suffixIcon,
          ),
        ),
      ],
    );
  }
}

/// ─────────────────────────────────────────────
/// Gradient primary button
/// ─────────────────────────────────────────────
class NeonPrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final IconData? icon;
  final double height;
  final List<Color> colors;
  final Color glowColor;

  const NeonPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.height = 52,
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
          BoxShadow(color: glowColor.withOpacity(.5), blurRadius: 20),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(14),
          child: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  Icon(icon, color: Colors.white, size: 20),
                  const SizedBox(width: 8),
                ],
                Flexible(
                  child: Text(
                    label,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// ─────────────────────────────────────────────
/// Glass secondary button
/// ─────────────────────────────────────────────
class NeonSecondaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final IconData? icon;

  const NeonSecondaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          height: 52,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(.06),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.white.withOpacity(.12)),
          ),
          child: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  Icon(icon, color: Colors.white, size: 20),
                  const SizedBox(width: 8),
                ],
                Text(
                  label,
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// ─────────────────────────────────────────────
/// Status chip
/// ─────────────────────────────────────────────
class NeonStatusChip extends StatelessWidget {
  final String label;
  final Color color;

  const NeonStatusChip({super.key, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withOpacity(.15),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withOpacity(.5)),
        boxShadow: [
          BoxShadow(color: color.withOpacity(.25), blurRadius: 12),
        ],
      ),
      child: Text(
        label,
        style: GoogleFonts.poppins(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// ─────────────────────────────────────────────
/// Section header
/// ─────────────────────────────────────────────
class NeonSectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;

  const NeonSectionHeader({super.key, required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        if (subtitle != null)
          Text(
            subtitle!,
            style: GoogleFonts.poppins(fontSize: 12, color: Colors.white54),
          ),
      ],
    );
  }
}

/// ─────────────────────────────────────────────
/// Neon icon badge (accent-tinted, glowing)
/// ─────────────────────────────────────────────
class NeonIconBadge extends StatelessWidget {
  final IconData icon;
  final Color accent;
  final double size;

  const NeonIconBadge({
    super.key,
    required this.icon,
    this.accent = NeonColors.purple,
    this.size = 24,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: accent.withOpacity(.15),
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: accent.withOpacity(.35),
            blurRadius: 18,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Icon(icon, color: accent, size: size),
    );
  }
}

/// ─────────────────────────────────────────────
/// Neon snackbar helper
/// ─────────────────────────────────────────────
void showNeonSnackBar(BuildContext context, String message,
    {Color color = NeonColors.purple}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      behavior: SnackBarBehavior.floating,
      backgroundColor: NeonColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: color.withOpacity(.5)),
      ),
      content: Text(
        message,
        style: GoogleFonts.poppins(color: Colors.white, fontSize: 13),
      ),
    ),
  );
}