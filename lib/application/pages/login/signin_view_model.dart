import 'package:flutter/widgets.dart';
import 'package:flutterauthentication/application/services/token_service.dart';
import 'package:flutterauthentication/domain/repositories/authentication_repo.dart';

class SignInViewModel extends ChangeNotifier {
  final AuthenticationRepo authenticationRepo;
  final TokenService tokenService;

  SignInViewModel(this.authenticationRepo, this.tokenService);

  String? username;
  String? password;

  bool _loading = false;

  bool get loading => _loading;

  bool get isValid =>
      username != null &&
      username!.isNotEmpty &&
      password != null &&
      password!.isNotEmpty;

  Future<bool> signIn() async {
    if (_loading || !isValid) return false;

    try {
      _loading = true;
      notifyListeners();

      String token = await authenticationRepo.signIn(username, password);

      await tokenService.saveToken(token);
    } catch (e) {
      print(e);
      return false;
    } finally {
      _loading = false;
      notifyListeners();
    }

    return true;
  }
}
