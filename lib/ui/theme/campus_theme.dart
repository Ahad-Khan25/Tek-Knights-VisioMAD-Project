import 'package:flutter/material.dart';
import '../../data/models.dart';

/// Exact color tokens from `campus_navigator_design_system.md`.
class CampusColors {
  CampusColors._();

  static const Color amethyst = Color(0xFF9055A2);
  static const Color onAmethyst = Color(0xFFFFFFFF);
  static const Color spaceIndigo = Color(0xFF2E294E);
  static const Color onSpaceIndigo = Color(0xFFFFFFFF);
  static const Color prussianBlue = Color(0xFF011638);
  static const Color onPrussianBlue = Color(0xFFFFFFFF);
  static const Color deepNavy = Color(0xFF0B1D51);
  static const Color onDeepNavy = Color(0xFFFFFFFF);
  static const Color lilac = Color(0xFFD499B9);
  static const Color onLilac = Color(0xFF2E294E);
  static const Color cottonRose = Color(0xFFE8C1C5);
  static const Color onCottonRose = Color(0xFF2E294E);
  static const Color lavenderVeil = Color(0xFFE3D8F1);
  static const Color onLavenderVeil = Color(0xFF2E294E);
  static const Color paleOak = Color(0xFFD1C6AD);
  static const Color khakiBeige = Color(0xFFBBADA0);
  static const Color lavenderGrey = Color(0xFF797596);
  static const Color blueSlate = Color(0xFF5D5F71);
  static const Color camel = Color(0xFFAD8A64);
  static const Color onCamel = Color(0xFF2A2A2A);
  static const Color dustyMauve = Color(0xFFA1869E);
  static const Color rosyTaupe = Color(0xFFBF8B85);
  static const Color success = Color(0xFF4E9F7D);
  static const Color onSuccess = Color(0xFF292929);
  static const Color error = Color(0xFFC0455B);
  static const Color onError = Color(0xFFFFFFFF);

  // Light surface tiers
  static const Color lightSurface = Color(0xFFFAF7FC);
  static const Color lightSurfaceCard = Color(0xFFFFFFFF);
  static const Color surfaceCard = Color(0xFFFFFFFF);
  static const Color lightSurfaceTint = Color(0xFFE3D8F1);
  static const Color lightOutline = Color(0xFFD1C6AD);

  // Teammate 2 animation & semantic tokens
  static const Color pinGold = Color(0xFFFFB703);
  static const Color pinAmber = Color(0xFFFB8500);
  static const Color successSoftBg = Color(0xFFECF7F2);
  static const Color errorSoftBg = Color(0xFFFDF0F2);

  static Color ambientShadow([double alpha = 0.12]) =>
      spaceIndigo.withValues(alpha: alpha);

