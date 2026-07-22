import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app_state.dart';
import 'theme.dart';
import 'screens/welcome_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/home_shell_screen.dart';
import 'screens/report_form_screen.dart';
import 'screens/chatbot_screen.dart';
import 'screens/case_flow_screens.dart';
import 'screens/assistance_screens.dart';
import 'screens/legal_screens.dart';
import 'screens/support_screens.dart';
import 'screens/community_screens.dart';
import 'screens/analytics_screens.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => AppState(),
      child: const SafeGuardApp(),
    ),
  );
}

class SafeGuardApp extends StatelessWidget {
  const SafeGuardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Safe Guard Sentinel',
      debugShowCheckedModeBanner: false,
      theme: GuardianTheme.lightTheme,
      darkTheme: GuardianTheme.lightTheme,
      themeMode: ThemeMode.dark,
      initialRoute: '/',
      routes: {
        '/': (context) => const WelcomeScreen(),
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/dashboard': (context) => const HomeShellScreen(),
        '/home': (context) => const HomeShellScreen(),
        '/report': (context) => const ReportFormScreen(),
        '/chat': (context) => const ChatbotScreen(),
        '/case-status': (context) => const CaseStatusScreen(),
        '/case-status-detail': (context) => const CaseStatusDetailScreen(),
        '/case-result': (context) => const CaseResultScreen(),
        '/doctor-search': (context) => const DoctorSearchScreen(),
        '/police-help': (context) => const PoliceHelpScreen(),
        '/shelters': (context) => const ShelterSearchScreen(),
        '/help-directory': (context) => const HelpDirectoryHubScreen(),
        '/legal-aid': (context) => const LegalAidScreen(),
        '/lawyers': (context) => const LawyerSearchScreen(),
        '/contact-us': (context) => const ContactUsScreen(),
        '/app-guide': (context) => const AppGuideScreen(),
        '/abuse-info': (context) => const AbuseInformationScreen(),
        '/feedback': (context) => const FeedbackScreen(),
        '/rating': (context) => const RatingScreen(),
        '/account': (context) => const AccountScreen(),
        '/contacts': (context) => const FamilyContactsScreen(),
        '/community-support': (context) => const CommunitySupportScreen(),
        '/help-posts': (context) => const HelpPostScreen(),
        '/donations': (context) => const DonationCampaignsScreen(),
        '/quality-analysis': (context) => const QualityAnalysisScreen(),
        '/impact-analysis': (context) => const ImpactAnalysisScreen(),
      },
    );
  }
}
