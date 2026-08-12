import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:provider/provider.dart';
import 'core/notification_service.dart';
import 'core/progress_service.dart';
import 'core/settings_service.dart';
import 'core/sound_service.dart';
import 'core/theme.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  final settings = SettingsService();
  await settings.load();
  SoundService.init(settings);

  await NotificationService.instance.init();
  NotificationService.instance.scheduleDailyReminder();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'lib/assets/translations',
      fallbackLocale: const Locale('en'),
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => ProgressService()),
          ChangeNotifierProvider.value(value: settings),
        ],
        child: const EduTriviaApp(),
      ),
    ),
  );
}

class EduTriviaApp extends StatelessWidget {
  const EduTriviaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      title: 'app_title'.tr(),
      theme: AppTheme.dark,
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}