  static LinearGradient primaryButtonGradient(UserRole role) {
    if (role == UserRole.admin) {
      return const LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: <Color>[amethyst, deepNavy],
      );
    }
    return const LinearGradient(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      colors: <Color>[amethyst, spaceIndigo],
    );
  }

  static List<Color> headerGradientColors(UserRole role) {
    if (role == UserRole.admin) {
      return const <Color>[
        Color(0xFFDDC8E8),
        Color(0xFFC4A7D6),
        Color(0xFFE3D8F1),
      ];
    }
    return const <Color>[cottonRose, lilac, lavenderVeil];
  }

  static Color roleAccent(UserRole role) =>
      role == UserRole.admin ? deepNavy : amethyst;

  // Dark surface tiers
  static const Color darkSurface = Color(0xFF011638);
  static const Color darkSurfaceCard = Color(0xFF2E294E);
  static const Color darkSurfaceTint = Color(0xFF0B1D51);
  static const Color darkOnSurface = Color(0xFFFAF7FC);
  static const Color darkOnSurfaceMuted = Color(0xFFE3D8F1);
  static const Color darkOutline = Color(0xFF5D5F71);

  /// Signature header wave gradient (Cotton Rose -> Lilac -> Lavender Veil).
  static const LinearGradient headerWaveGradientLight = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: <Color>[cottonRose, lilac, lavenderVeil],
  );

  static const LinearGradient headerWaveGradientDark = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: <Color>[deepNavy, spaceIndigo, prussianBlue],
  );

  /// Primary CTA Pill Button gradient (Amethyst -> Space Indigo).
  static const LinearGradient primaryCtaGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: <Color>[amethyst, spaceIndigo],
  );

  /// Section tile rotation palette & icon mapping from the design kit.
  static ({Color bg, Color fg, IconData icon}) styleForSection(
    String sectionName,
    int index, {
    bool isDark = false,
  }) {
    final lower = sectionName.toLowerCase();
    if (lower.contains('lecture') || lower.contains('class')) {
      return (
        bg: isDark ? amethyst.withValues(alpha: 0.30) : lavenderVeil,
        fg: isDark ? lilac : spaceIndigo,
        icon: Icons.school_rounded,
      );
    }
    if (lower.contains('exam')) {
      return (
        bg: dustyMauve.withValues(alpha: 0.22),
        fg: dustyMauve,
        icon: Icons.edit_note_rounded,
      );
    }
    if (lower.contains('teacher') ||
        lower.contains('office') ||
        lower.contains('faculty')) {
      return (
        bg: rosyTaupe.withValues(alpha: 0.22),
        fg: rosyTaupe,
        icon: Icons.badge_rounded,
      );
    }
    if (lower.contains('lab')) {
      return (
        bg: camel.withValues(alpha: 0.22),
        fg: camel,
        icon: Icons.science_rounded,
      );
    }
    if (lower.contains('facilit') ||
        lower.contains('library') ||
        lower.contains('cafe')) {
      return (
        bg: blueSlate.withValues(alpha: 0.18),
        fg: isDark ? lavenderVeil : blueSlate,
        icon: Icons.local_library_rounded,
      );
    }

    final rotation = <({Color bg, Color fg, IconData icon})>[
      (
        bg: isDark ? amethyst.withValues(alpha: 0.30) : lavenderVeil,
        fg: isDark ? lilac : spaceIndigo,
        icon: Icons.school_rounded,
      ),
      (
        bg: dustyMauve.withValues(alpha: 0.22),
        fg: dustyMauve,
        icon: Icons.edit_note_rounded,
      ),
      (
        bg: rosyTaupe.withValues(alpha: 0.22),
        fg: rosyTaupe,
        icon: Icons.badge_rounded,
      ),
      (
        bg: camel.withValues(alpha: 0.22),
        fg: camel,
        icon: Icons.science_rounded,
      ),
      (
        bg: blueSlate.withValues(alpha: 0.18),
        fg: isDark ? lavenderVeil : blueSlate,
        icon: Icons.apartment_rounded,
      ),
    ];
    return rotation[index % rotation.length];
  }

  static List<BoxShadow> cardShadow({bool isDark = false}) => <BoxShadow>[
        BoxShadow(
          color: isDark
              ? const Color(0x40000000)
              : const Color(0x1A2E294E),
          blurRadius: 24,
          offset: const Offset(0, 8),
        ),
      ];
}

/// Motion timing and curves shared across Teammate 2's intro & auth animations.
class CampusMotion {
  const CampusMotion._();

  static const Duration stateChange = Duration(milliseconds: 160);
  static const Duration surfaceEnter = Duration(milliseconds: 260);
  static const Duration surfaceExit = Duration(milliseconds: 180);

  static const Curve enterCurve = Cubic(0.2, 0.0, 0.0, 1.0);
  static const Curve exitCurve = Cubic(0.3, 0.0, 1.0, 1.0);
}

