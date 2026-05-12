import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/utils.dart';

import 'package:my_firebase_app/screens/forgotPasswordScreen.dart';
import 'package:my_firebase_app/screens/signupScreen.dart';
import 'package:my_firebase_app/screens/welcomeScreen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool isHidden = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyActions: false,
        centerTitle: true,
        title: Text("Login Screen"),
        backgroundColor: Colors.blue,
        actions: [Icon(Icons.more_vert)],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(
              'assets/images/login.jpg',
              width: 200,
              height: 200,
              fit: BoxFit.cover,
            ),

            // Email Field
            Container(
              margin: EdgeInsets.symmetric(horizontal: 30),
              child: TextFormField(
                controller: emailController,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.email),
                  hintText: 'Email',
                  labelText: "Enter your email",
                  enabledBorder: OutlineInputBorder(),
                ),
              ),
            ),

            SizedBox(height: 10),

            // Password Field
            Container(
              margin: EdgeInsets.symmetric(horizontal: 30),
              child: TextFormField(
                controller: passwordController,
                obscureText: isHidden,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.lock),
                  hintText: 'Password',
                  labelText: "Enter your password",
                  enabledBorder: OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: Icon(
                      isHidden
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                    onPressed: () {
                      setState(() {
                        isHidden = !isHidden;
                      });
                    },
                  ),
                ),
              ),
            ),

            SizedBox(height: 10),

            // Login Button
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue),
              onPressed: () async {
                try {
                  // 🔹 Step 1: Login user (ADD)
                  UserCredential userCredential =
                      await FirebaseAuth.instance
                          .signInWithEmailAndPassword(
                    email: emailController.text.trim(),
                    password: passwordController.text.trim(),
                  );

                  // 🔹 Step 2: Get UID (ADD)
                  String uid = userCredential.user!.uid;

                  // 🔹 Step 3: Fetch role from Firestore (ADD)
                  DocumentSnapshot doc =
                      await FirebaseFirestore.instance
                          .collection("users")
                          .doc(uid)
                          .get();

                  // 🔹 Safety check (ADD)
                  if (!doc.exists) {
                    Get.snackbar(
                        "Error", "User data not found");
                    return;
                  }

                  String role = doc["role"]; // (ADD)

                  log("Login Successful, Role: $role");

                  // 🔹 Step 4: Navigate with role (ADD)
                  Get.offAll(
                      () => WelcomeScreen(role: role));

                } catch (e) {
                  log("Error: ${e.toString()}");

                  Get.snackbar(
                    "Login Failed",
                    e.toString(),
                    snackPosition:
                        SnackPosition.BOTTOM,
                  );
                }
              },
              child: Text("Login"),
            ),

            SizedBox(height: 10),

            // Forgot Password
            GestureDetector(
              onTap: () {
                Get.to(() => ForgotPasswordScreen());
              },
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text("Forgot Password"),
                ),
              ),
            ),

            SizedBox(height: 10),

            // Signup
            GestureDetector(
              onTap: () {
                Get.to(() => SignUpScreen());
              },
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child:
                      Text("Don't have an account Signup"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}