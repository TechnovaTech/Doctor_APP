import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/verification_screen.dart';
import 'screens/registration_screen.dart';
import 'screens/verification_pending_screen.dart';
import 'screens/home_screen.dart';
import 'screens/request_details_screen.dart';
import 'screens/video_call_screen.dart';
import 'screens/consultation_completed_screen.dart';
import 'screens/requests_screen.dart';
import 'screens/history_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/availability_screen.dart';
import 'screens/edit_profile_screen.dart';
import 'screens/notification_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CareSOSDoctor',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Roboto',
      ),
      home: const SplashScreen(),
      routes: {
        '/login': (context) => const LoginScreen(),
        '/verification': (context) => const VerificationScreen(),
        '/registration': (context) => const RegistrationScreen(),
        '/verification-pending': (context) => const VerificationPendingScreen(),
        '/home': (context) => const HomeScreen(),
        '/request-details': (context) => const RequestDetailsScreen(),
        '/video-call': (context) => const VideoCallScreen(),
        '/consultation-completed': (context) => const ConsultationCompletedScreen(),
        '/requests': (context) => const RequestsScreen(),
        '/history': (context) => const HistoryScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/settings': (context) => const SettingsScreen(),
        '/availability': (context) => const AvailabilityScreen(),
        '/edit-profile': (context) => const EditProfileScreen(),
        '/notifications': (context) => const NotificationScreen(),
      },
    );
  }
}