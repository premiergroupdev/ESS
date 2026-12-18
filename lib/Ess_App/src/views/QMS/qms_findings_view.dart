import 'dart:convert';

import 'package:ess/Ess_App/src/configs/app_setup.locator.dart';
import 'package:ess/Ess_App/src/services/local/auth_service.dart';
import 'package:ess/Ess_App/src/styles/app_colors.dart';
import 'package:ess/Ess_App/src/styles/text_theme.dart';
import 'package:ess/Ess_App/src/views/QMS/qms_finding_details_view.dart';
import 'package:ess/Ess_App/src/views/QMS/qms_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;

// ─────────────────────────────────────────────────────────────────────────────
// Model
// ─────────────────────────────────────────────────────────────────────────────

/// One finding returned by qms_get_findings.php
class QmsFinding {
  final int id;
  final int auditId;
  final String category;
  final String findings;
  final String rootCause;
  final String correctiveAction;
  final String preventiveAction;
  final String status; // raw value, e.g. "in_progress"
  final String assignedUserCode;
  final String assignedUserName;
  final String completionDate;

  // resolution / closure details (filled once the finding has been actioned)
  final String resolutionDate;
  final String resolutionRemarks;
  final String closeDate;
  final String closeRemarks;
  final String attachment; // file name only, e.g. "166a78dd....jpg"
  final String closedUserCode;
  final String closedUserName;

  const QmsFinding({
    required this.id,
    required this.auditId,
    required this.category,
    required this.findings,
    required this.rootCause,
    required this.correctiveAction,
    required this.preventiveAction,
    required this.status,
    required this.assignedUserCode,
    required this.assignedUserName,
    required this.completionDate,
    this.resolutionDate = '',
    this.resolutionRemarks = '',
    this.closeDate = '',
    this.closeRemarks = '',
    this.attachment = '',
    this.closedUserCode = '',
    this.closedUserName = '',
  });

  static String _s(dynamic v) => v == null ? '' : v.toString();
  static int _i(dynamic v) => v is int ? v : (int.tryParse(_s(v)) ?? 0);

  factory QmsFinding.fromJson(Map<String, dynamic> j) => QmsFinding(
    id: _i(j['id']),
    auditId: _i(j['audit_id']),
    category: _s(j['category']),
    findings: _s(j['findings']),
    rootCause: _s(j['root_cause']),
    correctiveAction: _s(j['corrective_action']),
    preventiveAction: _s(j['preventive_action']),
    status: _s(j['status']),
    assignedUserCode: _s(j['assigned_user_code']),
    assignedUserName: _s(j['assigned_user_name']),
    completionDate: _s(j['completion_date']),
    resolutionDate: _s(j['resolution_date']),
    resolutionRemarks: _s(j['resolution_remarks']),
    closeDate: _s(j['close_date']),
    closeRemarks: _s(j['close_remarks']),
    attachment: _s(j['attachments']),
    closedUserCode: _s(j['closed_user_code']),
    closedUserName: _s(j['closed_user_name']),
  );
}

class _FindingsException implements Exception {
  final String message;
  _FindingsException(this.message);
}

/// Pulls a human message out of the API's JSON body, if there is one.
String? _serverMessage(String body) {
  try {
    final j = jsonDecode(body);
    if (j is Map) {
      final m = j['status_message'] ?? j['message'] ?? j['error'] ?? j['msg'];
      if (m != null && m.toString().trim().isNotEmpty) return m.toString().trim();
    }
  } catch (_) {}
  return null;
}

// ─────────────────────────────────────────────────────────────────────────────
// Screen
// ─────────────────────────────────────────────────────────────────────────────

/// Lists the findings assigned to the logged-in user (QMS → Finding Resolutions).
class QmsFindingsView extends StatefulWidget {
  const QmsFindingsView({Key? key}) : super(key: key);

  @override
  State<QmsFindingsView> createState() => _QmsFindingsViewState();
}

