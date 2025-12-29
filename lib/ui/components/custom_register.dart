import 'dart:math';

import 'package:car_zone/helpers/brands_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import 'package:image_picker/image_picker.dart';

import '../screens/auth_screen.dart';
import 'custom_button.dart';
import 'custom_text_field.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  late String name;
  late String email;
  late String password;
  late String phone;

  XFile? userImage;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController passwordController = TextEditingController();

  double passwordStrength = 0;
  String passwordHint = "";

  void checkPassword(String value) {
    double strength = 0;

    if (value.length >= 8) strength += 0.25;
    if (RegExp(r'[A-Z]').hasMatch(value)) strength += 0.25;
    if (RegExp(r'[0-9]').hasMatch(value)) strength += 0.25;
    if (RegExp(r'[!@#\$%^&*(),.?":{}|<>]').hasMatch(value)) {
      strength += 0.25;
    }

    setState(() {
      passwordStrength = strength;
      if (strength < 0.5) {
        passwordHint = "كلمة المرور ضعيفة";
      } else if (strength < 0.75) {
        passwordHint = "كلمة المرور متوسطة";
      } else {
        passwordHint = "كلمة المرور قوية 🔐";
      }
    });
  }

  String generateStrongPassword() {
    const chars = 'AaBbCcDdEeFfGgHh1234567890!@#%^&*';
    final random = Random();
    return List.generate(12, (_) => chars[random.nextInt(chars.length)]).join();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<BrandsCubit>();
    final box = GetStorage();

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: SingleChildScrollView(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// ---------------- NAME ----------------
              CustomTextField(
                label: "Enter your Name",
                hintText: "Name",
                icon: Icons.person,
                autofillHints: const [AutofillHints.name],
                textInputAction: TextInputAction.next,
                onChanged: (value) => name = value,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Name is required";
                  }
                  if (value.length < 4) {
                    return "Name must be at least 4 characters";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              /// ---------------- EMAIL ----------------
              CustomTextField(
                label: "Enter your Email",
                hintText: "Email",
                icon: Icons.email,
                keyboardType: TextInputType.emailAddress,
                autofillHints: const [AutofillHints.email],
                textInputAction: TextInputAction.next,
                onChanged: (value) => email = value,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Email is required";
                  }
                  final emailRegex = RegExp(
                    r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                  );
                  if (!emailRegex.hasMatch(value)) {
                    return "Enter a valid email";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              /// ---------------- PASSWORD ----------------
              CustomTextField(
                label: "Enter your password",
                hintText: "Password",
                icon: Icons.lock,
                isObSecure: true,
                controller: passwordController,
                autofillHints: const [AutofillHints.newPassword],
                textInputAction: TextInputAction.next,
                onChanged: (value) {
                  password = value;
                  checkPassword(value);
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Password is required";
                  }
                  if (value.length < 6) {
                    return "Password must be at least 6 characters";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 6),

              LinearProgressIndicator(
                value: passwordStrength,
                backgroundColor: Colors.grey.shade300,
                color: passwordStrength < 0.5
                    ? Colors.red
                    : passwordStrength < 0.75
                    ? Colors.orange
                    : Colors.green,
              ),

              const SizedBox(height: 4),

              Text(
                passwordHint,
                style: TextStyle(
                  color: passwordStrength < 0.5
                      ? Colors.red
                      : passwordStrength < 0.75
                      ? Colors.orange
                      : Colors.green,
                ),
              ),

              TextButton(
                onPressed: () {
                  final generated = generateStrongPassword();
                  passwordController.text = generated;
                  password = generated;
                  checkPassword(generated);
                },
                child: const Text("اقتراح كلمة مرور قوية"),
              ),

              const SizedBox(height: 16),

              /// ---------------- PHONE ----------------
              CustomTextField(
                label: "Enter your phone",
                hintText: "Phone",
                icon: Icons.phone,
                keyboardType: TextInputType.phone,
                autofillHints: const [AutofillHints.telephoneNumber],
                textInputAction: TextInputAction.done,
                onChanged: (value) => phone = value,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Phone number is required";
                  }
                  if (value.length < 7) {
                    return "Enter a valid phone number";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 12),

              /// ---------------- AVATAR ----------------
              const Text(
                "Avatar",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),

              const SizedBox(height: 10),

              InkWell(
                onTap: () async {
                  final picker = ImagePicker();
                  final image = await picker.pickImage(
                    source: ImageSource.gallery,
                  );
                  if (image != null) {
                    setState(() => userImage = image);
                    box.write("user_image", image.path);
                  }
                },
                child: Container(
                  padding: const EdgeInsets.all(2),
                  width: 100,
                  height: 95,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.grey, width: 2),
                  ),
                  child: const Icon(Icons.person, color: Colors.grey, size: 60),
                ),
              ),

              const SizedBox(height: 20),

              /// ---------------- REGISTER BUTTON ----------------
              CustomButton(
                buttonText: 'Register',
                onSave: () async {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('جاري تسجيلك......')),
                    );

                    final success = await cubit.registerUser(
                      name: name,
                      email: email,
                      password: password,
                    );

                    if (!mounted) return;

                    if (success) {
                      Navigator.pushNamed(context, 'main');
                    }
                  }
                },
              ),

              const SizedBox(height: 20),

              /// ---------------- LOGIN LINK ----------------
              Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (ctx) => AuthScreen(authType: 0),
                      ),
                    );
                  },
                  child: const Center(
                    child: Text(
                      "Already Have Account? Login here",
                      style: TextStyle(color: Colors.blue),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