/// Manages UI-level preferences shown across all screens in the UI kit:
/// - Dark Mode toggle (`isDark`)
/// - Roman Urdu / English toggle (`isRomanUrdu` — `EN` / `UR`)
/// - Recently viewed locations list
class UiPreferencesController extends ChangeNotifier {
  bool isDark = false;
  bool isRomanUrdu = false;
  final List<String> _recentLocationIds = <String>[
    'loc-lab-ai',
    'loc-to-cs-hod',
    'loc-lr-101',
  ];

  List<String> get recentLocationIds =>
      List<String>.unmodifiable(_recentLocationIds);

  void toggleDarkMode([bool? value]) {
    isDark = value ?? !isDark;
    notifyListeners();
  }

  void toggleRomanUrdu([bool? value]) {
    isRomanUrdu = value ?? !isRomanUrdu;
    notifyListeners();
  }

  void recordViewedLocation(String locationId) {
    _recentLocationIds.remove(locationId);
    _recentLocationIds.insert(0, locationId);
    if (_recentLocationIds.length > 6) {
      _recentLocationIds.removeRange(6, _recentLocationIds.length);
    }
    notifyListeners();
  }

  String tr(String english, String romanUrdu) =>
      isRomanUrdu ? romanUrdu : english;
}

class CampusTheme {
  CampusTheme._();

  static ThemeData light() {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: CampusColors.amethyst,
      onPrimary: CampusColors.onAmethyst,
      secondary: CampusColors.lilac,
      onSecondary: CampusColors.onLilac,
      error: CampusColors.error,
      onError: CampusColors.onError,
      surface: CampusColors.lightSurface,
      onSurface: CampusColors.spaceIndigo,
      outline: CampusColors.lightOutline,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: CampusColors.lightSurface,
      cardTheme: CardThemeData(
        color: CampusColors.lightSurfaceCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        margin: EdgeInsets.zero,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: CampusColors.lightSurfaceCard,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: CampusColors.lightOutline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: CampusColors.lightOutline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: CampusColors.amethyst,
            width: 2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: CampusColors.error,
            width: 2,
          ),
        ),
      ),
      textTheme: _buildTextTheme(
        primary: CampusColors.spaceIndigo,
        muted: CampusColors.blueSlate,
      ),
    );
  }

  static ThemeData dark() {
    const colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: CampusColors.lilac,
      onPrimary: CampusColors.prussianBlue,
      secondary: CampusColors.amethyst,
      onSecondary: CampusColors.onAmethyst,
      error: CampusColors.error,
      onError: CampusColors.onError,
      surface: CampusColors.darkSurface,
      onSurface: CampusColors.darkOnSurface,
      outline: CampusColors.darkOutline,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: CampusColors.darkSurface,
      cardTheme: CardThemeData(
        color: CampusColors.darkSurfaceCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        margin: EdgeInsets.zero,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: CampusColors.darkSurfaceCard,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: CampusColors.darkOutline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: CampusColors.darkOutline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: CampusColors.lilac,
            width: 2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: CampusColors.error,
            width: 2,
          ),
        ),
      ),
      textTheme: _buildTextTheme(
        primary: CampusColors.darkOnSurface,
        muted: CampusColors.darkOnSurfaceMuted,
      ),
    );
  }

  static TextTheme _buildTextTheme({
    required Color primary,
    required Color muted,
  }) {
    return TextTheme(
      displayLarge: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        height: 36 / 28,
        letterSpacing: -0.3,
        color: primary,
      ),
      titleLarge: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        height: 28 / 20,
        letterSpacing: -0.1,
        color: primary,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 24 / 16,
        color: primary,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 21 / 14,
        color: primary,
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        height: 16 / 12,
        letterSpacing: 0.2,
        color: muted,
      ),
    );
  }
}

/// CustomPainter that draws the subtle white wave lines on gradient headers and splash screens.
class WavePatternPainter extends CustomPainter {
  final double opacity;

  const WavePatternPainter({this.opacity = 0.24});

