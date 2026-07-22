import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme.dart';

class GuardianGlassFilter extends StatelessWidget {
  final Widget child;
  final BorderRadius borderRadius;
  final double blurSigma;
  final Color? color;

  const GuardianGlassFilter({
    super.key,
    required this.child,
    this.borderRadius = const BorderRadius.all(Radius.circular(20)),
    this.blurSigma = 18,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
        child: Container(
          decoration: BoxDecoration(
            color: color ?? GuardianTheme.glassFill,
            borderRadius: borderRadius,
            border: Border.all(color: GuardianTheme.glassBorder, width: 1.2),
          ),
          child: child,
        ),
      ),
    );
  }
}

/// ---------------------------------------------------------------------
/// 💎 GuardianCard — Glassmorphism + Soft UI
/// Frosted glass panel: blurred, translucent, soft border, large radius.
/// Optional [onTap] gives a ripple for list-item / navigation cards
/// (support directory, legal aid, case list, feature grid, etc.).
/// ---------------------------------------------------------------------
class GuardianCard extends StatelessWidget {
  final Widget child;
  final Color? color;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final VoidCallback? onTap;

  const GuardianCard({
    super.key,
    required this.child,
    this.color,
    this.padding = const EdgeInsets.all(GuardianTheme.spacingLg),
    this.borderRadius = GuardianTheme.borderMd,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: GuardianTheme.cardShadow,
      ),
      child: GuardianGlassFilter(
        borderRadius: BorderRadius.circular(borderRadius),
        child: Material(
          color: color ?? GuardianTheme.glassFill,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(borderRadius),
            child: Container(
              padding: padding,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(borderRadius),
                border: Border.all(color: GuardianTheme.glassBorder, width: 1),
              ),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

/// ---------------------------------------------------------------------
/// 🎨 GuardianPrimaryButton — Gradient neon button with glow + hover.
/// ---------------------------------------------------------------------
class GuardianPrimaryButton extends StatefulWidget {
  final String label;
  final VoidCallback? onPressed;
  final Gradient gradient;
  final IconData? icon;

  const GuardianPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.gradient = GuardianTheme.gradientPrimary,
    this.icon,
  });

  @override
  State<GuardianPrimaryButton> createState() => _GuardianPrimaryButtonState();
}

class _GuardianPrimaryButtonState extends State<GuardianPrimaryButton> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedScale(
        scale: _hovering ? 1.02 : 1.0,
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeOut,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(GuardianTheme.borderPill),
            gradient: widget.gradient,
            boxShadow: GuardianTheme.glow(
              GuardianTheme.neonPurple,
              opacity: _hovering ? 0.55 : 0.35,
              blur: _hovering ? 28 : 18,
            ),
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(GuardianTheme.borderPill),
              onTap: widget.onPressed,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: GuardianTheme.spacingLg,
                  vertical: 14,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (widget.icon != null) ...[
                      Icon(widget.icon, size: 18, color: Colors.white),
                      const SizedBox(width: 8),
                    ],
                    Flexible(
                      child: Text(
                        widget.label,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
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
    );
  }
}

/// ---------------------------------------------------------------------
/// 🥂 GuardianSecondaryButton — Glass outline button (no fill gradient).
/// ---------------------------------------------------------------------
class GuardianSecondaryButton extends StatefulWidget {
  final String label;
  final VoidCallback? onPressed;

  const GuardianSecondaryButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  @override
  State<GuardianSecondaryButton> createState() => _GuardianSecondaryButtonState();
}

class _GuardianSecondaryButtonState extends State<GuardianSecondaryButton> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(GuardianTheme.borderPill),
          color: _hovering
              ? GuardianTheme.neonCyan.withOpacity(0.10)
              : GuardianTheme.glassFill,
          border: Border.all(
            color: _hovering
                ? GuardianTheme.neonCyan.withOpacity(0.6)
                : GuardianTheme.glassBorder,
            width: 1.2,
          ),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(GuardianTheme.borderPill),
            onTap: widget.onPressed,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: GuardianTheme.spacingLg,
                vertical: 14,
              ),
              child: Text(
                widget.label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: GuardianTheme.primaryText,
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// ---------------------------------------------------------------------
/// ⌨️ GuardianTextField — Glass-styled form field.
/// Wraps TextFormField so every screen's search/inquiry/report inputs
/// (login, contact, feedback, doctor/lawyer/shelter search, chatbot...)
/// share one look: soft fill, rounded border, cyan focus ring.
/// ---------------------------------------------------------------------
class GuardianTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String? hint;
  final IconData? icon;
  final Widget? suffixIcon;
  final bool obscureText;
  final int maxLines;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final String? Function(String?)? validator;
  final void Function(String)? onSubmitted;
  final void Function(String)? onChanged;

  const GuardianTextField({
    super.key,
    required this.controller,
    required this.label,
    this.hint,
    this.icon,
    this.suffixIcon,
    this.obscureText = false,
    this.maxLines = 1,
    this.keyboardType,
    this.textInputAction,
    this.validator,
    this.onSubmitted,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      maxLines: obscureText ? 1 : maxLines,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      validator: validator,
      onFieldSubmitted: onSubmitted,
      onChanged: onChanged,
      style: const TextStyle(color: GuardianTheme.primaryText),
      cursorColor: GuardianTheme.neonCyan,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: icon != null ? Icon(icon, color: GuardianTheme.secondaryText, size: 20) : null,
        suffixIcon: suffixIcon,
      ),
    );
  }
}

