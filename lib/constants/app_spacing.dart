import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// ─────────────────────────────────────────────────────────────────────────────
/// AppSpacing — Design-token spacing system
/// ─────────────────────────────────────────────────────────────────────────────
///
/// All container padding, stack gaps, and section margins must reference these
/// tokens instead of raw numeric literals, so that the entire app's rhythm can
/// be adjusted in one place.
///
/// Token scale (matches design-doc specification):
///   xs  =  8  — tight gaps: icon↔label, small inner padding, chip padding
///   sm  = 16  — form-field gaps, list-item separators, horizontal screen gutter
///   md  = 24  — section gaps, modal inner padding, card padding
///   lg  = 32  — between major page sections
///
/// Values 4 (micro dot gaps) and 12 (between xs and sm) are intentionally NOT
/// tokenised here because they serve fine-tuned visual roles that would be
/// distorted if rounded up to xs or sm.
///
/// Usage example:
///   UIHelper.verticalSpace(AppSpacing.sm)   // 16.h
///   EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: AppSpacing.md)
/// ─────────────────────────────────────────────────────────────────────────────
final class AppSpacing {
  AppSpacing._();

  // ── Raw pixel values (for math / comparisons) ─────────────────────────────
  static const double xsValue = 8.0;
  static const double smValue = 16.0;
  static const double mdValue = 24.0;
  static const double lgValue = 32.0;

  // ── Responsive horizontal width-scaled values (.w) ────────────────────────
  /// 8 dp — tight horizontal gap (icon↔label, chip inner padding)
  static double get xsW => xsValue.w;

  /// 16 dp — standard horizontal screen gutter, form field gap
  static double get smW => smValue.w;

  /// 24 dp — modal inset padding, card horizontal padding
  static double get mdW => mdValue.w;

  /// 32 dp — wide horizontal section separator
  static double get lgW => lgValue.w;

  // ── Responsive vertical height-scaled values (.h) ─────────────────────────
  /// 8 dp — tight vertical gap (label above input field)
  static double get xsH => xsValue.h;

  /// 16 dp — list item separator, form-field to form-field gap
  static double get smH => smValue.h;

  /// 24 dp — section gap, modal top padding
  static double get mdH => mdValue.h;

  /// 32 dp — major section separator between page blocks
  static double get lgH => lgValue.h;

  // ── Uniform scale-independent pixels (.sp, for all() padding) ─────────────
  /// 8 sp
  static double get xsSp => xsValue.sp;

  /// 16 sp
  static double get smSp => smValue.sp;

  /// 24 sp
  static double get mdSp => mdValue.sp;

  /// 32 sp
  static double get lgSp => lgValue.sp;

  // ── Convenience EdgeInsets factories ──────────────────────────────────────

  /// Standard screen body horizontal padding — 16 w on both sides
  static EdgeInsets get screenH => EdgeInsets.symmetric(horizontal: smW);

  /// Standard modal content padding — 24 w horizontal, 24 h vertical
  static EdgeInsets get modalPadding =>
      EdgeInsets.symmetric(horizontal: mdW, vertical: mdH);

  /// Card inner padding — 16 w horizontal, 16 h vertical
  static EdgeInsets get cardPadding =>
      EdgeInsets.symmetric(horizontal: smW, vertical: smH);

  /// Form-field-to-next-field gap (vertical only, 16 h)
  static EdgeInsets get fieldGapV => EdgeInsets.only(top: smH);
}
