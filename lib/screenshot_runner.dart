import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';
import 'core/widgets/date2_logo_widget.dart';
import 'core/widgets/main_navigation_screen.dart';
import 'features/auth/domain/models/auth_state.dart';
import 'features/auth/presentation/providers/auth_provider.dart';
import 'features/auth/presentation/screens/forgot_password_screen.dart';
import 'features/auth/presentation/screens/login_screen.dart';
import 'features/auth/presentation/screens/otp_verification_screen.dart';
import 'features/auth/presentation/screens/password_reset_screen.dart';
import 'features/auth/presentation/screens/signup_screen.dart';
import 'features/chat/presentation/screens/chat_screen.dart';
import 'features/date_planner/presentation/screens/date_planner_screen.dart';
import 'features/discovery/domain/models/discovery_profile.dart';
import 'features/discovery/presentation/widgets/match_celebration_dialog.dart';
import 'features/games/presentation/screens/this_or_that_game_screen.dart';
import 'features/onboarding/presentation/providers/onboarding_provider.dart';
import 'features/onboarding/presentation/screens/basic_profile_screen.dart';
import 'features/onboarding/presentation/screens/connection_preferences_screen.dart';
import 'features/onboarding/presentation/screens/gender_identity_screen.dart';
import 'features/onboarding/presentation/screens/interests_selection_screen.dart';
import 'features/onboarding/presentation/screens/matching_preferences_screen.dart';
import 'features/onboarding/presentation/screens/profile_completion_success_screen.dart';
import 'features/onboarding/presentation/screens/pronouns_screen.dart';
import 'features/onboarding/presentation/screens/review_profile_screen.dart';
import 'features/onboarding/presentation/screens/sexual_orientation_screen.dart';
import 'features/onboarding/presentation/screens/welcome_screen.dart';
import 'features/profile/presentation/screens/personal_info_screen.dart';
import 'features/settings/presentation/screens/privacy_settings_screen.dart';
import 'features/verification/domain/models/biometric_verification_model.dart';
import 'features/verification/presentation/screens/biometric_verification_screen.dart';
import 'features/verification/presentation/screens/companion_kyc_screen.dart';
import 'features/verification/presentation/screens/government_id_verification_screen.dart';
import 'features/verification/presentation/screens/security_check_intro_screen.dart';
import 'features/verification/presentation/screens/verification_result_screen.dart';

class FrameEntry {
  final String id;
  final String title;
  final WidgetBuilder builder;

  const FrameEntry({
    required this.id,
    required this.title,
    required this.builder,
  });
}

