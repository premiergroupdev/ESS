import 'package:ess/Ess_App/src/services/local/navigation_service.dart';
import 'package:flutter/material.dart';

/// One QMS option (shown in the QMS drawer and as a tile on the QMS dashboard).
class QmsMenuItem {
  final String title;
  final IconData icon;
  final VoidCallback open;

  const QmsMenuItem({
    required this.title,
    required this.icon,
    required this.open,
  });
}

/// The QMS options that used to live under "QMS" in the ESS drawer.
/// Same order and same screens (opened through NavService, like in ESS).
/// Add or reorder items here and both the drawer and the dashboard update.
class QmsMenu {
  static final List<QmsMenuItem> items = [
    QmsMenuItem(
      title: 'My Records',
      icon: Icons.folder_open_rounded,
      open: () {
        NavService.my_records();
      },
    ),
    QmsMenuItem(
      title: 'Create New Sheet',
      icon: Icons.note_add_rounded,
      open: () {
        NavService.createsheet();
      },
    ),
    QmsMenuItem(
      title: 'Add Temperature',
      icon: Icons.thermostat_rounded,
      open: () {
        NavService.tempurature_list_view();
      },
    ),
    QmsMenuItem(
      title: 'Store Incharge Approval',
      icon: Icons.fact_check_rounded,
      open: () {
        NavService.view_sheet();
      },
    ),
    QmsMenuItem(
      title: 'Pharmacist Approval',
      icon: Icons.medication_rounded,
      open: () {
        NavService.pharmacist_approval();
      },
    ),
  ];
}