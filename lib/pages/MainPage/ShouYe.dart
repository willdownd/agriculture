import 'dart:convert';
import 'package:flutter/material.dart';
import '../../HomePage/news.dart';
import '../../tools/func02.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:http/http.dart' as http;
class ShouYe_Page extends StatefulWidget {
  const ShouYe_Page({super.key});

  @override
  State<ShouYe_Page> createState() => _ShouYe_PageState();
}

class _ShouYe_PageState extends State<ShouYe_Page> {

  @override
  Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Color.fromARGB(105, 83, 175, 250),
          title: Qian_Dao_Field(),
        ),
        body: ListView(
          children: [
            Background_Image_Item_Zong(),
            Di_Xing_Field(),
           // SizedBox(height: 8),
            Chun_Dong_Field(),
            Weather_Field(),
            Padding(
              padding: EdgeInsets.all(15),
              child:Column(
                children: [
                  const News(title: '部分地区"大雾"预警发布                 '
                      , subtitle: '2024年1月13日早晨至上午，天津、河北中南部、河南中东部、山东、江苏、安徽北部、湖北中部等地有大雾天气，其中，河北中南部、山东北部和南部、江苏中北部等地的部分地区有能见度不足500米的浓雾，局地有能见度不足50米的特强浓雾。'
                      , date: 'Jan 1, 2022'
                      , imageUrl: 'https://p5.img.cctvpic.com/photoworkspace/2024/01/13/2024011314392261584.jpg'
                      , id: '澎湃新闻客户端'
                      , avatarUrl: 'https://ts4.cn.mm.bing.net/th?id=OIP-C.59ejMMLDLpwXNEfvdx4gpgHaHa&w=250&h=250&c=8&rs=1&qlt=90&o=6&dpr=1.3&pid=3.1&rm=2'
                  ),
                  const News(title: '部分地区”大雾“预警发布                 '
                      , subtitle: '2024年1月13日早晨至上午，天津、河北中南部、河南中东部、山东、江苏、安徽北部、湖北中部等地有大雾天气，其中，河北中南部、山东北部和南部、江苏中北部等地的部分地区有能见度不足500米的浓雾，局地有能见度不足50米的特强浓雾。'
                      , date: 'Jan 1, 2022'
                      , imageUrl: 'https://p5.img.cctvpic.com/photoworkspace/2024/01/13/2024011314392261584.jpg'
                      , id: '澎湃新闻客户端'
                      , avatarUrl: 'https://ts4.cn.mm.bing.net/th?id=OIP-C.59ejMMLDLpwXNEfvdx4gpgHaHa&w=250&h=250&c=8&rs=1&qlt=90&o=6&dpr=1.3&pid=3.1&rm=2'
                  ),
                  const News(title:  '部分地区”大雾“预警发布                   '
                    , subtitle: '2024年1月13日早晨至上午，天津、河北中南部、河南中东部、山东、江苏、安徽北部、湖北中部等地有大雾天气，其中，河北中南部、山东北部和南部、江苏中北部等地的部分地区有能见度不足500米的浓雾，局地有能见度不足50米的特强浓雾。'
                    , date: 'Jan 1, 2022'
                    , imageUrl: 'https://p5.img.cctvpic.com/photoworkspace/2024/01/13/2024011314392261584.jpg'
                    , id: '澎湃新闻客户端'
                    , avatarUrl: 'https://ts4.cn.mm.bing.net/th?id=OIP-C.59ejMMLDLpwXNEfvdx4gpgHaHa&w=250&h=250&c=8&rs=1&qlt=90&o=6&dpr=1.3&pid=3.1&rm=2',
                  ),
              ],
             ),
            ),
            //天气一栏
            //
            // Container(
            //   height: 600,
            //   color: Colors.blue[200],
            //   child: CircularPercentIndicator(
            //       radius: 20.0,
            //       lineWidth: 4.0,
            //       animation: true,
            //       percent: 0.75,
            //       center: new Text(
            //       "75.0%",
            //       style:
            //           new TextStyle(fontWeight: FontWeight.bold, fontSize: 8.0),
            //       ),
            //       footer: new Text(
            //       "棉花成长",
            //       style:
            //           new TextStyle(fontWeight: FontWeight.bold, fontSize: 12.0),
            //       ),
            //       circularStrokeCap: CircularStrokeCap.round,
            //       progressColor: Colors.green[500],
            //   ),
            // )


          ],
        )
      );
  }
}

//在下面书写项目进度
/**
 * 1 签到一栏的小图标组件（4个共用一个组件） -> 组件封装
 * 2 棉花简介一栏的图标组件（4个共用一个组件） -> 组件封装
 * 3 地形/营养价值一栏的图标组件（10个共用一个组件） -> 组件封装
 * 4 春棉花/冬棉花一栏的图标组件（2个共用一个组件） -> 组件封装
 * 5 天气一栏的组件封装（1个）
 * 6 另外还有一个搜索框（简单写）
 */

//在下面书写项目进度2：
/**
 * 1 整体的图片制作
 * 2 底部天气右侧一栏中的三个进度条组件（3个共用一个组件） -> 组件封装
 */