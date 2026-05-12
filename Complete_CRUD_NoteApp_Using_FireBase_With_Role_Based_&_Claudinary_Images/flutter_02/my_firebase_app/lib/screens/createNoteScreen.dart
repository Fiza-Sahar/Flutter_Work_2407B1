import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Createnotescreen extends StatefulWidget {
  const Createnotescreen({super.key});

  @override
  State<Createnotescreen> createState() => _CreatenotescreenState();
}

class _CreatenotescreenState extends State<Createnotescreen> {
  TextEditingController noteController = new TextEditingController();
  User?userId = FirebaseAuth.instance.currentUser;


  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Create Note"),),
      body: Container(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: noteController,
              decoration: const InputDecoration(
                hintText: "Enter note",
                border: OutlineInputBorder()
              ),
            ),
            SizedBox(height: 20,),

            ElevatedButton(onPressed: () async{
              var note = noteController.text.trim();
              if(note.isNotEmpty){
                await FirebaseFirestore.instance
                .collection("notes")
                .doc()
                .set({
                  "CreatedAt": DateTime.now(),
                  "note": note,
                  "userId": userId?.uid,

                });
                noteController.clear();
                Get.back();
              }



            }, child: Text("Add Note"))

          ],
        ),
      ),
    );
  }
}