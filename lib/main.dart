
import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'services/auth_service.dart';
import 'services/settings_service.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const TargetBelajarApp());
}

class TargetBelajarApp extends StatefulWidget {
  const TargetBelajarApp({super.key});

  @override
  State<TargetBelajarApp> createState() => _TargetBelajarAppState();
}

class _TargetBelajarAppState extends State<TargetBelajarApp> {
  final AuthService _authService = AuthService();
  final SettingsService _settingsService = SettingsService();

  Widget? _initialScreen;

  ThemeMode _themeMode = ThemeMode.light;
  String _textSize = 'medium';

  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    final sessionActive = await _authService.checkSession();
    final userName = await _authService.getUserName();
    final darkMode = await _settingsService.getDarkMode();
    final textSize = await _settingsService.getTextSize();

    if (!mounted) return;

    setState(() {
      _themeMode = darkMode ? ThemeMode.dark : ThemeMode.light;
      _textSize = textSize;

      if (sessionActive && userName != null) {
        _initialScreen = _buildHomeScreen(userName);
      } else {
        _initialScreen = _buildLoginScreen();
      }
    });
  }

  void _applySettings(String textSize, bool darkMode) {
    setState(() {
      _textSize = textSize;
      _themeMode = darkMode ? ThemeMode.dark : ThemeMode.light;
    });
  }

  Widget _buildHomeScreen(String userName) {
    return HomeScreen(
      userName: userName,
      onSettingsChanged: _applySettings,
    );
  }

  Widget _buildLoginScreen() {
    return LoginScreen(
      onSettingsChanged: _applySettings,
    );
  }

  double get _textScale {
    switch (_textSize) {
      case 'small':
        return 0.85;
      case 'large':
        return 1.15;
      default:
        return 1.0;
    }
  }

  ThemeData _buildTheme(Brightness brightness) {
    return ThemeData(
      brightness: brightness,
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.blue,
        brightness: brightness,
      ),
      useMaterial3: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TargetBelajar',
      theme: _buildTheme(Brightness.light),
      darkTheme: _buildTheme(Brightness.dark),
      themeMode: _themeMode,
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(_textScale),
          ),
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: _initialScreen ??
          const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          ),
    );
  }
}
