import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

/// Campus Loop colour tokens matching the high-fidelity screens.
abstract final class CampusColors {
  /// Deep magenta-purple used in headers.
  static const Color brand = Color(0xFF721A5C);

  /// Slightly darker brand colour for status-bar contrast.
  static const Color brandDark = Color(0xFF5A1448);

  /// Hot pink used for primary student actions.
  static const Color accent = Color(0xFFFF2E8A);

  /// Pressed/hover variant of [accent].
  static const Color accentDark = Color(0xFFE01874);

  /// Soft peach used for the introduction subtitle.
  static const Color introHighlight = Color(0xFFF6C4D4);

  /// Page canvas behind cards.
  static const Color canvas = Color(0xFFF7F2F5);

  /// Light lavender card fill on Home.
  static const Color lavender = Color(0xFFF6E6F0);

  /// Primary body text.
  static const Color text = Color(0xFF1C1220);

  /// Secondary / supporting text.
  static const Color muted = Color(0xFF6D6270);

  /// Teal used for availability and confirmed states.
  static const Color teal = Color(0xFF0F8A6A);

  /// Pending invitation chip background.
  static const Color pendingFill = Color(0xFFFFF1C2);

  /// Pending invitation chip text.
  static const Color pendingText = Color(0xFF8A6200);

  /// Demo-control chrome.
  static const Color demoLine = Color(0xFFD9D0D5);
}

/// Builds the light Campus Loop [ThemeData].
abstract final class CampusTheme {
  /// Light theme used throughout the demo.
  static ThemeData light() {
    const textTheme = TextTheme(
      displaySmall: TextStyle(
        fontSize: 34,
        fontWeight: FontWeight.w800,
        height: 1.05,
        letterSpacing: -0.6,
        color: Colors.white,
      ),
      headlineMedium: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        height: 1.15,
        letterSpacing: -0.4,
        color: Colors.white,
      ),
      headlineSmall: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        height: 1.2,
        color: CampusColors.text,
      ),
      titleLarge: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: CampusColors.text,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: CampusColors.text,
      ),
      bodyLarge: TextStyle(fontSize: 16, height: 1.4, color: CampusColors.text),
      bodyMedium: TextStyle(
        fontSize: 14,
        height: 1.4,
        color: CampusColors.muted,
      ),
      labelLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.1,
      ),
      labelSmall: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.4,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme.fromSeed(
        seedColor: CampusColors.brand,
        primary: CampusColors.brand,
        secondary: CampusColors.accent,
        surface: Colors.white,
      ),
      scaffoldBackgroundColor: CampusColors.canvas,
      textTheme: textTheme,
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: CampusColors.accent,
          foregroundColor: Colors.white,
          disabledBackgroundColor: CampusColors.accent.withValues(alpha: 0.4),
          disabledForegroundColor: Colors.white,
          minimumSize: const Size.fromHeight(56),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          shape: const StadiumBorder(),
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: CampusColors.accent,
          minimumSize: const Size.fromHeight(56),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          side: const BorderSide(color: CampusColors.accent, width: 1.6),
          shape: const StadiumBorder(),
          textStyle: textTheme.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: CampusColors.accent,
          textStyle: textTheme.titleMedium,
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          return Colors.white;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return CampusColors.accent;
          }
          return const Color(0xFFD5CDD2);
        }),
        trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
      ),
      appBarTheme: const AppBarTheme(
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.dark,
        ),
      ),
    );
  }
}

/// Widget keys used by tests.
abstract final class CampusLoopKeys {
  /// Introduction primary action.
  static const getStarted = Key('getStarted');

  /// Home empty-state action to add a slot.
  static const addFreeSlot = Key('addFreeSlot');

  /// Confirms the sample 10:00–10:25 slot.
  static const saveFreeSlot = Key('saveFreeSlot');

  /// Opens the classmate match from Home.
  static const findClassmate = Key('findClassmate');

  /// Sends the coffee invitation.
  static const sendInvitation = Key('sendInvitation');

  /// Returns to Home from the match screen.
  static const backToHome = Key('backToHome');

  /// Audio updates switch.
  static const audioUpdates = Key('audioUpdates');

  /// Student action for starting to walk.
  static const imWalking = Key('imWalking');

  /// Opens check-in from meetup details.
  static const checkIn = Key('checkIn');

  /// Student action after stopping safely.
  static const reviewDetails = Key('reviewDetails');

  /// Tappable NFC target on the check-in screen.
  static const scanWristband = Key('scanWristband');

  /// Student retry after a failed scan.
  static const retryScan = Key('retryScan');
}
