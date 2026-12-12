import 'package:ess/Ess_App/src/base/utils/constants.dart';
import 'package:ess/Ess_App/src/services/local/base/auth_view_model.dart';
import 'package:ess/Ess_App/src/services/remote/base/api_view_model.dart';
import 'package:ess/Ess_App/src/views/QMS/qms_dashboard_view.dart';
import 'package:ess/Ess_App/src/views/login/local/local_db.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

/// View model of the QMS login screen.
///
/// Same mechanism as the ESS login (same login API, same "remember me /
/// Touch ID" storage) with one extra rule: only users whose `is_qms == 1`
/// may sign in. Everybody else is rejected and no session is stored.
class QmsLoginViewModel extends ReactiveViewModel with ApiViewModel, AuthViewModel {
  bool isSignInButtonEnable = false;
  bool isShowPassword = false;
  bool isSwitched = false;
  bool? checktabledata;
  final dbHelper = DatabaseHelpe();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();

  // ── init ────────────────────────────────────────────────────────────────
  void init(BuildContext context) {
    checktable();
  }

  Future<void> checktable() async {
    checktabledata = await dbHelper.checkTable();
    notifyListeners();
  }

  // ── UI helpers ──────────────────────────────────────────────────────────
  void togglePasswordVisibility() {
    isShowPassword = !isShowPassword;
    notifyListeners();
  }

  void setSwitched(bool value) {
    isSwitched = value;
    notifyListeners();
  }

  checkButtonValidate(BuildContext context) {
    if (RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
        .hasMatch(email.value.text)) {
      isSignInButtonEnable = password.value.text.length > 3;
    } else {
      isSignInButtonEnable = false;
    }
    notifyListeners();
  }

  // ── Sign in with typed email / password ─────────────────────────────────
  onLogIn(BuildContext context) async {
    final String mail = email.value.text.trim();
    final String pass = password.value.text.trim();
    await _signIn(context, mail, pass, saveCredentials: isSwitched);
  }

  // ── Sign in with the credentials saved for Touch ID ─────────────────────
  Future<void> loginWithSavedCredentials(BuildContext context) async {
    final saved = await dbHelper.getUser();
    if (saved == null) {
      Constants.customErrorSnack(context, "No saved login found");
      return;
    }
    await _signIn(context, saved['email'], saved['password']);
  }

  // ── Shared sign-in flow ─────────────────────────────────────────────────
  Future<void> _signIn(
      BuildContext context,
      String mail,
      String pass, {
        bool saveCredentials = false,
      }) async {
    var response = await runBusyFuture(apiService.login(context, mail, pass));

    response.when(success: (data) async {
      // wrong credentials -> message comes from the server
      if (data.email == null) {
        Constants.customErrorSnack(context, data.loginMsg.toString());
        return;
      }

      // valid ESS user but QMS is not allowed -> deny, store nothing
      if (data.is_qms != 1) {
        Constants.customErrorSnack(context, "You don't have access to QMS");
        return;
      }

      // allowed
      authService.user = data;
      if (saveCredentials) {
        await dbHelper.insertUser(mail, pass);
      }
      email.clear();
      password.clear();

      Constants.customSuccessSnack(context, "Welcome ${data.userName}");
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const QmsDashboardView()),
      );
    }, failure: (error) {
      Constants.customErrorSnack(context, error.toString());
    });
  }

  @override
  List<ReactiveServiceMixin> get reactiveServices => [];
}