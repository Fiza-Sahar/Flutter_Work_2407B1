import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:my_firebase_app/screens/editNoteScreen.dart';
import 'createNoteScreen.dart';

class WelcomeScreen extends StatefulWidget {
  final String role;

  const WelcomeScreen({super.key, required this.role});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  User? userId = FirebaseAuth.instance.currentUser;

  // NEW: role variable added
  String role = "";

  @override
  void initState() {
    super.initState();

    // NEW: receiving role from widget
    role = widget.role;

    // NEW: optional role fetch from Firestore
    getUserRole();
  }

  // NEW: role fetch function (extra safety)
  Future<void> getUserRole() async {
    final doc = await FirebaseFirestore.instance
        .collection("users")
        .doc(userId?.uid)
        .get();

    if (doc.exists) {
      setState(() {
        role = doc['role'] ?? "User";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Notes"),
        centerTitle: true,
      ),

      body: StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection("notes")
            .where("userId", isEqualTo: userId?.uid)
            .snapshots(),

        builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text("Something Went Wrong"));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No Notes Found!"));
          }

          return ListView.builder(
            itemCount: snapshot.data!.docs.length,
            itemBuilder: (context, index) {
              var doc = snapshot.data!.docs[index];
              var data = doc.data() as Map<String, dynamic>;

              if (!data.containsKey('note')) {
                return const SizedBox();
              }

              var note = data['note'];

              return Card(
                child: ListTile(
                  title: Text(note),

                  // NEW: Role-based UI condition added
                  trailing: role == "Admin"
                      ? Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // NEW: Edit button (Admin only)
                            GestureDetector(
                              onTap: () {
                                Get.to(() => EditNoteScreen(
                                      docId: doc.id,
                                      oldNote: note,
                                    ));
                              },
                              child: const Icon(Icons.edit, color: Colors.blue),
                            ),

                            const SizedBox(width: 12),

                            // NEW: Delete button (Admin only)
                            GestureDetector(
                              onTap: () {
                                Get.defaultDialog(
                                  title: 'Delete Note',
                                  middleText: "Are you sure?",
                                  textCancel: "No",
                                  textConfirm: "Yes",
                                  confirmTextColor: Colors.white,
                                  onConfirm: () async {
                                    await FirebaseFirestore.instance
                                        .collection("notes")
                                        .doc(doc.id)
                                        .delete();

                                    Get.back();
                                  },
                                );
                              },
                              child: const Icon(Icons.delete, color: Colors.red),
                            ),
                          ],
                        )
                      : null, // NEW: User will see no edit/delete
                ),
              );
            },
          );
        },
      ),

      // NEW: Floating button (both Admin & User)
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.to(() => Createnotescreen());
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}