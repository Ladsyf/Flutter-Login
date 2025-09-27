import 'package:flutterauthentication/domain/repositories/authentication_repo.dart';
import 'package:flutterauthentication/domain/repositories/user_repo.dart';
import 'package:flutterauthentication/infrastructure/impl/authentication_repo.dart';
import 'package:flutterauthentication/infrastructure/impl/user_repo.dart';
import 'package:get_it/get_it.dart';

void registerInfraDI()
{
  GetIt.I.registerLazySingleton<AuthenticationRepo>(() => AuthenticationRepoImpl());
  GetIt.I.registerLazySingleton<UserRepo>(() => UserRepoImpl());
}