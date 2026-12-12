import 'dart:async';
import 'dart:convert';

import 'package:ess/360_survey_App/Screens/Login/Login_screen_view.dart';
import 'package:ess/Ess_App/src/services/local/navigation_service.dart';
import 'package:ess/Learning_management_system/Screens/Lms_Dashboard/Lms_dashboard_view.dart';
import 'package:ess/Ess_App/src/views/QMS/qms_dashboard_view.dart';
import 'package:ess/Ess_App/src/views/QMS/qms_login_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:package_info/package_info.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '360_survey_App/Api_services/data/Local_services/Session.dart';
import '360_survey_App/Screens/Dashboard/Dashboard_view.dart';
import 'Ess_App/src/configs/app_setup.locator.dart';
import 'Ess_App/src/models/api_response_models/user.dart';
import 'Ess_App/src/services/local/auth_service.dart';

/// Colors used only on this screen.
class _HubColors {
  static const Color title = Color(0xFF0B1B3A);
  static const Color subtitle = Color(0xFF3A4A63);
  static const Color accent = Color(0xFF2E9B3E);
}

/// Display info for one app card.
class _HubItem {
  final String key; // menu_name coming from the API
  final String title;
  final String subtitle;
  final List<Color> gradient;
  final Widget icon;

  const _HubItem({
    required this.key,
    required this.title,
    required this.subtitle,
    required this.gradient,
    required this.icon,
  });
}

class AppMenu extends StatefulWidget {
  AppMenu({Key? key}) : super(key: key);

  @override
  State<AppMenu> createState() => _AppMenuState();
}

class _AppMenuState extends State<AppMenu> {
  final AuthService _authService = locator<AuthService>();
  User? get currentUser => _authService.user;

  List data = [];
  bool isloading = false;
  bool loadFailed = false;
  String version = '';

