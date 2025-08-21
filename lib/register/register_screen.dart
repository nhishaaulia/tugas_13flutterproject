import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:tugas_13flutter/bottom%20navigation/botnav.dart';
import 'package:tugas_13flutter/login/login.dart';
import 'package:tugas_13flutter/model/model.dart';
import 'package:tugas_13flutter/sqflite/db_helper.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  static const id = "/register";

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  // final TextEditingController confrimController = TextEditingController();
  bool _isPasswordHidden = true;
  bool isLoading = false;
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 255, 237, 243),  
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF7EB6),  
        title: Text(""),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                SizedBox(
                  height: 30,
                  width: double.infinity,
                  child: Text(
                    "Getting Started",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
                  ),
                ),
                SizedBox(
                  height: 30,
                  width: double.infinity,
                  child: Text(
                    "Seems you are new here.",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
                  ),
                ),
                SizedBox(
                  height: 30,
                  width: double.infinity,
                  child: Text(
                    "Let's set up your profile^^",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
                  ),
                ),
                SizedBox(height: 20),

                SizedBox(width: double.infinity, child: Text("Full Name", style: TextStyle(fontWeight: FontWeight.w200),)),
                SizedBox(height: 10),
                TextFormField(
                  controller: nameController,
                  decoration: InputDecoration(
                    hintText: 'Nhisha Aulia',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: Text(
                    "Email Address",
                    style: TextStyle(fontWeight: FontWeight.w200),
                  ),
                ),
                SizedBox(height: 10),
                TextFormField(
                  controller: emailController,
                  decoration: InputDecoration(
                    hintText: 'email@example.com',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  // validator: (value) {
                  //   if (value == null || value.isEmpty) {
                  //     return "Email wajib diisi";
                  //   }
                  //   if (!value.contains("@")) {
                  //     return "Email tidak valid";
                  //   }
                  //   return null;
                  // },
                ),

                SizedBox(height: 10),

                SizedBox(
                  width: double.infinity,
                  child: Text(
                    "Password",
                    style: TextStyle(fontWeight: FontWeight.w200),
                  ),
                ),

                SizedBox(height: 10),

                TextFormField(
                  controller: passwordController,
                  obscureText: _isPasswordHidden,
                  decoration: InputDecoration(
                    hintText: 'Password',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isPasswordHidden ? Icons.visibility_off : Icons.visibility,
                      ),
                      onPressed: () {
                        setState(() {
                          _isPasswordHidden = !_isPasswordHidden;
                        });
                      },
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Password tidak boleh kosong";
                    }
                    return null;
                  },
                ),

                // SizedBox(height: 10),
                // SizedBox(
                //   width: double.infinity,
                //   child: Text(
                //     "Confirm Password",
                //     style: TextStyle(fontWeight: FontWeight.w200),
                //   ),
                // ),
                // SizedBox(height: 10),
                // TextFormField(
                //   controller: confrimController,
                //   obscureText: _isPasswordHidden,
                //   decoration: InputDecoration(
                //     hintText: 'Confirm Password',
                //     border: OutlineInputBorder(
                //       borderRadius: BorderRadius.circular(25),
                //     ),
                //     suffixIcon: IconButton(
                //       icon: Icon(
                //         _isPasswordHidden ? Icons.visibility_off : Icons.visibility,
                //       ),
                //       onPressed: () {
                //         setState(() {
                //           _isPasswordHidden = !_isPasswordHidden;
                //         });
                //       },
                //     ),
                //   ),
                //   validator: (value) {
                //     if (value == null || value.isEmpty) {
                //       return "Konfirmasi password wajib diisi";
                //     }
                //     if (value != passwordController.text) {
                //       return "Password tidak sama";
                //     }
                //     return null;
                //   },
                // ),

                SizedBox(height: 20),

                SizedBox(
                  height: 50,
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ButtonStyle(
                      backgroundColor: MaterialStateProperty.all<Color>(
                        const Color(0xFFFF7EB6),
                      ),
                    ),
                    onPressed: () {
                      registerUser();
                      // if (_formKey.currentState!.validate()) {
                      //   // TAMPILKAN DIALOG BERHASIL
                      //   showDialog(
                      //     context: context,
                      //     builder: (BuildContext context) {
                      //       return AlertDialog(
                      //         title: Text("Registrasi Berhasil"),
                      //         content: Column(
                      //           mainAxisSize: MainAxisSize.min,
                      //           children: [
                      //             SizedBox(height: 50),
                      //             Lottie.asset(
                      //               "assets/images/animations/Success.json",
                      //               width: 90,
                      //               height: 100,
                      //               fit: BoxFit.cover,
                      //             ),
                      //           ],
                      //         ),
                      //         actions: [
                      //           TextButton(
                      //             onPressed: () {
                      //               registerUser();
                      //               // Navigator.push(
                      //               //   context,
                      //               //   MaterialPageRoute(
                      //               //     builder: (context) => const Loginscreen(),
                      //               //   ),
                      //               // );
                      //             },
                      //             child: Text("OK"),
                      //           ),
                      //         ],
                      //       );
                      //     },
                      //   );
                      // }
                    },
                    child: Text(
                      "Register",
                      style: TextStyle(
                        color: const Color.fromARGB(255, 33, 33, 33), fontSize: 17
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }

void registerUser() async {
    isLoading = true;
    setState(() {});
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    final name = nameController.text.trim();
    if (email.isEmpty || password.isEmpty || name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Email, Password, dan Nama tidak boleh kosong"),
        ),
      );
      isLoading = false;

      return;
    }
    final user = User(email: email, password: password, name: name);
    await DbHelper.registerUser(user);
    Future.delayed(const Duration(seconds: 1)).then((value) {
      isLoading = false;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Pendaftaran berhasil")));
    });
    setState(() {});
    isLoading = false;
  }
}
