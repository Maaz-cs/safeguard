import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';
import '../widgets/neon_components.dart';

class ContactUsScreen extends StatefulWidget {
  const ContactUsScreen({super.key});

  @override
  State<ContactUsScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen> {
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  @override
  void dispose() {
    _subjectController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return NeonPageScaffold(
      title: 'Contact us',
      subtitle: 'Support options and a direct message form',
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NeonCard(
              glow: NeonColors.cyan,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Support channels',
                      style: GoogleFonts.poppins(
                          color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16)),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.mail_outline_rounded,
                          color: NeonColors.cyan, size: 18),
                      const SizedBox(width: 8),
                      Text('support@safeguard.local',
                          style: GoogleFonts.poppins(color: Colors.white70, fontSize: 13)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.phone_rounded,
                          color: NeonColors.cyan, size: 18),
                      const SizedBox(width: 8),
                      Text('+1 555 019 2840',
                          style: GoogleFonts.poppins(color: Colors.white70, fontSize: 13)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            NeonCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  NeonTextField(
                      controller: _subjectController,
                      label: 'Subject',
                      hint: 'Need help with my case',
                      icon: Icons.subject_rounded),
                  const SizedBox(height: 12),
                  NeonTextField(
                      controller: _messageController,
                      label: 'Message',
                      hint: 'Tell us what you need',
                      icon: Icons.message_rounded,
                      maxLines: 4),
                  const SizedBox(height: 16),
                  NeonPrimaryButton(
                    label: 'Send message',
                    onPressed: () {
                      if (_subjectController.text.isNotEmpty &&
                          _messageController.text.isNotEmpty) {
                        Provider.of<AppState>(context, listen: false).addSupportSubmission(
                            SupportSubmission(
                                id: 'Q-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}',
                                topic: _subjectController.text,
                                message: _messageController.text,
                                status: 'Received',
                                createdAt: DateTime.now()));
                        showNeonSnackBar(context, 'Message sent to our support team.',
                            color: NeonColors.green);
                        _subjectController.clear();
                        _messageController.clear();
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AppGuideScreen extends StatelessWidget {
  const AppGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final guides = [
      _GuideEntry(
          title: 'How to report',
          body:
              'Start a report through the reporting flow, then follow the status screen for updates.'),
      _GuideEntry(
          title: 'How to use support options',
          body:
              'Use the home hub to reach help resources, legal aid, and emergency contacts.'),
      _GuideEntry(
          title: 'How to stay safe',
          body: 'Use the emergency button and keep trusted contacts updated.'),
    ];
    return NeonPageScaffold(
      title: 'App guide',
      subtitle: 'Walkthrough of the app',
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: guides.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (_, index) => NeonCard(
          glow: [NeonColors.blue, NeonColors.purple, NeonColors.cyan][index % 3],
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(guides[index].title,
                  style: GoogleFonts.poppins(
                      color: Colors.white, fontWeight: FontWeight.w700, fontSize: 15)),
              const SizedBox(height: 8),
              Text(guides[index].body,
                  style: GoogleFonts.poppins(color: Colors.white70, fontSize: 13)),
            ],
          ),
        ),
      ),
    );
  }
}

class AbuseInformationScreen extends StatelessWidget {
  const AbuseInformationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final topics = [
      _GuideEntry(
          title: 'Recognizing abuse',
          body: 'Look for changes in behavior, fear, secrecy, and sudden isolation.'),
      _GuideEntry(
          title: 'When to report',
          body: 'If a child feels unsafe or there is an immediate risk, report it quickly.'),
      _GuideEntry(
          title: 'What to say',
          body: 'Use calm, factual language and keep the child safe and listened to.'),
    ];
    return NeonPageScaffold(
      title: 'Abuse information',
      subtitle: 'Calm educational guidance',
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: topics.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (_, index) => NeonCard(
          glow: [NeonColors.pink, NeonColors.purple, NeonColors.cyan][index % 3],
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(topics[index].title,
                  style: GoogleFonts.poppins(
                      color: Colors.white, fontWeight: FontWeight.w700, fontSize: 15)),
              const SizedBox(height: 8),
              Text(topics[index].body,
                  style: GoogleFonts.poppins(color: Colors.white70, fontSize: 13)),
            ],
          ),
        ),
      ),
    );
  }
}

