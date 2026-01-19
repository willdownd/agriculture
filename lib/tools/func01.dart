import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';



//在下面书写项目进度
/**
 * 1 签到一栏的小图标组件（4个共用一个组件） -> 组件封装
 * 2 小麦简介一栏的图标组件（4个共用一个组件） -> 组件封装
 * 3 地形/营养价值一栏的图标组件（10个共用一个组件） -> 组件封装
 * 4 春小麦/冬小麦一栏的图标组件（2个共用一个组件） -> 组件封装
 * 5 天气一栏的组件封装（1个）
 * 6 另外还有一个搜索框（简单写）
 */
//4 春小麦/冬小麦一栏的图标组件（2个共用一个组件） -> 组件封装
class Icon_Item_4 extends StatelessWidget {
  final bool flag;
  const Icon_Item_4({super.key, required this.flag});

  @override
  Widget build(BuildContext context) {
    return Container(
      // color: Colors.green[200],
      width: (MediaQuery.of(context).size.width- 20*2 -2*2) /2,
      child: Center(
        child: Text.rich(
          TextSpan(
            children: [
              TextSpan(text: flag?"春棉花  ":"夏棉花  ",style: const TextStyle(fontSize: 16,color: Color.fromARGB(255, 197, 128, 49),fontWeight: FontWeight.w700)),
              TextSpan(text: flag?"华北平原中南部  >":"长江中下游平原  >",style: const TextStyle(fontSize: 11,color: Colors.black54,fontWeight: FontWeight.w600))
            ]
          )
        ),
      ),
    );
  }
}


//3 地形/营养价值一栏的图标组件（10个共用一个组件） -> 组件封装
class Icon_Item_3 extends StatelessWidget {
  final String imageurl;
  final String content;
  const Icon_Item_3({super.key, required this.imageurl, required this.content});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: (MediaQuery.of(context).size.width -16*2)/5,
      // color: Colors.red[200],
      child: Column(
        children: [
          Container(
            transform: Matrix4.translationValues(0, 8, 0),
            height: (100 -4*2) *0.74,
            decoration: BoxDecoration(
              // color: Colors.green[200],
              // image: DecorationImage(image: AssetImage(imageurl),fit: BoxFit.contain)
            ),
            child: Center(
                child: Container(
                margin: EdgeInsets.fromLTRB(0, 16, 0, 16),
                height: 40,
                width: 40,
                decoration: BoxDecoration(image: DecorationImage(image: AssetImage(imageurl),fit: BoxFit.contain)),
              ),
            ),
          ),
          Container(
            height: (100 -4*2) *0.26,
            // color: Colors.purple[200],
            child: Center(
              child: Text(content,style: const TextStyle(fontSize: 16,color: Colors.black54,fontWeight: FontWeight.w700)),
            ),
          ),
        ],
      ),
    );
  }
}


//2 小麦简介一栏的图标组件（4个共用一个组件） -> 组件封装
class Icon_Item_2 extends StatelessWidget {
  final String imageurl;
  final String content;
  const Icon_Item_2({super.key, required this.imageurl, required this.content});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: (MediaQuery.of(context).size.width- 20*2) /4,
      // color: Colors.red[200],
      child: Container(
        // color: Colors.orange[200],
        margin: const EdgeInsets.fromLTRB(0, 8, 0, 8),
        child: Column(
          children: [
            Container(
              height: (140 -8*2-4*2) * 0.72,
              decoration: BoxDecoration(
                // color: Colors.green[200],
                // image: DecorationImage(image: AssetImage(imageurl),fit: BoxFit.fill,scale: 0.8)
              ),
              child: Center(
                child: Container(
                margin: EdgeInsets.fromLTRB(0, 16, 0, 16),
                height: 48,
                width: 48,
                decoration: BoxDecoration(image: DecorationImage(image: AssetImage(imageurl),fit: BoxFit.fill)),
              ),
              )
            ),
            Container(
              height: (140 -8*2-4*2) * 0.28,
              // color: Colors.purple[200],
              child: Center(
                child: Text(content,style: const TextStyle(fontSize: 14,color: Colors.black54,fontWeight: FontWeight.w700),),
              )
            ),
          ],
        ),
      ),
    );
  }
}


