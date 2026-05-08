import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

import 'models/project_model.dart';
import 'services/auth_service.dart';
import 'services/firestore_service.dart';
import 'screens/ai_chat_screen.dart';
import 'screens/analysis_screen.dart';
import 'screens/create_project_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/login_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/project_list_screen.dart';
import 'screens/routes.dart';
import 'screens/scenario_comparison_screen.dart';
import 'screens/scenario_simulation_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProjectModel()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AI E-commerce Assistant',
      theme: AppTheme.light(),
      initialRoute: Routes.splash,
      routes: {
        Routes.splash: (_) => const SplashScreen(),
        Routes.login: (_) => const LoginScreen(),
        Routes.signup: (_) => const SignUpScreen(),
        Routes.createProject: (_) => const CreateProjectScreen(),
        Routes.dashboard: (_) => const DashboardScreen(),
        Routes.analysis: (_) => const AnalysisScreen(),
        Routes.scenarioSimulation: (_) => const ScenarioSimulationScreen(),
        Routes.scenarioComparison: (_) => const ScenarioComparisonScreen(),
        Routes.aiChat: (_) => const AiChatScreen(),
        Routes.projects: (_) => const ProjectListScreen(),
        Routes.profile: (_) => const ProfileScreen(),
        Routes.settings: (_) => const SettingsScreen(),
      },
    );
  }
}
