import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../l10n/app_localizations.dart';
import 'ui/global/themes/themes.dart';
import 'ui/pages/main_page/bloc/tracking_bloc/tracking_bloc.dart';
import 'ui/pages/main_page/bloc/tracking_storage_bloc/tracking_storage_bloc.dart';
import 'ui/pages/main_page/main_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => TrackingBloc(),
          lazy: false,
        ),
        BlocProvider(
          create: (context) => TrackingStorageBloc(),
          lazy: false,
        ),
      ],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: AppThemes.light,
        darkTheme: AppThemes.dark,
        routes: {
          "/": (context) => const MainPage(),
        },
      ),
    );
  }
}
