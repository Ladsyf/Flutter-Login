import 'dart:async';

import 'package:http_interceptor/http_interceptor.dart';

class ErrorInterceptor implements InterceptorContract
{
  @override
  FutureOr<BaseRequest> interceptRequest({required BaseRequest request}) {
    return request;
  }

  @override
  FutureOr<BaseResponse> interceptResponse({required BaseResponse response}) async {
    if (response.statusCode >= 300)
    {
      // display error message;
      print("Failed to call api: Code: ${response.statusCode}");
      throw Exception(response.reasonPhrase);
    }
    return response;
  }

  @override
  FutureOr<bool> shouldInterceptRequest() {
    return false;
  }

  @override
  FutureOr<bool> shouldInterceptResponse() {
    return true;
  }
  
}