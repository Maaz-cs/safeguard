import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';
import '../widgets/neon_components.dart';

class ReportFormScreen extends StatefulWidget {
  const ReportFormScreen({super.key});

  @override
  State<ReportFormScreen> createState() => _ReportFormScreenState();
}

class _ReportFormScreenState extends State<ReportFormScreen> {
  int _currentStep = 0;

  // Form keys and Controllers
  final _step1Key = GlobalKey<FormState>();
  final _step3Key = GlobalKey<FormState>();

  // Describe fields
  String _selectedCategory = 'Physical Abuse';
  final _dateTimeController = TextEditingController(text: '2026-07-10 12:00');
  final _detailsController = TextEditingController();

  // Evidence fields
  final List<String> _mockFiles = [];

  // Location fields
  final _addressController = TextEditingController();
  String _coordinates = 'Not Captured';

  @override
  void dispose() {
    _dateTimeController.dispose();
    _detailsController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  void _addMockEvidence(String filename) {
    setState(() {
      if (!_mockFiles.contains(filename)) {
        _mockFiles.add(filename);
      }
    });
  }

  void _removeMockEvidence(String filename) {
    setState(() {
      _mockFiles.remove(filename);
    });
  }

  void _captureCoordinates() {
    setState(() {
      // Simulate GPS pull
      _coordinates = '40.7128° N, 74.0060° W';
      if (_addressController.text.isEmpty) {
        _addressController.text = '100 Federal Plaza, New York, NY';
      }
    });
    showNeonSnackBar(context, 'Secure coordinates captured successfully.',
        color: NeonColors.cyan);
  }

  void _nextStep() {
    if (_currentStep == 0) {
      if (_step1Key.currentState!.validate()) {
        setState(() {
          _currentStep = 1;
        });
      }
    } else if (_currentStep == 1) {
      // Evidence check (optional, but proceed)
      setState(() {
        _currentStep = 2;
      });
    }
  }

  void _prevStep() {
    if (_currentStep > 0) {
      setState(() {
        _currentStep--;
      });
    }
  }

  void _submitReport() {
    if (_currentStep == 2) {
      if (_step3Key.currentState!.validate()) {
        // Submit using AppState
        Provider.of<AppState>(context, listen: false).submitReport(
          category: _selectedCategory,
          dateTime: DateTime.tryParse(_dateTimeController.text) ?? DateTime.now(),
          details: _detailsController.text.trim(),
          mockFiles: _mockFiles,
          address: _addressController.text.trim(),
        );

        // Success Alert dialog
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) {
            return AlertDialog(
              backgroundColor: NeonColors.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
                side: BorderSide(color: NeonColors.green.withOpacity(.5)),
              ),
              title: Row(
                children: [
                  const Icon(Icons.check_circle, color: NeonColors.green),
                  const SizedBox(width: 8),
                  Text('Report Submitted',
                      style: GoogleFonts.poppins(
                          color: Colors.white, fontWeight: FontWeight.w700)),
                ],
              ),
              content: Text(
                'Your incident report has been securely saved and encrypted under case directory hashes.',
                style: GoogleFonts.poppins(color: Colors.white70, fontSize: 13),
              ),
              actions: [
                SizedBox(
                  width: 180,
                  child: NeonPrimaryButton(
                    label: 'Back to Dashboard',
                    height: 44,
                    onPressed: () {
                      Navigator.pop(context); // Dialog close
                      Navigator.pushNamedAndRemoveUntil(
                          context, '/dashboard', (route) => false);
                    },
                  ),
                ),
              ],
            );
          },
        );
      }
    }
  }

  void _handleSafeExit() {
    Provider.of<AppState>(context, listen: false).logout();
    Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    return NeonPageScaffold(
      title: 'Secure Incident Log',
      subtitle: 'Report an incident in three calm steps',
      safeAction: _handleSafeExit,
      showBackButton: false,
      bottomBar: _buildNeonBottomNav(context),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 800),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 8),
              // STEP PROGRESS INDICATOR
              _buildStepIndicator(),
              const SizedBox(height: 24),

              // DYNAMIC FORM CONTENT BASED ON ACTIVE STEP
              Expanded(
                child: SingleChildScrollView(
                  child: NeonCard(
                    padding: const EdgeInsets.all(24),
                    child: _buildCurrentFormStep(),
                  ),
                ),
              ),

              const SizedBox(height: 16),
              // BOTTOM NAVIGATION CONTROLS
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (_currentStep > 0)
                    SizedBox(
                      width: 150,
                      child: NeonSecondaryButton(
                        label: 'Previous',
                        icon: Icons.arrow_back,
                        onPressed: _prevStep,
                      ),
                    )
                  else
                    const SizedBox(),
                  if (_currentStep < 2)
                    SizedBox(
                      width: 160,
                      child: NeonPrimaryButton(
                        label: 'Next Step',
                        icon: Icons.arrow_forward,
                        onPressed: _nextStep,
                      ),
                    )
                  else
                    SizedBox(
                      width: 210,
                      child: NeonPrimaryButton(
                        label: 'Submit Safe Report',
                        icon: Icons.cloud_upload,
                        colors: const [NeonColors.cyan, NeonColors.green],
                        glowColor: NeonColors.green,
                        onPressed: _submitReport,
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Glass bottom navigation bar
  Widget _buildNeonBottomNav(BuildContext context) {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          decoration: BoxDecoration(
            color: NeonColors.surface.withOpacity(.75),
            border: Border(
              top: BorderSide(color: Colors.white.withOpacity(.12)),
            ),
          ),
          child: BottomNavigationBar(
            currentIndex: 1,
            backgroundColor: Colors.transparent,
            elevation: 0,
            selectedItemColor: NeonColors.purple,
            unselectedItemColor: Colors.white38,
            selectedLabelStyle:
                GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600),
            unselectedLabelStyle: GoogleFonts.poppins(fontSize: 12),
            onTap: (index) {
              if (index == 0) {
                Navigator.pushNamed(context, '/dashboard');
              } else if (index == 2) {
                Navigator.pushNamed(context, '/chat');
              }
            },
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.dashboard),
                label: 'Dashboard',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.add_box),
                label: 'New Report',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.question_answer),
                label: 'Legal Chatbot',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepIndicator() {
    return Row(
      children: [
        _buildStepNode(0, 'Describe'),
        _buildStepConnector(0),
        _buildStepNode(1, 'Evidence'),
        _buildStepConnector(1),
        _buildStepNode(2, 'Location'),
      ],
    );
  }

  Widget _buildStepNode(int index, String title) {
    final isActive = _currentStep == index;
    final isDone = _currentStep > index;

    return Column(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: isActive || isDone
                ? const LinearGradient(
                    colors: [NeonColors.blue, NeonColors.purple, NeonColors.pink],
                  )
                : null,
            color: isActive || isDone ? null : Colors.white.withOpacity(.06),
            border: isActive || isDone
                ? null
                : Border.all(color: Colors.white.withOpacity(.15), width: 2),
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: NeonColors.purple.withOpacity(.6),
                      blurRadius: 18,
                      spreadRadius: 1,
                    ),
                  ]
                : null,
          ),
          child: Center(
            child: isDone
                ? const Icon(Icons.check, color: Colors.white, size: 18)
                : Text(
                    '${index + 1}',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w700,
                      color: isActive ? Colors.white : Colors.white38,
                    ),
                  ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 12,
            fontWeight: isActive || isDone ? FontWeight.w700 : FontWeight.w400,
            color: isActive
                ? NeonColors.purple
                : isDone
                    ? NeonColors.cyan
                    : Colors.white38,
          ),
        ),
      ],
    );
  }

  Widget _buildStepConnector(int leftIndex) {
    final isFinished = _currentStep > leftIndex;
    return Expanded(
      child: Container(
        margin: const EdgeInsets.only(bottom: 20, left: 8, right: 8),
        height: 3,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(999),
          gradient: isFinished
              ? const LinearGradient(colors: [NeonColors.blue, NeonColors.purple])
              : null,
          color: isFinished ? null : Colors.white.withOpacity(.10),
          boxShadow: isFinished
              ? [
                  BoxShadow(
                      color: NeonColors.purple.withOpacity(.4), blurRadius: 8),
                ]
              : null,
        ),
      ),
    );
  }

  Widget _buildCurrentFormStep() {
    switch (_currentStep) {
      case 0:
        return _buildStep1Describe();
      case 1:
        return _buildStep2Evidence();
      case 2:
        return _buildStep3Location();
      default:
        return Container();
    }
  }

  Widget _stepTitle(String text) {
    return Text(
      text,
      style: GoogleFonts.poppins(
        fontSize: 17,
        fontWeight: FontWeight.w700,
        color: Colors.white,
      ),
    );
  }

  Widget _stepSubtitle(String text) {
    return Text(
      text,
      style: GoogleFonts.poppins(fontSize: 13, color: Colors.white70),
    );
  }

  Widget _fieldLabel(String text) {
    return Text(
      text,
      style: GoogleFonts.poppins(
        fontWeight: FontWeight.w600,
        fontSize: 12,
        color: Colors.white70,
      ),
    );
  }

  Widget _buildStep1Describe() {
    return Form(
      key: _step1Key,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _stepTitle('Step 1: Incident Description & Details'),
          const SizedBox(height: 8),
          _stepSubtitle(
              'Categorize and describe the details of the concern below. Be as descriptive as safe.'),
          const SizedBox(height: 24),
          _fieldLabel('Incident Category'),
          const SizedBox(height: 6),
          DropdownButtonFormField<String>(
            value: _selectedCategory,
            dropdownColor: NeonColors.surface,
            style: GoogleFonts.poppins(color: Colors.white, fontSize: 14),
            iconEnabledColor: Colors.white54,
            decoration: neonInputDecoration(icon: Icons.category_rounded),
            items: <String>[
              'Physical Abuse',
              'Cyber Harassment',
              'Legal Consultation',
              'Other'
            ].map((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
            onChanged: (val) {
              setState(() {
                _selectedCategory = val!;
              });
            },
          ),
          const SizedBox(height: 20),
          _fieldLabel('Date & Time of Incident'),
          const SizedBox(height: 6),
          TextFormField(
            controller: _dateTimeController,
            style: GoogleFonts.poppins(color: Colors.white, fontSize: 14),
            cursorColor: NeonColors.purple,
            decoration: neonInputDecoration(
              hint: 'YYYY-MM-DD HH:MM',
              icon: Icons.calendar_today,
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter incident date';
              }
              return null;
            },
          ),
          const SizedBox(height: 20),
          _fieldLabel('Detailed Narrative Log'),
          const SizedBox(height: 6),
          TextFormField(
            controller: _detailsController,
            maxLines: 6,
            style: GoogleFonts.poppins(color: Colors.white, fontSize: 14),
            cursorColor: NeonColors.purple,
            decoration: neonInputDecoration(
              hint: 'Describe details, context, and any specific safety requirements...',
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Detailed narrative description is required';
              }
              if (value.length < 10) {
                return 'Please provide more details (min. 10 characters)';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }

  Widget _buildStep2Evidence() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _stepTitle('Step 2: Append Safety Evidence Files'),
        const SizedBox(height: 8),
        _stepSubtitle(
            'Upload relevant evidence documents. Submissions are hashed locally and stored in sandbox environments.'),
        const SizedBox(height: 24),

        // Neon drop zone
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
          decoration: BoxDecoration(
            color: NeonColors.fieldFill.withOpacity(.6),
            border: Border.all(color: NeonColors.cyan.withOpacity(.35)),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(color: NeonColors.cyan.withOpacity(.15), blurRadius: 20),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const NeonIconBadge(
                  icon: Icons.cloud_upload, accent: NeonColors.cyan, size: 32),
              const SizedBox(height: 12),
              Text('Add Mock Evidence Files',
                  style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                      color: Colors.white)),
              const SizedBox(height: 12),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 8,
                children: [
                  _EvidenceAddButton(
                    label: 'Add screenshot_audit.png',
                    onTap: () => _addMockEvidence('screenshot_audit.png'),
                  ),
                  _EvidenceAddButton(
                    label: 'Add incident_report.pdf',
                    onTap: () => _addMockEvidence('incident_report.pdf'),
                  ),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),
        _fieldLabel('Hashed Attachments List'),
        const SizedBox(height: 10),

        if (_mockFiles.isEmpty)
          Text(
            'No files attached yet. (Add mock files above for quick simulation)',
            style: GoogleFonts.poppins(
                fontStyle: FontStyle.italic, color: Colors.white54, fontSize: 13),
          )
        else
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _mockFiles.map((file) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: NeonColors.purple.withOpacity(.15),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: NeonColors.purple.withOpacity(.5)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.insert_drive_file,
                        size: 16, color: NeonColors.cyan),
                    const SizedBox(width: 6),
                    Text(file,
                        style: GoogleFonts.poppins(
                            color: Colors.white, fontSize: 12)),
                    const SizedBox(width: 6),
                    InkWell(
                      onTap: () => _removeMockEvidence(file),
                      customBorder: const CircleBorder(),
                      child: const Icon(Icons.close_rounded,
                          size: 16, color: NeonColors.pink),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
      ],
    );
  }

  Widget _buildStep3Location() {
    return Form(
      key: _step3Key,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _stepTitle('Step 3: Secure Critical Location Tracking'),
          const SizedBox(height: 8),
          _stepSubtitle(
              'Logs current GPS node metadata for immediate local safety response parameters.'),
          const SizedBox(height: 24),

          // Map Mock Panel
          Container(
            width: double.infinity,
            height: 180,
            decoration: BoxDecoration(
              color: NeonColors.fieldFill,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.white.withOpacity(.12)),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Image.network(
                      'https://images.unsplash.com/photo-1524661135-423995f22d0b?auto=format&fit=crop&w=800&q=80',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.map,
                                  size: 48, color: NeonColors.purple),
                              const SizedBox(height: 8),
                              Text('Secure Geolocation Map Sandbox',
                                  style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white)),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  Positioned(
                    bottom: 12,
                    right: 12,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(999),
                        gradient: const LinearGradient(
                          colors: [NeonColors.blue, NeonColors.purple],
                        ),
                        boxShadow: [
                          BoxShadow(
                              color: NeonColors.purple.withOpacity(.5),
                              blurRadius: 16),
                        ],
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: _captureCoordinates,
                          borderRadius: BorderRadius.circular(999),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 18, vertical: 12),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.gps_fixed,
                                    color: Colors.white, size: 18),
                                const SizedBox(width: 8),
                                Text('Capture Coordinates',
                                    style: GoogleFonts.poppins(
                                        color: Colors.white,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600)),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Coordinate log indicator
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: NeonColors.fieldFill,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: _coordinates == 'Not Captured'
                    ? Colors.white.withOpacity(.12)
                    : NeonColors.green.withOpacity(.5),
              ),
              boxShadow: _coordinates == 'Not Captured'
                  ? null
                  : [
                      BoxShadow(
                          color: NeonColors.green.withOpacity(.2),
                          blurRadius: 16),
                    ],
            ),
            child: Row(
              children: [
                Icon(Icons.location_on,
                    color: _coordinates == 'Not Captured'
                        ? Colors.white54
                        : NeonColors.green),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Captured Coordinates',
                        style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                            color: Colors.white70)),
                    Text(
                      _coordinates,
                      style: GoogleFonts.robotoMono(
                        color: _coordinates == 'Not Captured'
                            ? NeonColors.pink
                            : NeonColors.green,
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),
          _fieldLabel('Approximate Street Address'),
          const SizedBox(height: 6),
          TextFormField(
            controller: _addressController,
            style: GoogleFonts.poppins(color: Colors.white, fontSize: 14),
            cursorColor: NeonColors.purple,
            decoration: neonInputDecoration(
              hint: 'Enter street address...',
              icon: Icons.home,
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Address is required to log coordinates';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }
}

/// Small glass outlined button used in the evidence drop zone
class _EvidenceAddButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _EvidenceAddButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(.06),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: NeonColors.cyan.withOpacity(.5)),
          ),
          child: Text(
            label,
            style: GoogleFonts.poppins(
                color: NeonColors.cyan, fontSize: 12, fontWeight: FontWeight.w600),
          ),
        ),
      ),
    );
  }
}