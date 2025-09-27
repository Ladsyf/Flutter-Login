import 'package:flutter/material.dart';
import 'package:flutterauthentication/application/services/token_service.dart';
import 'package:flutterauthentication/domain/models/user.dart';
import 'package:flutterauthentication/domain/repositories/user_repo.dart';

class UserViewModel extends ChangeNotifier {
  final UserRepo userRepo;
  final TokenService tokenService;

  UserViewModel(this.userRepo, this.tokenService);

  User? _user;

  User? get user => _user;

  Future<void> fetchUser() async {
    _user = await userRepo.get();
    notifyListeners();
  }

  Future<void> logout() async {
    _user = null;
    tokenService.deleteToken();
    notifyListeners();
  }
}
