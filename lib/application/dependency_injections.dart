import 'package:flutterauthentication/application/services/token_service.dart';
import 'package:get_it/get_it.dart';

void registerApplicationDI()
{
  GetIt.I.registerSingleton(TokenService());
}