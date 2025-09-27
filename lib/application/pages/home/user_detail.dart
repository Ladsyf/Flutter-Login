import 'package:flutter/material.dart';
import 'package:flutterauthentication/application/pages/home/user_view_model.dart';
import 'package:provider/provider.dart';

class UserDetail extends StatelessWidget {
  const UserDetail({super.key});

  @override
  Widget build(BuildContext context) {
    UserViewModel userViewModel = Provider.of<UserViewModel>(context);
    if (userViewModel.user == null) return Text("Click get current user");
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Username: ${userViewModel.user!.username}"),
          Text("Email: ${userViewModel.user!.email}"),
          Text("FirstName: ${userViewModel.user!.firstName}"),
          Text("LastName: ${userViewModel.user!.lastName}"),
        ],
      ),
    );
  }
}
