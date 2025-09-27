import 'package:flutterauthentication/application/pages/home/home.dart';
import 'package:flutterauthentication/application/pages/login/login.dart';
import 'package:flutterauthentication/application/services/token_service.dart';
import 'package:go_router/go_router.dart';

class RouterNames {
  static const String home = "homePage";
  static const String signin = "signinPage";
}

final router = GoRouter(
  initialLocation: "/",
  routes: [
    GoRoute(
      name: RouterNames.signin,
      path: "/signin",
      builder: (context, state) => Login(),
    ),
    GoRoute(
      name: RouterNames.home,
      path: "/",
      builder: (context, state) => Home(),
    ),
  ],
  redirect: (context, state) async {
    final token = await TokenService().getToken();

    if (token == null && state.name != RouterNames.signin) {
      return '/signin';
    }

    if (token != null && state.name == RouterNames.signin)
    {
      return "/";
    }

    return null;
  },
);
