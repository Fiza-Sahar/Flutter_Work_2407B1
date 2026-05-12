import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:my_firebase_app/screens/welcomeScreen.dart';

class EditNoteScreen extends StatelessWidget {
  final String docId;
  final String oldNote;
  EditNoteScreen({super.key, required this.docId, required this.oldNote});
  TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    controller.text = oldNote;
    return Scaffold(
      appBar: AppBar(title: Text("Edit Screen")),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Center(
          child: Card(
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: EdgeInsets.all(15),
              child: Column(
                children: [
                  TextField(
                    controller: controller,
                    maxLines: 4,
                    decoration: InputDecoration(
                      hintText: "Update Your note!",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),

                  SizedBox(
                    child: ElevatedButton(
                      onPressed: () async {
                        await FirebaseFirestore.instance
                            .collection("notes")
                            .doc(docId)
                            .update({"note": controller.text});

                        Get.snackbar(
                          "Updated",
                          "Note updated successfully",
                          backgroundColor: Colors.green,
                          colorText: Colors.white,
                        );

                        Get.offAll(() => WelcomeScreen(role: ""));
                      },
                      child: Text("Update Note"),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
