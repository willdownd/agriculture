import 'package:flutter/material.dart';
class Shi_Du_Page extends StatefulWidget {
  const Shi_Du_Page({super.key});

  @override
  State<Shi_Du_Page> createState() => _Shi_Du_PageState();
}

class _Shi_Du_PageState extends State<Shi_Du_Page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('湿度信息'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 湿度图片
            Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.0),
                image: const DecorationImage(
                  image: AssetImage("images/sd.jpg"),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // 当前湿度
            const Text(
              '当前湿度: 65%',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),

            // 湿度描述
            const Text(
              '湿度描述: 该区域的湿度适中，较为适合棉花的生长。棉花的生长对空气湿度有一定要求，过高或过低都会影响生长。',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),

            // 湿度变化趋势
            const Text(
              '湿度变化趋势: 过去一周的湿度保持在60%到70%之间，较为稳定，适合农作物生长。',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),

            // 额外的湿度信息
            const Text(
              '其他信息: 未来几天的湿度预计将有所上升，需要密切关注湿度变化，必要时进行适当的灌溉。',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}