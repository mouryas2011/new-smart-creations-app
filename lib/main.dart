import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'features/welcome/welcome_screen.dart';
import 'services/app_data_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final dataService = AppDataService();
  await dataService.init();

  runApp(
    ChangeNotifierProvider.value(
      value: dataService,
      child: const NewSmartCreationsApp(),
    ),
  );
}

class NewSmartCreationsApp extends StatelessWidget {
  const NewSmartCreationsApp({super.key});

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<AppDataService>().lang;

    return MaterialApp(
      title: 'New Smart Creations',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme(),
      locale: Locale(lang),
      supportedLocales: const [
        Locale('en'),
        Locale('hi'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: const WelcomeScreen(),
    );
  }
}
