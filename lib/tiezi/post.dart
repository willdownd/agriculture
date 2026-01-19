import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

import 'communication.dart';
class PostPage extends StatefulWidget {
  const PostPage({super.key});

  @override
  State<PostPage> createState() => _PostPageState();
}

class _PostPageState extends State<PostPage> {
  File? _image;
  TextEditingController avatarController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController contentController = TextEditingController();

  Future<void> _getImage() async {
    final picker = ImagePicker();
    //final pickedFile = await picker.getIMage(source: ImageSource.gallery);
    final pickedFile = await ImagePicker().pickImage(
        source: ImageSource.gallery);
    setState(() {
      if (pickedFile != null) {
        _image = File(pickedFile.path);
      }
    });
  }

  Future<String?> _uploadImage(File imageFile) async {
    // 根据实际情况，上传图片到服务器或其他存储服务并返回图片的URL
    // 这里只是一个示例，实际上传逻辑需要根据具体需求实现
    // 假设图片上传成功后返回一个URL
    return 'https://example.com/uploaded_image.jpg';
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('写帖子'),
        backgroundColor: Color.fromRGBO(181, 231, 253, 100),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color.fromRGBO(181, 231, 253, 100), Colors.white],
          ),
        ),
        child: ListView(
          padding: EdgeInsets.all(16.0),
          children: [
            GestureDetector(
              onTap: _getImage,
              child: _image == null
                  ? Container(
                height: 200,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Icon(Icons.add_a_photo, size: 50, color: Colors.grey),
                ),
              )
                  : Container(
                height: 200,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  image: DecorationImage(
                    image: FileImage(_image!),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            SizedBox(height: 40),
            TextField(
              controller: contentController,
              decoration: InputDecoration(
                labelText: '正文',
                border: OutlineInputBorder(),
              ),
              maxLength: 200,
              maxLines: 9,
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () async {
                String? imageUrl;
                if (_image != null) {
                  imageUrl = await _uploadImage(_image!);
                }

                Post newPost = Post(
                  avatarUrl: 'https://example.com/avatar.jpg',
                  nickname: '自己',
                  content: contentController.text,
                  imageUrl: imageUrl ?? '',
                );

                Navigator.pop(context, newPost);
              },
              child: Text('发布', style: TextStyle(fontSize: 18,color: Colors.black)),
            ),
          ],
        ),
      ),
    );
  }
}
