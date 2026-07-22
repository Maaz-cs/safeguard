import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';
import '../theme.dart';
import '../widgets/guardian_components.dart';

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
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          GuardianTheme.spacingMd,
          0,
          GuardianTheme.spacingMd,
          110, // clears the floating bottom nav
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ---------------------------------------------------------
                // 1. Hero section — headline, supporting line, action.
                // ---------------------------------------------------------
                GuardianEntrance(
                  index: 0,
                  child: _HeroBanner(userName: state.userName ?? 'Advocate'),
                ),

                const SizedBox(height: GuardianTheme.spacingXl),

                // ---------------------------------------------------------
                // 2. Emergency strip — kept full-width, calm not alarming.
                // ---------------------------------------------------------
                GuardianEntrance(
                  index: 1,
                  child: GuardianCard(
                    color: GuardianTheme.emergencySurface,
                    child: Row(
                      children: [
                        const Icon(Icons.emergency_outlined, color: GuardianTheme.emergency, size: 28),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Emergency help', style: textTheme.titleMedium?.copyWith(
                                  color: GuardianTheme.primaryText, fontWeight: FontWeight.w700)),
                              const SizedBox(height: 2),
                              Text('Police contacts and urgent support, always one tap away.',
                                  style: textTheme.bodySmall?.copyWith(color: GuardianTheme.secondaryText)),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        SizedBox(
                          width: 84,
                          child: GuardianPrimaryButton(
                            label: 'Open',
                            gradient: GuardianTheme.gradientEmergency,
                            onPressed: () => Navigator.pushNamed(context, '/police-help'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: GuardianTheme.spacingXl),

                GuardianEntrance(
                  index: 2,
                  child: const GuardianSectionHeader(
                    title: 'Main areas',
                    subtitle: 'Start from the area you need most today',
                  ),
                ),
                const SizedBox(height: GuardianTheme.spacingMd),

                // ---------------------------------------------------------
                // 3. Asymmetric bento layout (replaces the uniform grid).
                // ---------------------------------------------------------
                GuardianEntrance(
                  index: 3,
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final isCompact = constraints.maxWidth < 520;
                      if (isCompact) {
                        // Single column fallback on narrow phones — still
                        // varies tile height by importance, not a rigid grid.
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
                                // Large hero tile — the most-used feature.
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
                                // Stacked pair of medium tiles.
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
                          // Row of equal small tiles for lighter-weight areas.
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
                  child: GuardianSectionHeader(
                    title: 'Active cases',
                    subtitle: '${state.cases.length} visible right now',
                  ),
                ),
                const SizedBox(height: GuardianTheme.spacingMd),

                // ---------------------------------------------------------
                // 4. Redesigned list rows — avatar + two-line + trailing.
                // ---------------------------------------------------------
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
            GuardianTheme.neonPurple.withOpacity(0.22),
            GuardianTheme.neonBlue.withOpacity(0.10),
          ],
        ),
        border: Border.all(color: GuardianTheme.glassBorder),
        boxShadow: GuardianTheme.glow(GuardianTheme.neonPurple, opacity: 0.18, blur: 30),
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
                  style: textTheme.headlineLarge?.copyWith(
                    color: GuardianTheme.primaryText,
                    fontSize: 30,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Everything here is designed for calm, private support.',
                  style: textTheme.bodyMedium?.copyWith(color: GuardianTheme.secondaryText),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: 190,
                  child: GuardianPrimaryButton(
                    label: 'View case status',
                    icon: Icons.arrow_forward_rounded,
                    onPressed: () => Navigator.pushNamed(context, '/case-status'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 76,
            height: 76,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: GuardianTheme.gradientPrimary,
              boxShadow: GuardianTheme.glow(GuardianTheme.neonPurple, opacity: 0.5, blur: 26),
            ),
            child: const Icon(Icons.shield_rounded, color: Colors.white, size: 34),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------
// Bento tile — three sizes sharing one visual language.
// ---------------------------------------------------------------------
enum _BentoSize { large, medium, small }

class _BentoTile extends StatelessWidget {
  final String title;
  final String? description;
  final IconData icon;
  final String route;
  final _BentoSize size;

  const _BentoTile._({
    required this.title,
    this.description,
    required this.icon,
    required this.route,
    required this.size,
  });

  factory _BentoTile.large({required String title, required String description, required IconData icon, required String route}) =>
      _BentoTile._(title: title, description: description, icon: icon, route: route, size: _BentoSize.large);

  factory _BentoTile.medium({required String title, required String description, required IconData icon, required String route}) =>
      _BentoTile._(title: title, description: description, icon: icon, route: route, size: _BentoSize.medium);

  factory _BentoTile.small({required String title, required IconData icon, required String route}) =>
      _BentoTile._(title: title, icon: icon, route: route, size: _BentoSize.small);

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isLarge = size == _BentoSize.large;
    final isSmall = size == _BentoSize.small;

    return SizedBox(
      height: isLarge ? 220 : (isSmall ? 108 : null),
      child: GuardianCard(
        onTap: () => Navigator.pushNamed(context, route),
        padding: EdgeInsets.all(isSmall ? GuardianTheme.spacingMd : GuardianTheme.spacingLg),
        child: isSmall
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: GuardianTheme.primaryContainer,
                      borderRadius: BorderRadius.circular(GuardianTheme.borderSm),
                    ),
                    child: Icon(icon, color: GuardianTheme.primaryText, size: 20),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: textTheme.bodySmall?.copyWith(
                      color: GuardianTheme.primaryText,
                      fontWeight: FontWeight.w600,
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
                    decoration: BoxDecoration(
                      color: GuardianTheme.primaryContainer,
                      borderRadius: BorderRadius.circular(GuardianTheme.borderSm),
                    ),
                    child: Icon(icon, color: GuardianTheme.primaryText, size: isLarge ? 26 : 22),
                  ),
                  SizedBox(height: isLarge ? 20 : 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: (isLarge ? textTheme.headlineMedium : textTheme.titleMedium)?.copyWith(
                          color: GuardianTheme.primaryText,
                          fontWeight: FontWeight.w700,
                          fontSize: isLarge ? 22 : null,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        description ?? '',
                        style: textTheme.bodySmall?.copyWith(color: GuardianTheme.secondaryText),
                      ),
                    ],
                  ),
                ],
              ),
      ),
    );
  }
}

// ---------------------------------------------------------------------
// Case list row — avatar tile + two-line stack + trailing status chip.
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
    if (status == 'Resolved') return GuardianTheme.success;
    if (status == 'In Review') return GuardianTheme.trust;
    return GuardianTheme.secondaryText;
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return GuardianCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: GuardianTheme.spacingMd, vertical: GuardianTheme.spacingSm),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _statusColor.withOpacity(0.15),
              border: Border.all(color: _statusColor.withOpacity(0.4)),
            ),
            child: Icon(Icons.folder_shared_rounded, color: _statusColor, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleMedium?.copyWith(color: GuardianTheme.primaryText, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodySmall?.copyWith(color: GuardianTheme.secondaryText),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          GuardianStatusChip(label: status, color: _statusColor),
        ],
      ),
    );
  }
}