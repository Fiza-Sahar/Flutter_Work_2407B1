import 'dart:typed_data'; // ✅ NEW
import 'dart:convert';   // ✅ NEW

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_firebase_app/screens/welcomeScreen.dart';

import 'package:image_picker/image_picker.dart'; // ✅ NEW
import 'package:http/http.dart' as http; // ✅ NEW

class EditNoteScreen extends StatefulWidget {
  final String docId;
  final String oldNote;
  final String? oldImageUrl; // ✅ NEW

  EditNoteScreen({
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

  // ✅ NEW VARIABLES
  Uint8List? _imageBytes;
  String? _imageFileName;
  bool _isLoading = false;

  // ✅ CLOUDINARY CONFIG
  final String cloudinaryUrl =
      "https://api.cloudinary.com/v1_1/YOUR_CLOUD_NAME/image/upload";

  final String uploadPreset = "flutter_upload";

  @override
  void initState() {
    super.initState();
    controller.text = widget.oldNote;
  }

  // ✅ PICK IMAGE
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

  // ✅ UPLOAD IMAGE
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
      print("Upload failed");
      return null;
    }
  }

  // ✅ UPDATE NOTE FUNCTION (MODIFIED)
  Future<void> updateNote() async {
    String? imageUrl = widget.oldImageUrl;

    if (_imageBytes != null) {
      imageUrl = await _uploadImage();
    }

    await FirebaseFirestore.instance
        .collection("notes")
        .doc(widget.docId)
        .update({
      "note": controller.text.trim(),
      "image": imageUrl, // ✅ IMPORTANT
    });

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
                mainAxisSize: MainAxisSize.min,
                children: [

                  // ✅ IMAGE PICK UI
                  GestureDetector(
                    onTap: _pickImage,
                    child: Container(
                      height: 150,
                      width: double.infinity,
                      color: Colors.grey[300],
                      child: _imageBytes != null
                          ? Image.memory(_imageBytes!, fit: BoxFit.cover)
                          : (widget.oldImageUrl != null
                              ? Image.network(widget.oldImageUrl!,
                                  fit: BoxFit.cover)
                              : Icon(Icons.add_a_photo)),
                    ),
                  ),

                  SizedBox(height: 20),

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

                  // ✅ LOADING
                  _isLoading
                      ? CircularProgressIndicator()
                      : ElevatedButton(
                          onPressed: updateNote,
                          child: Text("Update Note"),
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