import 'package:flutter/material.dart';

class IncidentCase {
  String id;
  String category;
  String title;
  String description;
  String status; // 'In Review' | 'Submitted' | 'Resolved'
  final DateTime dateTime;

  IncidentCase({
    required this.id,
    required this.category,
    required this.title,
    required this.description,
    required this.status,
    required this.dateTime,
  });
}

class CaseTimelineEntry {
  final String title;
  final String detail;
  final String status;
  final DateTime timestamp;

  CaseTimelineEntry({required this.title, required this.detail, required this.status, required this.timestamp});
}

class ContactEntry {
  final String name;
  final String relation;
  final String phone;
  final bool primary;

  ContactEntry({required this.name, required this.relation, required this.phone, required this.primary});
}

class SupportSubmission {
  final String id;
  final String topic;
  final String message;
  final String status;
  final DateTime createdAt;

  SupportSubmission({required this.id, required this.topic, required this.message, required this.status, required this.createdAt});
}

class HelpPost {
  final String author;
  final String message;
  final String location;
  final DateTime createdAt;

  HelpPost({required this.author, required this.message, required this.location, required this.createdAt});
}

class DonationCampaign {
  final String id;
  final String title;
  final String description;
  final int raised;
  final int goal;
  final bool verified;

  DonationCampaign({required this.id, required this.title, required this.description, required this.raised, required this.goal, required this.verified});
}

class RatingEntry {
  final double value;
  final String comment;
  final DateTime createdAt;

  RatingEntry({required this.value, required this.comment, required this.createdAt});
}

class AppState extends ChangeNotifier {
  bool _isLoggedIn = false;
  String? _userEmail;
  String? _userName;
  String? _userPhone;
  String _mockUserId = "#88234-X";

  bool get isLoggedIn => _isLoggedIn;
  String? get userEmail => _userEmail;
  String? get userName => _userName;
  String? get userPhone => _userPhone;
  String get mockUserId => _mockUserId;

  bool _isSosActive = false;
  bool get isSosActive => _isSosActive;

  final List<IncidentCase> _cases = [
    IncidentCase(
      id: "#88234-X",
      category: "Physical Abuse",
      title: "Immediate Intervention Inquiry",
      description: "The case documentation was received and is currently being validated by our legal advocacy partners.",
      status: "In Review",
      dateTime: DateTime.now().subtract(const Duration(days: 2)),
    ),
    IncidentCase(
      id: "#91201-B",
      category: "Cyber Harassment",
      title: "Digital Forensic Collection",
      description: "Evidence of digital trail has been secured and logged into the secure storage vault for prosecution support.",
      status: "Submitted",
      dateTime: DateTime.now().subtract(const Duration(days: 5)),
    ),
    IncidentCase(
      id: "#77512-R",
      category: "Legal Consultation",
      title: "Restraining Order Issuance",
      description: "The court order has been finalized and served. Local law enforcement has been briefed on the protective parameters.",
      status: "Resolved",
      dateTime: DateTime.now().subtract(const Duration(days: 10)),
    ),
  ];

  List<IncidentCase> get cases => List.unmodifiable(_cases);

  final List<ContactEntry> _contacts = [
    ContactEntry(name: 'Mina Chen', relation: 'Sibling', phone: '+1 555 111 0022', primary: true),
    ContactEntry(name: 'Rafi Abdulla', relation: 'Family friend', phone: '+1 555 111 0023', primary: false),
  ];

  List<ContactEntry> get contacts => List.unmodifiable(_contacts);

  final List<HelpPost> _helpPosts = [
    HelpPost(author: 'Amina', message: 'Need a ride to a shelter appointment tomorrow morning.', location: 'North Ward', createdAt: DateTime.now().subtract(const Duration(hours: 2))),
    HelpPost(author: 'Sofia', message: 'Can anyone share a bilingual legal advocate for a hearing?', location: 'East District', createdAt: DateTime.now().subtract(const Duration(hours: 5))),
  ];

  List<HelpPost> get helpPosts => List.unmodifiable(_helpPosts);

  final List<DonationCampaign> _campaigns = [
    DonationCampaign(id: 'care', title: 'Back-to-School Care Packs', description: 'Providing hygiene and learning packs for children in transition shelters.', raised: 8200, goal: 15000, verified: true),
    DonationCampaign(id: 'transport', title: 'Safe Transport Fund', description: 'Supports vetted transport for medical and legal appointments.', raised: 5400, goal: 10000, verified: true),
  ];

  List<DonationCampaign> get campaigns => List.unmodifiable(_campaigns);

  final List<SupportSubmission> _submissions = [
    SupportSubmission(id: 'Q-1001', topic: 'Access', message: 'Could we add more shelter locations to the map?', status: 'Reviewing', createdAt: DateTime.now().subtract(const Duration(days: 1))),
  ];

