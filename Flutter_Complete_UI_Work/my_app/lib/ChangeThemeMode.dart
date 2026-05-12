import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class Changethememode extends StatefulWidget {
  const Changethememode({super.key});

  @override
  State<Changethememode> createState() => _ChangethememodeState();
}

class _ChangethememodeState extends State<Changethememode> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Change Theme Mode"), centerTitle: true,),
      body: Center(
        
        child: Container(
          child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ElevatedButton(onPressed:(){
                Get.changeTheme(ThemeData.dark());
        
              }, child: Text("Dark Mode")),
        
               ElevatedButton(onPressed:(){
                Get.changeTheme(ThemeData.light());
        
              }, child: Text("Light Mode")),
        
               ElevatedButton(onPressed:(){
                Get.changeTheme(
                  Get.isDarkMode ? ThemeData.light() : ThemeData.dark(),
                );
        
              }, child: Text("Change Theme"))
            ],
          ),
        ),
      ),
    );
  }
}