class FeedbackScreen extends StatelessWidget {
  const FeedbackScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppState>(context);
    final subjectController = TextEditingController();
    final detailsController = TextEditingController();
    return NeonPageScaffold(
      title: 'Query and feedback',
      subtitle: 'Share your experience',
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
                      controller: subjectController,
                      label: 'Subject',
                      hint: 'Question or feedback',
                      icon: Icons.subject_rounded),
                  const SizedBox(height: 12),
                  NeonTextField(
                      controller: detailsController,
                      label: 'Details',
                      hint: 'Share your concern',
                      icon: Icons.chat_bubble_outline_rounded,
                      maxLines: 4),
                  const SizedBox(height: 16),
                  NeonPrimaryButton(
                    label: 'Submit',
                    onPressed: () {
                      if (subjectController.text.isNotEmpty &&
                          detailsController.text.isNotEmpty) {
                        Provider.of<AppState>(context, listen: false).addSupportSubmission(
                            SupportSubmission(
                                id: 'F-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}',
                                topic: subjectController.text,
                                message: detailsController.text,
                                status: 'Pending',
                                createdAt: DateTime.now()));
                        showNeonSnackBar(context, 'Feedback submitted.',
                            color: NeonColors.green);
                      }
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const NeonSectionHeader(
                title: 'Recent submissions', subtitle: 'Your history stays visible here'),
            const SizedBox(height: 12),
            ...state.submissions.map((submission) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: NeonCard(
                    glow: submission.status == 'Received'
                        ? NeonColors.green
                        : NeonColors.cyan,
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(submission.topic,
                                  style: GoogleFonts.poppins(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 15)),
                              const SizedBox(height: 4),
                              Text(submission.message,
                                  style: GoogleFonts.poppins(
                                      color: Colors.white70, fontSize: 13)),
                            ],
                          ),
                        ),
                        NeonStatusChip(
                          label: submission.status,
                          color: submission.status == 'Received'
                              ? NeonColors.green
                              : NeonColors.cyan,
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

class RatingScreen extends StatefulWidget {
  const RatingScreen({super.key});

  @override
  State<RatingScreen> createState() => _RatingScreenState();
}

class _RatingScreenState extends State<RatingScreen> {
  double _rating = 5;
  final TextEditingController _commentController = TextEditingController();

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return NeonPageScaffold(
      title: 'Rate experience',
      subtitle: 'Share how the support felt',
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: NeonCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('How would you rate this experience?',
                  style: GoogleFonts.poppins(color: Colors.white, fontSize: 14)),
              const SizedBox(height: 12),
              Row(
                children: List.generate(
                  5,
                  (index) => IconButton(
                    onPressed: () => setState(() => _rating = index + 1),
                    icon: Icon(
                      index < _rating.floor()
                          ? Icons.star_rounded
                          : Icons.star_border_rounded,
                      color: NeonColors.cyan,
                      size: 32,
                      shadows: index < _rating.floor()
                          ? [
                              const Shadow(
                                  color: NeonColors.cyan, blurRadius: 16),
                            ]
                          : null,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              NeonTextField(
                  controller: _commentController,
                  label: 'Optional comment',
                  hint: 'Share what helped',
                  icon: Icons.mode_comment_rounded,
                  maxLines: 3),
              const SizedBox(height: 16),
              NeonPrimaryButton(
                label: 'Submit rating',
                onPressed: () {
                  Provider.of<AppState>(context, listen: false).submitRating(RatingEntry(
                      value: _rating,
                      comment: _commentController.text,
                      createdAt: DateTime.now()));
                  showNeonSnackBar(context, 'Thank you for your rating.',
                      color: NeonColors.green);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GuideEntry {
  final String title;
  final String body;
  _GuideEntry({required this.title, required this.body});
}