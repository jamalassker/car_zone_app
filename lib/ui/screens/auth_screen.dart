import 'package:car_zone/ui/components/custom_register.dart';
import 'package:flutter/material.dart';

import '../components/custom_login.dart';

class AuthScreen extends StatelessWidget {
  int authType;

  AuthScreen({super.key, required this.authType});

  @override
  Widget build(BuildContext context) {
    late String email;
    late String password;
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Directionality(
      textDirection: TextDirection.ltr,
      child: SafeArea(
        child: Scaffold(
          backgroundColor: isDark ? Colors.black : Colors.blueGrey.shade100,
          resizeToAvoidBottomInset: false,
          appBar: AppBar(
            title: authType == 1
                ? Center(child: Text("Register Screen"))
                : Center(child: Text("Login Screen")),
          ),
          body: Container(
            padding: EdgeInsets.symmetric(
              horizontal: 16,
              vertical: MediaQuery.sizeOf(context).height / 20,
            ),
            child: authType == 1 ? Register() : Login(),
          ),
        ),
      ),
    );
  }
}
