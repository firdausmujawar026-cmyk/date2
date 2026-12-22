import 'package:flutter/material.dart';

/// Centralized Spacing, Corner Radius & Layout Metrics for Date²
/// Defined in DATE2 / FOUNDATION (Date2_Screens_Gallery.pdf)
class AppSpacing {
  AppSpacing._();

  // Spacing Scale: 4, 8, 12, 16, 24, 32, 40, 48, 64 px
  static const double space4 = 4.0;
  static const double space8 = 8.0;
  static const double space12 = 12.0;
  static const double space16 = 16.0;
  static const double space24 = 24.0;
  static const double space32 = 32.0;
  static const double space40 = 40.0;
  static const double space48 = 48.0;
  static const double space64 = 64.0;

  // Layout Metrics
  /// 390 px reference mobile frame width
  static const double mobileWidth = 390.0;

  /// 24 px side margins for standard mobile screen padding
  static const double sideMargin = 24.0;
  static const EdgeInsets pagePadding =
      EdgeInsets.symmetric(horizontal: sideMargin);

  /// 52 px standard interactive field & button height
  static const double fieldHeight = 52.0;

  /// 64 px standard navigation bar height
  static const double navHeight = 64.0;

  /// 48 × 48 px minimum touch target requirement
  static const double minTouchTarget = 48.0;
  static const BoxConstraints minTouchConstraints = BoxConstraints(
    minWidth: minTouchTarget,
    minHeight: minTouchTarget,
  );
}

/// Corner Radius tokens from DATE2 / FOUNDATION:
/// - 8 px control: buttons, chips, inputs, badges
/// - 16 px card: containers, cards, prompt boxes
/// - 24 px sheet: bottom sheets, modals, dialogs
class AppShapes {
  AppShapes._();

  /// 8 px control radius (buttons, chips, inputs)
  static const double radiusControl = 8.0;
  static const Radius rControl = Radius.circular(radiusControl);
  static const BorderRadius roundedControl = BorderRadius.all(rControl);

  /// 16 px card radius (containers, cards, prompt boxes)
  static const double radiusCard = 16.0;
  static const Radius rCard = Radius.circular(radiusCard);
  static const BorderRadius roundedCard = BorderRadius.all(rCard);

  /// 24 px sheet radius (bottom sheets, modals, dialogs)
  static const double radiusSheet = 24.0;
  static const Radius rSheet = Radius.circular(radiusSheet);
  static const BorderRadius roundedSheet = BorderRadius.all(rSheet);
}
