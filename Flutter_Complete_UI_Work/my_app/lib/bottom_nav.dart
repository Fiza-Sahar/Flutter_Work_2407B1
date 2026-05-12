import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';

class navi extends StatefulWidget {
  const navi({super.key});

  @override
  State<navi> createState() => _naviState();
}

class _naviState extends State<navi> {
  Color _color = Colors.blueAccent;
  String _page = "Home Page";

  @override

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _color,

      
      body: Center(
        child: Text(
          _page,
          style: TextStyle(
            fontSize: 25,
            // color: Colors.black, // black color text
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      // ✅ NAVIGATION BAR
      bottomNavigationBar: CurvedNavigationBar(
        // backgroundColor: Colors.white,
        items: const [
          Icon(Icons.home),
          Icon(Icons.share),
          Icon(Icons.add),
          Icon(Icons.info),
        ],
        onTap: (index) {
          setState(() {
            switch (index) {
              case 0:
                _page = "Home Page";
                _color = Colors.blueAccent;
                break;
              case 1:
                _page = "Share Page";
                _color = Colors.purple;
                break;
              case 2:
                _page = "Add Page";
                _color = Colors.yellow;
                break;
              case 3:
                _page = "Info Page";
                _color = Colors.lightGreen;
                break;
            }
          });
        },
      ),
    );
  }
}