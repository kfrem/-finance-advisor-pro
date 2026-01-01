import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'providers/business_provider.dart';
import 'theme/app_theme.dart';
import 'screens/onboarding/welcome_screen.dart';
import 'screens/home/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Hive for local storage
  await Hive.initFlutter();
  
  runApp(const FinanceAdvisorProApp());
}

class FinanceAdvisorProApp extends StatelessWidget {
  const FinanceAdvisorProApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => BusinessProvider(),
      child: MaterialApp(
        title: 'Finance Advisor Pro',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: Consumer<BusinessProvider>(
          builder: (context, provider, _) {
            // Show welcome screen if not configured, otherwise home screen
            return provider.config.isConfigured 
                ? const HomeScreen()
                : const WelcomeScreen();
          },
        ),
      ),
    );
  }
}
