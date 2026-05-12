import 'package:flutter/material.dart';
import 'package:get/get.dart';

class resultScreen extends StatelessWidget {
  const resultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Result Screen")),
      body: Center(
        // child: ElevatedButton(onPressed: (){
        //     Navigator.pop(context);
        //   }, child: Text("Go to Next screen"),),
        // child: ElevatedButton(
        //   onPressed: () {
        //     Navigator.pop(context);
        //   },
        //   child: Text("Go to back"),
        // ),

        child: ElevatedButton(onPressed: (){
          Get.back();

        }, child: Text("Go to Back")),
      ),
    );
  }
}