/// ---------------------------------------------------------------------
/// 🏷️ GuardianStatusChip — Small pill for status/verification labels
/// (Resolved, In Review, Verified, Open, Full...).
/// ---------------------------------------------------------------------
class GuardianStatusChip extends StatelessWidget {
  final String label;
  final Color color;

  const GuardianStatusChip({super.key, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(GuardianTheme.borderPill),
        border: Border.all(color: color.withOpacity(0.5)),
      ),
      child: Text(
        label,
        style: TextStyle(color: color, fontWeight: FontWeight.w600, fontSize: 12),
      ),
    );
  }
}

/// ---------------------------------------------------------------------
/// 📑 GuardianSectionHeader — Title + optional subtitle for list sections.
/// ---------------------------------------------------------------------
class GuardianSectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;

  const GuardianSectionHeader({super.key, required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: textTheme.titleMedium?.copyWith(color: GuardianTheme.primaryText, fontWeight: FontWeight.w700),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 4),
          Text(subtitle!, style: textTheme.bodySmall?.copyWith(color: GuardianTheme.secondaryText)),
        ],
      ],
    );
  }
}

/// ---------------------------------------------------------------------
/// 🧭 GuardianPageScaffold — Standard inner-screen shell.
/// Nebula background + top bar (back button, title/subtitle, optional
/// quick-exit chip) + body. Used by every screen except Welcome/Login,
/// which build their own full-bleed Scaffold.
/// ---------------------------------------------------------------------
class GuardianPageScaffold extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget body;
  final VoidCallback? safeAction;
  final bool showBackButton;
  final List<Widget>? actions;

  /// Optional floating glass bottom nav (see [GuardianBottomNav]). Overlays
  /// the body rather than shrinking it, so give `body`'s scroll content
  /// ~90px of bottom padding when this is set, to avoid the nav covering
  /// the last item.
  final Widget? bottomNav;

  const GuardianPageScaffold({
    super.key,
    required this.title,
    this.subtitle,
    required this.body,
    this.safeAction,
    this.showBackButton = true,
    this.actions,
    this.bottomNav,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GuardianTheme.background,
      body: Container(
        decoration: BoxDecoration(gradient: GuardianTheme.backgroundGradient),
        child: SafeArea(
          child: Stack(
            children: [
              Column(
                children: [
                  _GuardianTopBar(
                    title: title,
                    subtitle: subtitle,
                    showBackButton: showBackButton,
                    safeAction: safeAction,
                    actions: actions,
                  ),
                  Expanded(child: body),
                ],
              ),
              if (bottomNav != null) Positioned(left: 0, right: 0, bottom: 0, child: bottomNav!),
            ],
          ),
        ),
      ),
    );
  }
}

class _GuardianTopBar extends StatelessWidget {
  final String title;
  final String? subtitle;
  final bool showBackButton;
  final VoidCallback? safeAction;
  final List<Widget>? actions;

  const _GuardianTopBar({
    required this.title,
    this.subtitle,
    required this.showBackButton,
    this.safeAction,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final canPop = Navigator.of(context).canPop();
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        GuardianTheme.spacingMd,
        GuardianTheme.spacingSm,
        GuardianTheme.spacingMd,
        GuardianTheme.spacingSm,
      ),
      child: Row(
        children: [
          if (showBackButton && canPop)
            IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded, color: GuardianTheme.primaryText, size: 18),
              onPressed: () => Navigator.of(context).pop(),
            ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: textTheme.titleMedium?.copyWith(
                    color: GuardianTheme.primaryText,
                    fontWeight: FontWeight.w700,
                    fontSize: 18,
                  ),
                ),
                if (subtitle != null)
                  Text(subtitle!, style: textTheme.bodySmall?.copyWith(color: GuardianTheme.secondaryText)),
              ],
            ),
          ),
          if (actions != null) ...actions!,
          if (safeAction != null) _QuickExitChip(onTap: safeAction!),
        ],
      ),
    );
  }
}

