import 'package:material_ui/material_ui.dart';

/// Semantic colour tokens. Every theme provides the same names (see docs/DESIGN.md).
@immutable
class BloomColors extends ThemeExtension<BloomColors> {
  const BloomColors({
    required this.ink,
    required this.inkSoft,
    required this.period,
    required this.periodBright,
    required this.ringTrack,
    required this.bloom,
    required this.accent,
    required this.accentSoft,
    required this.washTop,
    required this.background,
    required this.surface,
    required this.surfaceAlt,
    required this.mint,
    required this.lavender,
    required this.peach,
    required this.sky,
    required this.sage,
    required this.success,
    required this.error,
    required this.outline,
    required this.onDark,
    required this.isDark,
    required this.highContrast,
  });

  final Color ink, inkSoft, period, periodBright, ringTrack, bloom, accent, accentSoft, washTop;
  final Color background, surface, surfaceAlt, mint, lavender, peach, sky, sage, success, error, outline, onDark;
  final bool isDark, highContrast;

  @override
  BloomColors copyWith() => this;

  @override
  BloomColors lerp(ThemeExtension<BloomColors>? other, double t) => t < .5 ? this : (other as BloomColors? ?? this);
}

class BloomTheme {
  const BloomTheme(this.id, this.colors);
  final String id;
  final BloomColors colors;
}

const _baseLight = BloomColors(
  ink: Color(0xFF1E2A45),
  inkSoft: Color(0xFF5E6880),
  period: Color(0xFFC8414D),
  periodBright: Color(0xFFEE6B73),
  ringTrack: Color(0xFFFFE3E8),
  bloom: Color(0xFF9C4A72),
  accent: Color(0xFF8A3FBF),
  accentSoft: Color(0xFFF0DDFB),
  washTop: Color(0xFFF8EEFC),
  background: Color(0xFFFFF8F9),
  surface: Color(0xFFFFFFFF),
  surfaceAlt: Color(0xFFF7F3F8),
  mint: Color(0xFFCDEBDF),
  lavender: Color(0xFFEEE8FB),
  peach: Color(0xFFFFF1DC),
  sky: Color(0xFFE4F5FB),
  sage: Color(0xFFE1F0E4),
  success: Color(0xFF2F6B4C),
  error: Color(0xFFB3313F),
  outline: Color(0xFFE9E2EC),
  onDark: Color(0xFFFFFFFF),
  isDark: false,
  highContrast: false,
);

BloomColors _light({Color? accent, Color? accentSoft, Color? washTop, Color? background, Color? ringTrack, Color? mint}) => BloomColors(
      ink: _baseLight.ink,
      inkSoft: _baseLight.inkSoft,
      period: _baseLight.period,
      periodBright: _baseLight.periodBright,
      ringTrack: ringTrack ?? _baseLight.ringTrack,
      bloom: _baseLight.bloom,
      accent: accent ?? _baseLight.accent,
      accentSoft: accentSoft ?? _baseLight.accentSoft,
      washTop: washTop ?? _baseLight.washTop,
      background: background ?? _baseLight.background,
      surface: _baseLight.surface,
      surfaceAlt: _baseLight.surfaceAlt,
      mint: mint ?? _baseLight.mint,
      lavender: _baseLight.lavender,
      peach: _baseLight.peach,
      sky: _baseLight.sky,
      sage: _baseLight.sage,
      success: _baseLight.success,
      error: _baseLight.error,
      outline: _baseLight.outline,
      onDark: _baseLight.onDark,
      isDark: false,
      highContrast: false,
    );

const midnight = BloomColors(
  ink: Color(0xFFF4EEF8),
  inkSoft: Color(0xFFB9B2C6),
  period: Color(0xFFFF8A93),
  periodBright: Color(0xFFFF8A93),
  ringTrack: Color(0xFF3A2A3E),
  bloom: Color(0xFFE7A6C6),
  accent: Color(0xFFD7A6FF),
  accentSoft: Color(0xFF3E2D52),
  washTop: Color(0xFF1E1A2B),
  background: Color(0xFF141220),
  surface: Color(0xFF1F1B2C),
  surfaceAlt: Color(0xFF282338),
  mint: Color(0xFF1F3A33),
  lavender: Color(0xFF2C2645),
  peach: Color(0xFF3A2E24),
  sky: Color(0xFF1E3340),
  sage: Color(0xFF213427),
  success: Color(0xFF8FD7AE),
  error: Color(0xFFFF8E99),
  outline: Color(0xFF3A3448),
  onDark: Color(0xFF141220),
  isDark: true,
  highContrast: false,
);