final List<FrameEntry> allFrames = [
  // 1. SPLASH & AUTH
  FrameEntry(
    id: '01_splash_screen',
    title: 'Splash Screen',
    builder: (_) => const Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Date2LogoWidget(height: 72, showContainer: false),
            SizedBox(height: 18),
            Text(
              AppConstants.appTagline,
              style: TextStyle(
                color: Color(0xFF8E8E93),
                fontWeight: FontWeight.w600,
                fontSize: 14,
                letterSpacing: 0.3,
              ),
            ),
          ],
        ),
      ),
    ),
  ),
  FrameEntry(
    id: '02_welcome_screen',
    title: 'Welcome Screen (Russian & SF Badges)',
    builder: (_) => const WelcomeScreen(),
  ),
  FrameEntry(
    id: '03_signup_screen',
    title: 'Sign Up Screen (Username Availability & Strength)',
    builder: (_) => const SignUpScreen(),
  ),
  FrameEntry(
    id: '04_login_screen',
    title: 'Login Screen (QA Demo Chips)',
    builder: (_) => const LoginScreen(),
  ),
  FrameEntry(
    id: '05_forgot_password_screen',
    title: 'Forgot Password Screen',
    builder: (_) => const ForgotPasswordScreen(),
  ),
  FrameEntry(
    id: '06_password_reset_screen',
    title: 'Set New Password Screen',
    builder: (_) => const PasswordResetScreen(
      emailTarget: 'alex@date2.app',
    ),
  ),
  FrameEntry(
    id: '07_otp_verification_screen',
    title: 'Email OTP Verification Screen (6-Digit Dynamic Cells)',
    builder: (_) => const OtpVerificationScreen(
      contactTarget: 'alex@date2.app',
      isEmailVerification: true,
    ),
  ),

  // 2. SECURITY & IDENTITY VERIFICATION
  FrameEntry(
    id: '08_security_check_intro',
    title: 'Security Check Pipeline Screen (QA Bypass)',
    builder: (_) => const SecurityCheckIntroScreen(),
  ),
  FrameEntry(
    id: '09_biometric_face_scan',
    title: 'Biometric 3D Face Scan Screen (Liveness & Oval)',
    builder: (_) => const BiometricVerificationScreen(),
  ),
  FrameEntry(
    id: '10_gov_id_verification',
    title: 'Government ID Verification Screen (Country Selection)',
    builder: (_) => const GovernmentIdVerificationScreen(),
  ),
  FrameEntry(
    id: '11_verification_success',
    title: 'Verification Result Screen (Verified Badge)',
    builder: (_) => const VerificationResultScreen(
      result: BiometricVerificationResult(
        isSuccess: true,
        resultStatus: FaceVerificationStatus.verified,
        message: 'Biometric verification successful',
        confidenceScore: 0.98,
        verificationId: 'VERIF-B3D-MOCK-PROOF',
      ),
    ),
  ),
  FrameEntry(
    id: '12_companion_kyc',
    title: 'Companion KYC Identity Shield Screen',
    builder: (_) => const CompanionKycScreen(),
  ),

  // 3. ONBOARDING WIZARD STEPS
  FrameEntry(
    id: '13_onboarding_the_essentials',
    title: 'Step 1: The Essentials (Birthday Candles & Bio)',
    builder: (_) => const BasicProfileScreen(),
  ),
  FrameEntry(
    id: '14_onboarding_gender_identity',
    title: 'Step 2: Gender Identity & Sex Spectrum',
    builder: (_) => const GenderIdentityScreen(),
  ),
  FrameEntry(
    id: '15_onboarding_pronouns',
    title: 'Step 3: Pronouns Selection',
    builder: (_) => const PronounsScreen(),
  ),
  FrameEntry(
    id: '16_onboarding_sexual_orientation',
    title: 'Step 4: Sexual Orientation',
    builder: (_) => const SexualOrientationScreen(),
  ),
  FrameEntry(
    id: '17_onboarding_connection_preferences',
    title: 'Step 5: Connection Preferences',
    builder: (_) => const ConnectionPreferencesScreen(),
  ),
  FrameEntry(
    id: '18_onboarding_interests',
    title: 'Interests & Vibe Selection',
    builder: (_) => const InterestsSelectionScreen(),
  ),
  FrameEntry(
    id: '19_onboarding_matching_preferences',
    title: 'Matching Criteria & Age Range',
    builder: (_) => const MatchingPreferencesScreen(),
  ),
  FrameEntry(
    id: '20_onboarding_review_profile',
    title: 'Step 6: Review Profile Draft',
    builder: (_) => const ReviewProfileScreen(),
  ),
  FrameEntry(
    id: '21_onboarding_success',
    title: 'Step 7: Profile Completion Success',
    builder: (_) => const ProfileCompletionSuccessScreen(),
  ),

  // 4. MAIN NAVIGATION & CORE FEATURES
  FrameEntry(
    id: '22_main_nav_feed',
    title: 'Feed Tab (Stories, Active Friends & Community Post)',
    builder: (_) => const MainNavigationScreen(key: ValueKey('nav_feed'), initialIndex: 0),
  ),
  FrameEntry(
    id: '23_main_nav_stream_games',
    title: 'Stream Tab (Games Lobby & Modes)',
    builder: (_) => const MainNavigationScreen(key: ValueKey('nav_stream'), initialIndex: 1),
  ),
  FrameEntry(
    id: '24_main_nav_discovery_deck',
    title: 'Match Tab (Discovery Swipe Deck & Profile Stack)',
    builder: (_) => const MainNavigationScreen(key: ValueKey('nav_match'), initialIndex: 2),
  ),
  FrameEntry(
    id: '25_match_celebration_dialog',
    title: 'Match Celebration Dialog ("It\'s a match.")',
    builder: (_) => Scaffold(
      backgroundColor: const Color(0xFFFAF7F2),
      body: MatchCelebrationDialog(
        match: const SwipeResult(
          isMatch: true,
          profile: DiscoveryProfile(
            id: 'demo_sofia',
            name: 'Sofia',
            age: 23,
            bio: 'Visual designer & specialty coffee lover',
            photoUrls: [
              'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=400',
            ],
            interests: ['Design', 'Coffee', 'Art', 'Typography'],
            gender: 'Woman',
            pronouns: 'She/Her',
            orientation: 'Queer',
            preferences: ['Dates', 'Long term'],
            distanceKm: 4,
            isVerified: true,
            matchPercentage: 94,
          ),
        ),
        onSendMessage: () {},
        onKeepSwiping: () {},
      ),
    ),
  ),
  FrameEntry(
    id: '26_this_or_that_game',
    title: 'This or That ("Pick your escape") Mini-Game',
    builder: (_) => const ThisOrThatGameScreen(),
  ),
  FrameEntry(
    id: '27_main_nav_matches_chat',
    title: 'Chat Tab (Matches & Conversations List)',
    builder: (_) => const MainNavigationScreen(key: ValueKey('nav_chat'), initialIndex: 3),
  ),
  FrameEntry(
    id: '28_chat_workspace_conversation',
    title: 'Chat Workspace (AI Coach & Ephemeral Vanish)',
    builder: (_) => const ChatScreen(
      conversationId: 'demo_conv_1',
      participantName: 'Sofia',
      participantAvatar:
          'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=400',
      isVerified: true,
      sharedInterests: ['Design', 'Coffee', 'Architecture'],
    ),
  ),
  FrameEntry(
    id: '29_main_nav_profile',
    title: 'Profile Tab (Overview & Status)',
    builder: (_) => const MainNavigationScreen(key: ValueKey('nav_profile'), initialIndex: 4),
  ),
  FrameEntry(
    id: '30_personal_info_edit',
    title: 'Personal Info & Inclusive Profile Editor',
    builder: (_) => const PersonalInfoScreen(),
  ),
  FrameEntry(
    id: '31_settings_privacy',
    title: 'Settings & Privacy Controls',
    builder: (_) => const PrivacySettingsScreen(),
  ),
  FrameEntry(
    id: '32_date_planner',
    title: 'AI Budget Date Planner (Multi-Stop Itinerary)',
    builder: (_) => const DatePlannerScreen(),
  ),
];

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final sharedPreferences = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(sharedPreferences),
        optionalSharedPreferencesProvider.overrideWithValue(sharedPreferences),
        authGuardEnforcedProvider.overrideWithValue(false),
      ],
      child: const ScreenshotHarnessApp(),
    ),
  );
}