class _QuickExitChip extends StatelessWidget {
  final VoidCallback onTap;
  const _QuickExitChip({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(GuardianTheme.borderPill),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: GuardianTheme.glassFill,
            borderRadius: BorderRadius.circular(GuardianTheme.borderPill),
            border: Border.all(color: GuardianTheme.glassBorder),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(Icons.exit_to_app_rounded, size: 16, color: GuardianTheme.secondaryText),
              SizedBox(width: 6),
              Text(
                'Quick exit',
                style: TextStyle(color: GuardianTheme.secondaryText, fontWeight: FontWeight.w600, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// ---------------------------------------------------------------------
/// 🖼️ GuardianFeatureImage — Glass-framed illustration for feature cards,
/// hero banners, and empty states. Wraps an image in a soft glass frame
/// with a subtle neon glow and a bottom scrim so overlaid text/icons stay
/// legible. Falls back to a neutral icon tile if the asset is missing so
/// screens never crash on a placeholder path during development.
///
/// Keep imagery abstract/symbolic (shields, safe houses, supportive
/// hands, stars, scales of justice) rather than literal or photographic —
/// this app supports people in sensitive situations, including reports
/// involving minors, so illustrations must never depict real people,
/// children, or distressing/abuse scenes.
/// ---------------------------------------------------------------------
class GuardianFeatureImage extends StatelessWidget {
  final String assetPath;
  final double height;
  final double borderRadius;
  final Widget? overlay;
  final Color glowColor;
  final BoxFit fit;

  const GuardianFeatureImage({
    super.key,
    required this.assetPath,
    this.height = 140,
    this.borderRadius = GuardianTheme.borderMd,
    this.overlay,
    this.glowColor = GuardianTheme.neonPurple,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: GuardianTheme.glow(glowColor, opacity: 0.25, blur: 20),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              assetPath,
              fit: fit,
              errorBuilder: (context, error, stackTrace) => Container(
                decoration: BoxDecoration(gradient: GuardianTheme.gradientPrimary.scale(0.15)),
                alignment: Alignment.center,
                child: const Icon(Icons.image_rounded, color: GuardianTheme.secondaryText, size: 32),
              ),
            ),
            // Bottom scrim so any overlaid label stays legible on busy art.
            const Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [Colors.black38, Colors.transparent],
                    stops: [0.0, 0.6],
                  ),
                ),
              ),
            ),
            if (overlay != null) Positioned(left: 12, bottom: 12, child: overlay!),
          ],
        ),
      ),
    );
  }
}

/// ---------------------------------------------------------------------
/// 🌌 GuardianSpaceBackground — Space/Galaxy backdrop with drifting stars
/// and a soft purple nebula glow. Reserved for hero screens (Welcome)
/// where an animated backdrop is worth the extra cost; GuardianPageScaffold
/// uses the static [GuardianTheme.backgroundGradient] for lighter screens.
/// ---------------------------------------------------------------------
class GuardianSpaceBackground extends StatefulWidget {
  final Widget child;
  final int starCount;

  const GuardianSpaceBackground({
    super.key,
    required this.child,
    this.starCount = 60,
  });

  @override
  State<GuardianSpaceBackground> createState() => _GuardianSpaceBackgroundState();
}

class _GuardianSpaceBackgroundState extends State<GuardianSpaceBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final List<_Star> _stars;

  @override
  void initState() {
    super.initState();
    final rnd = Random();
    _stars = List.generate(
      widget.starCount,
      (_) => _Star(
        dx: rnd.nextDouble(),
        dy: rnd.nextDouble(),
        radius: rnd.nextDouble() * 1.6 + 0.4,
        phase: rnd.nextDouble() * pi * 2,
        speed: rnd.nextDouble() * 0.8 + 0.4,
      ),
    );
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(gradient: GuardianTheme.backgroundGradient),
      child: Stack(
        fit: StackFit.expand,
        children: [
          AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              return CustomPaint(
                painter: _StarfieldPainter(_stars, _controller.value),
              );
            },
          ),
          widget.child,
        ],
      ),
    );
  }
}

class _Star {
  final double dx, dy, radius, phase, speed;
  _Star({
    required this.dx,
    required this.dy,
    required this.radius,
    required this.phase,
    required this.speed,
  });
}

class _StarfieldPainter extends CustomPainter {
  final List<_Star> stars;
  final double t;
  _StarfieldPainter(this.stars, this.t);

