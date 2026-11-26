
import 'package:flutter/material.dart';
import '../services/settings_service.dart';
import '../services/auth_service.dart';
import 'login_screen.dart';

class SettingsScreen extends StatefulWidget {
  final void Function(String, bool) onSettingsChanged;

  const SettingsScreen({
    super.key,
    required this.onSettingsChanged,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final SettingsService _settingsService = SettingsService();
  final AuthService _authService = AuthService();

  String _textSize = 'medium';
  bool _darkMode = false;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final textSize = await _settingsService.getTextSize();
    final darkMode = await _settingsService.getDarkMode();

    if (!mounted) return;

    setState(() {
      _textSize = textSize;
      _darkMode = darkMode;
      _isLoading = false;
    });
  }

  Future<void> _changeTextSize(String? value) async {
    if (value == null) return;

    await _settingsService.saveTextSize(value);

    if (!mounted) return;

    setState(() {
      _textSize = value;
    });

    widget.onSettingsChanged(_textSize, _darkMode);
  }

  Future<void> _changeTheme(bool value) async {
    await _settingsService.saveDarkMode(value);

    if (!mounted) return;

    setState(() {
      _darkMode = value;
    });

    widget.onSettingsChanged(_textSize, _darkMode);
  }

  Future<void> _logout() async {
    await _authService.logout();

    if (!mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => LoginScreen(
          onSettingsChanged: widget.onSettingsChanged,
        ),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengaturan'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Tampilan',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Ukuran Teks',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    initialValue: _textSize,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: 'small',
                        child: Text('Kecil'),
                      ),
                      DropdownMenuItem(
                        value: 'medium',
                        child: Text('Sedang'),
                      ),
                      DropdownMenuItem(
                        value: 'large',
                        child: Text('Besar'),
                      ),
                    ],
                    onChanged: _changeTextSize,
                  ),
                ],
              ),
            ),
          ),
          Card(
            child: SwitchListTile(
              title: const Text('Mode Gelap'),
              subtitle: const Text('Gunakan tema gelap'),
              secondary: const Icon(Icons.dark_mode),
              value: _darkMode,
              onChanged: _changeTheme,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Akun',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(
                Icons.logout,
                color: Colors.red,
              ),
              title: const Text('Keluar'),
              subtitle: const Text(
                'Keluar dari akun TargetBelajar',
              ),
              onTap: _logout,
            ),
          ),
        ],
      ),
    );
  }
}
