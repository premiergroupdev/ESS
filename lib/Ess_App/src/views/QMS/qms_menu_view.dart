import 'package:ess/Ess_App/src/configs/app_setup.locator.dart';
import 'package:ess/Ess_App/src/services/local/auth_service.dart';
import 'package:ess/Ess_App/src/services/local/navigation_service.dart';
import 'package:ess/Ess_App/src/styles/app_colors.dart';
import 'package:ess/Ess_App/src/styles/text_theme.dart';
import 'package:ess/Ess_App/src/views/QMS/qms_findings_view.dart';
import 'package:ess/Ess_App/src/views/QMS/qms_menu_items.dart';
import 'package:ess/Ess_App/src/views/QMS/qms_theme.dart';
import 'package:flutter/material.dart';

/// Drawer of the QMS module. Same look as the ESS drawer (gradient header with
/// user info + Log Out button). The menu area is intentionally empty for now.
class QmsMenuView extends StatelessWidget {
  const QmsMenuView({Key? key}) : super(key: key);

  /// Same as the ESS drawer: close the drawer and go back to the All Apps
  /// screen. The user stays logged in (shared session).
  void _openAllApps(BuildContext context) {
    Scaffold.of(context).closeDrawer();
    NavService.appmenu();
  }

  /// Close the drawer and open the resolutions list
  /// (same screen as the "Finding Resolutions" tile on the dashboard).
  void _openResolutions(BuildContext context) {
    Scaffold.of(context).closeDrawer();
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => const QmsFindingsView()),
    );
  }

  /// One drawer row: label + small arrow (same style as the ESS drawer).
  Widget _menuItem(String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                label,
                style: TextStyling.bold14.copyWith(
                  fontSize: 13,
                  color: AppColors.black,
                ),
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              color: QmsColors.mid,
              size: 12,
            ),
          ],
        ),
      ),
    );
  }

  void _logout(BuildContext context) {
    final authService = locator<AuthService>();
    Scaffold.of(context).closeDrawer();
    authService.user = null;
    authService.logout();
    NavService.appmenu(); // clears the stack and shows the All Apps screen
  }

  @override
  Widget build(BuildContext context) {
    final user = locator<AuthService>().user;

    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.82,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          children: [
            // ── Gradient header (same as ESS drawer) ─────────────────────
            Container(
              width: double.infinity,
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 12,
                bottom: 16,
                left: 16,
                right: 16,
              ),
              decoration: const BoxDecoration(
                gradient: QmsColors.headerGradient,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: Colors.white.withOpacity(0.6), width: 2),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(40),
                          child: Image.network(
                            "https://cdn.iconscout.com/icon/free/png-256/avatar-370-456322.png",
                            height: 42,
                            width: 42,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              user?.userName?.toString() ?? '',
                              style: TextStyling.bold14
                                  .copyWith(color: Colors.white),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 3),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                'ID: ${user?.userId?.toString() ?? ''}',
                                style: TextStyling.text12
                                    .copyWith(color: Colors.white, fontSize: 11),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // ── Menu items ───────────────────────────────────────────────
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
                child: Column(
                  children: [
                    // The QMS options from the ESS drawer (see qms_menu_items.dart)
                    for (final item in QmsMenu.items)
                      _menuItem(item.title, () {
                        Scaffold.of(context).closeDrawer();
                        item.open();
                      }),

                    _menuItem('Audit Resolutions',
                            () => _openResolutions(context)),

                    // All Apps (same style as the ESS drawer item)
                    _menuItem('All Apps', () => _openAllApps(context)),
                  ],
                ),
              ),
            ),

            // ── Log Out (same as ESS drawer) ─────────────────────────────
            Container(
              margin: const EdgeInsets.fromLTRB(12, 0, 12, 14),
              child: InkWell(
                onTap: () => _logout(context),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 11),
                  decoration: BoxDecoration(
                    gradient: QmsColors.buttonGradient,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: QmsColors.mid.withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.logout_rounded,
                          color: Colors.white, size: 18),
                      const SizedBox(width: 8),
                      Text(
                        'Log Out',
                        style:
                        TextStyling.bold14.copyWith(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}