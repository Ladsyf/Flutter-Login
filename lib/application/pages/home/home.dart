import 'package:flutter/material.dart';
import 'package:flutterauthentication/application/pages/home/user_detail.dart';
import 'package:flutterauthentication/application/pages/home/user_view_model.dart';
import 'package:flutterauthentication/application/router.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    UserViewModel userViewModel = Provider.of<UserViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        actions: [
          ElevatedButton(
            onPressed: () => userViewModel.fetchUser(),
            child: Text("Get current user"),
          ),
          ElevatedButton(
            onPressed: () async {
              await userViewModel.logout();
              if (context.mounted) {
                context.goNamed(RouterNames.signin);
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text("Logged out.")));
              }
            },
            child: Text("Logout"),
          ),
        ],
      ),
      body: Center(child: UserDetail()),
    );
  }
}
