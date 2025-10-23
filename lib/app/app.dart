import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:responsivesss/UI/home/presentation/home_page.dart' show HomePage;
import 'package:responsivesss/UI/home/presentation/item_details_page.dart' show ItemDetailsPage;
import '../core/config/app_theme.dart';
import '../core/models/content_item.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final router = GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          name: 'home',
          builder: (context, state) => const HomePage(),
        ),
        GoRoute(
          path: '/item',
          name: 'item',
          builder: (context, state) => ItemDetailsPage(item: state.extra! as ContentItem),
        ),
      ],
    );

    return MaterialApp.router(
      title: 'Responsive Home',
       locale: context.locale,                               // <-- add
      supportedLocales: context.supportedLocales,           // <-- add
      localizationsDelegates: context.localizationDelegates,// <-- add
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: router,
      // NOTE: No MediaQuery builder: we want full device Font size / Display size effect on text.
    );
  }
}
