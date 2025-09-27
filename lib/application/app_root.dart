import 'package:flutter/material.dart';
import 'package:flutterauthentication/application/pages/login/signin_view_model.dart';
import 'package:flutterauthentication/application/pages/home/user_view_model.dart';
import 'package:flutterauthentication/application/router.dart';
import 'package:get_it/get_it.dart';
import 'package:provider/provider.dart';

class AppRoot extends StatelessWidget {
  const AppRoot({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => SignInViewModel(GetIt.I(), GetIt.I()),
        ),
        ChangeNotifierProvider(
          create: (_) => UserViewModel(GetIt.I(), GetIt.I()),
        ),
      ],
      child: MaterialApp.router(
        routerConfig: router,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent, surface: Colors.white70),
          brightness: Brightness.light,
        ),
      ),
    );
  }
}
