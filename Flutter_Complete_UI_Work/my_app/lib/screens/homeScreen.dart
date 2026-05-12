import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:my_app/appDrawer.dart';
import 'package:my_app/screens/nextScreen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text("HomeScreen"))),
      drawer: myDrawer(),
      body: Container(
        child: Center(
          //   child: ElevatedButton(onPressed: (){
          //     Navigator.push(context, MaterialPageRoute(builder: (context){
          //       return nextScreen();
          //     }));
          //   }, child: Text("Next Screen"),

          // child: ElevatedButton(onPressed: (){
          //   Navigator.pushNamed(context, '/next');

          // }, child: Text("Go to next screen")

          // ),
          child: ElevatedButton(
            onPressed: () {
              Get.to(() => nextScreen(), arguments: {
                "name" : "Ali",
                "City" : "Karachi",
                "country": "Pakistan",
              });
            },
            child: Text("Next Screen"),
          ),
        ),
      ),
    );
  }
}