const highContrastLight = BloomColors(
  ink: Color(0xFF000000),
  inkSoft: Color(0xFF1A1A1A),
  period: Color(0xFF9E0014),
  periodBright: Color(0xFF9E0014),
  ringTrack: Color(0xFFFFFFFF),
  bloom: Color(0xFF5A0F3C),
  accent: Color(0xFF4B007F),
  accentSoft: Color(0xFFFFFFFF),
  washTop: Color(0xFFFFFFFF),
  background: Color(0xFFFFFFFF),
  surface: Color(0xFFFFFFFF),
  surfaceAlt: Color(0xFFFFFFFF),
  mint: Color(0xFFFFFFFF),
  lavender: Color(0xFFFFFFFF),
  peach: Color(0xFFFFFFFF),
  sky: Color(0xFFFFFFFF),
  sage: Color(0xFFFFFFFF),
  success: Color(0xFF00562E),
  error: Color(0xFF9E0014),
  outline: Color(0xFF000000),
  onDark: Color(0xFFFFFFFF),
  isDark: false,
  highContrast: true,
);

const highContrastDark = BloomColors(
  ink: Color(0xFFFFFFFF),
  inkSoft: Color(0xFFEDEDED),
  period: Color(0xFFFFB3BA),
  periodBright: Color(0xFFFFB3BA),
  ringTrack: Color(0xFF000000),
  bloom: Color(0xFFFFC6E5),
  accent: Color(0xFFE6C8FF),
  accentSoft: Color(0xFF000000),
  washTop: Color(0xFF000000),
  background: Color(0xFF000000),
  surface: Color(0xFF000000),
  surfaceAlt: Color(0xFF000000),
  mint: Color(0xFF000000),
  lavender: Color(0xFF000000),
  peach: Color(0xFF000000),
  sky: Color(0xFF000000),
  sage: Color(0xFF000000),
  success: Color(0xFFA8F0C6),
  error: Color(0xFFFFB3BA),
  outline: Color(0xFFFFFFFF),
  onDark: Color(0xFF000000),
  isDark: true,
  highContrast: true,
);

final themes = <BloomTheme>[
  BloomTheme('cherry_blossom', _baseLight),
  BloomTheme('lavender_dream', _light(accent: const Color(0xFF7440B8), accentSoft: const Color(0xFFE7DCFA), washTop: const Color(0xFFF1EAFD), background: const Color(0xFFFAF7FF))),
  BloomTheme('peach_bloom', _light(accent: const Color(0xFFA34E1F), accentSoft: const Color(0xFFFFE2CC), washTop: const Color(0xFFFFF0E4), background: const Color(0xFFFFFAF6), ringTrack: const Color(0xFFFFE6DA))),
  BloomTheme('mint_garden', _light(accent: const Color(0xFF2E6E58), accentSoft: const Color(0xFFD5F0E4), washTop: const Color(0xFFEAF7F0), background: const Color(0xFFF7FCF9), mint: const Color(0xFFC4E8D8))),
  BloomTheme('ocean_breeze', _light(accent: const Color(0xFF1F5F8B), accentSoft: const Color(0xFFD8ECF8), washTop: const Color(0xFFE8F4FB), background: const Color(0xFFF6FBFE))),
  BloomTheme('minimal_cream', _light(accent: const Color(0xFF6B5430), accentSoft: const Color(0xFFF1E8D6), washTop: const Color(0xFFFBF6EC), background: const Color(0xFFFFFCF6), ringTrack: const Color(0xFFF6E7E3))),
  const BloomTheme('midnight_bloom', midnight),
];

BloomColors resolveColors({required String themeId, required bool dark, required bool highContrast}) {
  if (highContrast) return dark ? highContrastDark : highContrastLight;
  if (dark) return midnight;
  return themes.firstWhere((t) => t.id == themeId, orElse: () => themes.first).colors;
}

