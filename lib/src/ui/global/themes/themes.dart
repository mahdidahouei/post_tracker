import 'package:flutter/material.dart';

import '../utils/constants.dart';

class AppThemes {
  static const _primaryColorLight = Color(0xff6ABF64);
  static const _primaryColorDark = Color(0xff3E823C);
  static const _secondaryColor = Color(0xff201635);
  static final _backgroundColor = _primaryColorLight.withValues(alpha: 0.2);
  static const _scaffoldBackgroundColorDark = Color(0xff18191b);

  static ThemeData get light => ThemeData(
        primaryColor: _primaryColorLight,
        colorScheme: ColorScheme.fromSwatch().copyWith(
          surface: Color.lerp(_primaryColorLight, Colors.grey, 0.7)!
              .withValues(alpha: 0.15),
          primary: _primaryColorLight,
          onSurface: Color(0xff262733),
          brightness: Brightness.light,
          secondary: _secondaryColor,
        ),
        scaffoldBackgroundColor: Colors.white,
        fontFamily: "IRANSansFaNum",
        textTheme: const TextTheme(
          bodyMedium: TextStyle(height: 1.5),
        ),
        textButtonTheme: TextButtonThemeData(
          style: ButtonStyle(
            foregroundColor: WidgetStateProperty.all(Colors.white),
            overlayColor: WidgetStateProperty.all(Colors.black12),
            padding: WidgetStateProperty.all(
              const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 12.0,
              ),
            ),
            textStyle: WidgetStateProperty.all(
              const TextStyle(color: _primaryColorLight),
            ),
            shape: WidgetStateProperty.all(
              const RoundedRectangleBorder(
                borderRadius: kMyBorderRadius,
              ),
            ),
          ),
        ),
      );

  static ThemeData get dark => ThemeData(
        primaryColor: _primaryColorDark,
        scaffoldBackgroundColor: _scaffoldBackgroundColorDark,
        // fontFamily: "Montserrat",
        colorScheme: ColorScheme.fromSwatch().copyWith(
          primary: _primaryColorDark,
          surface: Color.lerp(_primaryColorDark, Colors.black45, 0.6)!
              .withValues(alpha: 0.15),
          onSurface: Colors.white,
          brightness: Brightness.dark,
          secondary: _secondaryColor,
        ),
        fontFamily: "IRANSansFaNum",
        textTheme: const TextTheme(
          bodyMedium: TextStyle(
            height: 1.5,
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: ButtonStyle(
            foregroundColor: WidgetStateProperty.all(Colors.white),
            overlayColor: WidgetStateProperty.all(Colors.black12),
            textStyle: WidgetStateProperty.all(
              const TextStyle(color: _primaryColorDark),
            ),
            padding: WidgetStateProperty.all(const EdgeInsets.symmetric(
              horizontal: 8.0,
              vertical: 16.0,
            )),
            shape: WidgetStateProperty.all(
              const RoundedRectangleBorder(
                borderRadius: kMyBorderRadius,
              ),
            ),
          ),
        ),
      );
}
