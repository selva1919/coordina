/// Breakpoint helpers for adapting Coordina layouts to Android screen sizes.
class ResponsiveUtils {
  ResponsiveUtils._();

  static const double compactBreakpoint = 360;
  static const double wideBreakpoint = 600;

  static bool isCompact(double width) => width < compactBreakpoint;

  static bool isWide(double width) => width >= wideBreakpoint;

  static int gridColumns(double width) => isWide(width) ? 4 : 2;

  static double horizontalPadding(double width) => isCompact(width) ? 14 : 18;

  static double statAspectRatio(double width) {
    if (isWide(width)) return 1.15;
    if (isCompact(width)) return 1.08;
    return 1.24;
  }

  static double moduleAspectRatio(double width) {
    if (isWide(width)) return 0.92;
    if (isCompact(width)) return 0.88;
    return 0.98;
  }
}
