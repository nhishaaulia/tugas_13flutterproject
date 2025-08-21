import 'package:flutter/material.dart';
import 'package:tugas_13flutter/bottom%20navigation/botnav.dart';
import 'package:tugas_13flutter/extension/navigation.dart';
import 'package:tugas_13flutter/login/login.dart';
import 'package:tugas_13flutter/shared%20preference/shared_preferences.dart';
import 'package:tugas_13flutter/utils/picture.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  static const id = "/splash_screen";

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    isLogin();
  }

  void isLogin() async {
    bool? isLogin = await PreferenceHandler.getLogin();

    Future.delayed(Duration(seconds: 3)).then((value) async {
      print(isLogin);
      if (isLogin == true) {
        context.pushReplacementNamed(MainScreen.id);
      } else {
        context.push(Loginscreen());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          color: const Color.fromARGB(255, 255, 144, 235),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(AppImage.logo),
              SizedBox(height: 20),
              // Text("Welcome"),
            ],
          ),
        ),
      ),
    );
  }
}
