import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:easy_localization/easy_localization.dart';
import 'app/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('hi'), Locale('te')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      saveLocale: true,           // <- remembers last chosen language
      useOnlyLangCode: true,      // "en", "hi", "te"
      child: const ProviderScope(child: App()),
    ),
  );
}
