

import 'package:flutter/material.dart';

import '../weatherscreen.dart';
import 'toast.dart';


// (下面) 新闻详情页

class NewScreen extends StatefulWidget {
  final String title;
  final String subtitle;
  final String date;
  final String imageUrl;
  final String id;
  final String avatarUrl;
  const NewScreen(
      {super.key,
      required this.title,
      required this.subtitle,
      required this.date,
      required this.imageUrl,
      required this.id,
      required this.avatarUrl});

  @override
  State<NewScreen> createState() => _NewScreenState();
}

class _NewScreenState extends State<NewScreen> {
  bool flag = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Stack(
      children: [
        Positioned(
            top: 32,
            child: Container(
              height: 240,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image: DecorationImage(
                      image: NetworkImage(widget.imageUrl), fit: BoxFit.fill)),
            )),
        ListView(
          children: [
            SizedBox(
              height: 240,
            ),
            Container(
              width: MediaQuery.of(context).size.width,
              height: 208,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.fromLTRB(24, 32, 24, 20),
                    child: Text(
                      widget.title,
                      style: TextStyle(
                          fontSize: 24.0, fontWeight: FontWeight.bold),
                    ),
                  ),
                  Padding(
                      padding: EdgeInsets.fromLTRB(24, 0, 24, 0),
                      child: Container(
                        // color: Colors.green[100],
                        height: 100,
                        child: Row(
                          children: [
                            Expanded(
                                flex: 1,
                                child: Center(
                                    child: ClipOval(
                                  child: Image.network(widget.avatarUrl),
                                ))),
                            Expanded(
                                flex: 3,
                                child: Container(
                                  transform:
                                      Matrix4.translationValues(-20, 0, 0),
                                  child: Center(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Spacer(),
                                        Expanded(
                                          child: Text(
                                            widget.id,
                                            style: TextStyle(
                                                fontSize: 16.0,
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                        Expanded(
                                          child: Text(
                                            widget.date,
                                            style:
                                                TextStyle(color: Colors.grey),
                                          ),
                                        ),
                                        Spacer()
                                      ],
                                    ),
                                  ),
                                )),
                            Expanded(
                              flex: 2,
                              child: Center(
                                  child: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    flag = !flag;
                                  });
                                  !flag
                                      ? Toast.toast(context,
                                          msg: "已关注",
                                          position: ToastPostion.bottom,
                                          bgColor:
                                              Color.fromRGBO(52, 45, 45, 1))
                                      : Toast.toast(context,
                                          msg: "取消关注",
                                          position: ToastPostion.bottom,
                                          bgColor:
                                              Color.fromARGB(255, 52, 45, 45));
                                },
                                child: Container(
                                    height: 36,
                                    width: 72,
                                    decoration: BoxDecoration(
                                        color: flag
                                            ?  Color.fromRGBO(98, 197, 241, 100)
                                            : Colors.grey[500],
                                        borderRadius:
                                            BorderRadius.circular(12)),
                                    child: Center(
                                      child: Text(
                                        flag ? '＋ 关注' : '取消关注',
                                        style: TextStyle(color: Colors.white),
                                      ),
                                    )),
                              )),
                            )
                          ],
                        ),
                      ))
                ],
              ),
            ),
            Padding(
                padding: EdgeInsets.all(16),
                child: Container(
                  transform: Matrix4.translationValues(0, -36, 0),
                  child: Text(
                    widget.subtitle,
                    style: TextStyle(fontSize: 16.0),
                  ),
                ))
          ],
        ),
        Positioned(
            top: 60,
            left: 18,
            child: Opacity(
                opacity: 0.5,
                child: GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Container(
                    height: 36,
                    width: 36,
                    decoration: BoxDecoration(
                        color: Colors.grey[500],
                        borderRadius: BorderRadius.circular(18)),
                    child: Icon(
                      Icons.chevron_left_rounded,
                      color: Colors.white,
                      size: 36,
                    ),
                  ),
                )))
      ],
    ));
  }
}




// (下面) 天气预警条

class WeatherFunc extends StatelessWidget {
  final String text_1a;
  final String text_1;
  final String text_2;
  final String assetimage;
  final String networkimage;
  const WeatherFunc({super.key, required this.text_1, required this.text_2, required this.assetimage, required this.text_1a, required this.networkimage});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => WeatherScreen(text_1a: text_1a, text_2: text_2, assetimage: assetimage, networkimage: networkimage)));
      },
      child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1), // 阴影颜色，使用`withOpacity`设置透明度
                  spreadRadius: 5, // 阴影的扩散程度
                  blurRadius: 7, // 模糊半径
                  offset: Offset(0, 3), // 阴影偏移量
                ),
              ],
              ),
            margin: EdgeInsets.all(12),
            padding: EdgeInsets.only(top: 20),
            height: 100,
            width: 0.96*MediaQuery.of(context).size.width,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Expanded(
                  flex: 1,
                  child: SizedBox(width: 20),
                ),
                Expanded(
                  flex: 5,
                  child: Center(
                    child: Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(image: DecorationImage(image: AssetImage(assetimage),fit: BoxFit.fill)),
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: SizedBox(width: 20),
                ),
                Expanded(
                  flex: 20,
                  child: Container(
                    alignment: Alignment.centerLeft,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(text_1,style: TextStyle(fontSize: 18,)),
                        SizedBox(height: 4),
                        Text(text_2,style: TextStyle(color: Colors.black54),)
                      ],
                    )
                  ),
                )
              ],
            ),
          ),
    );
  }
}


// (下面) 小贴士条

class TipFunc extends StatelessWidget {
  final String image_icon;
  final String tip_text;
  const TipFunc({super.key, required this.image_icon, required this.tip_text});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Spacer(),
        Container(
          decoration: BoxDecoration(image: DecorationImage(image: AssetImage(image_icon),fit: BoxFit.fill)),
          height: 100,
          width: 100,
        ),
        Spacer(),
        Text(tip_text,style: TextStyle(fontSize: 16,color: Colors.black87),),
        Spacer()
      ],
    );
  }
}