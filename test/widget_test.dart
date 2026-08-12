import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:provider/provider.dart';
import 'package:edu_trivia/core/progress_service.dart';
import 'package:edu_trivia/main.dart';

void main() {
  testWidgets('App renders home screen', (WidgetTester tester) async {
    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: const [Locale('en'), Locale('ar')],
        path: 'lib/assets/translations',
        fallbackLocale: const Locale('en'),
        child: ChangeNotifierProvider(
          create: (_) => ProgressService(),
          child: const EduTriviaApp(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  });
}
