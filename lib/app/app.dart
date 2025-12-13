import 'package:flutter/material.dart';
import 'package:prac9/app/routes.dart';
import 'package:prac9/core/di/service_locator.dart';
import 'package:prac9/domain/repositories/settings_repository.dart';
import 'package:prac9/domain/usecases/get_settings.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  final SettingsRepository _settingsRepository = serviceLocator<SettingsRepository>();
  final GetSettings _getSettings = serviceLocator<GetSettings>();
  bool _isDarkMode = false;

  @override
  void initState() {
    super.initState();
    _loadTheme();
    _settingsRepository.addListener(_onSettingsChanged);
  }

  Future<void> _loadTheme() async {
    final settings = await _getSettings();
    setState(() {
      _isDarkMode = settings.isDarkMode;
    });
  }

  void _onSettingsChanged() {
    _loadTheme();
  }

  @override
  void dispose() {
    _settingsRepository.removeListener(_onSettingsChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Трекер водного баланса',
      theme: _isDarkMode ? ThemeData.dark() : ThemeData.light(),
      routerConfig: AppRoutes.router,
      debugShowCheckedModeBanner: false,
    );
  }
}