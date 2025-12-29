import 'package:car_zone/helpers/alert_dialoge_helper.dart';
import 'package:car_zone/helpers/auth_cubit.dart';
import 'package:car_zone/helpers/brands_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import 'package:image_picker/image_picker.dart';

import '../screens/auth_screen.dart';
import 'custom_button.dart';
import 'custom_text_field.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  static String man = "Hello";

  @override
  State<Login> createState() => _RegisterState();
}

class _RegisterState extends State<Login> {
  String? name;
  String? email;
  String? password;
  XFile? userImage;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<BrandsCubit>();
    return Form(
      autovalidateMode: AutovalidateMode.onUserInteraction,
      key: _formKey,

      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomTextField(
            label: "Enter your email",

            keyboardType: TextInputType.emailAddress,
            hintText: 'Email',
            icon: Icons.email,
            onChanged: (value) {
              email = value ?? 'jamal@gmail.com';
            },
          ),
          SizedBox(height: 16),
          CustomTextField(
            label: "Enter your password",
            hintText: "Password",
            icon: Icons.lock,
            isObSecure: true,
            onChanged: (value) {
              password = value ?? '1234567';
            },
          ),
          SizedBox(height: 20),
          SizedBox(height: 20),
          CustomButton(
            buttonText: 'LogIn',
            onSave: () async {
              if (_formKey.currentState!.validate()) {
                CircularProgressIndicator();
                //   If the form is valid, display a snackbar.
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('جاري تسجيل الدخول......')),
                );
              }

              dynamic ok = await cubit
                  .loginUser(email: 'jamal1@gmail.com', password: '1234567')
                  .then((value) {
                    final box = GetStorage();
                    if (box.read('user_id') != null)
                      print("USER ID IS AVAILABLE : ${box.read("user_id")}");

                    Navigator.pushNamed(context, "main");
                    return "";
                  });
            },
          ),
          SizedBox(height: 8),
          ElevatedButton(
            onPressed: () async {
              AlertDialogHelper alert = AlertDialogHelper.getInstance!;

              try {
                final box = GetStorage();
                final user = await AuthCubit().signInWithGoogle();
                if (user.user?.email != null) {
                  box.remove('user_email');

                  box.write('user_email', user.user?.email);
                  box.write('user_id', user.user?.uid);
                }
                Navigator.pushNamed(context, "main");
                setState(() {});
              } catch (e) {
                await alert.showDeleteDialog(
                  context,
                  alertMessage: "فشل تسجيل الدخول! ${e.toString()}",
                  alertTitle: "تنبية",
                  isDelete: false,
                );
                return;
              }
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Image.asset("assets/images/google.png", width: 30),
                Text(
                  "Login with Google",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 20),
          Padding(
            padding: EdgeInsets.only(top: 4.0),
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (ctx) => AuthScreen(authType: 1)),
                );
              },
              child: Center(
                child: Text(
                  "Not Yet Have Account? Register here",
                  style: TextStyle(color: Colors.blue),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