  List<SupportSubmission> get submissions => List.unmodifiable(_submissions);

  final List<RatingEntry> _ratings = [
    RatingEntry(value: 4.8, comment: 'The case update flow felt reassuring and clear.', createdAt: DateTime.now().subtract(const Duration(days: 2))),
  ];

  List<RatingEntry> get ratings => List.unmodifiable(_ratings);

  void activateSos() {
    _isSosActive = true;
    notifyListeners();
  }

  bool deactivateSos(String passcode) {
    if (passcode == '1234') {
      _isSosActive = false;
      notifyListeners();
      return true;
    }
    return false;
  }

  void login({required String email}) {
    _isLoggedIn = true;
    _userEmail = email;
    _userName = email.split('@')[0];
    _userPhone = '+1 (555) 019-2834';
    _mockUserId = '#88234-X';
    notifyListeners();
  }

  void register({required String name, required String email, required String phone}) {
    _isLoggedIn = true;
    _userName = name;
    _userEmail = email;
    _userPhone = phone;
    _mockUserId = '#User-${email.hashCode.abs().toString().substring(0, 4)}';
    notifyListeners();
  }

  void continueAnonymously() {
    _isLoggedIn = true;
    _userName = 'Anonymous User';
    _userEmail = 'anonymous@safeguard.local';
    _userPhone = 'N/A';
    _mockUserId = '#Anon-9921';
    notifyListeners();
  }

  void logout() {
    _isLoggedIn = false;
    _userEmail = null;
    _userName = null;
    _userPhone = null;
    _isSosActive = false;
    notifyListeners();
  }

  void submitReport({required String category, required DateTime dateTime, required String details, required List<String> mockFiles, required String address}) {
    final idSuffix = DateTime.now().millisecondsSinceEpoch.toString().substring(8);
    final caseId = '#${category.toUpperCase().substring(0, 3)}-$idSuffix';
    final newCase = IncidentCase(
      id: caseId,
      category: category,
      title: category == 'Other' ? 'Unclassified Incident Report' : '$category Report',
      description: details.isNotEmpty ? details : 'Submitting location and evidence details. Address: $address',
      status: 'Submitted',
      dateTime: dateTime,
    );
    _cases.insert(0, newCase);
    notifyListeners();
  }

  void addContact(ContactEntry contact) {
    _contacts.add(contact);
    notifyListeners();
  }

  void addHelpPost(HelpPost post) {
    _helpPosts.insert(0, post);
    notifyListeners();
  }

  void addSupportSubmission(SupportSubmission submission) {
    _submissions.insert(0, submission);
    notifyListeners();
  }

  void submitRating(RatingEntry rating) {
    _ratings.insert(0, rating);
    notifyListeners();
  }

  void advanceCaseStatus(String id) {
    final caseToUpdate = _cases.firstWhere((caseItem) => caseItem.id == id, orElse: () => _cases.first);
    if (caseToUpdate.status == 'Submitted') {
      caseToUpdate.status = 'In Review';
    } else if (caseToUpdate.status == 'In Review') {
      caseToUpdate.status = 'Resolved';
    }
    notifyListeners();
  }

  List<CaseTimelineEntry> getTimeline(String id) {
    if (id == '#77512-R') {
      return [
        CaseTimelineEntry(title: 'Received', detail: 'Report intake and safety check completed.', status: 'Resolved', timestamp: DateTime.now().subtract(const Duration(days: 3))),
        CaseTimelineEntry(title: 'Under Review', detail: 'Caseworker reviewed evidence and partner outreach.', status: 'Resolved', timestamp: DateTime.now().subtract(const Duration(days: 2))),
        CaseTimelineEntry(title: 'In Progress', detail: 'Protective measures were coordinated.', status: 'Resolved', timestamp: DateTime.now().subtract(const Duration(days: 1))),
        CaseTimelineEntry(title: 'Resolved', detail: 'Outcome shared with the requester and follow-up scheduled.', status: 'Resolved', timestamp: DateTime.now()),
      ];
    }
    return [
      CaseTimelineEntry(title: 'Received', detail: 'Report intake and safety check completed.', status: 'Received', timestamp: DateTime.now().subtract(const Duration(hours: 3))),
      CaseTimelineEntry(title: 'Under Review', detail: 'Case review is underway with specialist support.', status: 'Under Review', timestamp: DateTime.now().subtract(const Duration(hours: 1))),
      CaseTimelineEntry(title: 'In Progress', detail: 'Next steps are being coordinated for support services.', status: 'In Progress', timestamp: DateTime.now()),
    ];
  }
}
