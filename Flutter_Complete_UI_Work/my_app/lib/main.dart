import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_app/ChangeThemeMode.dart';
import 'package:my_app/Floating_Action_Buttons.dart';
import 'package:my_app/appDrawer.dart';
import 'package:my_app/DataTable.dart';
import 'package:my_app/bottom_nav.dart';
import 'package:my_app/myForm.dart';
import 'package:my_app/screens/category_screen.dart';
import 'package:my_app/screens/homeScreen.dart';
import 'package:my_app/screens/nextScreen.dart';
import 'package:my_app/screens/resultScreen.dart';

void main() {
  runApp(ProfileUI());
}

class ProfileUI extends StatelessWidget {
  const ProfileUI({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      
      home: CategoryScreen(),
      // home: Changethememode(),
        // body: floatButton(),
        // initialRoute: '/',

        // routes: {
        //   '/' : (context) => HomeScreen(),
        //   '/next' : (context) => nextScreen(),
        //   '/result' : (context) => resultScreen(),
        // },


      );
      
    
  }
}

