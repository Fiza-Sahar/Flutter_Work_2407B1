import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart'; // ✅ Add this
import 'package:my_firebase_app/screens/editNoteScreen.dart';

import 'createNoteScreen.dart'; // ✅ Make sure file exists

class WelcomeScreen extends StatefulWidget {
  final String role;
  const WelcomeScreen({super.key, required this.role});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  User? userId = FirebaseAuth.instance.currentUser;

  String role = "";

  @override
  void initState() {
    super.initState();

    role = widget.role;
    getUserRole();
  }

  Future<void> getUserRole() async {
    final doc = await FirebaseFirestore.instance
        .collection("users")
        .doc(userId?.uid)
        .get();

    if (doc.exists) {
      setState(() {
        role = doc['role'] ?? "User";
      });
    }
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Notes"), centerTitle: true),

      // ✅ READ (yahan show hoga data)
      // body: StreamBuilder(
      //   stream: FirebaseFirestore.instance
      //       .collection("notes")
      //       .where("userId", isEqualTo: userId?.uid)
      //       .snapshots(),

      //   builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {

      //     if (snapshot.hasError) {
      //       return const Center(child: Text("Something Went Wrong"));
      //     }

      //     if (snapshot.connectionState == ConnectionState.waiting) {
      //       return const Center(child: CircularProgressIndicator());
      //     }

      //     if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
      //       return const Center(child: Text("No Notes Found!"));
      //     }

      //     return ListView.builder(
      //       itemCount: snapshot.data!.docs.length,
      //       itemBuilder: (context, index) {

      //         var doc = snapshot.data!.docs[index];
      //         var data = doc.data() as Map<String, dynamic>;

      //         if (!data.containsKey('note')) {
      //           return const SizedBox();
      //         }

      //         return Card(
      //           child: ListTile(
      //             title: Text(data['note']),
      //           ),
      //         );
      //       },
      //     );
      //   },
      // ),

      // ✅ INSERT (button se new note add hoga)
      // floatingActionButton: FloatingActionButton(
      //   onPressed: () {
      //     Get.to(() => const Createnotescreen());
      //   },
      //   child: const Icon(Icons.add),
      // ),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection("notes")
            .where("userId", isEqualTo: userId?.uid)
            .snapshots(),

        builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text("Something Went Wrong"));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No Notes Found!"));
          }

          return ListView.builder(
            itemCount: snapshot.data!.docs.length,
            itemBuilder: (context, index) {
              var doc = snapshot.data!.docs[index];
              var data = doc.data() as Map<String, dynamic>;

              if (!data.containsKey('note')) {
                return const SizedBox();
              }
              // var note = data['note'];
              return Card(
                child: ListTile(
                  title: Column(
                    children: [
                      Text(data['note'],
                      style: TextStyle(fontSize: 16),
                      ),

                      SizedBox(height: 8,),

                      if(data['image'] != null && data['image'] != "")
                      ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(10),
                        child: Image.network(
                          data['image'],
                          height: 150,
                          width: 200,
                          fit: BoxFit.cover,
                        ),
                      )



                    ],
                  ),
               



                  trailing: role == "Admin" ? Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      GestureDetector(
                        onTap: () {
                          var note = data['note'];
                          var image = data['image'];
                          Get.to(
                            () => EditNoteScreen(docId: doc.id, oldNote: note, oldImageUrl: image,),
                          );
                        },
                        child: Icon(Icons.edit, color: Colors.blue),
                      ),

                      SizedBox(width: 12),

                      GestureDetector(
                        onTap: () {
                          Get.defaultDialog(
                            title: 'Delete Note',
                            middleText: "Are you sure?",
                            textCancel: "No",
                            textConfirm: "yes",
                            confirmTextColor: Colors.white,
                            onConfirm: () async {
                              await FirebaseFirestore.instance
                                  .collection("notes")
                                  .doc(doc.id)
                                  .delete();
                              Get.back();
                            },
                          );
                        },
                        child: Icon(Icons.delete, color: Colors.red),
                      ),
                    ],
                  ): null,
                ),
              );
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.to(() => Createnotescreen());
        },
        child: Icon(Icons.add),
      ),
    );
  }
}

// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';

// class WelcomeScreen extends StatefulWidget {
//   const WelcomeScreen({super.key});

//   @override
//   State<WelcomeScreen> createState() => _WelcomeScreenState();
// }

// class _WelcomeScreenState extends State<WelcomeScreen> {
//   User? userId = FirebaseAuth.instance.currentUser;
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("My Notes"),
//         centerTitle: true,
//       ),
//       body: Center(
//         floatingActionButton: FloatingActionButton(
//  onPressed: () {
//  Get.to(() => const Createnotescreen());
//  },
//  child: const Icon(Icons.add),
//  ),
//  );

//       ),
      // body: StreamBuilder(stream: FirebaseFirestore.instance
      // .collection("notes")
      // .where("userId", isEqualTo: userId?.uid)
      // .snapshots(),
      
      //  builder: (context,AsyncSnapshot<QuerySnapshot> snapshot) {
      //   if(snapshot.hasError){
      //     return Center(child: Text("Something Went Wrong"),);
      //   }

      //   if(snapshot.connectionState == ConnectionState.waiting){
      //     return Center(child: CupertinoActivityIndicator(),);
      //   }
      //   if(!snapshot.hasData || snapshot.data!.docs.isEmpty ){
      //     return Center(child: Text("No Notes Found"),);
      //   }

      //   return ListView.builder(
      //     padding: EdgeInsets.all(10),
      //     itemCount: snapshot.data!.docs.length,
      //     itemBuilder: (context, index){
      //       var doc = snapshot.data!.docs[index];
      //       var data = doc.data() as Map<String, dynamic>;
      //         if(!data.containsKey('note')){
      //           return const SizedBox();
            
      //     }
      //     var note = data['note'];
      //     },

        

      //   )
      //  }),
//     );
//   }
// }