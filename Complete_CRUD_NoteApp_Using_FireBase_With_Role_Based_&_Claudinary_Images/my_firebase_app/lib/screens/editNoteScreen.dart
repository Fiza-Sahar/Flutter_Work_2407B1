import 'dart:convert';
import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:my_firebase_app/screens/welcomeScreen.dart';

class EditNoteScreen extends StatefulWidget {
  final String docId;
  final String oldNote;
  final String? oldImageUrl;

  const EditNoteScreen({
    super.key,
    required this.docId,
    required this.oldNote,
    this.oldImageUrl,
  });

  @override
  State<EditNoteScreen> createState() => _EditNoteScreenState();
}

class _EditNoteScreenState extends State<EditNoteScreen> {
  TextEditingController controller = TextEditingController();

  Uint8List? _imageBytes;
  String? _imageFileName;
  bool _isLoading = false;

  final String cloudinaryUrl =
      "https://api.cloudinary.com/v1_1/dzr93nqdj/image/upload";

  final String uploadPreset = "flutter_upload";

  @override
  void initState() {
    super.initState();

    controller.text = widget.oldNote;
  }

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

    request.fields['upload_preset'] = uploadPreset;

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

  Future<void> updateNote() async {
    String? imageUrl = widget.oldImageUrl;

    if (_imageBytes != null) {
      imageUrl = await _uploadImage();
    }



    await FirebaseFirestore.instance
        .collection("notes")
        .doc(widget.docId)
        .update({"note": controller.text.trim(), "image": imageUrl});

    Get.snackbar(
      "Updated",
      "Note updated successfully",
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );

    Get.offAll(() => WelcomeScreen(role: ""));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Screen")),

      body: Padding(
        padding: const EdgeInsets.all(15),

        child: Center(
          child: Card(
            elevation: 5,

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),

            child: Padding(
              padding: const EdgeInsets.all(15),

              child: Column(
                mainAxisSize: MainAxisSize.min,

                children: [
                  GestureDetector(
                    onTap: _pickImage,
                    child: Container(
                      height: 150,
                      width: 200,
                      color: Colors.grey,
                      child: _imageBytes != null ?
                      Image.memory(_imageBytes!, fit: BoxFit.cover): 
                      (widget.oldImageUrl != null ? Image.network(widget.oldImageUrl!,
                      fit: BoxFit.cover): Icon(Icons.add_a_photo)),
                    
                    ),
                  ),

                  SizedBox(height: 20,),
                  TextField(
                    controller: controller,
                    maxLines: 4,

                    decoration: InputDecoration(
                      hintText: "Update Your Note!",

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ElevatedButton(
                  //   onPressed: () async {
                  //     await _pickImage();
                  //   },

                  //   child: const Text("Pick Image"),
                  // ),

                  // const SizedBox(height: 20),

                  // if (_imageBytes != null)
                  //   Image.memory(_imageBytes!, height: 150),

                  // const SizedBox(height: 20),

                  // ElevatedButton(
                  //   onPressed: () async {
                  //     await updateNote();
                  //   },

                   _isLoading
                        ? const CircularProgressIndicator()
                        : ElevatedButton(onPressed: updateNote, child: Text("Update Note"),),
                  
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