  @override
  void paint(Canvas canvas, Size size) {
    final paint1 = Paint()
      ..color = Colors.white.withValues(alpha: opacity)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final paint2 = Paint()
      ..color = Colors.white.withValues(alpha: opacity * 0.75)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    final path1 = Path()
      ..moveTo(-20, size.height * 0.25)
      ..cubicTo(
        size.width * 0.25,
        0,
        size.width * 0.60,
        size.height * 0.55,
        size.width + 20,
        size.height * 0.20,
      );

    final path2 = Path()
      ..moveTo(-20, size.height * 0.52)
      ..cubicTo(
        size.width * 0.28,
        size.height * 0.26,
        size.width * 0.65,
        size.height * 0.80,
        size.width + 20,
        size.height * 0.44,
      );

    canvas.drawPath(path1, paint1);
    canvas.drawPath(path2, paint2);
  }

  @override
  bool shouldRepaint(covariant WavePatternPainter oldDelegate) =>
      oldDelegate.opacity != opacity;
}

/// CustomPainter for the Campus Navigator graduation-cap + map-pin logo from `01_intro_splash`.
class CampusLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final sx = size.width / 64.0;
    final sy = size.height / 64.0;

    final pinPaint = Paint()
      ..color = CampusColors.amethyst
      ..style = PaintingStyle.fill;

    final pinPath = Path()
      ..moveTo(32 * sx, 6 * sy)
      ..cubicTo(20.4 * sx, 6 * sy, 11 * sx, 15.4 * sy, 11 * sx, 27 * sy)
      ..cubicTo(11 * sx, 41.5 * sy, 32 * sx, 58 * sy, 32 * sx, 58 * sy)
      ..cubicTo(32 * sx, 58 * sy, 53 * sx, 41.5 * sy, 53 * sx, 27 * sy)
      ..cubicTo(53 * sx, 15.4 * sy, 43.6 * sx, 6 * sy, 32 * sx, 6 * sy)
      ..close();
    canvas.drawPath(pinPath, pinPaint);

    final capPaint = Paint()
      ..color = CampusColors.lightSurface
      ..style = PaintingStyle.fill;
    final capPath = Path()
      ..moveTo(32 * sx, 16 * sy)
      ..lineTo(44 * sx, 22 * sy)
      ..lineTo(32 * sx, 28 * sy)
      ..lineTo(20 * sx, 22 * sy)
      ..close();
    canvas.drawPath(capPath, capPaint);

    final rimPaint = Paint()
      ..color = CampusColors.lightSurface
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2 * sx
      ..strokeCap = StrokeCap.round;
    final rimPath = Path()
      ..moveTo(24 * sx, 25 * sy)
      ..lineTo(24 * sx, 31 * sy)
      ..cubicTo(
        24 * sx,
        33.5 * sy,
        27.6 * sx,
        35.5 * sy,
        32 * sx,
        35.5 * sy,
      )
      ..cubicTo(
        36.4 * sx,
        35.5 * sy,
        40 * sx,
        33.5 * sy,
        40 * sx,
        31 * sy,
      )
      ..lineTo(40 * sx, 25 * sy);
    canvas.drawPath(rimPath, rimPaint);

    final dotPaint = Paint()
      ..color = CampusColors.camel
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(32 * sx, 22 * sy), 2.3 * sx, dotPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Signature wave gradient header with rounded bottom sheet corners (`28px`).
class WaveGradientHeader extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final bool roundBottom;

  const WaveGradientHeader({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.fromLTRB(20, 16, 20, 24),
    this.roundBottom = true,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: isDark
            ? CampusColors.headerWaveGradientDark
            : CampusColors.headerWaveGradientLight,
        borderRadius: roundBottom
            ? const BorderRadius.vertical(bottom: Radius.circular(28))
            : null,
      ),
      child: CustomPaint(
        painter: const WavePatternPainter(),
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: padding,
            child: child,
          ),
        ),
      ),
    );
  }
}

