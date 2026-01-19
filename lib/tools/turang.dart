import 'package:flutter/material.dart';
class Tu_Rang_Page extends StatefulWidget {
  const Tu_Rang_Page({super.key});

  @override
  State<Tu_Rang_Page> createState() => _Tu_Rang_PageState();
}

class _Tu_Rang_PageState extends State<Tu_Rang_Page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('土壤信息'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 土壤图片
            Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.0),
                image: const DecorationImage(
                  image: AssetImage("images/tr.jpg"),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // 土壤类型
            const Text(
              '土壤类型: 砂质壤土',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),

            // pH 值信息
            const Text(
              'pH 值: 6.5',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 16),

            // 有机物含量
            const Text(
              '有机物含量: 3%',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 16),

            // 土壤描述
            const Text(
              '土壤描述: 该地区的土壤为砂质壤土，富含有机物，排水性良好，适合棉花生长。土壤的 pH 值较为中性，能够为作物提供良好的生长环境。',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),

            // 额外的土壤信息
            const Text(
              '其他信息: 该地区土壤的肥力较好，适合多种作物的生长，特别是棉花等耐旱作物。定期的土壤监测有助于保持土壤的健康。',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}