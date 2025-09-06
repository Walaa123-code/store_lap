import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImageScreen extends StatelessWidget {
   ImageScreen({super.key});
  final ImagePicker picker = ImagePicker();
  addImage() {
    final Image = picker.pickImage(source: ImageSource.camera);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
                onPressed: () {
                  addImage();
                },
                icon: Icon(Icons.camera_alt_outlined))
          ],
        ),
      ),
    );
  }
}

