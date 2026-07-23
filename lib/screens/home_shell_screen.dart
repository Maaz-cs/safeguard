import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';
import '../theme.dart';
import '../widgets/guardian_components.dart';
import 'login_screen.dart';

/// HomeShellScreen — restructured for a premium, non-templated layout.
///
/// Changes from the original grid-of-equal-cards version:
///  1. Real hero section (headline + supporting line + primary action)
///     instead of a title bar and a text-only welcome card.
///  2. Asymmetric bento grid — one large hero tile, one stacked pair,
///     then a row of equal small tiles — instead of a uniform GridView.
///  3. Loosened spacing between sections, tightened spacing within cards.
///  4. Redesigned list rows for "Active cases" — avatar tile, two-line
///     title/subtitle, trailing chip — instead of a bare Row.
///  5. Floating glass bottom nav via GuardianPageScaffold(bottomNav:).
///  6. Staggered entrance animation via GuardianEntrance.
///  7. Centered, max-width-constrained content for tablet/web.
class HomeShellScreen extends StatefulWidget {
  const HomeShellScreen({super.key});

  @override
  State<HomeShellScreen> createState() => _HomeShellScreenState();
}

class _HomeShellScreenState extends State<HomeShellScreen> {
  int _navIndex = 0;

  static const _navItems = [
    GuardianBottomNavItem(icon: Icons.home_rounded, label: 'Home'),
    GuardianBottomNavItem(icon: Icons.folder_open_rounded, label: 'Cases'),
    GuardianBottomNavItem(icon: Icons.local_hospital_rounded, label: 'Support'),
    GuardianBottomNavItem(icon: Icons.gavel_rounded, label: 'Legal'),
    GuardianBottomNavItem(icon: Icons.account_circle_rounded, label: 'Account'),
  ];

  static const _navRoutes = [
    '/dashboard',
    '/case-status',
    '/help-directory',
    '/legal-aid',
    '/account',
  ];

