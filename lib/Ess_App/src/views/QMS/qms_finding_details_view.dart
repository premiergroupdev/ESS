import 'dart:convert';
import 'dart:io';

import 'package:ess/Ess_App/src/base/utils/constants.dart';
import 'package:ess/Ess_App/src/styles/app_colors.dart';
import 'package:ess/Ess_App/src/styles/text_theme.dart';
import 'package:ess/Ess_App/src/views/QMS/qms_findings_view.dart';
import 'package:ess/Ess_App/src/views/QMS/qms_theme.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:intl/intl.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Finding details screen
// ─────────────────────────────────────────────────────────────────────────────

/// Read-only details of one finding.
///
/// The "Add Resolution" button in the top bar opens the resolution form as a
/// popup. It is hidden when the finding is resolved.
///
/// Pops with `true` when a resolution was submitted, so the findings list can
/// refresh itself.
class QmsFindingDetailsView extends StatefulWidget {
  final QmsFinding finding;
  const QmsFindingDetailsView({Key? key, required this.finding}) : super(key: key);

  @override
  State<QmsFindingDetailsView> createState() => _QmsFindingDetailsViewState();
}

class _QmsFindingDetailsViewState extends State<QmsFindingDetailsView> {
  static final TextStyle _valueStyle = TextStyling.bold14
      .copyWith(fontSize: 13.5, height: 1.4, color: AppColors.black);

  static String _show(String v) {
    final t = qmsOneLine(v);
    return t.isEmpty ? '—' : t;
  }

  String _completionDate() {
    final raw = widget.finding.completionDate.trim();
    final d = DateTime.tryParse(raw);
    return d == null
        ? (raw.isEmpty ? '—' : raw)
        : DateFormat('dd MMM yyyy').format(d);
  }

