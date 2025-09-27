import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final ImagePicker picker = ImagePicker();
  var info;

  bool yuklandimi = false;

  xotira() async {
    info = await picker.pickImage(source: ImageSource.gallery);
    if (info != null) {
      setState(() {
        yuklandimi = true;
      });
    }
  }

  cameraOlish() async {
    info = await picker.pickImage(source: ImageSource.camera);
    if (info != null) {
      setState(() {
        yuklandimi = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          yuklandimi == false
              ? Center(child: CircularProgressIndicator())
              : Center(
                child: Container(
                    height: 300,
                    width: 300,
                    decoration: BoxDecoration(
                      image: DecorationImage(image: FileImage(File(info.path),),fit: BoxFit.cover),
                    ),
                    // child: Image.file(File(info.path),fit: BoxFit.cover,),
                  ),
              ),
        ],
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            onPressed: () {
              cameraOlish();
            },
            child: Icon(Icons.camera_alt),
          ),
          SizedBox(height: 20),
          FloatingActionButton(
            onPressed: () {
              xotira();
            },
            child: Icon(Icons.browse_gallery),
          ),
        ],
      ),
    );
  }
}
