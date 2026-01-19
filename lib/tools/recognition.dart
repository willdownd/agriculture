import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as path;
class ResultPage extends StatelessWidget {
  final File image;

  ResultPage({required this.image});

  Future<String> _sendImageToBackend(File image) async {
    final String apiUrl = 'http://192.168.199.151:5000/Image';
    var request = http.MultipartRequest('POST', Uri.parse(apiUrl));
    request.files.add(
      await http.MultipartFile.fromPath(
        'image',
        image.path,
        filename: path.basename(image.path),
      ),
    );

    var response = await request.send();
    if (response.statusCode == 200) {
      String responseBody = await response.stream.bytesToString();
      var jsonResponse = json.decode(responseBody);
      return jsonResponse['result'] ?? '未识别到结果';
    } else {
      throw Exception('识别失败，状态码：${response.statusCode}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String>(
      future: _sendImageToBackend(image),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(
            appBar: AppBar(title: Text('识别结果')),
            body: Center(child: CircularProgressIndicator()),
          );
        } else if (snapshot.hasError) {
          return Scaffold(
            appBar: AppBar(title: Text('识别结果')),
            body: Center(child: Text('发生错误: ${snapshot.error}')),
          );
        } else {
          return Scaffold(
            appBar: AppBar(title: Text('识别结果')),
            body: Center(child: Text('识别结果: ${snapshot.data}')),
          );
        }
      },
    );
  }
}