import 'dart:convert';
import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;

class Createnotescreen extends StatefulWidget {
  const Createnotescreen({super.key});

  @override
  State<Createnotescreen> createState() => _CreatenotescreenState();
}

class _CreatenotescreenState extends State<Createnotescreen> {
  TextEditingController noteController = new TextEditingController();
  User? userId = FirebaseAuth.instance.currentUser;

  Uint8List? _imageBytes;
  String? _imageFileName;
  bool _isLoading = false;

  final String cloudinaryUrl =
      "https://api.cloudinary.com/v1_1/dzr93nqdj/image/upload";
  final String uploadPresent = "flutter_upload";

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final XFile? file = await picker.pickImage(source: ImageSource.gallery);

    if (file != null) {
      final bytes = await file.readAsBytes();
      setState(() {
        _imageBytes = bytes;
        _imageFileName = file.name;
      });
    }
  }

  Future<String?> _uploadImage() async {
    if (_imageBytes == null) return null;

    setState(() {
      _isLoading = true;
    });

    var request = http.MultipartRequest('POST', Uri.parse(cloudinaryUrl));
request.fields['upload_preset'] = uploadPresent;
    request.files.add(
      http.MultipartFile.fromBytes(
        'file',
        _imageBytes!,
        filename: _imageFileName ?? "image.jpg",
      ),
    );

    var response = await request.send();
    var resData = await response.stream.bytesToString();

    setState(() {
      _isLoading = false;
    });

    if (response.statusCode == 200) {
      final jsonData = json.decode(resData);
      return jsonData['secure_url'];
    } else {
      print("Upload Failed");
      return null;
    }
  }

  Future<void> saveNote() async {
    var note = noteController.text.trim();
    if (note.isEmpty) return;
    String? imageUrl;

    if (_imageBytes != null) {
      imageUrl = await _uploadImage();
    }

    await FirebaseFirestore.instance.collection("notes").doc().set({
      "CreatedAt": DateTime.now(),
      "note": note,
      "userId": userId?.uid,
      "image": imageUrl,
    });

    noteController.clear();
    setState(() {
      _imageBytes = null;
    });
    Get.back();
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Create Note")),
      body: Container(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: _pickImage,
              child: Container(
                height: 150,
                width: 200,
                color: Colors.grey,
                child: _imageBytes == null ? Icon(Icons.add_a_photo) 
                : Image.memory(_imageBytes!, fit: BoxFit.cover,),
              ),
            ),

          SizedBox(height: 20,),

            TextField(
              controller: noteController,
              decoration: const InputDecoration(
                hintText: "Enter note",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),


            _isLoading ? CircularProgressIndicator(): ElevatedButton(
              onPressed: saveNote,
              child: Text("Add Note"),
            ),
          ],
        ),
      ),
    );
  }
}