  // Card look for every app. The API (menu_name) still decides WHICH apps show.
  static final List<_HubItem> _items = [
    _HubItem(
      key: 'ESS',
      title: 'E.S.S',
      subtitle: 'Employee Self Service',
      gradient: const [Color(0xFF8CC63F), Color(0xFF3F9A2B)],
      icon: const Icon(Icons.people_outline_rounded, color: Colors.white, size: 34),
    ),
    _HubItem(
      key: '360 FEEDBACK',
      title: '360° Feedback',
      subtitle: 'Performance & Development',
      gradient: const [Color(0xFF35B8F2), Color(0xFF1360B8)],
      icon: Container(
        width: 41,
        height: 41,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 2),
        ),
        child: const Text(
          '360°',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 12.5),
        ),
      ),
    ),
    _HubItem(
      key: 'LMS',
      title: 'Premier Smart\nLearning Academy',
      subtitle: 'Training & Learning',
      gradient: const [Color(0xFFFFB347), Color(0xFFE86A00)],
      icon: const Icon(Icons.school_outlined, color: Colors.white, size: 35),
    ),
    _HubItem(
      key: 'CHATBOT',
      title: 'Chatbot',
      subtitle: 'Get Instant Support',
      gradient: const [Color(0xFF3ED16F), Color(0xFF14963A)],
      icon: const Icon(Icons.chat_rounded, color: Colors.white, size: 33),
    ),
    // NEW: QMS card
    _HubItem(
      key: 'QMS',
      title: 'QMS',
      subtitle: 'Quality Management System',
      gradient: const [Color(0xFFA777F7), Color(0xFF6934D6)],
      icon: const Icon(Icons.assignment_turned_in_outlined, color: Colors.white, size: 34),
    ),
  ];

  @override
  void initState() {
    super.initState();
    fetchdata();
    version_no();
  }

  Future<List> Api() async {
    var response = await http.get(
      Uri.parse("https://premierspulse.com/ess/scripts/dashboard_script.php"),
    );
    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      return data['Forms'] as List<dynamic>;
    }
    return [];
  }

  Future<void> fetchdata() async {
    setState(() {
      isloading = true;
      loadFailed = false;
    });

    final prefs = await SharedPreferences.getInstance();
    try {
      data = await Api().timeout(const Duration(seconds: 15));
      if (data.isNotEmpty) {
        await prefs.setString('app_menu_cache', jsonEncode(data));
      }
    } catch (e) {
      print('App menu fetch error: $e');
      // Server unreachable: fall back to the last list we saved.
      final cached = prefs.getString('app_menu_cache');
      if (cached != null) {
        data = jsonDecode(cached) as List;
      } else {
        data = [];
        loadFailed = true;
      }
    }

    if (!mounted) return;
    setState(() => isloading = false);
  }

  void version_no() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    if (!mounted) return;
    setState(() => version = packageInfo.version.split('-').first.trim());
  }

  String _norm(dynamic v) => v.toString().trim().toUpperCase();

  /// Cards to show: API order is ignored, design order is used.
  /// QMS is not returned by the API yet, so it is shown whenever the menu
  /// loaded successfully (an empty list still shows the retry/error state).
  List<_HubItem> get _visibleItems {
    final names = data.map((e) => _norm(e['menu_name'])).toSet();
    return _items
        .where((i) => names.contains(i.key) || (i.key == 'QMS' && data.isNotEmpty))
        .toList();
  }

  Future<void> _open(_HubItem item) async {
    switch (item.key) {
      case 'ESS':
        if (currentUser?.userName == null) {
          NavService.login();
        } else {
          NavService.dashboard();
        }
        break;

      case '360 FEEDBACK':
        if (UserData.username == null) {
          Navigator.push(context, MaterialPageRoute(builder: (context) => Login_servey_app()));
        } else {
          Navigator.push(context, MaterialPageRoute(builder: (context) => DashboardScreen()));
        }
        break;

      case 'LMS':
        Sharedprefrence sp = Sharedprefrence();
        await sp.getlmsdata();
        if (!mounted) return;
        Navigator.push(context, MaterialPageRoute(builder: (context) => lms_Dashboard()));
        break;

      case 'CHATBOT':
        final uri = Uri.parse('https://wa.me/03348788282?text=Hi');
        try {
          final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
          if (!opened && mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Could not open WhatsApp')),
            );
          }
        } catch (e) {
          print('Chatbot launch error: $e');
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Could not open WhatsApp')),
            );
          }
        }
        break;

    // QMS has its own login screen (same ESS credentials). Only is_qms == 1 may enter.
      case 'QMS':
        if (currentUser?.userName == null) {
          // not logged in -> separate QMS login (checks is_qms)
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const QmsLoginView()),
          );
        } else if (currentUser?.is_qms == 1) {
          // already logged in (shared session) and allowed
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const QmsDashboardView()),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("You don't have access to QMS")),
          );
        }
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        drawerEnableOpenDragGesture: false,
        backgroundColor: const Color(0xFFE8F6E6),
        body: Stack(
          fit: StackFit.expand,
          children: [
            // Background image
            Positioned.fill(
              child: Image.asset(
                'assets/images/app_background.png',
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
              ),
            ),
            Positioned.fill(
              child: SafeArea(
                child: isloading
                    ? const Center(child: CircularProgressIndicator(color: _HubColors.accent))
                    : _buildContent(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Screen height (dp) at which the design is shown at 100%. Shorter screens
  // scale every size down (min 75%) so all 5 cards fit without scrolling.
  static const double _designHeight = 880;

  Widget _buildContent() {
    final items = _visibleItems;

    return LayoutBuilder(
      builder: (context, constraints) {
        final double s =
        (constraints.maxHeight / _designHeight).clamp(0.75, 1.0).toDouble();
        final double fs = (1 + s) / 2; // fonts shrink less than boxes

        return SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          padding: EdgeInsets.fromLTRB(16, 8 * s, 16, 12 * s),
          child: ConstrainedBox(
            // content is at least as tall as the screen, so spacers can spread it out
            constraints: BoxConstraints(minHeight: constraints.maxHeight - 20),
            child: IntrinsicHeight(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Logo pill
                  Center(
                    child: Transform.translate(
                      offset: Offset(0, 25 * s),
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 16 * s, vertical: 8 * s),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 14,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Image.asset('assets/images/loho.png',
                            height: 46 * s, fit: BoxFit.contain),
                      ),
                    ),
                  ),
                  SizedBox(height: 14 * s),
                  const Spacer(flex: 2),

                  // Welcome
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(
                          width: 4,
                          decoration: BoxDecoration(
                            color: _HubColors.accent,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Welcome Back!',
                              style: GoogleFonts.poppins(
                                fontSize: 26 * fs,
                                fontWeight: FontWeight.w700,
                                color: _HubColors.title,
                                height: 1.2,
                              ),
                            ),
                            Text(
                              'Your Premier App Hub',
                              style: GoogleFonts.poppins(
                                fontSize: 15 * fs,
                                fontWeight: FontWeight.w500,
                                color: _HubColors.subtitle,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Spacer(flex: 1),

                  _LiveClockCard(scale: s),
                  SizedBox(height: 12 * s),
                  const Spacer(flex: 1),

                  // App cards
                  Container(
                    padding: EdgeInsets.all(10 * s),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.55),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: Colors.white.withOpacity(0.8)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: items.isEmpty
                        ? Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        children: [
                          Icon(
                            loadFailed ? Icons.wifi_off_rounded : Icons.apps_rounded,
                            size: 40,
                            color: _HubColors.subtitle,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            loadFailed
                                ? 'Could not connect to the server.\nPlease check your internet connection.'
                                : 'No apps available right now',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.poppins(color: _HubColors.subtitle),
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton.icon(
                            onPressed: fetchdata,
                            icon: const Icon(Icons.refresh_rounded),
                            label: const Text('Retry'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _HubColors.accent,
                              foregroundColor: Colors.white,
                              shape: const StadiumBorder(),
                            ),
                          ),
                        ],
                      ),
                    )
                        : Column(
                      children: [
                        for (int i = 0; i < items.length; i++) ...[
                          _AppCard(item: items[i], scale: s, onTap: () => _open(items[i])),
                          if (i != items.length - 1) SizedBox(height: 10 * s),
                        ],
                      ],
                    ),
                  ),

                  SizedBox(height: 10 * s),
                  const Spacer(flex: 3),
                  Center(
                    child: Text(
                      version.isEmpty ? '' : 'Version: $version',
                      style: GoogleFonts.poppins(fontSize: 12.5 * fs, color: _HubColors.subtitle),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

/// One row card: icon tile, title, subtitle, chevron.
/// [scale] (0.75 – 1.0) shrinks the card so all apps fit on one screen.
class _AppCard extends StatelessWidget {
  final _HubItem item;
  final VoidCallback onTap;
  final double scale;

  const _AppCard({required this.item, required this.onTap, this.scale = 1.0});

  @override
  Widget build(BuildContext context) {
    final double s = scale;
    final double fs = (1 + s) / 2; // fonts shrink less than boxes

    return Material(
      color: Colors.white.withOpacity(0.9),
      borderRadius: BorderRadius.circular(18),
      elevation: 0,
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 13, vertical: 12 * s),
          child: Row(
            children: [
              Container(
                width: 62 * s,
                height: 62 * s,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(17 * s),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: item.gradient,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: item.gradient.last.withOpacity(0.35),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Transform.scale(scale: s, child: item.icon),
              ),
              SizedBox(width: 14 * s),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: GoogleFonts.poppins(
                        fontSize: 16.5 * fs,
                        fontWeight: FontWeight.w700,
                        color: _HubColors.title,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      item.subtitle,
                      style: GoogleFonts.poppins(
                        fontSize: 13 * fs,
                        color: _HubColors.subtitle,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 32 * s,
                height: 32 * s,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFEAF6EC),
                  border: Border.all(color: const Color(0xFFBFE3C5)),
                ),
                child: Icon(Icons.chevron_right_rounded, color: _HubColors.accent, size: 22 * s),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Date + live clock card. Only this small widget rebuilds every second.
class _LiveClockCard extends StatefulWidget {
  final double scale;
  const _LiveClockCard({this.scale = 1.0});

  @override
  State<_LiveClockCard> createState() => _LiveClockCardState();
}

class _LiveClockCardState extends State<_LiveClockCard> {
  late Timer _timer;
  DateTime _now = DateTime.now();

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() => _now = DateTime.now());
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const tabular = [FontFeature.tabularFigures()];
    final double s = widget.scale;
    final double fs = (1 + s) / 2; // fonts shrink less than boxes

    return Container(
      width: double.infinity,
      height: 62 * s, // fixed height: layout can never change when the time ticks
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.92),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(Icons.calendar_month_outlined, color: _HubColors.title, size: 24 * fs),
          const SizedBox(width: 10),
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                DateFormat('EEE, dd MMM yyyy').format(_now),
                maxLines: 1,
                softWrap: false,
                style: GoogleFonts.poppins(
                  fontSize: 13.5 * fs,
                  fontWeight: FontWeight.w500,
                  color: _HubColors.title,
                  fontFeatures: tabular,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(width: 1, height: 24 * s, color: Colors.black12),
          const SizedBox(width: 12),
          Icon(Icons.access_time_rounded, color: _HubColors.title, size: 24 * fs),
          const SizedBox(width: 8),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              DateFormat('hh:mm:ss a').format(_now),
              maxLines: 1,
              softWrap: false,
              style: GoogleFonts.poppins(
                fontSize: 15.5 * fs,
                fontWeight: FontWeight.w700,
                color: _HubColors.title,
                fontFeatures: tabular,
              ),
            ),
          ),
        ],
      ),
    );
  }
}