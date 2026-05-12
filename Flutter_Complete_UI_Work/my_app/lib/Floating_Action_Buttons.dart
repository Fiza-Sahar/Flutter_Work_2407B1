import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';

class floatButton extends StatefulWidget {
  const floatButton({super.key});

  @override
  State<floatButton> createState() => _floatButtonState();
}

class _floatButtonState extends State<floatButton> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: Text("Floating Action Button"),
      // ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Floating Action Buttons"),
          ],
        ),
      ) ,

      floatingActionButton: SpeedDial(
        animatedIcon: AnimatedIcons.menu_close,
        spacing: 10.0,
        closeManually: false,
        children: [
          SpeedDialChild(
            child: Icon(Icons.share_rounded),
            label: 'Share',
            onTap: () {
              print('share button');
            }
          ),

          SpeedDialChild(
            child: Icon(Icons.photo_album),
            label: 'gallery',
            onTap: () {
              print('gallery button');
            }
          ),

          SpeedDialChild(
            child: Icon(Icons.email),
            label: 'Email',
            onTap: () {
              print('email button');
            }
          ),

          SpeedDialChild(
            child: Icon(Icons.copy),
            label: 'copy',
            onTap: () {
              print('copy button');
            }
          ),
        ],

      ),
    );
  }
}