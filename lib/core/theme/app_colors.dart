import 'package:flutter/material.dart';

/// AMSIOT IIoT Color Palette
/// Centralized color definitions for consistent styling across all screens.
class AppColors {
  AppColors._();

  // ===========================================================================
  // BRAND & NAVIGATION COLORS
  // ===========================================================================

  /// Primary Sidebar, AppBar, and Primary Button background (#0B005C)
  static const Color primaryNavy = Color(0xFF0B005C);

  /// Active/Open Submenu Card background (#6C8296)
  static const Color submenuCardOpen = Color(0xFF6C8296);

  /// Sidebar Item text/icon color (#EDF3E8)
  static const Color sidebarItem = Color(0xFFEDF3E8);

  /// Accent color for Button Hover, Edit, Delete, Customer Name, User Name (#F17300)
  static const Color accentOrange = Color(0xFFF17300);

  /// Navy used by the current dashboard and authentication screens (#070B52)
  static const Color dashboardNavy = Color(0xFF070B52);

  /// Lighter dashboard navy used in gradients (#151B76)
  static const Color dashboardNavyLight = Color(0xFF151B76);

  /// Orange used by dashboard actions and highlights (#F38B2B)
  static const Color dashboardOrange = Color(0xFFF38B2B);

  // ===========================================================================
  // SURFACE, PANEL & TABLE COLORS
  // ===========================================================================

  /// Main screen scaffold & Panel background color (#F1F0F0)
  static const Color panelBackground = Color(0xFFF1F0F0);

  /// Pure white surface for cards and containers
  static const Color cardSurface = Color(0xFFFFFFFF);

  /// Table Header background (#031424)
  static const Color tableHeader = Color(0xFF031424);

  /// Main app background (#F3F5F9)
  static const Color appBackground = Color(0xFFF3F5F9);

  /// Muted surface background (#F1F5F9)
  static const Color mutedSurface = Color(0xFFF1F5F9);

  /// Input and subtly highlighted surface background (#F8FAFC)
  static const Color inputBackground = Color(0xFFF8FAFC);

  /// Standard border color (#E2E8F0)
  static const Color border = Color(0xFFE2E8F0);

  /// Light border color (#E0E0E0)
  static const Color borderLight = Color(0xFFE0E0E0);

  /// Subtle border color (#CBD5E1)
  static const Color borderSubtle = Color(0xFFCBD5E1);

  /// Medium blue-gray border color (#94A3B8)
  static const Color borderSlate = Color(0xFF94A3B8);

  /// Muted border color (#DCDCDC)
  static const Color borderMuted = Color(0xFFDCDCDC);

  /// Light chart grid color (#E5E7EB)
  static const Color chartGrid = Color(0xFFE5E7EB);

  /// Subtle divider color (#E5E5E5)
  static const Color dividerSubtle = Color(0xFFE5E5E5);

  /// Light divider color (#EEEEEE)
  static const Color dividerLight = Color(0xFFEEEEEE);

  // ===========================================================================
  // TEXT COLORS
  // ===========================================================================

  /// Primary Dark Text color (#031424)
  static const Color textPrimary = Color(0xFF031424);

  /// Light Text color for dark backgrounds (Navy, Table Header, Status Pills)
  static const Color textWhite = Color(0xFFFFFFFF);

  /// Primary text used on light surfaces (#0F172A)
  static const Color textDark = Color(0xFF0F172A);

  /// Secondary text used on light surfaces (#334155)
  static const Color textSlate = Color(0xFF334155);

  /// Secondary text used on light surfaces (#475569)
  static const Color textMuted = Color(0xFF475569);

  /// Supporting text used on light surfaces (#64748B)
  static const Color textSubtle = Color(0xFF64748B);

  /// Hint text on light surfaces (#8C98A4)
  static const Color textHint = Color(0xFF8C98A4);

  /// Text color used in select dashboard elements (#1E293B)
  static const Color textSlateDark = Color(0xFF1E293B);

