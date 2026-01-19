import 'package:flutter/material.dart';
class Di_Xing_Page extends StatefulWidget {
  const Di_Xing_Page({super.key});

  @override
  State<Di_Xing_Page> createState() => _Di_Xing_PageState();
}

class _Di_Xing_PageState extends State<Di_Xing_Page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('地形信息'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 地形图片
            Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.0),
                image: const DecorationImage(
                  image: AssetImage('images/dx.jpg'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // 地形标题
            const Text(
              '地形类型: 山地',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),

            // 海拔高度信息
            const Text(
              '海拔高度: 1200 米',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 16),

            // 地形描述
            const Text(
              '地形描述: 该区域主要是丘陵与山地，适合棉花的生长，土壤多为砂质壤土，排水良好。',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),

            // 额外的地形信息
            const Text(
              '其他信息: 该区域的坡度大约在15-30度之间，适合开展精细化农业。土地资源相对丰富，交通便利。',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}