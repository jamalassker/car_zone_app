import 'package:car_zone/helpers/auth_states.dart';
import 'package:car_zone/helpers/firebase_auth.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:car_zone/helpers/alert_dialoge_helper.dart';
import 'package:car_zone/helpers/brands_cubit.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:image_picker/image_picker.dart';



class AuthCubit extends Cubit<AuthStates> {
  AuthCubit() : super(NotAuthenticated());
  FirebaseAuthHelper? _authHelper = FirebaseAuthHelper.getInstance;
  FirebaseAuthHelper? get authHelper => _authHelper;
  login() {}
  register({
    required String name,
    required String email,
    required String password,
  }) async {
    emit(Authenticating());
    bool? isCreated = await authHelper?.registerbyUserandEmail(
      email: email,
      password: password,
      name: name,
    );
    isCreated == true ? emit(Authenticated()) : emit(NotAuthenticated());
  }

  Future<UserCredential> signInWithGoogle() async {
    await GoogleSignIn.instance.initialize(
      serverClientId:
          "172313985998-lvt0tebe81f06gpq3s4puph9485h9mh2.apps.googleusercontent.com",
    );

    final GoogleSignInAccount? googleUser = await GoogleSignIn.instance
        .authenticate();

    final GoogleSignInAuthentication? googleAuth = googleUser?.authentication;

    final credential = GoogleAuthProvider.credential(
      idToken: googleAuth?.idToken,
    );

    return await FirebaseAuth.instance.signInWithCredential(credential);
  }

  updateUserProfile({required String name,required String email,required String password}){
    Dio dio=Dio();
    
  }

}
