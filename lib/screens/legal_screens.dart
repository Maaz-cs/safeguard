import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/neon_components.dart';

class LegalAidScreen extends StatelessWidget {
  const LegalAidScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return NeonPageScaffold(
      title: 'Legal aid',
      subtitle: 'Support, guidance, and trusted counsel',
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NeonCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('You are not alone in legal next steps.',
                      style: GoogleFonts.poppins(
                          color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16)),
                  const SizedBox(height: 8),
                  Text(
                    'Use this hub to find a legal advocate, review the most common questions, and open the support chat when you need a calm next step.',
                    style: GoogleFonts.poppins(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            _LegalNavCard(
              icon: Icons.gavel_rounded,
              accent: NeonColors.purple,
              title: 'Search lawyers',
              description: 'Browse reviewed legal partners and contact options.',
              onTap: () => Navigator.pushNamed(context, '/lawyers'),
            ),
            const SizedBox(height: 12),
            _LegalNavCard(
              icon: Icons.question_answer_rounded,
              accent: NeonColors.cyan,
              title: 'Legal FAQ',
              description: 'Review common questions about protections and legal support.',
              onTap: () => Navigator.pushNamed(context, '/contact-us'),
            ),
            const SizedBox(height: 12),
            _LegalNavCard(
              icon: Icons.chat_bubble_outline_rounded,
              accent: NeonColors.blue,
              title: 'Open support chat',
              description: 'Talk through the next steps with a calm guide.',
              onTap: () => Navigator.pushNamed(context, '/chat'),
            ),
          ],
        ),
      ),
    );
  }
}

class _LegalNavCard extends StatelessWidget {
  final IconData icon;
  final Color accent;
  final String title;
  final String description;
  final VoidCallback onTap;

  const _LegalNavCard({
    required this.icon,
    required this.accent,
    required this.title,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return NeonCard(
      glow: accent,
      onTap: onTap,
      child: Row(
        children: [
          NeonIconBadge(icon: icon, accent: accent),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: GoogleFonts.poppins(
                        color: Colors.white, fontWeight: FontWeight.w700, fontSize: 15)),
                const SizedBox(height: 4),
                Text(description,
                    style: GoogleFonts.poppins(color: Colors.white70, fontSize: 12.5)),
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded, color: Colors.white38),
        ],
      ),
    );
  }
}

class LawyerSearchScreen extends StatefulWidget {
  const LawyerSearchScreen({super.key});

  @override
  State<LawyerSearchScreen> createState() => _LawyerSearchScreenState();
}

class _LawyerSearchScreenState extends State<LawyerSearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  final List<_LawyerEntry> _lawyers = [
    _LawyerEntry(name: 'Alicia Torres', specialty: 'Family protection', rating: 4.9, verified: true),
    _LawyerEntry(name: 'Jasmine Cole', specialty: 'Child welfare', rating: 4.7, verified: true),
    _LawyerEntry(name: 'Omar Hassan', specialty: 'Civil advocacy', rating: 4.4, verified: false),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _lawyers
        .where((entry) =>
            entry.name.toLowerCase().contains(_searchController.text.toLowerCase()) ||
            entry.specialty.toLowerCase().contains(_searchController.text.toLowerCase()))
        .toList();
    return NeonPageScaffold(
      title: 'Lawyers',
      subtitle: 'Search legal support',
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NeonCard(
              child: NeonTextField(
                controller: _searchController,
                label: 'Search by name or specialty',
                hint: 'Family protection',
                icon: Icons.search_rounded,
                onChanged: (_) => setState(() {}),
              ),
            ),
            const SizedBox(height: 20),
            ...filtered.map((entry) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: NeonCard(
                    glow: entry.verified ? NeonColors.cyan : NeonColors.purple,
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(entry.name,
                                  style: GoogleFonts.poppins(
                                      color: Colors.white, fontWeight: FontWeight.w700, fontSize: 15)),
                              const SizedBox(height: 4),
                              Text(entry.specialty,
                                  style: GoogleFonts.poppins(color: Colors.white70, fontSize: 13)),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  const Icon(Icons.star_rounded,
                                      color: NeonColors.cyan, size: 16),
                                  const SizedBox(width: 4),
                                  Text(entry.rating.toStringAsFixed(1),
                                      style: GoogleFonts.poppins(
                                          color: NeonColors.cyan,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600)),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Column(
                          children: [
                            if (entry.verified)
                              const NeonStatusChip(label: 'Verified', color: NeonColors.cyan),
                            const SizedBox(height: 8),
                            TextButton(
                              onPressed: () => showNeonSnackBar(
                                  context, 'Booked ${entry.name}',
                                  color: NeonColors.purple),
                              child: Text('Book',
                                  style: GoogleFonts.poppins(
                                      color: NeonColors.purple,
                                      fontWeight: FontWeight.w600)),
                            ),
                          ],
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

class _LawyerEntry {
  final String name;
  final String specialty;
  final double rating;
  final bool verified;
  _LawyerEntry(
      {required this.name,
      required this.specialty,
      required this.rating,
      required this.verified});
}