import 'package:flutter/material.dart';

import 'package:apidash/core/carbon.dart' hide Theme;

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const CarbonMdWriterApp());
}

class CarbonMdWriterApp extends StatefulWidget {
  const CarbonMdWriterApp({super.key});

  @override
  State<CarbonMdWriterApp> createState() => _CarbonMdWriterAppState();
}

class _CarbonMdWriterAppState extends State<CarbonMdWriterApp>
    with WidgetsBindingObserver {
  late final AppThemeController _themeController;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _themeController = AppThemeController(
      AppThemeMode.fromBrightness(
        WidgetsBinding.instance.platformDispatcher.platformBrightness,
      ),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _themeController.dispose();
    super.dispose();
  }

  @override
  void didChangePlatformBrightness() {
    _themeController.setThemeMode(
      AppThemeMode.fromBrightness(
        WidgetsBinding.instance.platformDispatcher.platformBrightness,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppThemeScope(
      controller: _themeController,
      child: ValueListenableBuilder<AppThemeMode>(
        valueListenable: _themeController,
        builder: (context, mode, _) => MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Carbon MD writer',
          theme: AppTheme.themeDataFor(mode),
          home: const CMdWriterPage(),
        ),
      ),
    );
  }
}