/// Primary gradient pill CTA button (`min-h-[48px]`, Amethyst -> Space Indigo gradient).
class GradientPillButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;
  final bool busy;

  const GradientPillButton({
    super.key,
    required this.label,
    this.icon,
    this.onPressed,
    this.busy = false,
  });

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null && !busy;
    return Opacity(
      opacity: enabled ? 1.0 : 0.55,
      child: Container(
        constraints: const BoxConstraints(minHeight: 48),
        decoration: BoxDecoration(
          gradient: CampusColors.primaryCtaGradient,
          borderRadius: BorderRadius.circular(999),
          boxShadow: const <BoxShadow>[
            BoxShadow(
              color: Color(0x262E294E),
              blurRadius: 24,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: enabled ? onPressed : null,
            borderRadius: BorderRadius.circular(999),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  if (busy)
                    const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.2,
                        color: CampusColors.onAmethyst,
                      ),
                    )
                  else if (icon != null) ...<Widget>[
                    Icon(icon, size: 20, color: CampusColors.onAmethyst),
                    const SizedBox(width: 8),
                  ],
                  if (!busy)
                    Flexible(
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: CampusColors.onAmethyst,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Deep Navy `#0B1D51` Admin badge with shield icon.
class AdminBadgeChip extends StatelessWidget {
  const AdminBadgeChip({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: CampusColors.deepNavy,
        borderRadius: BorderRadius.circular(999),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(
            Icons.shield_rounded,
            size: 14,
            color: CampusColors.onDeepNavy,
          ),
          SizedBox(width: 4),
          Text(
            'Admin',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: CampusColors.onDeepNavy,
            ),
          ),
        ],
      ),
    );
  }
}

/// Route & Verification status badges for Locations.
class LocationStatusBadges extends StatelessWidget {
  final Location location;
  final UiPreferencesController prefs;

  const LocationStatusBadges({
    super.key,
    required this.location,
    required this.prefs,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: <Widget>[
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
          decoration: BoxDecoration(
            color: location.hasRoute
                ? CampusColors.success
                : CampusColors.camel,
            borderRadius: BorderRadius.circular(999),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Icon(
                location.hasRoute
                    ? Icons.check_circle_rounded
                    : Icons.warning_amber_rounded,
                size: 14,
                color: location.hasRoute
                    ? CampusColors.onSuccess
                    : CampusColors.onCamel,
              ),
              const SizedBox(width: 4),
              Text(
                location.hasRoute
                    ? prefs.tr('Route available', 'Rasta maujood hai')
                    : prefs.tr('No route', 'Rasta nahi'),
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: location.hasRoute
                      ? CampusColors.onSuccess
                      : CampusColors.onCamel,
                ),
              ),
            ],
          ),
        ),
        if (location.verifiedOnSite)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(
              color: CampusColors.amethyst.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: CampusColors.amethyst, width: 1),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                const Icon(
                  Icons.verified_rounded,
                  size: 13,
                  color: CampusColors.amethyst,
                ),
                const SizedBox(width: 4),
                Text(
                  prefs.tr('On-site verified', 'Mauqa par tasdeeq shuda'),
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: CampusColors.amethyst,
                  ),
                ),
              ],
            ),
          )
        else if (location.captureSource != null)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(
              color: CampusColors.lavenderVeil,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              prefs.tr('Imported', 'Import shuda'),
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: CampusColors.spaceIndigo,
              ),
            ),
          ),
      ],
    );
  }
}

