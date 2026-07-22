import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';
import '../widgets/neon_components.dart';

Color _statusColor(String status) => status == 'Resolved'
    ? NeonColors.green
    : status == 'In Review'
        ? NeonColors.cyan
        : Colors.white54;

class CaseStatusScreen extends StatefulWidget {
  const CaseStatusScreen({super.key});

  @override
  State<CaseStatusScreen> createState() => _CaseStatusScreenState();
}

class _CaseStatusScreenState extends State<CaseStatusScreen> {
  final TextEditingController _caseIdController = TextEditingController();

  @override
  void dispose() {
    _caseIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppState>(context);
    return NeonPageScaffold(
      title: 'Case status',
      subtitle: 'Track the progress of a report',
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NeonCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Find a case',
                      style: GoogleFonts.poppins(
                          color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16)),
                  const SizedBox(height: 8),
                  Text(
                    'Enter a case ID or review your recent reports. Updates are refreshed in real time.',
                    style: GoogleFonts.poppins(color: Colors.white70, fontSize: 13),
                  ),
                  const SizedBox(height: 16),
                  NeonTextField(
                    controller: _caseIdController,
                    label: 'Case ID',
                    hint: 'e.g. #88234-X',
                    icon: Icons.tag_rounded,
                  ),
                  const SizedBox(height: 16),
                  NeonPrimaryButton(
                    label: 'Open case',
                    onPressed: () {
                      final id = _caseIdController.text.trim();
                      if (id.isNotEmpty) {
                        Navigator.pushNamed(context, '/case-status-detail', arguments: id);
                      }
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const NeonSectionHeader(
                title: 'My reported cases', subtitle: 'Tap a case for updates and next steps'),
            const SizedBox(height: 12),
            ...state.cases.map((item) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: NeonCard(
                    glow: _statusColor(item.status),
                    onTap: () =>
                        Navigator.pushNamed(context, '/case-status-detail', arguments: item.id),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(item.id,
                                  style: GoogleFonts.robotoMono(
                                      color: Colors.white54, fontSize: 11)),
                              const SizedBox(height: 4),
                              Text(item.title,
                                  style: GoogleFonts.poppins(
                                      color: Colors.white, fontWeight: FontWeight.w700, fontSize: 15)),
                            ],
                          ),
                        ),
                        NeonStatusChip(label: item.status, color: _statusColor(item.status)),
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

class CaseStatusDetailScreen extends StatefulWidget {
  const CaseStatusDetailScreen({super.key});

  @override
  State<CaseStatusDetailScreen> createState() => _CaseStatusDetailScreenState();
}

class _CaseStatusDetailScreenState extends State<CaseStatusDetailScreen> {
  late Timer _timer;
  int _tick = 0;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (mounted) {
        final state = Provider.of<AppState>(context, listen: false);
        final caseId = ModalRoute.of(context)?.settings.arguments as String? ?? state.cases.first.id;
        state.advanceCaseStatus(caseId);
        setState(() {
          _tick += 1;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppState>(context);
    final caseId = ModalRoute.of(context)?.settings.arguments as String? ?? state.cases.first.id;
    final caseItem =
        state.cases.firstWhere((item) => item.id == caseId, orElse: () => state.cases.first);
    final timeline = state.getTimeline(caseItem.id);
    return NeonPageScaffold(
      title: 'Case updates',
      subtitle: 'Live progress for $caseId',
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NeonCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(caseItem.title,
                            style: GoogleFonts.poppins(
                                color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16)),
                      ),
                      NeonStatusChip(
                          label: caseItem.status, color: _statusColor(caseItem.status)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(caseItem.description,
                      style: GoogleFonts.poppins(color: Colors.white70, fontSize: 13)),
                  const SizedBox(height: 12),
                  Text('Live refresh count: $_tick',
                      style: GoogleFonts.poppins(color: Colors.white38, fontSize: 11)),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const NeonSectionHeader(
                title: 'Timeline', subtitle: 'Status updates are refreshed automatically'),
            const SizedBox(height: 12),
            ...timeline.asMap().entries.map((entry) {
              final isLast = entry.key == timeline.length - 1;
              final dotColor = isLast ? NeonColors.green : Colors.white38;
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: NeonCard(
                  glow: isLast ? NeonColors.green : NeonColors.purple,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 12,
                        height: 12,
                        margin: const EdgeInsets.only(top: 6),
                        decoration: BoxDecoration(
                          color: dotColor,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(color: dotColor.withOpacity(.6), blurRadius: 10),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(entry.value.title,
                                style: GoogleFonts.poppins(
                                    color: Colors.white, fontWeight: FontWeight.w700, fontSize: 15)),
                            const SizedBox(height: 4),
                            Text(entry.value.detail,
                                style: GoogleFonts.poppins(color: Colors.white70, fontSize: 13)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 12),
            NeonPrimaryButton(
              label: 'View resolution outcome',
              onPressed: () {
                if (caseItem.status == 'Resolved') {
                  Navigator.pushNamed(context, '/case-result', arguments: caseItem.id);
                } else {
                  showNeonSnackBar(context,
                      'The case is still being reviewed. A result screen will appear once resolved.');
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

class CaseResultScreen extends StatelessWidget {
  const CaseResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppState>(context);
    final caseId = ModalRoute.of(context)?.settings.arguments as String? ?? state.cases.first.id;
    final caseItem = state.cases.firstWhere((item) => item.id == caseId,
        orElse: () => state.cases.firstWhere((item) => item.status == 'Resolved'));
    return NeonPageScaffold(
      title: 'Case outcome',
      subtitle: 'Resolution summary',
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NeonCard(
              glow: NeonColors.green,
              borderColor: NeonColors.green.withOpacity(.35),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const NeonIconBadge(icon: Icons.check_circle_rounded, accent: NeonColors.green),
                      const SizedBox(width: 12),
                      Text('Resolved outcome',
                          style: GoogleFonts.poppins(
                              color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Your report concluded with a supportive next step plan. A caseworker is ready to guide you further.',
                    style: GoogleFonts.poppins(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            NeonCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(caseItem.title,
                      style: GoogleFonts.poppins(
                          color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16)),
                  const SizedBox(height: 8),
                  Text('Case ID: ${caseItem.id}',
                      style: GoogleFonts.robotoMono(color: Colors.white54, fontSize: 12)),
                  const SizedBox(height: 12),
                  Text(
                    'Next steps: contact the assigned caseworker, gather any supporting documents, and keep the emergency contact list updated.',
                    style: GoogleFonts.poppins(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            NeonPrimaryButton(
              label: 'Leave feedback',
              onPressed: () => Navigator.pushNamed(context, '/rating'),
            ),
            const SizedBox(height: 12),
            NeonSecondaryButton(
              label: 'Contact caseworker',
              onPressed: () => Navigator.pushNamed(context, '/contact-us'),
            ),
          ],
        ),
      ),
    );
  }
}