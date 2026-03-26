import 'package:digit_ui_components/theme/digit_theme_wrapper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_styled_toast/flutter_styled_toast.dart';
import 'package:tanuh_poc/src/bloc/form_bloc.dart';
import 'package:tanuh_poc/src/bloc/form_event.dart';
import 'package:tanuh_poc/src/data/repository/form_repository.dart';
import 'package:tanuh_poc/src/presentation/home_page.dart';

class TanuhApp extends StatelessWidget {
  const TanuhApp({super.key});

  @override
  Widget build(BuildContext context) {
    return DigitThemeWrapper(
      initialThemeMode: ThemeMode.light,
      materialAppBuilder: (ctx, theme, mode) {
        return StyledToast(
          child: BlocProvider(
            create: (context) => FormBloc(context.read<FormRepository>())
              ..add(const LoadEntriesRequested()),
            child: MaterialApp(
              title: 'Health Capture Forms',
              theme: theme,
              themeMode: mode,
              localizationsDelegates: const [
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              supportedLocales: const [
                Locale('en'),
              ],
              home: const HomePage(),
            ),
          ),
        );
      },
    );
  }
}
