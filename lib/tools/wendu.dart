import 'package:flutter/material.dart';
class Wen_Du_Page extends StatefulWidget {
  const Wen_Du_Page({super.key});

  @override
  State<Wen_Du_Page> createState() => _Wen_Du_PageState();
}

class _Wen_Du_PageState extends State<Wen_Du_Page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('温度信息'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 温度图片
            Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.0),
                image: const DecorationImage(
                  image: AssetImage("images/wd.jpg"),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // 当前温度
            const Text(
              '当前温度: 28°C',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),

            // 温度描述
            const Text(
              '温度描述: 该地区的温度适中，适合棉花生长。温度过高或过低都会对作物产生不利影响。',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),

            // 温度变化趋势
            const Text(
              '温度变化趋势: 最近几天，温度波动在26°C到30°C之间，保持相对稳定。',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),

            // 额外的温度信息
            const Text(
              '其他信息: 根据天气预报，未来几天温度将略有上升，建议适时灌溉以应对高温天气。',
              style: TextStyle(fontSize: 16),
            ),
          ],

        ),
      ),
    );
  }
}