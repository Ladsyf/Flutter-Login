import 'package:flutter/material.dart';
import 'package:flutterauthentication/application/pages/login/signin_view_model.dart';
import 'package:flutterauthentication/application/router.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<StatefulWidget> createState() => LoginFormState();
}

class LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    SignInViewModel signInViewModel = Provider.of<SignInViewModel>(context);

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          RequiredTextField(
            placeholder: 'Enter your username',
            errorMessage: 'Enter your Email',
            onSave: (value) => signInViewModel.username = value,
          ),
          RequiredTextField(
            placeholder: 'Enter your password',
            errorMessage: 'Enter your password',
            onSave: (value) => signInViewModel.password = value,
            obscureText: true,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            child: SignInButton(
              formKey: _formKey,
              signInViewModel: signInViewModel,
            ),
          ),
        ],
      ),
    );
  }
}

class RequiredTextField extends StatelessWidget {
  const RequiredTextField({
    super.key,
    required this.placeholder,
    required this.errorMessage,
    required this.onSave,
    this.obscureText,
  });

  final String errorMessage;
  final String placeholder;
  final ValueSetter<String?> onSave;
  final bool? obscureText;

  @override
  Widget build(Object context) {
    return TextFormField(
      obscureText: obscureText ?? false,
      decoration: InputDecoration(hintText: placeholder),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return errorMessage;
        }
        return null;
      },
      onSaved: (value) => onSave(value),
    );
  }
}

class SignInButton extends StatelessWidget {
  const SignInButton({
    super.key,
    required this.formKey,
    required this.signInViewModel,
  });

  final GlobalKey<FormState> formKey;
  final SignInViewModel signInViewModel;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () async {
        if (!formKey.currentState!.validate()) return;

        formKey.currentState!.save();

        bool isSuccess = await signInViewModel.signIn();
        if (!context.mounted) return;
        if (isSuccess) {
          context.goNamed(RouterNames.home);
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text("Logged in.")));
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Invalid credentials, please try again."),
            ),
          );
        }
      },
      child: const Text("Sign in"),
    );
  }
}
