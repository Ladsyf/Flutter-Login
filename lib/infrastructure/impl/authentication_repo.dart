import 'dart:convert';

import 'package:flutterauthentication/domain/repositories/authentication_repo.dart';
import 'package:flutterauthentication/infrastructure/http_client.dart';
import 'package:http/http.dart' as http;

class AuthenticationRepoImpl extends AuthenticationRepo
{
  @override
  Future<String> signIn(username, password) async {
    Uri uri = createUri("/user/login");

    http.Response response = await client.post(uri, 
    headers: { "Content-Type": "application/json", "credentials":"true" }, 
    body: jsonEncode({"username": username, "password": password}));

    final json = jsonDecode(response.body) as Map<String, dynamic>;

    return json["accessToken"];
  }
}