class ScreenshotHarnessApp extends StatefulWidget {
  const ScreenshotHarnessApp({super.key});

  @override
  State<ScreenshotHarnessApp> createState() => _ScreenshotHarnessAppState();
}

class _ScreenshotHarnessAppState extends State<ScreenshotHarnessApp> {
  int _currentIndex = 0;
  HttpServer? _server;

  @override
  void initState() {
    super.initState();
    _startHttpServer();
  }

  void _startHttpServer() async {
    try {
      _server = await HttpServer.bind(InternetAddress.anyIPv4, 8888);
      // ignore: avoid_print
      print('HTTP_HARNESS_LISTENING on port 8888');
      _server!.listen((HttpRequest request) async {
        final indexStr = request.uri.queryParameters['index'];
        if (indexStr != null) {
          final parsed = int.tryParse(indexStr);
          if (parsed != null && parsed >= 0 && parsed < allFrames.length) {
            setState(() {
              _currentIndex = parsed;
            });
            await Future.delayed(const Duration(milliseconds: 350));
            request.response.statusCode = HttpStatus.ok;
            request.response.headers.contentType = ContentType.text;
            request.response.write('OK: ${allFrames[_currentIndex].id}');
            await request.response.close();
            return;
          }
        }
        request.response.statusCode = HttpStatus.badRequest;
        request.response.write('Invalid index');
        await request.response.close();
      });
    } catch (e) {
      // ignore: avoid_print
      print('HTTP_SERVER_ERROR: $e');
    }
  }

  @override
  void dispose() {
    _server?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final frame = allFrames[_currentIndex];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: KeyedSubtree(
        key: ValueKey(frame.id),
        child: Builder(builder: frame.builder),
      ),
    );
  }
}
