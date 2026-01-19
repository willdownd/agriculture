import 'package:flutter/material.dart';

import 'tool/func.dart';

// 天气预警页

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  bool flag = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: ListView(
      children: [
        Container(
          alignment: Alignment.centerLeft,
          margin: EdgeInsets.all(20),
          child: Text(
            '天气预警',
            style: TextStyle(
              fontSize: 52,
              color: Color.fromRGBO(143, 196, 238, 100),
              shadows: [
                Shadow(
                  offset: Offset(2.0, 2.0), // 阴影偏移量
                  blurRadius: 16.0, // 模糊半径
                  color: Colors.grey, // 阴影颜色
                ),
              ],
            ),
          ),
        ),
        Container(
            decoration: BoxDecoration(
                // color: Colors.red[100],
                ),
            height: 240,
            width: MediaQuery.of(context).size.width,
            child: Container(
                margin: EdgeInsets.fromLTRB(16, 0, 16, 0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  image: DecorationImage(
                      image: AssetImage(
                        'assets/guangdong.png',
                      ),
                      fit: BoxFit.fill),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      // 阴影颜色，使用`withOpacity`设置透明度
                      spreadRadius: 5,
                      // 阴影的扩散程度
                      blurRadius: 7,
                      // 模糊半径
                      offset: Offset(0, 3), // 阴影偏移量
                    ),
                  ],
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '  预警地图',
                      style: TextStyle(fontSize: 20),
                    ),
                    Spacer(),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) {
                          return Scaffold(
                            body: Container(
                              color: Colors.black,
                              height: MediaQuery.of(context).size.height,
                              width: MediaQuery.of(context).size.width,
                              child: Image.asset('assets/guangdong.png',
                                  fit: BoxFit.contain),
                            ),
                          );
                        }));
                      },
                      child: Text(
                        '更多 >   ',
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    )
                  ],
                ))),
        const SizedBox(
          height: 16,
        ),
        WeatherFunc(
          text_1: '长清区气象台发布大雾橙色预警',
          text_2: '2024-01-16 23:50:00发布',
          assetimage: 'assets/fog_1.png',
          text_1a: '大雾橙色预警',
          networkimage:
              'https://tse1-mm.cn.bing.net/th/id/OIP-C.E6sfIQ7KNHozcMWwEdSB1wHaEK?w=292&h=180&c=7&r=0&o=5&dpr=1.3&pid=1.7',
        ),
        WeatherFunc(
          text_1: '长清区气象台发布大雾橙色预警',
          text_2: '2024-01-16 23:50:00发布',
          assetimage: 'assets/fog_2.png',
          text_1a: '大雾橙色预警',
          networkimage:
              'https://tse1-mm.cn.bing.net/th/id/OIP-C.E6sfIQ7KNHozcMWwEdSB1wHaEK?w=292&h=180&c=7&r=0&o=5&dpr=1.3&pid=1.7',
        ),
        WeatherFunc(
          text_1: '长清区气象台发布大雾橙色预警',
          text_2: '2024-01-16 23:50:00发布',
          assetimage: 'assets/fog_3.png',
          text_1a: '大雾橙色预警',
          networkimage:
              'https://tse1-mm.cn.bing.net/th/id/OIP-C.E6sfIQ7KNHozcMWwEdSB1wHaEK?w=292&h=180&c=7&r=0&o=5&dpr=1.3&pid=1.7',
        ),
        WeatherFunc(
          text_1: '长清区气象台发布大雾橙色预警',
          text_2: '2024-01-16 23:50:00发布',
          assetimage: 'assets/fog_4.png',
          text_1a: '大雾橙色预警',
          networkimage:
              'https://tse1-mm.cn.bing.net/th/id/OIP-C.E6sfIQ7KNHozcMWwEdSB1wHaEK?w=292&h=180&c=7&r=0&o=5&dpr=1.3&pid=1.7',
        ),
        WeatherFunc(
          text_1: '长清区气象台发布大雾橙色预警',
          text_2: '2024-01-16 23:50:00发布',
          assetimage: 'assets/fog_5.png',
          text_1a: '大雾橙色预警',
          networkimage:
              'https://tse1-mm.cn.bing.net/th/id/OIP-C.E6sfIQ7KNHozcMWwEdSB1wHaEK?w=292&h=180&c=7&r=0&o=5&dpr=1.3&pid=1.7',
        ),
        Container(
          alignment: Alignment.centerLeft,
          margin: EdgeInsets.all(20),
          height: 80,
          width: MediaQuery.of(context).size.width,
          child: Text(
            '病虫害预警',
            style: TextStyle(
              fontSize: 52,
              color: Color.fromRGBO(143, 196, 238, 100),
              shadows: [
                Shadow(
                  offset: Offset(2.0, 2.0), // 阴影偏移量
                  blurRadius: 16.0, // 模糊半径
                  color: Colors.grey, // 阴影颜色
                ),
              ],
            ),
          ),
        ),
        Container(
            decoration: BoxDecoration(
                // color: Colors.red[100],
                ),
            height: 240,
            width: MediaQuery.of(context).size.width,
            child: Container(
              margin: EdgeInsets.fromLTRB(16, 0, 16, 0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: DecorationImage(
                    image: AssetImage(
                      'assets/bing_1.png',
                    ),
                    fit: BoxFit.fill),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    // 阴影颜色，使用`withOpacity`设置透明度
                    spreadRadius: 5,
                    // 阴影的扩散程度
                    blurRadius: 7,
                    // 模糊半径
                    offset: Offset(0, 3), // 阴影偏移量
                  ),
                ],
              ),
            )),
        const SizedBox(
          height: 16,
        ),
        Container(
            decoration: BoxDecoration(),
            height: 400,
            child: Center(
              child: Container(
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        spreadRadius: 5,
                        blurRadius: 7,
                        offset: Offset(0, 3),
                      ),
                    ]),
                height: 400,
                width: 0.92 * MediaQuery.of(context).size.width,
                child: Stack(
                  children: [
                    Positioned(
                      top: 16,
                      left: 16,
                      child: Text(
                        '警告',
                        style: TextStyle(color: Colors.red, fontSize: 20),
                      ),
                    ),
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 44,
                          ),
                          Text(
                            '''xx区域中种植物疑似有xx病\n(缺水)，请工作人员前去检\n查''',
                            style: TextStyle(fontSize: 24),
                          ),
                          SizedBox(
                            height: 20,
                          ),
                          Container(
                            height: 150,
                            width: 200,
                            decoration: BoxDecoration(
                                image: DecorationImage(
                                    image: AssetImage('assets/bing_2.png'),
                                    fit: BoxFit.fill)),
                          ),
                          SizedBox(
                            height: 12,
                          ),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                flag = !flag;
                              });
                            },
                            child: Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(24),
                                    color: flag
                                        ? Color.fromRGBO(143, 196, 238, 100)
                                        : Colors.grey[500]),
                                height: 40,
                                width: 200,
                                child: Center(
                                  child: Text(
                                    flag ? '确认' : '已检查',
                                    style: TextStyle(
                                        color: Colors.white, fontSize: 24),
                                  ),
                                )),
                          )
                        ],
                      ),
                    ),
                    Positioned(
                      top: 16,
                      right: 16,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (context) {
                            return Scaffold(
                              body: Center(
                                  child: Text('暂无数据',
                                      style: TextStyle(fontSize: 20))),
                            );
                          }));
                        },
                        child: Text(
                          '更多 >   ',
                          style: TextStyle(fontSize: 16, color: Colors.grey),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )),
      ],
    ));
  }
}
