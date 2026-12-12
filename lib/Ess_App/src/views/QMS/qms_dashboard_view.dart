import 'package:ess/Ess_App/src/configs/app_setup.locator.dart';
import 'package:ess/Ess_App/src/services/local/auth_service.dart';
import 'package:ess/Ess_App/src/styles/app_colors.dart';
import 'package:ess/Ess_App/src/styles/text_theme.dart';
import 'package:ess/Ess_App/src/views/QMS/qms_findings_view.dart';
import 'package:ess/Ess_App/src/views/QMS/qms_menu_items.dart';
import 'package:ess/Ess_App/src/views/QMS/qms_menu_view.dart';
import 'package:ess/Ess_App/src/views/QMS/qms_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

/// Landing screen of the QMS module, shown after a successful QMS login.
class QmsDashboardView extends StatelessWidget {
  const QmsDashboardView({Key? key}) : super(key: key);

  String _greeting() {
    final h = DateTime.now().hour;
    if (h < 12) return 'Good Morning,';
    if (h < 17) return 'Good Afternoon,';
    return 'Good Evening,';
  }

  @override
  Widget build(BuildContext context) {
    final user = locator<AuthService>().user;
    final String rawName = (user?.userName ?? '').toString().trim();
    final String name = rawName.isEmpty ? 'User' : rawName;
    final String initial = name.substring(0, 1).toUpperCase();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: QmsColors.bg,
        drawer: const QmsMenuView(),
        body: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              // ── Header ─────────────────────────────────────────────
              ClipRRect(
                borderRadius:
                const BorderRadius.vertical(bottom: Radius.circular(36)),
                child: Container(
                  width: double.infinity,
                  decoration:
                  const BoxDecoration(gradient: QmsColors.headerGradient),
                  child: Stack(
                    children: [
                      // decorative circles
                      Positioned(
                        top: -60,
                        right: -50,
                        child: _circle(210, Colors.white.withOpacity(0.08)),
                      ),
                      Positioned(
                        bottom: -40,
                        left: -60,
                        child: _circle(170, Colors.white.withOpacity(0.07)),
                      ),
                      Positioned(
                        top: 90,
                        right: 70,
                        child: _circle(34, Colors.white.withOpacity(0.12)),
                      ),
                      SafeArea(
                        bottom: false,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(20, 14, 20, 64),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // top bar
                              Row(
                                children: [
                                  Builder(
                                    builder: (ctx) => InkWell(
                                      onTap: () => Scaffold.of(ctx).openDrawer(),
                                      borderRadius: BorderRadius.circular(14),
                                      child: Container(
                                        height: 44,
                                        width: 44,
                                        decoration: BoxDecoration(
                                          color: Colors.white.withOpacity(0.16),
                                          borderRadius: BorderRadius.circular(14),
                                          border: Border.all(
                                              color: Colors.white.withOpacity(0.3)),
                                        ),
                                        child: const Icon(Icons.menu_rounded,
                                            color: Colors.white, size: 24),
                                      ),
                                    ),
                                  ),
                                  const Spacer(),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 14, vertical: 8),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.16),
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(
                                          color: Colors.white.withOpacity(0.3)),
                                    ),
                                    child: Text(
                                      'QMS',
                                      style: TextStyling.bold14.copyWith(
                                        color: Colors.white,
                                        letterSpacing: 1.5,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Container(
                                    height: 44,
                                    width: 44,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.white,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.15),
                                          blurRadius: 10,
                                          offset: const Offset(0, 4),
                                        ),
                                      ],
                                    ),
                                    child: Text(
                                      initial,
                                      style: TextStyling.bold18
                                          .copyWith(color: QmsColors.mid),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 30),

                              // greeting + user name
                              Text(
                                _greeting(),
                                style: TextStyling.text16.copyWith(
                                    color: Colors.white.withOpacity(0.8)),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                name,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyling.display
                                    .copyWith(color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // ── Info card overlapping the header ───────────────────
              Transform.translate(
                offset: const Offset(0, -44),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: [
                        BoxShadow(
                          color: QmsColors.mid.withOpacity(0.16),
                          blurRadius: 22,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          height: 54,
                          width: 54,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: QmsColors.buttonGradient,
                            boxShadow: [
                              BoxShadow(
                                color: QmsColors.mid.withOpacity(0.35),
                                blurRadius: 12,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: const Icon(Icons.assignment_turned_in_outlined,
                              color: Colors.white, size: 28),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Quality Management System',
                                style: TextStyling.bold14.copyWith(
                                    fontSize: 15, color: AppColors.black),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Icon(Icons.calendar_today_rounded,
                                      size: 13, color: AppColors.darkGrey),
                                  const SizedBox(width: 6),
                                  Flexible(
                                    child: Text(
                                      DateFormat('EEEE, dd MMM yyyy')
                                          .format(DateTime.now()),
                                      style: TextStyling.caption,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // ── Finding Resolutions tile ───────────────────────────
              Transform.translate(
                offset: const Offset(0, -26),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: _FindingResolutionsTile(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const QmsFindingsView()),
                    ),
                  ),
                ),
              ),
              // ── QMS menu (same options as the ESS QMS drawer group) ─
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'QMS Menu',
                      style: TextStyling.bold14
                          .copyWith(fontSize: 16, color: QmsColors.deep),
                    ),
                    const SizedBox(height: 12),
                    ..._menuRows(),
                  ],
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  /// Two tiles per row; a last single tile is shown full width.
  static List<Widget> _menuRows() {
    final items = QmsMenu.items;
    final rows = <Widget>[];
    for (int i = 0; i < items.length; i += 2) {
      final hasPair = i + 1 < items.length;
      rows.add(
        hasPair
            ? IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: _MenuTile(item: items[i])),
              const SizedBox(width: 12),
              Expanded(child: _MenuTile(item: items[i + 1])),
            ],
          ),
        )
            : _MenuTile(item: items[i], wide: true),
      );
      if (i + 2 < items.length) rows.add(const SizedBox(height: 12));
    }
    return rows;
  }

  static Widget _circle(double size, Color color) => Container(
    height: size,
    width: size,
    decoration: BoxDecoration(shape: BoxShape.circle, color: color),
  );
}

/// Big dashboard tile. The tick-mark badge, rings and floating quality icons
/// sit in its background; the text and "Open" button sit on top.
class _FindingResolutionsTile extends StatelessWidget {
  final VoidCallback onTap;
  const _FindingResolutionsTile({required this.onTap});

  static const double _h = 204;

  Widget _ring(double size, Color color) => Container(
    height: size,
    width: size,
    decoration: BoxDecoration(shape: BoxShape.circle, color: color),
  );

  Widget _chip(IconData icon, Color color, {double size = 40}) => Container(
    height: size,
    width: size,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(13),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.18),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: Icon(icon, color: color, size: size * 0.5),
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity, // fill the row (the Column would shrink it otherwise)
      height: _h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: QmsColors.mid.withOpacity(0.35),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: LayoutBuilder(
          builder: (context, c) {
            final double w = c.maxWidth;
            final double textW = (w - 190).clamp(120.0, 210.0).toDouble();

            return Stack(
              children: [
                // gradient background
                Positioned.fill(
                  child: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [QmsColors.light, QmsColors.mid, QmsColors.deep],
                        stops: [0.0, 0.45, 1.0],
                      ),
                    ),
                  ),
                ),

                // ── background illustration (tick mark + icons) ──────────
                Positioned(
                  right: -46,
                  top: -24,
                  child: SizedBox(
                    height: 250,
                    width: 250,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        _ring(236, Colors.white.withOpacity(0.07)),
                        _ring(176, Colors.white.withOpacity(0.10)),
                        Container(
                          height: 112,
                          width: 112,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.22),
                                blurRadius: 22,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: const Icon(Icons.verified_rounded,
                              color: QmsColors.mid, size: 60),
                        ),
                        Positioned(
                            top: 30,
                            left: 30,
                            child: _chip(Icons.thermostat_rounded,
                                const Color(0xFFEF6C00))),
                        Positioned(
                            top: 44,
                            right: 34,
                            child: _chip(Icons.fact_check_outlined,
                                const Color(0xFF1565C0), size: 36)),
                        Positioned(
                            bottom: 40,
                            left: 26,
                            child: _chip(Icons.folder_open_rounded,
                                const Color(0xFF2E9B3E), size: 36)),
                        Positioned(
                            bottom: 34,
                            right: 50,
                            child: _chip(Icons.medication_outlined,
                                const Color(0xFFD81B60))),
                      ],
                    ),
                  ),
                ),

                // ── text ────────────────────────────────────────────────
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 18),
                  child: SizedBox(
                    width: textW,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Finding\nResolutions',
                              style: TextStyling.bold22.copyWith(
                                color: Colors.white,
                                fontSize: 23,
                                height: 1.15,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Review and resolve the findings assigned to you',
                              style: TextStyling.caption.copyWith(
                                color: Colors.white.withOpacity(0.85),
                                fontSize: 12,
                                height: 1.35,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                                color: Colors.white.withOpacity(0.35)),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Open',
                                style: TextStyling.bold14
                                    .copyWith(color: Colors.white),
                              ),
                              const SizedBox(width: 6),
                              const Icon(Icons.arrow_forward_rounded,
                                  color: Colors.white, size: 16),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // ── tap layer (ripple on top of everything) ──────────────
                Positioned.fill(
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(onTap: onTap),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// Compact dashboard tile for one QMS option.
class _MenuTile extends StatelessWidget {
  final QmsMenuItem item;
  final bool wide;

  const _MenuTile({required this.item, this.wide = false});

  @override
  Widget build(BuildContext context) {
    final icon = Container(
      height: 44,
      width: 44,
      decoration: BoxDecoration(
        gradient: QmsColors.buttonGradient,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: QmsColors.mid.withOpacity(0.30),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Icon(item.icon, color: Colors.white, size: 24),
    );

    final title = Text(
      item.title,
      style: TextStyling.bold14
          .copyWith(fontSize: 13.5, height: 1.25, color: AppColors.black),
    );

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFEDE8FA)),
        boxShadow: [
          BoxShadow(
            color: QmsColors.mid.withOpacity(0.10),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: item.open,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: wide
                ? Row(
              children: [
                icon,
                const SizedBox(width: 14),
                Expanded(child: title),
                Icon(Icons.arrow_forward_ios_rounded,
                    color: QmsColors.mid, size: 14),
              ],
            )
                : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                icon,
                const SizedBox(height: 12),
                title,
              ],
            ),
          ),
        ),
      ),
    );
  }
}