import 'package:ess/Ess_App/src/base/utils/utils.dart';
import 'package:ess/Ess_App/src/services/local/navigation_service.dart';
import 'package:ess/Ess_App/src/shared/top_app_bar.dart' as base_bar;
import 'package:ess/Ess_App/src/styles/text_theme.dart';
import 'package:ess/Ess_App/src/views/QMS/qms_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// Everything else from the ESS shared files stays available unchanged, so a QMS
// screen can replace its imports of top_app_bar.dart / bottons.dart /
// customtextfeild.dart with just:   import 'qms_widgets.dart';
export 'package:ess/Ess_App/src/shared/top_app_bar.dart'
    hide GeneralAppBar, AppBarwidget;
export 'package:ess/Ess_App/src/shared/bottons.dart' hide MainButton;
export 'package:ess/Ess_App/src/views/Loan/customtextfeild.dart'
    hide CustomTextField;

// ─────────────────────────────────────────────────────────────────────────────
// App bars (same names and constructors as the ESS ones)
// ─────────────────────────────────────────────────────────────────────────────

/// Rounded purple header banner. Its total height (6 + 58 + 10 = 74) equals the
/// ESS app bar, so screens that use fixed heights below it keep fitting.
class _QmsBanner extends StatelessWidget {
  final String title;
  final bool centered;
  final Widget? trailing;

  const _QmsBanner({
    required this.title,
    required this.centered,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 58,
      margin: const EdgeInsets.fromLTRB(10, 6, 10, 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: QmsColors.mid.withOpacity(0.30),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Container(
          decoration: const BoxDecoration(gradient: QmsColors.headerGradient),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned(
                right: -26,
                top: -40,
                child: Container(
                  height: 110,
                  width: 110,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.08),
                  ),
                ),
              ),
              Positioned(
                left: 70,
                bottom: -46,
                child: Container(
                  height: 80,
                  width: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.06),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    base_bar.AppBarIconButton(
                      icon: Icons.arrow_back_ios_new_rounded,
                      onDark: true,
                      onTap: () => Navigator.pop(context),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          title,
                          textAlign: centered ? TextAlign.center : TextAlign.start,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyling.title.copyWith(
                            color: Colors.white,
                            fontSize: 17,
                          ),
                        ),
                      ),
                    ),
                    if (trailing != null)
                      trailing!
                    else if (centered)
                      const SizedBox(width: 42), // keeps the title centred
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Back button + centred title + notification bell (QMS purple).
class GeneralAppBar extends StatelessWidget {
  final String title;
  final Function onMenuTap;
  final Function onNotificationTap;

  const GeneralAppBar({
    Key? key,
    required this.title,
    required this.onMenuTap,
    required this.onNotificationTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return _QmsBanner(
      title: title,
      centered: true,
      trailing: base_bar.NotificationBell(
        onDark: true,
        onTap: () async {
          NavService.notification();
          onNotificationTap();
        },
      ),
    );
  }
}

/// Back button + left-aligned title (QMS purple).
class AppBarwidget extends StatelessWidget {
  final String title;
  final Function onMenuTap;
  final Function onNotificationTap;

  const AppBarwidget({
    Key? key,
    required this.title,
    required this.onMenuTap,
    required this.onNotificationTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return _QmsBanner(title: title, centered: false);
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Main button (same constructor as the ESS MainButton)
// ─────────────────────────────────────────────────────────────────────────────

/// Primary call-to-action in the QMS purple gradient.
/// Behaviour is identical to the ESS one: taps are ignored while [isBusy].
class MainButton extends StatelessWidget {
  final String text;
  final double? width;
  final double? height;
  final Widget? icon;
  final Function onTap;
  final bool isEnabled;
  final bool isBusy;
  final BorderRadiusGeometry? borderRadius;

  const MainButton({
    Key? key,
    required this.text,
    this.width,
    this.height,
    this.icon,
    required this.onTap,
    this.isEnabled = true,
    this.borderRadius,
    this.isBusy = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final r = borderRadius;
    final BorderRadius radius = r is BorderRadius ? r : BorderRadius.circular(14);

    return SizedBox(
      width: width ?? context.screenSize().width,
      height: height ?? 54,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: radius,
          gradient: isEnabled
              ? const LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [QmsColors.mid, QmsColors.light],
          )
              : null,
          color: isEnabled ? null : QmsColors.mid.withOpacity(0.35),
          boxShadow: isEnabled
              ? [
            BoxShadow(
              color: QmsColors.mid.withOpacity(0.30),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ]
              : null,
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: radius,
            onTap: () {
              if (isBusy) return;
              onTap();
            },
            child: Center(
              child: isBusy
                  ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2.6,
                  color: Colors.white,
                ),
              )
                  : Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Flexible(
                    child: Text(
                      text,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyling.button,
                    ),
                  ),
                  if (icon != null) const SizedBox(width: 8),
                  if (icon != null) icon!,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Text field (same constructor as the ESS CustomTextField)
// ─────────────────────────────────────────────────────────────────────────────

/// Rounded text field with a purple focus border.
class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  final TextInputType? inputType;
  final List<TextInputFormatter>? formatter;
  final bool editable;
  final String? Function(String?)? validator;

  const CustomTextField({
    Key? key,
    required this.controller,
    required this.labelText,
    this.inputType,
    this.editable = true,
    this.formatter,
    this.validator,
  }) : super(key: key);

  static OutlineInputBorder _border(Color c, double w) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(14),
    borderSide: BorderSide(color: c, width: w),
  );

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: inputType,
      inputFormatters: formatter,
      enabled: editable,
      validator: validator,
      style: const TextStyle(fontSize: 15, color: Color(0xFF0F172A)),
      decoration: InputDecoration(
        labelText: labelText,
        labelStyle: const TextStyle(
          color: Color(0xFF94A3B8),
          fontWeight: FontWeight.w400,
        ),
        floatingLabelStyle: const TextStyle(
          color: QmsColors.mid,
          fontWeight: FontWeight.w600,
        ),
        filled: true,
        fillColor: editable ? Colors.white : QmsColors.bg,
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        border: _border(const Color(0xFFE3DDF5), 1.3),
        enabledBorder: _border(const Color(0xFFD9CFF3), 1.3),
        disabledBorder: _border(const Color(0xFFE3DDF5), 1.3),
        focusedBorder: _border(QmsColors.mid, 1.8),
        errorBorder: _border(const Color(0xFFDC2626), 1.3),
        focusedErrorBorder: _border(const Color(0xFFDC2626), 1.8),
      ),
    );
  }
}