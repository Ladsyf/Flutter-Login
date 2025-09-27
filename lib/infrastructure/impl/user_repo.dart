import 'dart:convert';

import 'package:flutterauthentication/domain/models/user.dart';
import 'package:flutterauthentication/domain/repositories/user_repo.dart';
import 'package:http/http.dart' as http;

import '../http_client.dart';

class UserRepoImpl extends UserRepo {
  @override
  Future<User> get() async {
    Uri uri = createUri("/users/me");

    http.Response response = await client.get(uri);

    final userMap = jsonDecode(response.body) as Map<String, dynamic>;
    return User.fromJson(userMap);
  }
}
