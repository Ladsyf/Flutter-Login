import 'package:flutterauthentication/domain/models/user.dart';

abstract class UserRepo
{
  Future<User> get();
}