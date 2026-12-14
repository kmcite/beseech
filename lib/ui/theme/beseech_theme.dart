import 'package:cupertino_ui/cupertino_ui.dart';

abstract final class BeseechTheme {
  static const Color _lightPrimary = Color(0xFF0D9488);
  static const Color _darkPrimary = Color(0xFF2DD4BF);

  static CupertinoThemeData light() => const CupertinoThemeData(
        brightness: Brightness.light,
        primaryColor: _lightPrimary,
        primaryContrastingColor: CupertinoColors.white,
        barBackgroundColor: Color(0xF0F9F9F9),
        scaffoldBackgroundColor: CupertinoColors.systemGroupedBackground,
        textTheme: CupertinoTextThemeData(
          primaryColor: _lightPrimary,
        ),
      );

  static CupertinoThemeData dark() => const CupertinoThemeData(
        brightness: Brightness.dark,
        primaryColor: _darkPrimary,
        primaryContrastingColor: CupertinoColors.black,
        barBackgroundColor: Color(0xF01D1D1D),
        scaffoldBackgroundColor: CupertinoColors.darkBackgroundGray,
        textTheme: CupertinoTextThemeData(
          primaryColor: _darkPrimary,
        ),
      );
}

abstract final class BeseechRadii {
  static const double sm = 0;
  static const double md = 0;
  static const double lg = 0;
  static const BorderRadius border = BorderRadius.zero;
}