  @override
  void paint(Canvas canvas, Size size) {
    for (final star in stars) {
      final twinkle = (sin((t * 2 * pi * star.speed) + star.phase) + 1) / 2;
      final opacity = 0.15 + twinkle * 0.65;
      final paint = Paint()
        ..color = Colors.white.withOpacity(opacity)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 0.6);
      canvas.drawCircle(
        Offset(star.dx * size.width, star.dy * size.height),
        star.radius,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _StarfieldPainter oldDelegate) => true;
}

/// ---------------------------------------------------------------------
/// ✨ GuardianShimmer — loading shimmer sweep for skeleton states.
/// ---------------------------------------------------------------------
class GuardianShimmer extends StatefulWidget {
  final double width;
  final double height;
  final BorderRadius borderRadius;

  const GuardianShimmer({
    super.key,
    this.width = double.infinity,
    this.height = 16,
    this.borderRadius = const BorderRadius.all(Radius.circular(8)),
  });

  @override
  State<GuardianShimmer> createState() => _GuardianShimmerState();
}

class _GuardianShimmerState extends State<GuardianShimmer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return ClipRRect(
          borderRadius: widget.borderRadius,
          child: ShaderMask(
            shaderCallback: (rect) {
              return LinearGradient(
                begin: Alignment(-1 + _controller.value * 3, 0),
                end: Alignment(0 + _controller.value * 3, 0),
                colors: const [
                  Color(0xFF1E1B2E),
                  Color(0xFF3A3557),
                  Color(0xFF1E1B2E),
                ],
                stops: const [0.35, 0.5, 0.65],
              ).createShader(rect);
            },
            child: Container(
              width: widget.width,
              height: widget.height,
              color: Colors.white,
            ),
          ),
        );
      },
    );
  }
}

/// ---------------------------------------------------------------------
/// 🧭 GuardianBottomNav — Floating frosted-glass bottom navigation bar.
/// Pairs with GuardianPageScaffold(bottomNav: ...). Active tab gets a
/// soft gradient pill + glow instead of a hard background swap.
/// ---------------------------------------------------------------------
class GuardianBottomNavItem {
  final IconData icon;
  final String label;
  const GuardianBottomNavItem({required this.icon, required this.label});
}

class GuardianBottomNav extends StatelessWidget {
  final List<GuardianBottomNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;

  const GuardianBottomNav({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        GuardianTheme.spacingLg,
        0,
        GuardianTheme.spacingLg,
        GuardianTheme.spacingMd,
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(GuardianTheme.borderPill),
          boxShadow: GuardianTheme.cardShadow,
        ),
        child: GuardianGlassFilter(
          borderRadius: BorderRadius.circular(GuardianTheme.borderPill),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            decoration: BoxDecoration(
              color: GuardianTheme.glassFill,
              borderRadius: BorderRadius.circular(GuardianTheme.borderPill),
              border: Border.all(color: GuardianTheme.glassBorder),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(items.length, (i) {
                final active = i == currentIndex;
                return _GuardianNavButton(
                  item: items[i],
                  active: active,
                  onTap: () => onTap(i),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

class _GuardianNavButton extends StatelessWidget {
  final GuardianBottomNavItem item;
  final bool active;
  final VoidCallback onTap;

  const _GuardianNavButton({required this.item, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(GuardianTheme.borderPill),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            gradient: active ? GuardianTheme.gradientPrimary : null,
            borderRadius: BorderRadius.circular(GuardianTheme.borderPill),
            boxShadow: active
                ? GuardianTheme.glow(GuardianTheme.neonPurple, opacity: 0.4, blur: 14)
                : null,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(item.icon, size: 20, color: active ? Colors.white : GuardianTheme.secondaryText),
              const SizedBox(height: 2),
              Text(
                item.label,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: active ? Colors.white : GuardianTheme.secondaryText,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// ---------------------------------------------------------------------
/// 🎬 GuardianEntrance — Staggered fade + slide-up entrance for cards
/// and list rows. Wrap each item with an increasing [index] so a screen's
/// content cascades in instead of popping in all at once.
/// ---------------------------------------------------------------------
class GuardianEntrance extends StatefulWidget {
  final Widget child;
  final int index;
  final Duration stagger;

  const GuardianEntrance({
    super.key,
    required this.child,
    this.index = 0,
    this.stagger = const Duration(milliseconds: 50),
  });

  @override
  State<GuardianEntrance> createState() => _GuardianEntranceState();
}

class _GuardianEntranceState extends State<GuardianEntrance> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 380));
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slide = Tween<Offset>(begin: const Offset(0, 0.08), end: Offset.zero)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    Future.delayed(widget.stagger * widget.index, () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(position: _slide, child: widget.child),
    );
  }
}