/// Floating Pill Bottom Navigation Bar (`< 600dp`) from `06_user_home` & `17_admin_dashboard`.
class FloatingPillNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<({IconData icon, String label, int badgeCount})> items;

  const FloatingPillNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isDark
                ? CampusColors.prussianBlue
                : CampusColors.lightSurfaceCard,
            borderRadius: BorderRadius.circular(999),
            border: isDark
                ? Border.all(
                    color: CampusColors.lilac.withValues(alpha: 0.35),
                  )
                : null,
            boxShadow: const <BoxShadow>[
              BoxShadow(
                color: Color(0x242E294E),
                blurRadius: 24,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List<Widget>.generate(items.length, (index) {
              final item = items[index];
              final selected = index == currentIndex;
              return Flexible(
                flex: selected ? 2 : 1,
                child: InkWell(
                  onTap: () => onTap(index),
                  borderRadius: BorderRadius.circular(999),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    curve: Curves.easeOut,
                    constraints: const BoxConstraints(minHeight: 48),
                    padding: EdgeInsets.symmetric(
                      horizontal: selected ? 14 : 10,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: selected
                          ? CampusColors.amethyst
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Stack(
                      clipBehavior: Clip.none,
                      alignment: Alignment.center,
                      children: <Widget>[
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: <Widget>[
                                Icon(
                                  item.icon,
                                  size: selected ? 20 : 23,
                                  color: selected
                                      ? CampusColors.onAmethyst
                                      : (isDark
                                          ? CampusColors.darkOnSurfaceMuted
                                          : CampusColors.blueSlate),
                                ),
                                if (selected) ...<Widget>[
                                  const SizedBox(width: 6),
                                  Flexible(
                                    child: Text(
                                      item.label,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: CampusColors.onAmethyst,
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                            if (selected) ...<Widget>[
                              const SizedBox(height: 3),
                              Container(
                                width: 4,
                                height: 4,
                                decoration: const BoxDecoration(
                                  color: CampusColors.onAmethyst,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ],
                          ],
                        ),
                        if (item.badgeCount > 0)
                          Positioned(
                            top: -2,
                            right: selected ? 0 : 4,
                            child: Container(
                              width: 10,
                              height: 10,
                              decoration: const BoxDecoration(
                                color: CampusColors.error,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

/// Left NavigationRail (`>= 600dp` tablet/desktop layout from `29a_tablet_home`).
class TabletNavigationRail extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<({IconData icon, String label, int badgeCount})> items;
  final String initials;
  final VoidCallback? onAvatarTap;

  const TabletNavigationRail({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
    required this.initials,
    this.onAvatarTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: 96,
      decoration: BoxDecoration(
        color: isDark
            ? CampusColors.darkSurfaceCard
            : CampusColors.lightSurfaceCard,
        border: Border(
          right: BorderSide(
            color: (isDark ? CampusColors.darkOutline : CampusColors.paleOak)
                .withValues(alpha: 0.5),
          ),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Column(
                children: <Widget>[
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: CampusColors.amethyst,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      'CN',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: CampusColors.onAmethyst,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ...List<Widget>.generate(items.length, (index) {
                    final item = items[index];
                    final selected = index == currentIndex;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: InkWell(
                        onTap: () => onTap(index),
                        borderRadius: BorderRadius.circular(999),
                        child: Container(
                          width: 68,
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: selected
                                ? CampusColors.amethyst
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Stack(
                            clipBehavior: Clip.none,
                            alignment: Alignment.center,
                            children: <Widget>[
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                children: <Widget>[
                                  Icon(
                                    item.icon,
                                    size: 22,
                                    color: selected
                                        ? CampusColors.onAmethyst
                                        : (isDark
                                            ? CampusColors.darkOnSurfaceMuted
                                            : CampusColors.blueSlate),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    item.label,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w500,
                                      color: selected
                                          ? CampusColors.onAmethyst
                                          : (isDark
                                              ? CampusColors.darkOnSurfaceMuted
                                              : CampusColors.blueSlate),
                                    ),
                                  ),
                                ],
                              ),
                              if (item.badgeCount > 0)
                                Positioned(
                                  top: -2,
                                  right: 10,
                                  child: Container(
                                    width: 10,
                                    height: 10,
                                    decoration: const BoxDecoration(
                                      color: CampusColors.error,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),
              InkWell(
                onTap: onAvatarTap,
                borderRadius: BorderRadius.circular(999),
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: const BoxDecoration(
                    color: CampusColors.lavenderVeil,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    initials,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: CampusColors.spaceIndigo,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