  void _handleNavTap(int index) {
    if (index == _navIndex) return;
    setState(() => _navIndex = index);
    if (index != 0) {
      Navigator.pushNamed(context, _navRoutes[index]);
      // Reset back to Home's own tab state once the pushed screen returns.
      Future.delayed(const Duration(milliseconds: 300), () {
        if (mounted) setState(() => _navIndex = 0);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppState>(context);
    final textTheme = Theme.of(context).textTheme;

    return GuardianPageScaffold(
      title: 'Safe Guard',
      showBackButton: false,
      safeAction: () {
        Provider.of<AppState>(context, listen: false).logout();
        Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
      },
      bottomNav: GuardianBottomNav(
        items: _navItems,
        currentIndex: _navIndex,
        onTap: _handleNavTap,
      ),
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
            SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                GuardianTheme.spacingMd,
                0,
                GuardianTheme.spacingMd,
                110, // clears the floating bottom nav
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 940),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GuardianEntrance(
                        index: 0,
                        child: _HeroBanner(userName: state.userName ?? 'Advocate'),
                      ),

                      const SizedBox(height: GuardianTheme.spacingXl),

                      GuardianEntrance(
                        index: 1,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(22),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                            child: Material(
                              color: Colors.transparent,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.08),
                                  borderRadius: BorderRadius.circular(22),
                                  border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
                                  boxShadow: [
                                    BoxShadow(
                                      color: NeonColors.pink.withValues(alpha: 0.15),
                                      blurRadius: 30,
                                      spreadRadius: 2,
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 48,
                                      height: 48,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: NeonColors.pink.withValues(alpha: 0.15),
                                        boxShadow: [
                                          BoxShadow(
                                            color: NeonColors.pink.withValues(alpha: 0.35),
                                            blurRadius: 20,
                                            spreadRadius: 1,
                                          ),
                                        ],
                                      ),
                                      child: const Icon(Icons.emergency_outlined, color: NeonColors.pink, size: 26),
                                    ),
                                    const SizedBox(width: 14),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Emergency help',
                                            style: GoogleFonts.poppins(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w700,
                                              fontSize: 16,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            'Police contacts and urgent support, always one tap away.',
                                            style: GoogleFonts.poppins(
                                              color: Colors.white.withValues(alpha: 0.72),
                                              fontSize: 13,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    SizedBox(
                                      width: 90,
                                      child: _GradientButton(
                                        label: 'Open',
                                        height: 48,
                                        colors: const [NeonColors.pink, Color(0xffEF4444)],
                                        glowColor: NeonColors.pink,
                                        onTap: () => Navigator.pushNamed(context, '/police-help'),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: GuardianTheme.spacingXl),

                      GuardianEntrance(
                        index: 2,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Main areas',
                                style: GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 20,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Start from the area you need most today',
                                style: GoogleFonts.poppins(
                                  color: Colors.white.withValues(alpha: 0.72),
                                  fontSize: 13.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: GuardianTheme.spacingMd),

                      GuardianEntrance(
                        index: 3,
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final isCompact = constraints.maxWidth < 520;
                            if (isCompact) {
                              return Column(
                                children: [
                                  _BentoTile.large(
                                    title: 'Case status',
                                    description: 'Track and review reported incidents.',
                                    icon: Icons.folder_open_rounded,
                                    route: '/case-status',
                                  ),
                                  const SizedBox(height: 12),
                                  _BentoTile.medium(
                                    title: 'Support directory',
                                    description: 'Doctors, shelters, and urgent help.',
                                    icon: Icons.local_hospital_rounded,
                                    route: '/help-directory',
                                  ),
                                  const SizedBox(height: 12),
                                  _BentoTile.medium(
                                    title: 'Legal aid',
                                    description: 'Lawyers and calm legal guidance.',
                                    icon: Icons.gavel_rounded,
                                    route: '/legal-aid',
                                  ),
                                  const SizedBox(height: 12),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: _BentoTile.small(
                                          title: 'Community',
                                          icon: Icons.group_rounded,
                                          route: '/community-support',
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: _BentoTile.small(
                                          title: 'Account',
                                          icon: Icons.account_circle_rounded,
                                          route: '/account',
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              );
                            }

                            return Column(
                              children: [
                                IntrinsicHeight(
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.stretch,
                                    children: [
                                      Expanded(
                                        flex: 3,
                                        child: _BentoTile.large(
                                          title: 'Case status',
                                          description: 'Track and review reported incidents in real time.',
                                          icon: Icons.folder_open_rounded,
                                          route: '/case-status',
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        flex: 2,
                                        child: Column(
                                          children: [
                                            Expanded(
                                              child: _BentoTile.medium(
                                                title: 'Support directory',
                                                description: 'Doctors, shelters, urgent help.',
                                                icon: Icons.local_hospital_rounded,
                                                route: '/help-directory',
                                              ),
                                            ),
                                            const SizedBox(height: 12),
                                            Expanded(
                                              child: _BentoTile.medium(
                                                title: 'Legal aid',
                                                description: 'Lawyers and calm guidance.',
                                                icon: Icons.gavel_rounded,
                                                route: '/legal-aid',
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  children: [
                                    Expanded(
                                      child: _BentoTile.small(
                                        title: 'Community',
                                        icon: Icons.group_rounded,
                                        route: '/community-support',
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: _BentoTile.small(
                                        title: 'Feedback',
                                        icon: Icons.message_rounded,
                                        route: '/feedback',
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: _BentoTile.small(
                                        title: 'App guide',
                                        icon: Icons.tour_rounded,
                                        route: '/app-guide',
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            );
                          },
                        ),
                      ),

                      const SizedBox(height: GuardianTheme.spacingXl),

                      GuardianEntrance(
                        index: 4,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Active cases',
                                style: GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 20,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${state.cases.length} visible right now',
                                style: GoogleFonts.poppins(
                                  color: Colors.white.withValues(alpha: 0.72),
                                  fontSize: 13.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: GuardianTheme.spacingMd),

                      ...state.cases.take(3).toList().asMap().entries.map((entry) {
                        final item = entry.value;
                        return GuardianEntrance(
                          index: 5 + entry.key,
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: _CaseListRow(
                              title: item.title,
                              subtitle: item.description,
                              status: item.status,
                              onTap: () => Navigator.pushNamed(context, '/case-status-detail', arguments: item.id),
                            ),
                          ),
                        );
                      }),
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
}

// ---------------------------------------------------------------------
// Hero banner
// ---------------------------------------------------------------------
class _HeroBanner extends StatelessWidget {
  final String userName;
  const _HeroBanner({required this.userName});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(GuardianTheme.spacingLg),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(GuardianTheme.borderLg),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF17223E).withValues(alpha: 0.96),
            const Color(0xFF111A31).withValues(alpha: 0.96),
            const Color(0xFF27154A).withValues(alpha: 0.96),
          ],
        ),
        border: Border.all(color: Colors.white.withValues(alpha: 0.16), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: GuardianTheme.neonPurple.withValues(alpha: 0.24),
            blurRadius: 36,
            offset: const Offset(0, 18),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome, $userName',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Everything here is designed for calm, private support.',
                  style: GoogleFonts.poppins(
                    color: Colors.white.withValues(alpha: 0.74),
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: 200,
                  child: GuardianPrimaryButton(
                    label: 'View case status',
                    icon: Icons.arrow_forward_rounded,
                    onPressed: () => Navigator.pushNamed(context, '/case-status'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Container(
            width: 82,
            height: 82,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [NeonColors.blue, NeonColors.purple, NeonColors.pink],
              ),
              border: Border.all(color: Colors.white.withValues(alpha: 0.24), width: 1.2),
              boxShadow: GuardianTheme.glow(GuardianTheme.neonPurple, opacity: 0.45, blur: 24),
            ),
            child: const Icon(Icons.shield_rounded, color: Colors.white, size: 36),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------
// Bento tile — three sizes sharing one visual language (dark glass).
// ---------------------------------------------------------------------
enum _BentoSize { large, medium, small }

class _BentoTile extends StatelessWidget {
  final String title;
  final String? description;
  final IconData icon;
  final String route;
  final _BentoSize size;
  final Color accentColor;

  const _BentoTile._({
    required this.title,
    this.description,
    required this.icon,
    required this.route,
    required this.size,
    this.accentColor = NeonColors.blue,
  });

  factory _BentoTile.large({
    required String title,
    required String description,
    required IconData icon,
    required String route,
    Color accent = NeonColors.purple,
  }) =>
      _BentoTile._(title: title, description: description, icon: icon, route: route, size: _BentoSize.large, accentColor: accent);

  factory _BentoTile.medium({
    required String title,
    required String description,
    required IconData icon,
    required String route,
    Color accent = NeonColors.purple,
  }) =>
      _BentoTile._(title: title, description: description, icon: icon, route: route, size: _BentoSize.medium, accentColor: accent);

  factory _BentoTile.small({
    required String title,
    required IconData icon,
    required String route,
    Color accent = NeonColors.cyan,
  }) =>
      _BentoTile._(title: title, icon: icon, route: route, size: _BentoSize.small, accentColor: accent);

  @override
  Widget build(BuildContext context) {
    final isLarge = size == _BentoSize.large;
    final isSmall = size == _BentoSize.small;

    return SizedBox(
      height: isLarge ? 220 : (isSmall ? 110 : null),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => Navigator.pushNamed(context, route),
              child: Container(
                padding: EdgeInsets.all(isSmall ? 16 : 24),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
                  boxShadow: [
                    BoxShadow(
                      color: accentColor.withValues(alpha: 0.15),
                      blurRadius: 30,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: isSmall
                    ? Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 42,
                            height: 42,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: accentColor.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(14),
                              boxShadow: [
                                BoxShadow(
                                  color: accentColor.withValues(alpha: 0.35),
                                  blurRadius: 20,
                                  spreadRadius: 1,
                                ),
                              ],
                            ),
                            child: Icon(icon, color: accentColor, size: 20),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            title,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: isLarge ? MainAxisAlignment.spaceBetween : MainAxisAlignment.start,
                        children: [
                          Container(
                            width: isLarge ? 52 : 44,
                            height: isLarge ? 52 : 44,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: accentColor.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(14),
                              boxShadow: [
                                BoxShadow(
                                  color: accentColor.withValues(alpha: 0.35),
                                  blurRadius: 20,
                                  spreadRadius: 1,
                                ),
                              ],
                            ),
                            child: Icon(icon, color: accentColor, size: isLarge ? 26 : 22),
                          ),
                          if (isLarge) const SizedBox(height: 20) else const SizedBox(height: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                title,
                                style: GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: isLarge ? 18 : 15,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                description ?? '',
                                style: GoogleFonts.poppins(
                                  color: Colors.white70,
                                  fontSize: 13,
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
      ),
    );
  }
}

// ---------------------------------------------------------------------
// Case list row — avatar tile + two-line stack + trailing status chip.
// Dark glassmorphic style matching welcome screen.
// ---------------------------------------------------------------------
class _CaseListRow extends StatelessWidget {
  final String title;
  final String subtitle;
  final String status;
  final VoidCallback onTap;

  const _CaseListRow({
    required this.title,
    required this.subtitle,
    required this.status,
    required this.onTap,
  });

  Color get _statusColor {
    if (status == 'Resolved') return NeonColors.green;
    if (status == 'In Review') return NeonColors.cyan;
    return Colors.white.withValues(alpha: 0.72);
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(22),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
                boxShadow: [
                  BoxShadow(
                    color: _statusColor.withValues(alpha: 0.12),
                    blurRadius: 30,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _statusColor.withValues(alpha: 0.15),
                      boxShadow: [
                        BoxShadow(
                          color: _statusColor.withValues(alpha: 0.3),
                          blurRadius: 15,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: Icon(Icons.folder_shared_rounded, color: _statusColor, size: 22),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.poppins(
                            color: Colors.white70,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: _statusColor.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: _statusColor.withValues(alpha: 0.5)),
                    ),
                    child: Text(
                      status,
                      style: GoogleFonts.poppins(
                        color: _statusColor,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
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

// ─────────────────────────────────────────────
// Gradient primary button — same as welcome button
// ─────────────────────────────────────────────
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
            color: glowColor.withValues(alpha: 0.5),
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