//1 签到一栏的小图标组件（4个共用一个组件） -> 组件封装
class Icon_Item_1 extends StatelessWidget {
  final String imageurl;
  const Icon_Item_1({super.key, required this.imageurl});

  @override
  Widget build(BuildContext context) {
    return Container(
      // padding: EdgeInsets.all(8),
      // margin: EdgeInsets.fromLTRB(4, 0, 4, 0),
      height: 48,
      width: 48,
      decoration: BoxDecoration(
        // color: Colors.red[200],
        // image: DecorationImage(image: AssetImage(imageurl),fit: BoxFit.cover)
        ),
        child: Center(
          child: Container(
          height: 42,
          width: 42,
          decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(imageurl),fit: BoxFit.cover)
        ),
        ),
        )
    );
  }
}


//6 另外还有一个搜索框（简单写）
class MySearchBar extends StatelessWidget {
  const MySearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(4, 0, 4, 0),
      height: 60,
      width: MediaQuery.of(context).size.width - 8*2 - 60*4 -8 + 8*4-26,
      // decoration: BoxDecoration(color: Colors.red[200]),
      child: Container(
        margin: const EdgeInsets.fromLTRB(0, 8, 0, 8),
        // color: Colors.green[200],
        child: const SearchBar(
          elevation:MaterialStatePropertyAll(0),
          backgroundColor: MaterialStatePropertyAll(Color.fromRGBO(221, 234, 246, 100),),
          leading: Icon(Icons.search,color: Colors.white),
          hintText: "点击搜索",
          hintStyle: MaterialStatePropertyAll(TextStyle(color: Colors.white,fontSize: 16)),
          trailing: [
            Icon(Icons.multitrack_audio_rounded,color: Colors.white),
          ],
        ),
      ),
    );
  }
}






//7 环形进度条组件封装
class CircularPercentIndicator_Item extends StatelessWidget {
  final double percent_value;
  final String percent_content;
  final String content_title;
  final Color? progressColor;
  const CircularPercentIndicator_Item({super.key, required this.percent_value, required this.percent_content, required this.content_title, required this.progressColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      // color: Colors.yellow[400],
      width: (((MediaQuery.of(context).size.width -20*2 -6*2 -4)/2) -16*2)/3,
      child: Center(
        child: CircularPercentIndicator(
          radius: 18.0,
          lineWidth: 4.0,
          animation: true,
          percent: percent_value,
          center: new Text(
          percent_content,
          style:
              new TextStyle(fontWeight: FontWeight.bold, fontSize: 7.0),
          ),
          footer: new Text(
          content_title,
          style:
              new TextStyle(fontWeight: FontWeight.bold, fontSize: 10.0),
          ),
          circularStrokeCap: CircularStrokeCap.round,
          progressColor: progressColor,
      ),
      ),
    );
  }
}


//8 给棉花施肥一栏 组件封装（3个共用一个组件）
class True_Flase_Item_Field extends StatelessWidget {
  final String content_title;
  const True_Flase_Item_Field({super.key, required this.content_title});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerLeft,
      height: 68/3,
      // color: Colors.green[200],
      child: Row(
        children: [
          SizedBox(
            width: 12,
            child: Center(
              child: Container(
                width: 4,
                height: 4,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2),
                  color: Colors.black
                ),
              ),
            ),
          ),
          Text(content_title,style: TextStyle(color: Colors.black54,fontSize: 14,fontWeight: FontWeight.w600),),
          Spacer(),
          SizedBox(
            width: 16,
            child: Center(
              child: Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(
                  image: DecorationImage(image: AssetImage("assets/qd_zong/true.png"),fit: BoxFit.contain)
                ),                                              ),
            ),
          ),
          SizedBox(width: 4,),
          SizedBox(
            width: 16,
            child: Center(
              child: Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(
                  image: DecorationImage(image: AssetImage("assets/qd_zong/false.png"),fit: BoxFit.contain)
                ),                                              ),
            ),
          ),
        ],
      )
    );
  }
}