  Future<void> _openAddResolution() async {
    final submitted = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => _AddResolutionDialog(finding: widget.finding),
    );
    // submitted -> close this screen too; the list reloads itself
    if (submitted == true && mounted) Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final bool resolved = qmsIsResolved(widget.finding.status);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: QmsColors.bg,
        body: Column(
          children: [
            _buildHeader(context, resolved),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 28),
                child: Column(
                  children: [
                    if (resolved) ...[
                      _buildResolvedBanner(),
                      const SizedBox(height: 14),
                    ],
                    _buildInfoCard(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── header (Add Resolution button lives here) ────────────────────────────
  Widget _buildHeader(BuildContext context, bool resolved) {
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
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Finding Details',
                            style: TextStyling.bold22
                                .copyWith(color: Colors.white, fontSize: 20),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Audit #${widget.finding.auditId}  •  Finding #${widget.finding.id}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyling.caption
                              .copyWith(color: Colors.white.withOpacity(0.8)),
                        ),
                      ],
                    ),
                  ),
                  // hidden when the finding is resolved
                  if (!resolved) ...[
                    const SizedBox(width: 10),
                    InkWell(
                      onTap: _openAddResolution,
                      borderRadius: BorderRadius.circular(22),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(22),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.18),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.edit_note_rounded,
                                color: QmsColors.mid, size: 20),
                            const SizedBox(width: 6),
                            Text(
                              'Add Resolution',
                              style: TextStyling.bold14.copyWith(
                                  fontSize: 12.5, color: QmsColors.mid),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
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

  Widget _buildResolvedBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: QmsColors.mid.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: QmsColors.mid.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          const Icon(Icons.lock_outline_rounded, color: QmsColors.mid, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'This finding is resolved. No further resolutions can be added.',
              style: TextStyling.text14
                  .copyWith(fontSize: 13, color: QmsColors.deep),
            ),
          ),
        ],
      ),
    );
  }

  // ── finding information (read only) ──────────────────────────────────────
  Widget _buildInfoCard() {
    final f = widget.finding;
    return _SectionCard(
      icon: Icons.info_outline_rounded,
      title: 'Finding Information',
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _InfoTile(
                  label: 'Status',
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: QmsPillChip(qmsStatusPill(f.status)),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _InfoTile(
                  label: 'Completion Date',
                  child: Text(_completionDate(), style: _valueStyle),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: _InfoTile(
                  label: 'Category',
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: QmsPillChip(qmsCategoryPill(f.category)),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 3,
                child: _InfoTile(
                  label: 'Assigned Person',
                  child: Text(_show(f.assignedUserName), style: _valueStyle),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          _InfoTile(
            label: 'Finding',
            child: Text(_show(f.findings), style: _valueStyle),
          ),
          const SizedBox(height: 10),
          _InfoTile(
            label: 'Root Cause',
            child: Text(_show(f.rootCause), style: _valueStyle),
          ),
          const SizedBox(height: 10),
          _InfoTile(
            label: 'Corrective Action',
            child: Text(_show(f.correctiveAction), style: _valueStyle),
          ),
          const SizedBox(height: 10),
          _InfoTile(
            label: 'Preventive Action',
            child: Text(_show(f.preventiveAction), style: _valueStyle),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// "Add your resolution" popup
// ─────────────────────────────────────────────────────────────────────────────

/// Popup with the resolution form (remarks + optional attachment).
/// The resolution date is not asked from the user: today's date is sent
/// automatically when submitting.
/// Submits multipart form-data to qms_add_resolution.php with: audit_id,
/// finding_id, resolution_date, resolution_remarks, attachments (optional).
/// Pops with `true` on success.
class _AddResolutionDialog extends StatefulWidget {
  final QmsFinding finding;
  const _AddResolutionDialog({required this.finding});

  @override
  State<_AddResolutionDialog> createState() => _AddResolutionDialogState();
}

class _AddResolutionDialogState extends State<_AddResolutionDialog> {
  // NOTE: the Postman screenshot used a local test host (essbackupfile.test).
  // A phone cannot reach that, so this points to the live server. Change this
  // one line if the script is hosted somewhere else.
  static const String _endpoint =
      'https://premierspulse.com/ess/scripts/qms_add_resolution.php';

  // Basic Auth ("ESS" : password) - identical to the header used in api_service.dart
  static const String _basicAuth = 'Basic RVNTOngyRnN0VnN5eg==';

  static const int _maxBytes = 5 * 1024 * 1024; // 5 MB
  static const List<String> _allowedExt = ['jpg', 'jpeg', 'png', 'pdf'];

  final TextEditingController _remarks = TextEditingController();
  PlatformFile? _file;

  String? _remarksError;
  String? _fileError;
  bool _submitting = false;

  @override
  void dispose() {
    _remarks.dispose();
    super.dispose();
  }

  // ── helpers ──────────────────────────────────────────────────────────────
  static String _fmtSize(int bytes) => bytes >= 1024 * 1024
      ? '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB'
      : '${(bytes / 1024).ceil()} KB';

  static bool _isImage(String name) {
    final e = name.split('.').last.toLowerCase();
    return e == 'jpg' || e == 'jpeg' || e == 'png';
  }

  static MediaType _mediaType(String name) {
    switch (name.split('.').last.toLowerCase()) {
      case 'jpg':
      case 'jpeg':
        return MediaType('image', 'jpeg');
      case 'png':
        return MediaType('image', 'png');
      case 'pdf':
        return MediaType('application', 'pdf');
      default:
        return MediaType('application', 'octet-stream');
    }
  }

  static OutlineInputBorder _border(Color c, double w) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(16),
    borderSide: BorderSide(color: c, width: w),
  );

  // ── actions ──────────────────────────────────────────────────────────────
  Future<void> _pickFile() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        allowMultiple: false,
        type: FileType.custom,
        allowedExtensions: _allowedExt,
      );
      if (result == null || result.files.isEmpty || !mounted) return;

      final f = result.files.single;
      if (f.path == null) return;

      final ext = f.name.split('.').last.toLowerCase();
      if (!_allowedExt.contains(ext)) {
        setState(() {
          _file = null;
          _fileError = 'Only JPG, JPEG, PNG and PDF files are allowed.';
        });
        return;
      }
      if (f.size > _maxBytes) {
        setState(() {
          _file = null;
          _fileError =
          'File is too large (${_fmtSize(f.size)}). Maximum size is 5 MB.';
        });
        return;
      }
      setState(() {
        _file = f;
        _fileError = null;
      });
    } catch (e) {
      print('QMS attachment pick error: $e');
      if (mounted) Constants.customErrorSnack(context, 'Could not select the file.');
    }
  }

  Future<void> _submit() async {
    if (_submitting) return;
    FocusScope.of(context).unfocus();

    final remarks = _remarks.text.trim();
    setState(() {
      _remarksError =
      remarks.isEmpty ? 'Please enter the resolution remarks' : null;
    });
    if (_remarksError != null || _fileError != null) return;

    setState(() => _submitting = true);

    try {
      final request = http.MultipartRequest('POST', Uri.parse(_endpoint));
      request.headers['Authorization'] = _basicAuth;
      request.headers['Accept'] = 'application/json';
      request.fields['audit_id'] = widget.finding.auditId.toString();
      request.fields['finding_id'] = widget.finding.id.toString();
      // not entered by the user: current date at the moment of submitting
      request.fields['resolution_date'] =
          DateFormat('yyyy-MM-dd').format(DateTime.now());
      request.fields['resolution_remarks'] = remarks;

      final f = _file;
      if (f != null && f.path != null) {
        request.files.add(await http.MultipartFile.fromPath(
          'attachments',
          f.path!,
          filename: f.name,
          contentType: _mediaType(f.name),
        ));
      }

      final streamed = await request.send().timeout(const Duration(seconds: 90));
      final res = await http.Response.fromStream(streamed);
      print('QMS add resolution HTTP ${res.statusCode}: ${res.body}');

      String? message;
      String? status;
      try {
        final j = jsonDecode(res.body);
        if (j is Map) {
          message =
              (j['status_message'] ?? j['message'] ?? j['msg'])?.toString();
          status = j['status']?.toString();
        }
      } catch (_) {}

      final httpOk = res.statusCode >= 200 && res.statusCode < 300;
      final bodyOk = status == null ||
          status == '200' ||
          status == '201' ||
          status.toLowerCase() == 'success' ||
          status.toLowerCase() == 'true';

      if (!mounted) return;

      if (httpOk && bodyOk) {
        Constants.customSuccessSnack(
          context,
          (message != null && message.trim().isNotEmpty)
              ? message.trim()
              : 'Resolution submitted successfully',
        );
        Navigator.of(context).pop(true);
        return;
      }

      Constants.customErrorSnack(
        context,
        (message != null && message.trim().isNotEmpty)
            ? message.trim()
            : (res.statusCode == 401
            ? 'Authorization failed (HTTP 401).'
            : 'Could not submit the resolution (HTTP ${res.statusCode}).'),
      );
    } catch (e) {
      print('QMS add resolution error: $e');
      if (mounted) {
        Constants.customErrorSnack(
            context, 'Could not submit. Please check your internet connection.');
      }
    }

    if (mounted) setState(() => _submitting = false);
  }

  // ── build ────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => !_submitting, // no accidental close while uploading
      child: Dialog(
        backgroundColor: Colors.white,
        insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
        clipBehavior: Clip.antiAlias,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // title bar
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(18, 14, 8, 14),
                decoration:
                const BoxDecoration(gradient: QmsColors.headerGradient),
                child: Row(
                  children: [
                    Container(
                      height: 38,
                      width: 38,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.18),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.white.withOpacity(0.3)),
                      ),
                      child: const Icon(Icons.edit_note_rounded,
                          color: Colors.white, size: 22),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Add your resolution',
                        style: TextStyling.bold14
                            .copyWith(fontSize: 16.5, color: Colors.white),
                      ),
                    ),
                    IconButton(
                      onPressed:
                      _submitting ? null : () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close_rounded, color: Colors.white),
                      tooltip: 'Close',
                    ),
                  ],
                ),
              ),

              // form (scrolls when the keyboard is open)
              Flexible(
                child: SingleChildScrollView(
                  keyboardDismissBehavior:
                  ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: const EdgeInsets.fromLTRB(18, 16, 18, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Describe the resolution and attach supporting evidence.',
                        style: TextStyling.caption,
                      ),
                      const SizedBox(height: 18),

                      // attachment
                      _label('Attachment'),
                      _buildAttachment(),
                      const SizedBox(height: 18),

                      // remarks
                      _label('Resolution Remarks', required: true),
                      TextField(
                        controller: _remarks,
                        enabled: !_submitting,
                        minLines: 4,
                        maxLines: 6,
                        keyboardType: TextInputType.multiline,
                        textCapitalization: TextCapitalization.sentences,
                        onChanged: (_) {
                          if (_remarksError != null) {
                            setState(() => _remarksError = null);
                          }
                        },
                        style:
                        TextStyling.text14.copyWith(color: AppColors.black),
                        decoration: InputDecoration(
                          hintText:
                          'Enter the details of the resolution or corrective action completed…',
                          hintStyle:
                          TextStyling.text14.copyWith(color: AppColors.grey),
                          errorText: _remarksError,
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.all(16),
                          border: _border(const Color(0xFFE3DDF5), 1.4),
                          enabledBorder: _border(const Color(0xFFE3DDF5), 1.4),
                          disabledBorder: _border(const Color(0xFFE3DDF5), 1.4),
                          focusedBorder: _border(QmsColors.mid, 1.8),
                          errorBorder: _border(const Color(0xFFC62828), 1.4),
                          focusedErrorBorder:
                          _border(const Color(0xFFC62828), 1.8),
                        ),
                      ),
                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              ),

              // buttons (always visible)
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 8, 18, 18),
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: OutlinedButton(
                        onPressed: _submitting
                            ? null
                            : () => Navigator.of(context).pop(),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: QmsColors.mid,
                          side: BorderSide(
                              color: QmsColors.mid.withOpacity(0.45)),
                          minimumSize: const Size.fromHeight(52),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16)),
                        ),
                        child: Text('Cancel',
                            style: TextStyling.bold14
                                .copyWith(color: QmsColors.mid)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 3,
                      child: InkWell(
                        onTap: _submitting ? null : _submit,
                        borderRadius: BorderRadius.circular(16),
                        child: Container(
                          height: 52,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: QmsColors.buttonGradient,
                            boxShadow: [
                              BoxShadow(
                                color: QmsColors.mid.withOpacity(0.35),
                                blurRadius: 14,
                                offset: const Offset(0, 7),
                              ),
                            ],
                          ),
                          child: Center(
                            child: _submitting
                                ? const SizedBox(
                              height: 24,
                              width: 24,
                              child: CircularProgressIndicator(
                                  strokeWidth: 2.6, color: Colors.white),
                            )
                                : Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.check_rounded,
                                    color: Colors.white, size: 20),
                                const SizedBox(width: 8),
                                Text(
                                  'Submit Resolution',
                                  style: TextStyling.bold14
                                      .copyWith(color: Colors.white),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAttachment() {
    final f = _file;

    Widget body;
    if (f == null) {
      body = InkWell(
        onTap: _submitting ? null : _pickFile,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
          decoration: BoxDecoration(
            color: QmsColors.bg,
            borderRadius: BorderRadius.circular(16),
            border:
            Border.all(color: QmsColors.mid.withOpacity(0.35), width: 1.4),
          ),
          child: Column(
            children: [
              Container(
                height: 44,
                width: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: QmsColors.mid.withOpacity(0.12),
                ),
                child: const Icon(Icons.upload_file_rounded,
                    color: QmsColors.mid, size: 24),
              ),
              const SizedBox(height: 8),
              Text('Choose file',
                  style: TextStyling.bold14.copyWith(color: QmsColors.mid)),
            ],
          ),
        ),
      );
    } else {
      body = Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE3DDF5), width: 1.4),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Container(
                height: 52,
                width: 52,
                color: QmsColors.bg,
                child: _isImage(f.name) && f.path != null
                    ? Image.file(
                  File(f.path!),
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const Icon(
                      Icons.image_outlined,
                      color: QmsColors.mid),
                )
                    : const Icon(Icons.picture_as_pdf_rounded,
                    color: QmsColors.mid, size: 28),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    f.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyling.bold14
                        .copyWith(fontSize: 13, color: AppColors.black),
                  ),
                  const SizedBox(height: 2),
                  Text(_fmtSize(f.size), style: TextStyling.caption),
                ],
              ),
            ),
            IconButton(
              onPressed: _submitting
                  ? null
                  : () => setState(() {
                _file = null;
                _fileError = null;
              }),
              icon: Icon(Icons.close_rounded, color: AppColors.darkGrey),
              tooltip: 'Remove',
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        body,
        const SizedBox(height: 6),
        Text(
          _fileError ??
              'Allowed formats: JPG, JPEG, PNG and PDF. Maximum file size: 5 MB.',
          style: TextStyling.caption.copyWith(
            color: _fileError != null ? const Color(0xFFC62828) : null,
          ),
        ),
      ],
    );
  }

  Widget _label(String text, {bool required = false}) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text.rich(
      TextSpan(
        text: text,
        style: TextStyling.bold14
            .copyWith(fontSize: 13, color: AppColors.darkGrey),
        children: [
          if (required)
            TextSpan(
              text: ' *',
              style: TextStyling.bold14
                  .copyWith(fontSize: 13, color: const Color(0xFFC62828)),
            ),
        ],
      ),
    ),
  );
}

// ─────────────────────────────────────────────────────────────────────────────
// Small widgets
// ─────────────────────────────────────────────────────────────────────────────

/// White card with a purple icon + title header.
class _SectionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget child;

  const _SectionCard({
    required this.icon,
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFEDE8FA)),
        boxShadow: [
          BoxShadow(
            color: QmsColors.mid.withOpacity(0.10),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 36,
                width: 36,
                decoration: BoxDecoration(
                  gradient: QmsColors.buttonGradient,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: TextStyling.bold14
                      .copyWith(fontSize: 16, color: QmsColors.deep),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(height: 1, color: const Color(0xFFF0ECFA)),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}

/// Label + value block used in "Finding Information".
class _InfoTile extends StatelessWidget {
  final String label;
  final Widget child;

  const _InfoTile({required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
      decoration: BoxDecoration(
        color: QmsColors.bg,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: TextStyling.caption.copyWith(
              fontSize: 10.5,
              letterSpacing: 0.6,
              color: AppColors.darkGrey,
            ),
          ),
          const SizedBox(height: 6),
          child,
        ],
      ),
    );
  }
}