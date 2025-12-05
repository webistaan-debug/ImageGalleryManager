// import 'dart:convert';
// import 'dart:typed_data';

import 'dart:convert';
import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
// import 'package:image_picker/image_picker.dart';

class Addimages extends StatefulWidget {
  const Addimages({super.key});

  @override
  _AddimagesState createState() => _AddimagesState();
}

class _AddimagesState extends State<Addimages> {
  CollectionReference imagescollection = FirebaseFirestore.instance.collection(
    'images',
  );
  TextEditingController titlecontroller = TextEditingController();
  TextEditingController desController = TextEditingController();

  String imgUrl = '';
  final ImagePicker picker = ImagePicker();
  getiamge() async {
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      final Uint8List byteImage = await image.readAsBytes();
      final String base64img = base64Encode(byteImage);
      setState(() {
        imgUrl = base64img;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Images')),
      body: Column(
        children: [
          TextField(
            controller: titlecontroller,
            decoration: InputDecoration(hintText: 'Title'),
          ),
          SizedBox(height: 8),
          TextField(
            controller: desController,
            decoration: InputDecoration(hintText: 'Description'),
          ),
          TextButton(onPressed: getiamge, child: Text('Choose Image')),

          TextButton(
            onPressed: () {
              imagescollection.add({
                'title': titlecontroller.text,
                'description': desController.text,
                'img': imgUrl,
              });
              titlecontroller.clear();
              desController.clear();
            },
            child: Text('Add'),
          ),
        ],
      ),
    );
  }
}
