import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'firebase_options.dart';
import 'theme/app_theme.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/main_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await Hive.initFlutter();
  await Hive.openBox<List>('schedules');
  final preferences = await SharedPreferences.getInstance();
  final user = await FirebaseAuth.instance.authStateChanges().first;

  runApp(
    CyberinoApp(
      preferences: preferences,
      initialRoute: user == null ? '/login' : '/main',
    ),
  );
}

class CyberinoApp extends StatefulWidget {
  const CyberinoApp({
    super.key,
    required this.preferences,
    required this.initialRoute,
  });

  final SharedPreferences preferences;
  final String initialRoute;

  @override
  State<CyberinoApp> createState() => _CyberinoAppState();
}

class _CyberinoAppState extends State<CyberinoApp> {
  final _messengerKey = GlobalKey<ScaffoldMessengerState>();
  late bool _isDarkMode;
  bool _isSavingTheme = false;

  @override
  void initState() {
    super.initState();
    _isDarkMode = widget.preferences.getBool('darkMode') ?? false;
  }

  Future<void> _toggleTheme(bool value) async {
    if (_isSavingTheme) return;
    _isSavingTheme = true;
    try {
      final saved = await widget.preferences.setBool('darkMode', value);
      if (!saved) throw StateError('Dark Mode preference was not saved.');
      if (mounted) setState(() => _isDarkMode = value);
    } catch (_) {
      _messengerKey.currentState?.showSnackBar(
        const SnackBar(content: Text('Could not save Dark Mode. Try again.')),
      );
    } finally {
      _isSavingTheme = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      scaffoldMessengerKey: _messengerKey,
      debugShowCheckedModeBanner: false,
      title: 'Cyberino',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      initialRoute: widget.initialRoute,
      routes: {
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/main': (context) => MainScreen(onThemeChanged: _toggleTheme),
      },
    );
  }
}