class _QmsFindingsViewState extends State<QmsFindingsView> {
  static const String _endpoint =
      'https://premierspulse.com/ess/scripts/qms_get_findings.php';

  // Basic Auth ("ESS" : password) - identical to the header used in api_service.dart
  static const String _basicAuth = 'Basic RVNTOngyRnN0VnN5eg==';

  bool _loading = true;
  String? _error;
  bool _errorIsConnection = false;
  String _emptyMessage = 'No findings are assigned to you.';
  List<QmsFinding> _items = [];
  String? _filter; // normalized status key, null = All

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load({bool silent = false}) async {
    if (!silent) setState(() => _loading = true);
    _error = null;
    _errorIsConnection = false;

    try {
      final code = locator<AuthService>().user?.userId;
      if (code == null || code.trim().isEmpty) {
        throw _FindingsException(
            'Employee code not found. Please log in again.');
      }

      final uri = Uri.parse('$_endpoint?emp_code=${Uri.encodeQueryComponent(code)}');
      // same Basic Auth header the other ESS scripts use (see api_service.dart)
      final res = await http.get(uri, headers: {
        'Authorization': _basicAuth,
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      }).timeout(const Duration(seconds: 20));

      if (res.statusCode != 200) {
        print('QMS findings HTTP ${res.statusCode} for $uri -> ${res.body}');
        final msg = _serverMessage(res.body);
        if (msg != null) throw _FindingsException(msg);
        if (res.statusCode == 401 || res.statusCode == 403) {
          throw _FindingsException(
              'The server denied access to findings for employee code $code '
                  '(HTTP ${res.statusCode}).\nPlease contact the QMS administrator.');
        }
        throw _FindingsException('Server error (${res.statusCode}).');
      }

      final body = jsonDecode(res.body);
      final List raw = (body is Map && body['data'] is List) ? body['data'] : [];
      _items = raw
          .whereType<Map>()
          .map((e) => QmsFinding.fromJson(Map<String, dynamic>.from(e)))
          .toList();

      // the selected status may have disappeared after a refresh
      if (_filter != null && !_items.any((f) => _statusKey(f.status) == _filter)) {
        _filter = null;
      }

      if (_items.isEmpty && body is Map && body['status'].toString() != '200') {
        final msg = body['status_message']?.toString() ?? '';
        if (msg.isNotEmpty) _emptyMessage = msg;
      }
    } on _FindingsException catch (e) {
      _error = e.message;
    } catch (e) {
      print('QMS findings error: $e');
      _errorIsConnection = true;
      _error = 'Could not load findings.\nPlease check your internet connection.';
    }

    if (!mounted) return;
    setState(() => _loading = false);
  }

