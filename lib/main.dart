import 'package:flutter/material.dart';
import 'package:phd/sign_in_screen.dart';
import 'package:phd/manager_portal_dashboard.dart';
import 'package:phd/team_dashboard_review_manager.dart';
import 'package:phd/progress_visuals_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:google_generative_ai/google_generative_ai.dart'; // Updated import
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final model = GenerativeModel(
    model: 'gemini-2.5-flash',
    apiKey: "YOUR_API_KEY", // TODO: Replace with your actual Gemini API key
  );

  // Provide a prompt that contains text
  final prompt = [Content.text('Write a story about a magic backpack.')];

  // To generate text output, call generateContent with the text input
  final response = await model.generateContent(prompt);
  print(response.text);
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PHD App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        fontFamily: 'Inter', // Assuming Inter font for consistency
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SignInScreen(),
        '/dashboard': (context) => const ManagerPortalDashboard(),
        '/team_review': (context) => const TeamDashboardReviewManager(),
        '/progress_visuals': (context) => const ProgressVisualsScreen(),
      },
    );
  }
}