  /// White text at common opacity levels
  static const Color textWhite70 = Color(0xB3FFFFFF);
  static const Color textWhite60 = Color(0x99FFFFFF);
  static const Color textWhite12 = Color(0x1FFFFFFF);

  // ===========================================================================
  // OPERATIONAL & SCHEDULE STATUS COLORS
  // ===========================================================================

  /// Operating Normally, Running, On-Schedule (#43AD90)
  static const Color statusNormal = Color(0xFF43AD90);

  /// Powered Off, Ahead Schedule (#E31E1D)
  static const Color statusCritical = Color(0xFFE31E1D);

  /// Maintenance, Behind Schedule (#FFCE51)
  static const Color statusWarning = Color(0xFFFFCE51);

  /// Alternate running/chart green (#3E9C7C)
  static const Color chartGreen = Color(0xFF3E9C7C);

  /// Dashboard success green (#10B981)
  static const Color successGreen = Color(0xFF10B981);

  /// Dark success green (#16A34A)
  static const Color successGreenDark = Color(0xFF16A34A);

  /// Dashboard error red (#EF4444)
  static const Color errorRed = Color(0xFFEF4444);

  /// Dark dashboard error red (#DC2626)
  static const Color errorRedDark = Color(0xFFDC2626);

  /// Chart error red (#D92D20)
  static const Color chartRed = Color(0xFFD92D20);

  /// Dashboard warning amber (#F59E0B)
  static const Color warningAmber = Color(0xFFF59E0B);

  /// Dark warning amber (#D97706)
  static const Color warningAmberDark = Color(0xFFD97706);

  /// Dashboard blue (#3B82F6)
  static const Color chartBlue = Color(0xFF3B82F6);

  /// Dashboard purple (#8B5CF6)
  static const Color chartPurple = Color(0xFF8B5CF6);

  /// Gradient purple (#7B2CBF)
  static const Color chartPurpleDark = Color(0xFF7B2CBF);

  /// Dashboard cyan (#00BCD4)
  static const Color chartCyan = Color(0xFF00BCD4);

  /// Gradient cyan (#00C6FF)
  static const Color chartCyanLight = Color(0xFF00C6FF);

  /// Chart gray (#7B8794)
  static const Color chartGray = Color(0xFF7B8794);

  /// Muted chart gray (#6B7B8C)
  static const Color chartGrayMuted = Color(0xFF6B7B8C);

  /// Pale indigo background (#EEF2FF)
  static const Color indigoSurface = Color(0xFFEEF2FF);

  /// Pale red background (#FCA5A5)
  static const Color redSurface = Color(0xFFFCA5A5);

  /// Black used for translucent shadows
  static const Color shadow = Color(0xFF000000);

  /// Fully transparent color used for UI states
  static const Color transparent = Color(0x00000000);

  // ===========================================================================
  // HELPER METHODS
  // ===========================================================================

  /// Returns the appropriate status color based on machine or schedule state.
  static Color getStatusColor(String status) {
    final normalized = status.toLowerCase().trim();

    if (normalized.contains('running') ||
        normalized.contains('normal') ||
        normalized.contains('on-schedule') ||
        normalized.contains('on schedule')) {
      return statusNormal;
    }

    if (normalized.contains('maintenance') || normalized.contains('behind')) {
      return statusWarning;
    }

    if (normalized.contains('powered off') ||
        normalized.contains('ahead') ||
        normalized.contains('stopped') ||
        normalized.contains('down')) {
      return statusCritical;
    }

    return submenuCardOpen;
  }

  /// Ensures readable text contrast when placed on top of a status color
  /// (e.g., dark text on #FFCE51 yellow, white text on #43AD90 or #E31E1D).
  static Color getStatusForegroundColor(Color statusBackground) {
    if (statusBackground == statusWarning) {
      return textPrimary; // #031424 reads much cleaner on #FFCE51
    }
    return textWhite;
  }
}

typedef AmsiotColors = AppColors;
