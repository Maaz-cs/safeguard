import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/neon_components.dart';

class DoctorSearchScreen extends StatefulWidget {
  const DoctorSearchScreen({super.key});

  @override
  State<DoctorSearchScreen> createState() => _DoctorSearchScreenState();
}

class _DoctorSearchScreenState extends State<DoctorSearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _filter = 'All';
  final List<_DoctorEntry> _doctors = [
    _DoctorEntry(name: 'Dr. Maya Patel', specialty: 'Child trauma', distance: '1.2 km', verified: true),
    _DoctorEntry(name: 'Dr. Nidhi Rao', specialty: 'Forensic exam', distance: '3.4 km', verified: true),
    _DoctorEntry(name: 'Dr. Luis Rivera', specialty: 'Family medicine', distance: '4.8 km', verified: false),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _doctors.where((entry) {
      final matchesQuery = entry.name.toLowerCase().contains(_searchController.text.toLowerCase()) ||
          entry.specialty.toLowerCase().contains(_searchController.text.toLowerCase());
      final matchesFilter = _filter == 'All' || (_filter == 'Verified' ? entry.verified : !_filter.contains('Verified'));
      return matchesQuery && matchesFilter;
    }).toList();

    return NeonPageScaffold(
      title: 'Doctors',
      subtitle: 'Find care for child abuse assistance',
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NeonCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Search carefully',
                      style: GoogleFonts.poppins(
                          color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16)),
                  const SizedBox(height: 12),
                  NeonTextField(
                    controller: _searchController,
                    label: 'Search by name or specialty',
                    hint: 'Trauma or pediatric',
                    icon: Icons.search_rounded,
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 12),
                  Text('View',
                      style: GoogleFonts.poppins(
                          color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 6),
                  DropdownButtonFormField<String>(
                    initialValue: _filter,
                    dropdownColor: NeonColors.surface,
                    style: GoogleFonts.poppins(color: Colors.white, fontSize: 14),
                    iconEnabledColor: Colors.white54,
                    decoration: neonInputDecoration(icon: Icons.tune_rounded),
                    items: const [
                      DropdownMenuItem(value: 'All', child: Text('All professionals')),
                      DropdownMenuItem(value: 'Verified', child: Text('Verified only')),
                    ],
                    onChanged: (value) => setState(() => _filter = value ?? 'All'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            ...filtered.map((entry) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: NeonCard(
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
                              Text(entry.distance,
                                  style: GoogleFonts.poppins(color: Colors.white54, fontSize: 12)),
                            ],
                          ),
                        ),
                        Column(
                          children: [
                            if (entry.verified)
                              const NeonStatusChip(label: 'Verified', color: NeonColors.cyan),
                            const SizedBox(height: 8),
                            TextButton(
                              onPressed: () =>
                                  showNeonSnackBar(context, 'Contacting ${entry.name}', color: NeonColors.cyan),
                              child: Text('Contact',
                                  style: GoogleFonts.poppins(
                                      color: NeonColors.purple, fontWeight: FontWeight.w600)),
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

class PoliceHelpScreen extends StatelessWidget {
  const PoliceHelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final stations = [
      _StationEntry(name: 'Central Unit', area: 'Downtown', phone: '911'),
      _StationEntry(name: 'Family Support Unit', area: 'North Ward', phone: '+1 555 0103'),
    ];
    return NeonPageScaffold(
      title: 'Police help',
      subtitle: 'Emergency and support contacts',
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NeonCard(
              glow: NeonColors.pink,
              borderColor: NeonColors.pink.withOpacity(.35),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Emergency action',
                      style: GoogleFonts.poppins(
                          color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16)),
                  const SizedBox(height: 8),
                  Text(
                    'If there is immediate danger, call emergency services right away and use the emergency contact flow in the app.',
                    style: GoogleFonts.poppins(color: Colors.white70, fontSize: 13),
                  ),
                  const SizedBox(height: 16),
                  NeonPrimaryButton(
                    label: 'Call emergency services',
                    icon: Icons.phone_rounded,
                    colors: const [NeonColors.pink, NeonColors.red],
                    glowColor: NeonColors.pink,
                    onPressed: () => showNeonSnackBar(
                        context, 'Emergency services is the immediate step in danger.',
                        color: NeonColors.pink),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const NeonSectionHeader(title: 'Nearby stations', subtitle: 'Units with specialist support'),
            const SizedBox(height: 12),
            ...stations.map((station) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: NeonCard(
                    child: Row(
                      children: [
                        const NeonIconBadge(icon: Icons.local_police_rounded, accent: NeonColors.blue),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(station.name,
                                  style: GoogleFonts.poppins(
                                      color: Colors.white, fontWeight: FontWeight.w700, fontSize: 15)),
                              const SizedBox(height: 4),
                              Text(station.area,
                                  style: GoogleFonts.poppins(color: Colors.white70, fontSize: 13)),
                            ],
                          ),
                        ),
                        TextButton(
                          onPressed: () =>
                              showNeonSnackBar(context, 'Calling ${station.name}', color: NeonColors.blue),
                          child: Text(station.phone,
                              style: GoogleFonts.poppins(
                                  color: NeonColors.cyan, fontWeight: FontWeight.w600)),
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

class ShelterSearchScreen extends StatefulWidget {
  const ShelterSearchScreen({super.key});

  @override
  State<ShelterSearchScreen> createState() => _ShelterSearchScreenState();
}

class _ShelterSearchScreenState extends State<ShelterSearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  final List<_ShelterEntry> _shelters = [
    _ShelterEntry(name: 'Harbor House', area: 'West Bay', spots: 8, available: true),
    _ShelterEntry(name: 'Maple Safe Place', area: 'East District', spots: 2, available: true),
    _ShelterEntry(name: 'Riverside Haven', area: 'South Side', spots: 0, available: false),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _shelters
        .where((entry) =>
            entry.name.toLowerCase().contains(_searchController.text.toLowerCase()) ||
            entry.area.toLowerCase().contains(_searchController.text.toLowerCase()))
        .toList();
    return NeonPageScaffold(
      title: 'Shelters',
      subtitle: 'Nearby shelter search',
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NeonCard(
              child: NeonTextField(
                controller: _searchController,
                label: 'Search by area',
                hint: 'West Bay',
                icon: Icons.search_rounded,
                onChanged: (_) => setState(() {}),
              ),
            ),
            const SizedBox(height: 20),
            ...filtered.map((entry) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: NeonCard(
                    glow: entry.available ? NeonColors.green : NeonColors.purple,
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
                              Text(entry.area,
                                  style: GoogleFonts.poppins(color: Colors.white70, fontSize: 13)),
                              const SizedBox(height: 6),
                              Text(
                                entry.available ? '${entry.spots} spots available' : 'Currently full',
                                style: GoogleFonts.poppins(
                                  color: entry.available ? NeonColors.green : Colors.white54,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        NeonStatusChip(
                          label: entry.available ? 'Open' : 'Full',
                          color: entry.available ? NeonColors.green : Colors.white54,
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

class HelpDirectoryHubScreen extends StatelessWidget {
  const HelpDirectoryHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      _DirectoryItem(
        title: 'Find Doctor',
        description: 'Search and filter specialized pediatric care and child trauma professionals.',
        route: '/doctor-search',
        icon: Icons.local_hospital_rounded,
        accent: NeonColors.cyan,
      ),
      _DirectoryItem(
        title: 'Police Force Help',
        description: 'Connect with local stations and child protection specialist units.',
        route: '/police-help',
        icon: Icons.local_police_rounded,
        accent: NeonColors.blue,
      ),
      _DirectoryItem(
        title: 'Nearby Shelter Search',
        description: 'Search temporary housing and safety shelter spaces by availability.',
        route: '/shelters',
        icon: Icons.home_work_rounded,
        accent: NeonColors.purple,
      ),
    ];

    return NeonPageScaffold(
      title: 'Support Directory',
      subtitle: 'Find verified, nearby care and support resources',
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NeonCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Assistance Directories',
                      style: GoogleFonts.poppins(
                          color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16)),
                  const SizedBox(height: 8),
                  Text(
                    'Find professional medical support, shelter options, and law enforcement contact paths designed with safety and anonymity in mind.',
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

class _DirectoryItem {
  final String title;
  final String description;
  final String route;
  final IconData icon;
  final Color accent;
  _DirectoryItem(
      {required this.title,
      required this.description,
      required this.route,
      required this.icon,
      required this.accent});
}

class _DoctorEntry { final String name; final String specialty; final String distance; final bool verified; _DoctorEntry({required this.name, required this.specialty, required this.distance, required this.verified}); }
class _StationEntry { final String name; final String area; final String phone; _StationEntry({required this.name, required this.area, required this.phone}); }
class _ShelterEntry { final String name; final String area; final int spots; final bool available; _ShelterEntry({required this.name, required this.area, required this.spots, required this.available}); }