import 'dart:async';

import 'package:flutterauthentication/application/services/token_service.dart';
import 'package:http/http.dart' as http;
import 'package:http_interceptor/http_interceptor.dart';

class AuthInterceptor implements InterceptorContract {
  TokenService tokenService = new TokenService();

  @override
  FutureOr<http.BaseRequest> interceptRequest({
    required http.BaseRequest request,
  }) async {
    final authToken = await TokenService().getToken();
    request.headers['Authorization'] = 'Bearer $authToken';
    request.headers['Content-Type'] = 'application/json';
    return request;
  }

  @override
  FutureOr<http.BaseResponse> interceptResponse({
    required http.BaseResponse response,
  }) {
    return response;
  }

  @override
  FutureOr<bool> shouldInterceptRequest() async {
    String? token = await tokenService.getToken();

    bool hasToken = token != null && token.isNotEmpty;

    return hasToken;
  }

  @override
  FutureOr<bool> shouldInterceptResponse() {
    return false;
  }
}