ThemeData buildTheme(BloomColors c) {
  final base = ThemeData(
    useMaterial3: true,
    brightness: c.isDark ? Brightness.dark : Brightness.light,
    fontFamily: 'Nunito',
    colorScheme: ColorScheme(
      brightness: c.isDark ? Brightness.dark : Brightness.light,
      primary: c.accent,
      onPrimary: c.isDark ? c.onDark : Colors.white,
      secondary: c.period,
      onSecondary: Colors.white,
      error: c.error,
      onError: Colors.white,
      surface: c.surface,
      onSurface: c.ink,
      outline: c.outline,
    ),
    scaffoldBackgroundColor: c.background,
    extensions: [c],
  );
  final text = base.textTheme.apply(bodyColor: c.ink, displayColor: c.ink, fontFamily: 'Nunito');
  final side = c.highContrast ? BorderSide(color: c.outline, width: 2) : BorderSide.none;
  return base.copyWith(
    textTheme: text.copyWith(
      headlineLarge: text.headlineLarge?.copyWith(fontSize: 30, fontWeight: FontWeight.w800, height: 1.15),
      headlineMedium: text.headlineMedium?.copyWith(fontSize: 24, fontWeight: FontWeight.w800),
      titleLarge: text.titleLarge?.copyWith(fontSize: 20, fontWeight: FontWeight.w800),
      titleMedium: text.titleMedium?.copyWith(fontSize: 17, fontWeight: FontWeight.w700),
      bodyLarge: text.bodyLarge?.copyWith(fontSize: 16, height: 1.4),
      bodyMedium: text.bodyMedium?.copyWith(fontSize: 15, height: 1.4, color: c.inkSoft),
      labelLarge: text.labelLarge?.copyWith(fontSize: 16, fontWeight: FontWeight.w700),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      foregroundColor: c.ink,
      centerTitle: true,
      titleTextStyle: TextStyle(fontFamily: 'Nunito', fontSize: 19, fontWeight: FontWeight.w800, color: c.ink),
    ),
    cardTheme: CardThemeData(
      color: c.surface,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24), side: side),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: c.ink,
        foregroundColor: c.isDark ? c.onDark : Colors.white,
        minimumSize: const Size(64, 54),
        shape: const StadiumBorder(),
        textStyle: const TextStyle(fontFamily: 'Nunito', fontSize: 16, fontWeight: FontWeight.w800),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: c.ink,
        minimumSize: const Size(64, 54),
        shape: const StadiumBorder(),
        side: BorderSide(color: c.highContrast ? c.outline : c.outline, width: c.highContrast ? 2 : 1.4),
        textStyle: const TextStyle(fontFamily: 'Nunito', fontSize: 16, fontWeight: FontWeight.w700),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: c.accent,
        minimumSize: const Size(48, 48),
        textStyle: const TextStyle(fontFamily: 'Nunito', fontSize: 15, fontWeight: FontWeight.w700),
      ),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: c.surface,
      surfaceTintColor: Colors.transparent,
      showDragHandle: true,
      dragHandleColor: c.outline,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(32))),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: c.surface,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28), side: side),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? Colors.white : c.inkSoft),
      trackColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? c.accent : c.outline),
      trackOutlineColor: WidgetStateProperty.all(c.highContrast ? c.outline : Colors.transparent),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: c.ink,
      contentTextStyle: TextStyle(fontFamily: 'Nunito', color: c.isDark ? c.onDark : Colors.white, fontSize: 15, fontWeight: FontWeight.w600),
      actionTextColor: c.isDark ? c.onDark : c.accentSoft,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? (c.highContrast ? c.ink : c.accentSoft) : c.surface),
        foregroundColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? (c.highContrast ? c.surface : c.ink) : c.inkSoft),
        side: WidgetStateProperty.all(BorderSide(color: c.highContrast ? c.outline : c.outline, width: c.highContrast ? 2 : 1)),
        textStyle: WidgetStateProperty.all(const TextStyle(fontFamily: 'Nunito', fontWeight: FontWeight.w700, fontSize: 14)),
        minimumSize: WidgetStateProperty.all(const Size(48, 48)),
      ),
    ),
    dividerTheme: DividerThemeData(color: c.outline, thickness: 1),
    listTileTheme: ListTileThemeData(iconColor: c.ink, textColor: c.ink, minVerticalPadding: 12),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: c.surfaceAlt,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: side),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: side),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: BorderSide(color: c.accent, width: 2)),
    ),
  );
}

extension BloomContext on BuildContext {
  BloomColors get bc => Theme.of(this).extension<BloomColors>()!;
  TextTheme get tt => Theme.of(this).textTheme;
}
