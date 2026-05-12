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

  String role = "";

  @override
  void initState() {
    super.initState();
    role = widget.role;
    getUserRole();
  }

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
      appBar: AppBar(title: const Text("My Notes"), centerTitle: true),

      // ✅ READ DATA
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
            padding: EdgeInsets.all(10),
            itemCount: snapshot.data!.docs.length,
            itemBuilder: (context, index) {
              var doc = snapshot.data!.docs[index];
              var data = doc.data() as Map<String, dynamic>;

              if (!data.containsKey('note')) {
                return const SizedBox();
              }

              return Card(
                margin: EdgeInsets.symmetric(vertical: 8),
                child: ListTile(
                  // ✅ UPDATED UI (TEXT + IMAGE)
                  title: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // NOTE
                      Text(data['note'], style: TextStyle(fontSize: 16)),

                      SizedBox(height: 8),

                      // ✅ IMAGE SHOW
                      if (data['image'] != null && data['image'] != "")
                        ClipRRect(
                          // ✅ NEW (rounded image)
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(
                            data['image'],
                            height: 150,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                    ],
                  ),

                  // ✅ EDIT + DELETE (Admin only)
                  trailing: role == "Admin"
                      ? Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // ✏️ EDIT
                            GestureDetector(
                              onTap: () {
                                var note = data['note'];
                                var image = data['image']; // ✅ NEW

                                Get.to(
                                  () => EditNoteScreen(
                                    docId: doc.id,
                                    oldNote: note,
                                    oldImageUrl: image, // ✅ NEW
                                  ),
                                );
                              },
                              child: Icon(Icons.edit, color: Colors.blue),
                            ),

                            SizedBox(width: 12),

                            // 🗑 DELETE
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
                              child: Icon(Icons.delete, color: Colors.red),
                            ),
                          ],
                        )
                      : null,
                ),
              );
            },
          );
        },
      ),

      // ✅ ADD NOTE BUTTON
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.to(() => const Createnotescreen());
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
