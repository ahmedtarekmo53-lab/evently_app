import 'package:easy_localization/easy_localization.dart';
import 'package:evently_app/core/app_provider.dart';
import 'package:evently_app/core/theme_app.dart';
import 'package:evently_app/firebase_options.dart';
import 'package:evently_app/screens/forget_password_screen/forget_password_screen.dart';
import 'package:evently_app/screens/localizing_screen/localizeScreen.dart';
import 'package:evently_app/screens/login_screen/login_screen.dart';
import 'package:evently_app/screens/onbording_screen/onboredingScreen.dart';
import 'package:evently_app/screens/register_screen/register_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(
    EasyLocalization(
      supportedLocales: [const Locale('en', 'US'), const Locale('ar', 'EG')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en', 'US'),
      child: ChangeNotifierProvider(
        create: (context) => AppProvider(),
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppProvider>(context);
    return MaterialApp(
      theme: ThemeAppData.lightTheme,
      darkTheme: ThemeAppData.darkTheme,
      themeMode: provider.themeMode,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      debugShowCheckedModeBanner: false,
      initialRoute: LocalizeScreen.routeName,
      routes: {
        LocalizeScreen.routeName: (context) => const LocalizeScreen(),
        OnboardingScreen.routeName: (context) => const OnboardingScreen(),
        LoginScreen.routeName: (context) => const LoginScreen(),
        RegisterScreen.routeName: (context) => const RegisterScreen(),
        ForgetPasswordScreen.routeName: (context) => const ForgetPasswordScreen(),
      },
    );
  }
}
