import 'package:ess/Ess_App/src/styles/app_colors.dart';
import 'package:ess/Ess_App/src/styles/text_theme.dart';
import 'package:ess/Ess_App/src/views/QMS/qms_login_view_model.dart';
import 'package:ess/Ess_App/src/views/QMS/qms_theme.dart';
import 'package:ess/Ess_App/src/views/login/Login_with_biometric.dart' show SupportState;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';
import 'package:stacked/stacked.dart';

/// Login screen of the QMS module.
/// Own design (immersive purple scene + floating card), same functionality as
/// the ESS login: see [QmsLoginViewModel] (only users with `is_qms == 1` get in).
class QmsLoginView extends StatefulWidget {
  const QmsLoginView({Key? key}) : super(key: key);

  @override
  State<QmsLoginView> createState() => _QmsLoginViewState();
}

class _QmsLoginViewState extends State<QmsLoginView>
    with SingleTickerProviderStateMixin {
  /// Logo shown on the QMS login. This is NOT the ESS logo.
  /// To use a dedicated QMS logo: add the image to assets/images/ (and
  /// pubspec.yaml) and change this one line.
  static const String _qmsLogoAsset = 'assets/images/loho.png';

  final LocalAuthentication auth = LocalAuthentication();
  SupportState supportState = SupportState.unknown;
  List<BiometricType>? availableBiometrics;

  // drives the gentle floating of the background icons
  late final AnimationController _float;

  @override
  void initState() {
    super.initState();
    _float = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);

    auth.isDeviceSupported().then((bool isSupported) {
      if (!mounted) return;
      setState(() => supportState =
      isSupported ? SupportState.supported : SupportState.unSupported);
    });
    getAvailableBiometrics();
  }

  @override
  void dispose() {
    _float.dispose();
    super.dispose();
  }

  Future<void> getAvailableBiometrics() async {
    List<BiometricType> biometricTypes = [];
    try {
      biometricTypes = await auth.getAvailableBiometrics();
    } on PlatformException catch (e) {
      print(e);
    }
    if (!mounted) return;
    setState(() => availableBiometrics = biometricTypes);
  }

  Future<void> _authenticateWithBiometrics(QmsLoginViewModel model) async {
    try {
      final authenticated = await auth.authenticate(
        localizedReason: 'Authenticate with fingerprint or Face ID',
        options: const AuthenticationOptions(
          stickyAuth: true,
          biometricOnly: true,
        ),
      );
      if (!mounted) return;
      if (authenticated) {
        model.loginWithSavedCredentials(context);
      }
    } on PlatformException catch (e) {
      print(e);
      return;
    }
  }

  // ── UI helpers ───────────────────────────────────────────────────────────
  static Widget _circle(double size, Color color) => Container(
    height: size,
    width: size,
    decoration: BoxDecoration(shape: BoxShape.circle, color: color),
  );

  /// Glass icon tile that bobs up/down slowly. [dir] = 1 or -1 (opposite phase).
  Widget _floating(IconData icon, double dir, {double size = 50}) {
    return AnimatedBuilder(
      animation: _float,
      builder: (_, child) {
        final t = Curves.easeInOut.transform(_float.value);
        return Transform.translate(
          offset: Offset(0, (t - 0.5) * 16 * dir),
          child: child,
        );
      },
      child: Container(
        height: size,
        width: size,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.12),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withOpacity(0.28)),
        ),
        child: Icon(icon, color: Colors.white.withOpacity(0.85), size: size * 0.48),
      ),
    );
  }

  InputDecoration _fieldDecoration({
    required String label,
    required String hint,
    required IconData icon,
    Widget? suffix,
  }) {
    OutlineInputBorder border(Color c, double w) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: c, width: w),
    );

    return InputDecoration(
      labelText: label,
      hintText: hint,
      labelStyle: TextStyling.text14.copyWith(color: AppColors.darkGrey),
      hintStyle: TextStyling.text14.copyWith(color: AppColors.grey),
      floatingLabelStyle: TextStyling.bold14.copyWith(color: QmsColors.mid),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      prefixIcon: Icon(icon, color: QmsColors.mid, size: 22),
      suffixIcon: suffix,
      enabledBorder: border(const Color(0xFFE3DDF5), 1.4),
      border: border(const Color(0xFFE3DDF5), 1.4),
      focusedBorder: border(QmsColors.mid, 1.8),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<QmsLoginViewModel>.reactive(
      builder: (context, model, child) => AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: Scaffold(
          backgroundColor: QmsColors.deep,
          body: Stack(
            children: [
              // ── Background scene ──────────────────────────────────────
              Positioned.fill(
                child: Container(
                  decoration:
                  const BoxDecoration(gradient: QmsColors.headerGradient),
                ),
              ),
              Positioned(
                top: -90,
                right: -80,
                child: Container(
                  height: 280,
                  width: 280,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                        color: Colors.white.withOpacity(0.14), width: 2),
                  ),
                ),
              ),
              Positioned(
                top: -40,
                right: -30,
                child: _circle(170, Colors.white.withOpacity(0.07)),
              ),
              Positioned(
                bottom: -120,
                left: -100,
                child: _circle(320, Colors.white.withOpacity(0.07)),
              ),
              Positioned(
                bottom: 160,
                right: -40,
                child: _circle(110, Colors.white.withOpacity(0.06)),
              ),
              // floating quality icons
              Positioned(
                top: 96,
                right: 26,
                child: _floating(Icons.thermostat_rounded, 1),
              ),
              Positioned(
                top: 150,
                left: 20,
                child: _floating(Icons.fact_check_outlined, -1, size: 44),
              ),
              Positioned(
                bottom: 70,
                left: 28,
                child: _floating(Icons.medication_outlined, 1, size: 46),
              ),
              Positioned(
                bottom: 40,
                right: 34,
                child: _floating(Icons.folder_open_rounded, -1),
              ),

              // ── Content ───────────────────────────────────────────────
              SafeArea(
                child: LayoutBuilder(
                  builder: (context, c) => SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minHeight: c.maxHeight),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 22),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const SizedBox(height: 56),

                            // card (slides up + fades in once)
                            TweenAnimationBuilder<double>(
                              tween: Tween<double>(begin: 0, end: 1),
                              duration: const Duration(milliseconds: 700),
                              curve: Curves.easeOutCubic,
                              builder: (context, v, child) => Opacity(
                                opacity: v,
                                child: Transform.translate(
                                  offset: Offset(0, 36 * (1 - v)),
                                  child: child,
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.only(top: 42),
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  alignment: Alignment.topCenter,
                                  children: [
                                    // the card
                                    Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.fromLTRB(
                                          22, 62, 22, 24),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(32),
                                        boxShadow: [
                                          BoxShadow(
                                            color: QmsColors.deep
                                                .withOpacity(0.45),
                                            blurRadius: 40,
                                            offset: const Offset(0, 22),
                                          ),
                                        ],
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                        children: [
                                          Text(
                                            'Welcome Back',
                                            textAlign: TextAlign.center,
                                            style: TextStyling.bold22.copyWith(
                                                color: QmsColors.deep),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            'Sign in to your QMS workspace',
                                            textAlign: TextAlign.center,
                                            style: TextStyling.text14.copyWith(
                                                color: AppColors.darkGrey),
                                          ),
                                          const SizedBox(height: 24),

                                          // Email
                                          TextField(
                                            controller: model.email,
                                            keyboardType:
                                            TextInputType.emailAddress,
                                            autocorrect: false,
                                            onChanged: (_) => model
                                                .checkButtonValidate(context),
                                            style: TextStyling.text14.copyWith(
                                                color: AppColors.black),
                                            decoration: _fieldDecoration(
                                              label: 'Email address',
                                              hint: 'your@email.com',
                                              icon: Icons.mail_outline_rounded,
                                            ),
                                          ),
                                          const SizedBox(height: 14),

                                          // Password
                                          TextField(
                                            controller: model.password,
                                            obscureText: !model.isShowPassword,
                                            onChanged: (_) => model
                                                .checkButtonValidate(context),
                                            style: TextStyling.text14.copyWith(
                                                color: AppColors.black),
                                            decoration: _fieldDecoration(
                                              label: 'Password',
                                              hint: '••••••••',
                                              icon: Icons.lock_outline_rounded,
                                              suffix: IconButton(
                                                onPressed: model
                                                    .togglePasswordVisibility,
                                                icon: Icon(
                                                  model.isShowPassword
                                                      ? Icons
                                                      .visibility_outlined
                                                      : Icons
                                                      .visibility_off_outlined,
                                                  color: QmsColors.mid,
                                                  size: 20,
                                                ),
                                              ),
                                            ),
                                          ),

                                          // Touch ID toggle (same condition as before)
                                          if (model.checktabledata == false) ...[
                                            const SizedBox(height: 14),
                                            Container(
                                              padding:
                                              const EdgeInsets.fromLTRB(
                                                  14, 4, 6, 4),
                                              decoration: BoxDecoration(
                                                color: QmsColors.bg,
                                                borderRadius:
                                                BorderRadius.circular(14),
                                              ),
                                              child: Row(
                                                children: [
                                                  const Icon(Icons.fingerprint,
                                                      color: QmsColors.mid,
                                                      size: 22),
                                                  const SizedBox(width: 10),
                                                  Expanded(
                                                    child: Text(
                                                      'Enable Touch ID',
                                                      style: TextStyling.text14
                                                          .copyWith(
                                                          color: AppColors
                                                              .darkGrey),
                                                    ),
                                                  ),
                                                  Switch(
                                                    value: model.isSwitched,
                                                    onChanged:
                                                    model.setSwitched,
                                                    activeColor: QmsColors.mid,
                                                    inactiveThumbColor:
                                                    AppColors.grey,
                                                    inactiveTrackColor:
                                                    AppColors.lightGrey,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],

                                          const SizedBox(height: 22),

                                          // Sign In (+ Touch ID button when available)
                                          Row(
                                            children: [
                                              Expanded(
                                                child: _SignInButton(
                                                  enabled:
                                                  model.isSignInButtonEnable &&
                                                      !model.isBusy,
                                                  busy: model.isBusy,
                                                  onTap: () =>
                                                      model.onLogIn(context),
                                                ),
                                              ),
                                              if (model.checktabledata ==
                                                  true) ...[
                                                const SizedBox(width: 12),
                                                InkWell(
                                                  onTap: () =>
                                                      _authenticateWithBiometrics(
                                                          model),
                                                  borderRadius:
                                                  BorderRadius.circular(18),
                                                  child: Container(
                                                    height: 56,
                                                    width: 56,
                                                    decoration: BoxDecoration(
                                                      color: QmsColors.bg,
                                                      borderRadius:
                                                      BorderRadius.circular(
                                                          18),
                                                      border: Border.all(
                                                          color: QmsColors.mid
                                                              .withOpacity(0.4),
                                                          width: 1.4),
                                                    ),
                                                    child: const Icon(
                                                        Icons.fingerprint,
                                                        color: QmsColors.mid,
                                                        size: 30),
                                                  ),
                                                ),
                                              ],
                                            ],
                                          ),
                                          if (model.checktabledata == true) ...[
                                            const SizedBox(height: 12),
                                            Text(
                                              'Tap the fingerprint for quick sign in',
                                              textAlign: TextAlign.center,
                                              style: TextStyling.caption,
                                            ),
                                          ],
                                        ],
                                      ),
                                    ),

                                    // logo card overlapping the top edge
                                    Positioned(
                                      top: -42,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 22, vertical: 12),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                          BorderRadius.circular(22),
                                          border: Border.all(
                                              color: const Color(0xFFE3DDF5)),
                                          boxShadow: [
                                            BoxShadow(
                                              color: QmsColors.deep
                                                  .withOpacity(0.25),
                                              blurRadius: 18,
                                              offset: const Offset(0, 8),
                                            ),
                                          ],
                                        ),
                                        child: Image.asset(
                                          _qmsLogoAsset,
                                          height: 46,
                                          fit: BoxFit.contain,
                                          errorBuilder: (_, __, ___) => Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              const Icon(
                                                  Icons
                                                      .assignment_turned_in_outlined,
                                                  color: QmsColors.mid,
                                                  size: 28),
                                              const SizedBox(width: 8),
                                              Text(
                                                'QMS',
                                                style: TextStyling.bold22
                                                    .copyWith(
                                                    color: QmsColors.mid),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            const SizedBox(height: 22),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.verified_user_outlined,
                                    size: 15,
                                    color: Colors.white.withOpacity(0.85)),
                                const SizedBox(width: 6),
                                Text(
                                  'Authorized QMS users only',
                                  style: TextStyling.caption.copyWith(
                                      color: Colors.white.withOpacity(0.85)),
                                ),
                              ],
                            ),
                            const SizedBox(height: 24),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // ── Back button (always on top) ───────────────────────────
              SafeArea(
                child: Align(
                  alignment: Alignment.topLeft,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 12, 0, 0),
                    child: InkWell(
                      onTap: () => Navigator.of(context).pop(),
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        height: 44,
                        width: 44,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.16),
                          borderRadius: BorderRadius.circular(14),
                          border:
                          Border.all(color: Colors.white.withOpacity(0.3)),
                        ),
                        child: const Icon(Icons.arrow_back_ios_new_rounded,
                            color: Colors.white, size: 18),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      viewModelBuilder: () => QmsLoginViewModel(),
      onModelReady: (model) => model.init(context),
    );
  }
}

/// Gradient "Sign In" button with disabled + busy states.
class _SignInButton extends StatelessWidget {
  final bool enabled;
  final bool busy;
  final VoidCallback onTap;

  const _SignInButton({
    required this.enabled,
    required this.busy,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool active = enabled || busy;
    return InkWell(
      onTap: enabled ? onTap : null,
      borderRadius: BorderRadius.circular(18),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 56,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: active
              ? QmsColors.buttonGradient
              : const LinearGradient(
            colors: [Color(0xFFD9D4EA), Color(0xFFCFC8E6)],
          ),
          boxShadow: active
              ? [
            BoxShadow(
              color: QmsColors.mid.withOpacity(0.38),
              blurRadius: 16,
              offset: const Offset(0, 8),
            ),
          ]
              : [],
        ),
        child: Center(
          child: busy
              ? const SizedBox(
            height: 24,
            width: 24,
            child: CircularProgressIndicator(
              strokeWidth: 2.6,
              color: Colors.white,
            ),
          )
              : Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Sign In',
                style: TextStyling.bold14.copyWith(
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
              const SizedBox(width: 10),
              Container(
                height: 26,
                width: 26,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.22),
                ),
                child: const Icon(Icons.arrow_forward_rounded,
                    color: Colors.white, size: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}