  Future<void> _onShowDetails(QmsFinding finding) async {
    final submitted = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => QmsFindingDetailsView(finding: finding),
      ),
    );
    // a resolution was submitted -> reload so the list shows the new status
    if (submitted == true && mounted) _load(silent: true);
  }

  // ── status filter ─────────────────────────────────────────────────────────
  static String _statusKey(String raw) =>
      raw.trim().toLowerCase().replaceAll(' ', '_');

  List<QmsFinding> get _visible => _filter == null
      ? _items
      : _items.where((f) => _statusKey(f.status) == _filter).toList();

  /// Distinct statuses found in the data with their counts.
  /// Known ones come first: open, in progress, resolved.
  List<MapEntry<String, int>> get _statusCounts {
    final counts = <String, int>{};
    for (final f in _items) {
      final k = _statusKey(f.status);
      counts[k] = (counts[k] ?? 0) + 1;
    }
    const order = ['open', 'in_progress', 'resolved'];
    int rank(String k) {
      final i = order.indexOf(k);
      return i == -1 ? order.length : i;
    }

    final keys = counts.keys.toList()..sort((a, b) => rank(a).compareTo(rank(b)));
    return keys.map((k) => MapEntry(k, counts[k]!)).toList();
  }

  Widget _buildFilterBar() {
    if (_loading || _error != null || _items.isEmpty) {
      return const SizedBox.shrink();
    }
    return SizedBox(
      height: 54,
      child: ListView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
        children: [
          _FilterChipButton(
            label: 'All',
            count: _items.length,
            selected: _filter == null,
            onTap: () => setState(() => _filter = null),
          ),
          for (final e in _statusCounts) ...[
            const SizedBox(width: 8),
            _FilterChipButton(
              label: qmsStatusPill(e.key).label,
              count: e.value,
              selected: _filter == e.key,
              onTap: () => setState(() => _filter = e.key),
            ),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: QmsColors.bg,
        body: Column(
          children: [
            _buildHeader(context),
            _buildFilterBar(),
            Expanded(child: _buildBody()),
          ],
        ),
      ),
    );
  }

  // ── Header ────────────────────────────────────────────────────────────────
  Widget _buildHeader(BuildContext context) {
    final String subtitle = _loading
        ? 'Loading…'
        : _items.length == 1
        ? '1 finding assigned to you'
        : '${_items.length} findings assigned to you';

    return ClipRRect(
      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(28)),
      child: Container(
        width: double.infinity,
        decoration: const BoxDecoration(gradient: QmsColors.headerGradient),
        child: Stack(
          children: [
            Positioned(
              top: -50,
              right: -40,
              child: _circle(170, Colors.white.withOpacity(0.08)),
            ),
            Positioned(
              bottom: -50,
              left: -40,
              child: _circle(130, Colors.white.withOpacity(0.07)),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                  16, MediaQuery.of(context).padding.top + 12, 16, 22),
              child: Row(
                children: [
                  InkWell(
                    onTap: () => Navigator.of(context).pop(),
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      height: 44,
                      width: 44,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.16),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: Colors.white.withOpacity(0.3)),
                      ),
                      child: const Icon(Icons.arrow_back_ios_new_rounded,
                          color: Colors.white, size: 18),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Finding Resolutions',
                          style: TextStyling.bold22.copyWith(
                              color: Colors.white, fontSize: 20),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          subtitle,
                          style: TextStyling.caption
                              .copyWith(color: Colors.white.withOpacity(0.8)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _circle(double size, Color color) => Container(
    height: size,
    width: size,
    decoration: BoxDecoration(shape: BoxShape.circle, color: color),
  );

  // ── Body ──────────────────────────────────────────────────────────────────
  Widget _buildBody() {
    if (_loading) {
      return const Center(
        child: CircularProgressIndicator(color: QmsColors.mid),
      );
    }

    Widget content;
    if (_error != null) {
      content = _StateMessage(
        icon: _errorIsConnection
            ? Icons.wifi_off_rounded
            : Icons.info_outline_rounded,
        message: _error!,
        onRetry: () => _load(),
      );
    } else if (_items.isEmpty) {
      content = _StateMessage(
        icon: Icons.inbox_outlined,
        message: _emptyMessage,
        onRetry: () => _load(),
      );
    } else {
      final visible = _visible;
      return RefreshIndicator(
        color: QmsColors.mid,
        onRefresh: () => _load(silent: true),
        child: ListView.separated(
          physics: const AlwaysScrollableScrollPhysics(
              parent: BouncingScrollPhysics()),
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
          itemCount: visible.length,
          separatorBuilder: (_, __) => const SizedBox(height: 14),
          itemBuilder: (context, i) => _FindingCard(
            number: i + 1,
            finding: visible[i],
            onShowDetails: () => _onShowDetails(visible[i]),
          ),
        ),
      );
    }

    // error / empty: still pull-to-refresh capable
    return RefreshIndicator(
      color: QmsColors.mid,
      onRefresh: () => _load(silent: true),
      child: ListView(
        physics:
        const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
        children: [content],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Widgets
// ─────────────────────────────────────────────────────────────────────────────

class QmsPill {
  final String label;
  final Color fg;
  final Color bg;
  const QmsPill(this.label, this.fg, this.bg);
}

String _titleCase(String raw) {
  final parts = raw
      .replaceAll('_', ' ')
      .replaceAll('-', ' ')
      .trim()
      .split(RegExp(r'\s+'))
      .where((p) => p.isNotEmpty);
  return parts
      .map((p) => p[0].toUpperCase() + p.substring(1).toLowerCase())
      .join(' ');
}

/// True when the finding is resolved (no more resolutions can be added).
bool qmsIsResolved(String raw) =>
    raw.trim().toLowerCase().replaceAll(' ', '_') == 'resolved';

/// True when the finding is closed (resolution can only be viewed).
bool qmsIsClosed(String raw) =>
    raw.trim().toLowerCase().replaceAll(' ', '_') == 'closed';

/// Collapses line breaks inside a sentence into single spaces.
String qmsOneLine(String s) => s.replaceAll(RegExp(r'\s*[\r\n]+\s*'), ' ').trim();

QmsPill qmsStatusPill(String raw) {
  final key = raw.trim().toLowerCase().replaceAll(' ', '_');
  final label = raw.trim().isEmpty ? '—' : _titleCase(raw);
  switch (key) {
    case 'in_progress':
      return QmsPill(label, const Color(0xFF1565C0), const Color(0xFFE3F0FB));
    case 'open':
      return QmsPill(label, const Color(0xFFB26A00), const Color(0xFFFFF1D6));
    case 'closed':
    case 'resolved':
    case 'completed':
    case 'done':
      return QmsPill(label, const Color(0xFF1B7F3B), const Color(0xFFDFF5E5));
    default:
      return QmsPill(label, AppColors.darkGrey, AppColors.lightGrey);
  }
}

QmsPill qmsCategoryPill(String raw) {
  final label = raw.trim().isEmpty ? '—' : _titleCase(raw);
  switch (raw.trim().toLowerCase()) {
    case 'major':
      return QmsPill(label, const Color(0xFFC62828), const Color(0xFFFDE4E4));
    case 'minor':
      return QmsPill(label, QmsColors.mid, const Color(0xFFEFE8FC));
    default:
      return QmsPill(label, AppColors.darkGrey, AppColors.lightGrey);
  }
}

class QmsPillChip extends StatelessWidget {
  final QmsPill pill;
  const QmsPillChip(this.pill);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: pill.bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        pill.label,
        style: TextStyling.bold14.copyWith(fontSize: 11.5, color: pill.fg),
      ),
    );
  }
}

/// One finding: # / category / status, finding text, assigned person, action.
class _FindingCard extends StatelessWidget {
  final int number;
  final QmsFinding finding;
  final VoidCallback onShowDetails;

  const _FindingCard({
    required this.number,
    required this.finding,
    required this.onShowDetails,
  });

  @override
  Widget build(BuildContext context) {
    final String person = finding.assignedUserName.trim();
    final String initial = person.isEmpty ? '?' : person[0].toUpperCase();

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFEDE8FA)),
        boxShadow: [
          BoxShadow(
            color: QmsColors.mid.withOpacity(0.10),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // # + category + status
          Row(
            children: [
              Container(
                height: 30,
                width: 30,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: QmsColors.bg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '$number',
                  style: TextStyling.bold14
                      .copyWith(fontSize: 13, color: QmsColors.mid),
                ),
              ),
              const SizedBox(width: 10),
              QmsPillChip(qmsCategoryPill(finding.category)),
              const Spacer(),
              QmsPillChip(qmsStatusPill(finding.status)),
            ],
          ),
          const SizedBox(height: 14),

          // finding text
          Text(
            'Finding',
            style: TextStyling.caption,
          ),
          const SizedBox(height: 3),
          Text(
            qmsOneLine(finding.findings),
            style: TextStyling.bold14
                .copyWith(fontSize: 14.5, height: 1.4, color: AppColors.black),
          ),

          const SizedBox(height: 14),
          Container(height: 1, color: const Color(0xFFF0ECFA)),
          // const SizedBox(height: 14),

          // assigned person
          // Row(
          //   children: [
          //     Container(
          //       height: 34,
          //       width: 34,
          //       alignment: Alignment.center,
          //       decoration: BoxDecoration(
          //         shape: BoxShape.circle,
          //         color: QmsColors.mid.withOpacity(0.12),
          //       ),
          //       child: Text(
          //         initial,
          //         style: TextStyling.bold14.copyWith(color: QmsColors.mid),
          //       ),
          //     ),
          //     const SizedBox(width: 10),
          //     Expanded(
          //       child: Column(
          //         crossAxisAlignment: CrossAxisAlignment.start,
          //         children: [
          //           Text('Assigned Person', style: TextStyling.caption),
          //           const SizedBox(height: 1),
          //           Text(
          //             person.isEmpty ? '—' : person,
          //             maxLines: 2,
          //             overflow: TextOverflow.ellipsis,
          //             style: TextStyling.bold14
          //                 .copyWith(fontSize: 13, color: AppColors.black),
          //           ),
          //         ],
          //       ),
          //     ),
          //   ],
          // ),

          const SizedBox(height: 16),

          // Show Details
          InkWell(
            onTap: onShowDetails,
            borderRadius: BorderRadius.circular(14),
            child: Container(
              height: 48,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                gradient: QmsColors.buttonGradient,
                boxShadow: [
                  BoxShadow(
                    color: QmsColors.mid.withOpacity(0.30),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.visibility_outlined,
                      color: Colors.white, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    'Show Details',
                    style: TextStyling.bold14
                        .copyWith(color: Colors.white, fontSize: 14.5),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Status filter chip: label + count. Filled purple when selected.
class _FilterChipButton extends StatelessWidget {
  final String label;
  final int count;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChipButton({
    required this.label,
    required this.count,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: selected ? null : Colors.white,
          gradient: selected ? QmsColors.buttonGradient : null,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: selected ? Colors.transparent : const Color(0xFFDCD3F3),
          ),
          boxShadow: selected
              ? [
            BoxShadow(
              color: QmsColors.mid.withOpacity(0.30),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ]
              : [],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyling.bold14.copyWith(
                fontSize: 13,
                color: selected ? Colors.white : QmsColors.mid,
              ),
            ),
            const SizedBox(width: 7),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 1),
              decoration: BoxDecoration(
                color: selected
                    ? Colors.white.withOpacity(0.25)
                    : QmsColors.bg,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '$count',
                style: TextStyling.bold14.copyWith(
                  fontSize: 11.5,
                  color: selected ? Colors.white : QmsColors.mid,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Empty / error message with a Retry button.
class _StateMessage extends StatelessWidget {
  final IconData icon;
  final String message;
  final VoidCallback onRetry;

  const _StateMessage({
    required this.icon,
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(32, 90, 32, 32),
      child: Column(
        children: [
          Container(
            height: 84,
            width: 84,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: QmsColors.mid.withOpacity(0.10),
            ),
            child: Icon(icon, color: QmsColors.mid, size: 38),
          ),
          const SizedBox(height: 18),
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyling.text14.copyWith(color: AppColors.darkGrey),
          ),
          const SizedBox(height: 18),
          OutlinedButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh_rounded, size: 18),
            label: const Text('Retry'),
            style: OutlinedButton.styleFrom(
              foregroundColor: QmsColors.mid,
              side: BorderSide(color: QmsColors.mid.withOpacity(0.5)),
              shape: const StadiumBorder(),
              padding:
              const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
            ),
          ),
        ],
      ),
    );
  }
}