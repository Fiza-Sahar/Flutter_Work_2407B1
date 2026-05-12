import 'package:flutter/material.dart';
import 'package:my_app/screens/homeScreen.dart';
import 'package:my_app/screens/nextScreen.dart';
import 'package:my_app/screens/resultScreen.dart';

class myDrawer extends StatelessWidget {
  const myDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          UserAccountsDrawerHeader(accountName: Text('Fiza Sahar'), accountEmail: Text('fizasahar@gmail.com'),
          currentAccountPicture: CircleAvatar(
            child: Text('FS'),
          ),
          ),
          ListTile(
            leading: Icon(Icons.home),
            title: Text('Home'),
            subtitle: Text('Go to home screen'),
            trailing: Icon(Icons.arrow_forward),
            onTap: (){
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen()));
             
            },
          ),
          ListTile(
            leading: Icon(Icons.photo_album),
            title: Text('Next Screen'),
            subtitle: Text('Go to photos screen'),
            trailing: Icon(Icons.arrow_forward),
           onTap: (){
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (context) => nextScreen()));
             
            },
          ),
          ListTile(
            leading: Icon(Icons.mail_sharp),
            title: Text('Result'),
            subtitle: Text('Go to messages screen'),
            trailing: Icon(Icons.arrow_forward),
            onTap: (){
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (context) => resultScreen()));
             
            },
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.settings),
            title: Text('Settings'),
            subtitle: Text('Go to settings screen'),
            trailing: Icon(Icons.arrow_forward),
            onTap: (){
              print('Settings Clicked');
            },
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.logout_outlined),
            title: Text('Logout'),
            subtitle: Text('Logout of the app'),
            trailing: Icon(Icons.arrow_forward),
            onTap: (){
              print('Logout Clicked');
            },
          ),
        ],
      ),
    );
  }
}