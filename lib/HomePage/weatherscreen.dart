

import 'package:flutter/material.dart';

import 'tool/func.dart';



// 大雾橙色预警页

class WeatherScreen extends StatelessWidget {
  final String text_1a;
  final String text_2;
  final String assetimage;
  final String networkimage;
  const WeatherScreen({super.key, required this.text_1a, required this.text_2, required this.assetimage, required this.networkimage,});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
      children: [

        Container(
          transform: Matrix4.translationValues(40, -20, 0),
          height: 200,
          width: MediaQuery.of(context).size.width,
          child: Center(
            child: Container(
            decoration: BoxDecoration(
              // color: Colors.green[100],
              borderRadius: BorderRadius.circular(16),
              ),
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
                      decoration: BoxDecoration(image: DecorationImage(image: AssetImage(assetimage),fit: BoxFit.contain)),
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
                        Text(text_1a,style: TextStyle(fontSize: 18,)),
                        SizedBox(height: 4),
                        Text(text_2,style: TextStyle(color: Colors.black54),)
                      ],
                    )
                  ),
                )
              ],
            ),
          ),
          ),
        ),

        Container(
          transform: Matrix4.translationValues(0, -60, 0),
          margin: EdgeInsets.fromLTRB(20, 8, 20, 8),
          height: 240,
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            image: DecorationImage(image: NetworkImage(networkimage),fit: BoxFit.cover),
            color: Colors.green[100],
          ),
        ),

        Container(
          margin: EdgeInsets.fromLTRB(24, 0, 24, 0),
          height: 40,
          width: MediaQuery.of(context).size.width,
          child: Text('农业小贴士',style: TextStyle(fontSize: 20,fontWeight: FontWeight.w600,color: Colors.black54),)
        ),

        Container(

          decoration: BoxDecoration(color: Colors.white),
          height: 160,
          width: MediaQuery.of(context).size.width,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Center(child: TipFunc(image_icon: 'images/image_icon_1.png', tip_text: '(关注)生长')),
              ),
              Expanded(
                child: Center(child: TipFunc(image_icon: 'images/image_icon_2.png', tip_text: '(加快)除草')),
              ),
              Expanded(
                child: Center(child: TipFunc(image_icon: 'images/image_icon_3.png', tip_text: '(尽快摘取)果实')),
              ),
            ],
          ),
        ),
        SizedBox(height: 20,),
        Container(
          decoration: BoxDecoration(color: Colors.white),
          height: 160,
          width: MediaQuery.of(context).size.width,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Center(child: TipFunc(image_icon: 'images/image_icon_4.png', tip_text: '不适宜浇水')),
              ),
              Expanded(
                child: Center(child: TipFunc(image_icon: 'images/image_icon_5.png', tip_text: '不适宜播种')),
              ),
              Expanded(
                child: Center(child: TipFunc(image_icon: 'images/image_icon_6.png', tip_text: '不适宜育种')),
              ),
            ],
          ),
        ),
        SizedBox(height: 40,),
        Container(
          margin: EdgeInsets.fromLTRB(24, 0, 24, 0),
          height: 40,
          width: MediaQuery.of(context).size.width,
          child: Text('生活小提示',style: TextStyle(fontSize: 20,fontWeight: FontWeight.w600,color: Colors.black54),)
        ),
        Container(

          decoration: BoxDecoration(color: Colors.white),
          height: 160,
          width: MediaQuery.of(context).size.width,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Center(child: TipFunc(image_icon: 'images/image_icon_7.png', tip_text: '增添衣物')),
              ),
              Expanded(
                child: Center(child: TipFunc(image_icon: 'images/image_icon_8.png', tip_text: '关闭门窗')),
              ),
              Expanded(
                child: Center(child: TipFunc(image_icon: 'images/image_icon_9.png', tip_text: '减少出行')),
              ),
            ],
          ),
        ),
        SizedBox(height: 20,),
        Container(
          decoration: BoxDecoration(color: Colors.white),
          height: 160,
          width: MediaQuery.of(context).size.width,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Center(child: TipFunc(image_icon: 'images/image_icon_10.png', tip_text: '小心车辆')),
              ),
              Expanded(
                child: Center(child: TipFunc(image_icon: 'images/image_icon_11.png', tip_text: '小心行人')),
              ),
              Expanded(
                child: SizedBox()
              ),
            ],
          ),
        ),
        
      ],
    ),
    );
  }
}