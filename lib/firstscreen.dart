import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:imagegallery/addimages.dart';

class Firstscreen extends StatefulWidget {
  const Firstscreen({super.key});

  @override
  _FirstscreenState createState() => _FirstscreenState();
}

class _FirstscreenState extends State<Firstscreen> {
  var images = FirebaseFirestore.instance.collection('images');
  void deleteimage(String id) {
    try {
      images.doc(id).delete();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Images deleted Sucessfully'),
          duration: Duration(seconds: 4),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
          duration: Duration(seconds: 5),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Apps'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Addimages()),
              );
            },
            icon: Icon(Icons.add),
          ),
        ],
      ),

      body: StreamBuilder(
        stream: images.snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('$Error'));
          } else {
            var image = snapshot.data!.docs;
            return ListView.builder(
              itemCount: image.length,
              itemBuilder: (context, index) {
                return ListTile(
                  // leading: Image.memory(base64Decode(image[index]['img'])),
                  title: Text(image[index]['title'] ?? ''),
                  subtitle: Text(image[index]['description']),
                  trailing: IconButton(
                    onPressed: () {
                      deleteimage(image[index].id);
                    },
                    icon: Icon(Icons.delete),
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
