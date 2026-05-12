import 'package:firebase_auth/firebase_auth.dart';

import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:my_firebase_app/screens/signinScreen.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});
  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
TextEditingController forgetPasswordController = TextEditingController();

  @override
 
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Forgot Password Screen"),
        backgroundColor: Colors.blue,
        actions: [Icon(Icons.more_vert)],
      ),
      body: SingleChildScrollView(
        child: Container(
          child: Column(
            children: [
              Container(
                child: Image.asset(
                  'assets/images/login.jpg',
                  width: 200,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 30),
                child: TextFormField(
                  controller: forgetPasswordController,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.email),
                    hintText: 'Email',
                    labelText: "Enter your email",
                    enabledBorder: OutlineInputBorder(),
                  ),
                ),
              ),
              SizedBox(height: 10.0),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                onPressed: () async {
                  String forgotEmail = forgetPasswordController.text.trim();
                  if(forgotEmail.isEmpty){
                    Get.snackbar("Error", "Email field is required",
                    snackPosition: SnackPosition.BOTTOM);
                    return;
                  }
                  try{
                    await FirebaseAuth.instance.sendPasswordResetEmail(email: forgotEmail);
                    print("Password reset email sent!");
                    Get.off(()=> const LoginScreen());
                  } on FirebaseAuthException catch(e){
                    print("Error: $e");
                    Get.snackbar("Failed", e.message.toString(),
                    snackPosition: SnackPosition.BOTTOM);
                  }
                },
                child: Text("Forgot Password"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
