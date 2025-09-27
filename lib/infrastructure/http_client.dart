import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutterauthentication/infrastructure/interceptors/auth_interceptor.dart';
import 'package:flutterauthentication/infrastructure/interceptors/error_interceptor.dart';
import 'package:http_interceptor/http_interceptor.dart';

final client = InterceptedClient.build(interceptors: [AuthInterceptor(), ErrorInterceptor()]);

Uri createUri(String path)
{
  String baseUrl = dotenv.env["API_BASE_URL"] ?? "";
  return Uri.https(baseUrl, path);
}