import 'package:ess/Ess_App/src/styles/app_colors.dart' as base;
import 'package:ess/Ess_App/src/views/QMS/qms_theme.dart';
import 'package:flutter/material.dart';

/// Drop-in replacement for the ESS `AppColors`, used only by the QMS screens.
///
/// It has exactly the same members as the ESS class, so a QMS screen only has
/// to change its import:
///     import '../../styles/app_colors.dart';   ->   import 'qms_app_colors.dart';
/// Brand colours, gradients and shadows become the purple QMS theme; neutrals
/// and status colours are taken unchanged from the ESS class.
class AppColors {
  AppColors._();

  // ── Brand → purple ───────────────────────────────────────────────────────
  static const Color primary = QmsColors.mid;
  static const Color primaryDark = QmsColors.deep;
  static const Color primaryLight = QmsColors.light;
  static const Color secondary = QmsColors.light;
  static const Color accent = QmsColors.light;
  static const Color primarySoft = Color(0xFFEFE8FC);

  // ── Surfaces ─────────────────────────────────────────────────────────────
  static const Color surface = base.AppColors.surface;
  static const Color background = QmsColors.bg;
  static const Color cardBg = base.AppColors.cardBg;
  static const Color inputBg = QmsColors.bg;
  static const Color surfaceMuted = base.AppColors.surfaceMuted;

  // ── Text / neutrals ──────────────────────────────────────────────────────
  static const Color black = base.AppColors.black;
  static const Color white = base.AppColors.white;
  static const Color inkSoft = base.AppColors.inkSoft;
  static const Color grey = base.AppColors.grey;
  static const Color darkGrey = base.AppColors.darkGrey;
  static const Color lightGrey = base.AppColors.lightGrey;
  static const Color border = Color(0xFFE3DDF5);
  static const Color divider = Color(0xFFF0ECFA);

  // ── Status ───────────────────────────────────────────────────────────────
  static const Color success = base.AppColors.success;
  static const Color successSoft = base.AppColors.successSoft;
  static const Color warning = base.AppColors.warning;
  static const Color warningSoft = base.AppColors.warningSoft;
  static const Color danger = base.AppColors.danger;
  static const Color dangerSoft = base.AppColors.dangerSoft;
  static const Color error = base.AppColors.danger;
  static const Color info = base.AppColors.info;
  static const Color infoSoft = base.AppColors.infoSoft;

  // ── Legacy accents ───────────────────────────────────────────────────────
  static const Color peach = base.AppColors.peach;
  static const Color yellow = base.AppColors.yellow;
  static const Color purple = base.AppColors.purple;
  static const Color green = base.AppColors.green;

  // ── Glassmorphism helpers (legacy) ───────────────────────────────────────
  static Color glassWhite = Colors.white.withOpacity(0.15);
  static Color glassBorder = Colors.white.withOpacity(0.25);

  // ── Gradients / shadows → purple ─────────────────────────────────────────
  static const LinearGradient brandGradient = QmsColors.headerGradient;
  static const LinearGradient primaryGradient = QmsColors.buttonGradient;
  static const LinearGradient headerGradient = QmsColors.headerGradient;

  static List<BoxShadow> get softShadow => [
    BoxShadow(
      color: QmsColors.mid.withOpacity(0.08),
      blurRadius: 18,
      offset: const Offset(0, 6),
    ),
  ];

  static List<BoxShadow> get liftedShadow => [
    BoxShadow(
      color: QmsColors.mid.withOpacity(0.20),
      blurRadius: 24,
      offset: const Offset(0, 10),
    ),
  ];
}