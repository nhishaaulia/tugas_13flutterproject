// import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
// import 'package:lottie/lottie.dart';
import 'package:tugas_13flutter/extension/navigation.dart';
import 'package:tugas_13flutter/bottom navigation/botnav.dart';
import 'package:tugas_13flutter/register/register_screen.dart';
import 'package:tugas_13flutter/shared%20preference/shared_preferences.dart';
import 'package:tugas_13flutter/sqflite/db_helper.dart';

class Loginscreen extends StatefulWidget {
  const Loginscreen({super.key});
  static const id = "/login";
  @override
  State<Loginscreen> createState() => _Loginscreenstate();
}

class _Loginscreenstate extends State<Loginscreen> {
  // final bool _isPasswordHidden = true;
  // final _fromKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool _obsecureText = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      backgroundColor: const Color(0xFFFF7EB6),
        title: Text("Flashcard App", style: TextStyle(color: const Color.fromARGB(255, 213, 213, 213), fontWeight: FontWeight.bold)),
        centerTitle: false,
        // leading: Icon(Icons.arrow_back_ios),
      ),

      body: SingleChildScrollView(
        child: Container(
          color: Color.fromARGB(255, 255, 237, 243), 
          padding: const EdgeInsets.all(24.0),
          child: Form(
            // key: _fromKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text(
                  "WELCOME BACK",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFEA4C89), // sesuai tema pink kamu
                    letterSpacing: 1.5,
                  ),
                ),
                ),

                SizedBox(height: 20),
              Center(
                child: Image.asset(
                  'assets/images/logo pink.jpg',
                width: 150,
                height: 150,
              ),
            ),
                
                SizedBox(height: 20),

                // Email Address
                Text(
                  "Email Address",
                  style: TextStyle(
                    fontSize: 12,
                    color: const Color.fromARGB(255, 141, 141, 141),
                  ),
                ),
                SizedBox(height: 15),

                TextFormField(
                  controller: emailController,
                  decoration: InputDecoration(
                    hintText: "Masukkan Email",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(32),
                      borderSide: BorderSide(
                        color: Color(0xFFFF7EB6),
                      ),
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                  // validator: (value) {
                  //   if (value == null || value.isEmpty) {
                  //     return "Email tidak boleh kosong";
                  //   }
                  //   if (!value.contains('@')) return "Email tidak valid";
                  //   return null;
                  // },
                ),

                SizedBox(height: 25),

                // Password
                Text(
                  "Password",
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
                SizedBox(height: 15),

                TextFormField(
                  controller: passwordController,
                  obscureText: _obsecureText,
                  decoration: InputDecoration(
                    hintText: "Masukkan Password",
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          _obsecureText = !_obsecureText;
                        });
                      },
                      icon: Icon(
                        _obsecureText ? Icons.visibility : Icons.visibility_off,
                        color: Colors.grey,
                      ),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(32),
                      borderSide: BorderSide(
                        color: Color(0xFFFF7EB6),
                      ),
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                  // validator: (value) {
                  //   if (value == null || value.isEmpty) {
                  //     return "Password tidak boleh kosong";
                  //   }
                  //   return null;
                  // },
                ),

                // Forgot Password
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    "Forgot Password?",
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFFFF7EB6),
                    ),
                  ),
                ),
                SizedBox(height: 25),

                // Login
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                       login();
                      // if (_fromKey.currentState!.validate()) {
                      //   showDialog(
                      //     context: context,
                      //     builder: (context) {
                      //       return AlertDialog(
                      //         title: Column(
                      //           mainAxisSize: MainAxisSize.min,
                      //           children: [
                      //             Text("Login Berhasil"),
                      //             Lottie.asset(
                      //               "assets/images/animations/Say hi cute baby girl.json",
                      //             ),
                      //           ],
                      //         ),
                      //         content: Text(
                      //           "Welcome Back Again",
                      //           textAlign: TextAlign.center,
                      //           style: TextStyle(fontWeight: FontWeight.bold),
                      //         ),
                      //         actions: [
                      //           TextButton(
                      //             onPressed: () {
                      //               Navigator.of(context).pop(); // tutup dialog
                      //               Navigator.pushReplacement(
                      //                 context,
                      //                 MaterialPageRoute(
                      //                   builder: (context) => MainScreen(),
                      //                 ),
                      //               );
                      //               // context.pushReplacement(MainScreen());
                      //             },
                      //             child: Text("Lanjutkan"),
                      //           ),
                      //         ],
                      //       );
                      //     },
                      //   );
                      //   // context.push(CheckboxTugas());
                      // }
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFF7EB6),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: Text(
                      "Login",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: const Color.fromARGB(255, 53, 53, 53),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 16),

                // Sign Up
                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don't have an account?",
                        
                        
                      ),
                      TextButton(
                        onPressed: () {
                          context.push(RegisterScreen());
                        },
                        child: Text(
                          "Sign Up",
                          style: TextStyle(
                            color: const Color(0xFFFF7EB6),
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                           
                          ),
                        ),
                      ),
                    ],
                  ),
                // Align(
                //   child: Text.rich(
                //     TextSpan(
                //       text: "Don’t have an account?",
                //       style: TextStyle(fontSize: 13, color: Colors.grey),
                //       children: [
                //         // TextSpan(
                //         //   text: "  Sign Up",
                //         //   style: TextStyle(
                //         //     fontWeight: FontWeight.bold,
                //         //     fontSize: 13,
                //         //     color: const Color(0xFFFF7EB6),
                //         //   ),
                //         //    recognizer: TapGestureRecognizer()
                //         //       ..onTap = () {
                //         //         Navigator.push(context, MaterialPageRoute(builder: (context) => RegisterScreen()));
                //         //       }
                //         // ),
                //       ],
                //     ),
        
                //   ),
                // ),

                SizedBox(height: 200),

              ],
            ),
              
          ),
        ),
      ),
    );
    }

    login() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Email dan Password tidak boleh kosong")),
      );
      // isLoading = false;

      return;
    }
    final userData = await DbHelper.loginUser(email, password);
    if (userData != null) {
      PreferenceHandler.saveLogin();
      context.pushReplacementNamed(MainScreen.id);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Email atau Password salah")),
      );
    }
  }
}
