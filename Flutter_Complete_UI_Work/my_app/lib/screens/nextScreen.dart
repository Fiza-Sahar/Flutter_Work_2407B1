import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_app/screens/homeScreen.dart';
import 'package:my_app/screens/resultScreen.dart';

class nextScreen extends StatelessWidget {
  const nextScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Next Screen")),
      body: Center(
        // child: Column(
        //   mainAxisAlignment: MainAxisAlignment.center,
        //   children: [
        //     ElevatedButton(onPressed: (){
        //     Navigator.push(context, MaterialPageRoute(builder: (context){
        //       return resultScreen();
        //     }));
        //   }, child: Text("Go to result screen"),),

        //   SizedBox(height: 20,),

        //   ElevatedButton(onPressed: (){
        //     Navigator.pop(context);
        //   }, child: Text("Go to home screen"),),
        //   ],
        // ),

        // child: ElevatedButton(onPressed: (){
        //   Navigator.pushNamed(context, '/result');

        // }, child: Text("Go to Result Screen")),
        child: Column(
          children: [
            Text(Get.arguments['name']),
            Text(Get.arguments['city']),
            Text(Get.arguments['country']),

            ElevatedButton(
              onPressed: () {
                Get.to(() => resultScreen());
              },
              child: Text("Go to result screen"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Get.offAll(() => HomeScreen());
              },
              child: Text("Back to home Screen"),
            ),
          ],
        ),
      ),
    );
  }
}
