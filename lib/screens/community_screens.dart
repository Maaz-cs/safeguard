import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';
import '../widgets/neon_components.dart';

class CommunitySupportScreen extends StatelessWidget {
  const CommunitySupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      _CommunityNavItem(
          title: 'Trusted contacts',
          description: 'Manage your emergency contact circle.',
          route: '/contacts',
          icon: Icons.contact_phone_rounded,
          accent: NeonColors.blue),
      _CommunityNavItem(
          title: 'Help posts',
          description: 'Ask the community for rides, meals, or support.',
          route: '/help-posts',
          icon: Icons.volunteer_activism_rounded,
          accent: NeonColors.cyan),
      _CommunityNavItem(
          title: 'Donation campaigns',
          description: 'Support verified child-focused fundraisers.',
          route: '/donations',
          icon: Icons.favorite_rounded,
          accent: NeonColors.pink),
    ];

    return NeonPageScaffold(
      title: 'Community support',
      subtitle: 'Keep your circle close and your needs visible',
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NeonCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Community care, simplified',
                      style: GoogleFonts.poppins(
                          color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16)),
                  const SizedBox(height: 8),
                  Text(
                    'Use this hub to keep trusted contacts ready, share needs, and support verified fundraisers in calm, structured ways.',
                    style: GoogleFonts.poppins(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            ...items.map((item) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: NeonCard(
                    glow: item.accent,
                    onTap: () => Navigator.pushNamed(context, item.route),
                    child: Row(
                      children: [
                        NeonIconBadge(icon: item.icon, accent: item.accent),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(item.title,
                                  style: GoogleFonts.poppins(
                                      color: Colors.white, fontWeight: FontWeight.w700, fontSize: 15)),
                              const SizedBox(height: 4),
                              Text(item.description,
                                  style: GoogleFonts.poppins(color: Colors.white70, fontSize: 12.5)),
                            ],
                          ),
                        ),
                        const Icon(Icons.chevron_right_rounded, color: Colors.white38),
                      ],
                    ),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppState>(context);
    final settings = [
      _SettingItem(
          title: 'Notifications',
          icon: Icons.notifications_none_rounded,
          onTap: () {
            showNeonSnackBar(context, 'Notification preferences are set to secure-only.');
          }),
      _SettingItem(
          title: 'Privacy and anonymity',
          icon: Icons.security_rounded,
          onTap: () {
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                backgroundColor: NeonColors.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(22),
                  side: BorderSide(color: Colors.white.withOpacity(.12)),
                ),
                title: Text('Confidentiality Protocol',
                    style: GoogleFonts.poppins(
                        color: Colors.white, fontWeight: FontWeight.w700)),
                content: Text(
                  'All local sessions are automatically destroyed upon logout. No identification data is stored on secondary nodes.',
                  style: GoogleFonts.poppins(color: Colors.white70, fontSize: 13),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text('OK',
                        style: GoogleFonts.poppins(
                            color: NeonColors.purple, fontWeight: FontWeight.w600)),
                  ),
                ],
              ),
            );
          }),
      _SettingItem(
          title: 'Emergency contacts',
          icon: Icons.contact_phone_rounded,
          onTap: () => Navigator.pushNamed(context, '/contacts')),
      _SettingItem(
          title: 'Abuse information',
          icon: Icons.info_outline_rounded,
          onTap: () => Navigator.pushNamed(context, '/abuse-info')),
      _SettingItem(
          title: 'App Quality Analysis',
          icon: Icons.query_stats_rounded,
          onTap: () => Navigator.pushNamed(context, '/quality-analysis')),
      _SettingItem(
          title: 'App Impact Analysis',
          icon: Icons.analytics_rounded,
          onTap: () => Navigator.pushNamed(context, '/impact-analysis')),
      _SettingItem(
          title: 'Language',
          icon: Icons.language_rounded,
          onTap: () {
            showNeonSnackBar(
                context, 'Language locked to English (calm, safety-verified dialect).');
          }),
      _SettingItem(
          title: 'Logout',
          icon: Icons.logout_rounded,
          onTap: () {
            Provider.of<AppState>(context, listen: false).logout();
            Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
          }),
    ];

    return NeonPageScaffold(
      title: 'My account',
      subtitle: 'Profile and preferences',
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NeonCard(
              child: Row(
                children: [
                  Container(
                    height: 56,
                    width: 56,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        colors: [NeonColors.blue, NeonColors.purple, NeonColors.pink],
                      ),
                      boxShadow: [
                        BoxShadow(
                            color: NeonColors.purple.withOpacity(.5), blurRadius: 20),
                      ],
                    ),
                    child: const Icon(Icons.person_rounded, color: Colors.white, size: 28),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(state.userName ?? 'Safe Guard user',
                            style: GoogleFonts.poppins(
                                color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16)),
                        const SizedBox(height: 4),
                        Text(state.userEmail ?? 'support@safeguard.local',
                            style: GoogleFonts.poppins(color: Colors.white70, fontSize: 13)),
                        const SizedBox(height: 4),
                        Text(state.mockUserId,
                            style: GoogleFonts.robotoMono(color: Colors.white38, fontSize: 11)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const NeonSectionHeader(
                title: 'Settings', subtitle: 'Manage your calm and private experience'),
            const SizedBox(height: 12),
            ...settings.map((item) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: NeonCard(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    onTap: item.onTap,
                    child: Row(
                      children: [
                        Icon(item.icon,
                            color: item.title == 'Logout'
                                ? NeonColors.pink
                                : Colors.white54),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(item.title,
                              style: GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14)),
                        ),
                        const Icon(Icons.chevron_right_rounded, color: Colors.white38),
                      ],
                    ),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}

class _SettingItem {
  final String title;
  final IconData icon;
  final VoidCallback onTap;
  _SettingItem({required this.title, required this.icon, required this.onTap});
}

class FamilyContactsScreen extends StatefulWidget {
  const FamilyContactsScreen({super.key});

  @override
  State<FamilyContactsScreen> createState() => _FamilyContactsScreenState();
}

class _FamilyContactsScreenState extends State<FamilyContactsScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _relationController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _relationController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppState>(context);
    return NeonPageScaffold(
      title: 'Trusted contacts',
      subtitle: 'Manage your emergency support circle',
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NeonCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  NeonTextField(
                      controller: _nameController,
                      label: 'Name',
                      hint: 'Alex Rivera',
                      icon: Icons.person_rounded),
                  const SizedBox(height: 12),
                  NeonTextField(
                      controller: _relationController,
                      label: 'Relation',
                      hint: 'Sibling',
                      icon: Icons.group_rounded),
                  const SizedBox(height: 12),
                  NeonTextField(
                      controller: _phoneController,
                      label: 'Phone',
                      hint: '+1 555 0104',
                      icon: Icons.phone_rounded),
                  const SizedBox(height: 16),
                  NeonPrimaryButton(
                    label: 'Add contact',
                    onPressed: () {
                      if (_nameController.text.isNotEmpty && _phoneController.text.isNotEmpty) {
                        Provider.of<AppState>(context, listen: false).addContact(ContactEntry(
                            name: _nameController.text,
                            relation: _relationController.text.isNotEmpty
                                ? _relationController.text
                                : 'Trusted contact',
                            phone: _phoneController.text,
                            primary: false));
                        _nameController.clear();
                        _relationController.clear();
                        _phoneController.clear();
                        showNeonSnackBar(context, 'Contact added.', color: NeonColors.green);
                      }
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const NeonSectionHeader(
                title: 'Current contacts', subtitle: 'These can be alerted in an emergency'),
            const SizedBox(height: 12),
            ...state.contacts.map((contact) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: NeonCard(
                    glow: contact.primary ? NeonColors.green : NeonColors.purple,
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(contact.name,
                                  style: GoogleFonts.poppins(
                                      color: Colors.white, fontWeight: FontWeight.w700, fontSize: 15)),
                              const SizedBox(height: 4),
                              Text(contact.relation,
                                  style: GoogleFonts.poppins(color: Colors.white70, fontSize: 13)),
                              const SizedBox(height: 4),
                              Text(contact.phone,
                                  style: GoogleFonts.poppins(color: Colors.white54, fontSize: 12)),
                            ],
                          ),
                        ),
                        if (contact.primary)
                          const NeonStatusChip(label: 'Primary', color: NeonColors.green),
                      ],
                    ),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}

class HelpPostScreen extends StatefulWidget {
  const HelpPostScreen({super.key});

  @override
  State<HelpPostScreen> createState() => _HelpPostScreenState();
}

class _HelpPostScreenState extends State<HelpPostScreen> {
  final TextEditingController _messageController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();

  @override
  void dispose() {
    _messageController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppState>(context);
    return NeonPageScaffold(
      title: 'Help post',
      subtitle: 'Ask the community for support',
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NeonCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  NeonTextField(
                      controller: _messageController,
                      label: 'What do you need?',
                      hint: 'Ride, translator, meal, or company',
                      icon: Icons.help_outline_rounded,
                      maxLines: 3),
                  const SizedBox(height: 12),
                  NeonTextField(
                      controller: _locationController,
                      label: 'Location',
                      hint: 'North Ward',
                      icon: Icons.location_on_rounded),
                  const SizedBox(height: 16),
                  NeonPrimaryButton(
                    label: 'Post request',
                    onPressed: () {
                      if (_messageController.text.isNotEmpty &&
                          _locationController.text.isNotEmpty) {
                        Provider.of<AppState>(context, listen: false).addHelpPost(HelpPost(
                            author: 'You',
                            message: _messageController.text,
                            location: _locationController.text,
                            createdAt: DateTime.now()));
                        _messageController.clear();
                        _locationController.clear();
                        showNeonSnackBar(context, 'Help request posted.', color: NeonColors.green);
                      }
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const NeonSectionHeader(
                title: 'Recent posts', subtitle: 'Community requests shared nearby'),
            const SizedBox(height: 12),
            ...state.helpPosts.map((post) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: NeonCard(
                    glow: NeonColors.cyan,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(post.message,
                            style: GoogleFonts.poppins(
                                color: Colors.white, fontWeight: FontWeight.w700, fontSize: 15)),
                        const SizedBox(height: 6),
                        Text('${post.author} • ${post.location}',
                            style: GoogleFonts.poppins(color: Colors.white54, fontSize: 12)),
                      ],
                    ),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}

class DonationCampaignsScreen extends StatelessWidget {
  const DonationCampaignsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppState>(context);
    return NeonPageScaffold(
      title: 'Donation campaigns',
      subtitle: 'Support children in need',
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ...state.campaigns.map((campaign) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: NeonCard(
                    glow: NeonColors.pink,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(campaign.title,
                                  style: GoogleFonts.poppins(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 15)),
                            ),
                            if (campaign.verified)
                              const NeonStatusChip(label: 'Verified', color: NeonColors.cyan),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(campaign.description,
                            style: GoogleFonts.poppins(color: Colors.white70, fontSize: 13)),
                        const SizedBox(height: 12),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(999),
                          child: LinearProgressIndicator(
                            value: campaign.raised / campaign.goal,
                            minHeight: 8,
                            color: NeonColors.green,
                            backgroundColor: Colors.white.withOpacity(.08),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text('${campaign.raised} raised of ${campaign.goal}',
                            style: GoogleFonts.poppins(color: Colors.white54, fontSize: 12)),
                        const SizedBox(height: 12),
                        NeonPrimaryButton(
                          label: 'Donate',
                          colors: const [NeonColors.purple, NeonColors.pink],
                          glowColor: NeonColors.pink,
                          onPressed: () => showNeonSnackBar(
                              context, 'Donation to ${campaign.title} recorded.',
                              color: NeonColors.pink),
                        ),
                      ],
                    ),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}

class _CommunityNavItem {
  final String title;
  final String description;
  final String route;
  final IconData icon;
  final Color accent;

  _CommunityNavItem({
    required this.title,
    required this.description,
    required this.route,
    required this.icon,
    required this.accent,
  });
}