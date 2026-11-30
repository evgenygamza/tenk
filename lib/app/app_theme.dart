import 'package:flutter/material.dart';

const appCanvasColor = Color(0xFFF4EFE3);
const appMossColor = Color(0xFF243F2A);
const appInkColor = Color(0xFF243F2A);
const appTranslucentPanelColor = Color(0x73FFFFFF);
const appPanelBorderColor = Color(0x80FFFFFF);
const appPanelTileColor = Color(0x33FFFFFF);
const appPanelSelectedTileColor = Color(0x9E9DCF7E);
const appPanelFieldColor = Color(0x7AFFFFFF);
const appPanelControlBorderColor = Color(0x73FFFFFF);
const appContextMenuColor = Color(0xDBFFFFFF);
const appContextMenuBorderColor = Color(0xCCFFFFFF);
const appContextMenuShadowColor = Color(0x55243F2A);
const appDestructiveActionColor = Color(0xFF98584D);
const appPanelRadius = 28.0;
const appContextMenuRadius = 18.0;
const appPanelBlurSigma = 16.0;
const appTimerProgressColor = Color(0xFF227D36);
const appTimerTrackColor = Color(0x61FFFFFF);
const appTimerRimColor = Color(0xB3FFFFFF);
const appTimerShadowColor = Color(0x24000000);
const appTimerTextShadowColor = Color(0x59000000);
const appTimerTintOpacity = 0.28;
const appTimerBlurSigma = 14.0;
const appTimerRunningDiameter = 280.0;
const appTimerContentGap = 12.0;
const appTimerCompactContentGap = 8.0;
const appTimerSizeDuration = Duration(milliseconds: 320);
const appTimerContentDuration = Duration(milliseconds: 160);
const appTimerProgressDuration = Duration(milliseconds: 250);

const appActivityTitleFontFamily = 'Nunito';
const appActivityTitleLetterSpacing = 1.4;
const appActivityTitleFontSize = 27.0;
const appCompactActivityTitleFontSize = 23.0;

TextStyle appActivityTitleTextStyle({
  required bool hasCyrillic,
  required bool compact,
}) {
  final weight = hasCyrillic ? FontWeight.w600 : FontWeight.w800;
  final variation = hasCyrillic ? 600.0 : 800.0;
  return TextStyle(
    color: appInkColor,
    fontFamily: appActivityTitleFontFamily,
    fontSize: compact
        ? appCompactActivityTitleFontSize
        : appActivityTitleFontSize,
    fontWeight: weight,
    fontVariations: [FontVariation('wght', variation)],
    letterSpacing: appActivityTitleLetterSpacing,
  );
}

ThemeData buildAppTheme() {
  final colorScheme =
      ColorScheme.fromSeed(
        seedColor: appMossColor,
        brightness: Brightness.light,
        surface: appCanvasColor,
      ).copyWith(
        primary: appMossColor,
        onPrimary: const Color(0xFFFFFCF5),
        onSurface: appInkColor,
      );

  return ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: appCanvasColor,
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        color: appInkColor,
        fontSize: 36,
        fontWeight: FontWeight.w700,
        height: 1.08,
        letterSpacing: -1.2,
      ),
      bodyLarge: TextStyle(
        color: Color(0xFF5D665D),
        fontSize: 18,
        fontWeight: FontWeight.w400,
        height: 1.45,
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size.fromHeight(56),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        textStyle: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
      ),
    ),
  );
}
