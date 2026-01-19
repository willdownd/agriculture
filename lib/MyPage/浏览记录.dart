import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// import 'HomePage/news.dart';
import 'main2.dart';
import '编辑.dart';
import '自定义.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:io';
import '植物.dart';
// class MyBppp extends StatefulWidget{
//   State<MyBppp> createState()=> _MyBppp();
// }
// class _MyBppp extends State<MyBppp>{
//   @override
//   Widget build(BuildContext context) {
//     // TODO: implement build
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         backgroundColor: Colors.white,
//         appBar: AppBar(
//           backgroundColor: Colors.green,
//           centerTitle: true,
//           title: Text("浏览记录",style:TextStyle(
//             fontSize: 18,color: Colors.black
//           ) ,),
//         ),
//         body: ListView(
//           children: [
//             News(title: '“合理膳食，健康消费”倡议书发布'
//                 , subtitle: '2024年1月13日早晨至上午，天津、河北中南部、河南中东部、山东、江苏、安徽北部、湖北中部等地有大雾天气，其中，河北中南部、山东北部和南部、江苏中北部等地的部分地区有能见度不足500米的浓雾，局地有能见度不足50米的特强浓雾。'
//                 , date: 'Jan 1, 2022'
//                 , imageUrl: 'https://p5.img.cctvpic.com/photoworkspace/2024/01/13/2024011314392261584.jpg'
//                 , id: '澎湃新闻客户端'
//                 , avatarUrl: 'https://ts4.cn.mm.bing.net/th?id=OIP-C.59ejMMLDLpwXNEfvdx4gpgHaHa&w=250&h=250&c=8&rs=1&qlt=90&o=6&dpr=1.3&pid=3.1&rm=2'
//             ),
//
//             News(title: '“合理膳食，健康消费”倡议书发布'
//                 , subtitle: '2024年1月13日早晨至上午，天津、河北中南部、河南中东部、山东、江苏、安徽北部、湖北中部等地有大雾天气，其中，河北中南部、山东北部和南部、江苏中北部等地的部分地区有能见度不足500米的浓雾，局地有能见度不足50米的特强浓雾。'
//                 , date: 'Jan 1, 2022'
//                 , imageUrl: 'https://p5.img.cctvpic.com/photoworkspace/2024/01/13/2024011314392261584.jpg'
//                 , id: '澎湃新闻客户端'
//                 , avatarUrl: 'https://ts4.cn.mm.bing.net/th?id=OIP-C.59ejMMLDLpwXNEfvdx4gpgHaHa&w=250&h=250&c=8&rs=1&qlt=90&o=6&dpr=1.3&pid=3.1&rm=2'
//             ),
//
//             News(title: '“合理膳食，健康消费”倡议书发布'
//               , subtitle: '2024年1月13日早晨至上午，天津、河北中南部、河南中东部、山东、江苏、安徽北部、湖北中部等地有大雾天气，其中，河北中南部、山东北部和南部、江苏中北部等地的部分地区有能见度不足500米的浓雾，局地有能见度不足50米的特强浓雾。'
//               , date: 'Jan 1, 2022'
//               , imageUrl: 'https://p5.img.cctvpic.com/photoworkspace/2024/01/13/2024011314392261584.jpg'
//               , id: '澎湃新闻客户端'
//               , avatarUrl: 'https://ts4.cn.mm.bing.net/th?id=OIP-C.59ejMMLDLpwXNEfvdx4gpgHaHa&w=250&h=250&c=8&rs=1&qlt=90&o=6&dpr=1.3&pid=3.1&rm=2',
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//import 'package:flutter/material.dart';
// class MyBppp1 extends StatefulWidget{
//   State<MyBppp1> createState()=> _MyBppp1();
// }
// class _MyBppp1 extends State<MyBppp1>{
//   @override
//   Widget build(BuildContext context) {
//     // TODO: implement build
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         //backgroundColor: Colors.white,
//         appBar: AppBar(
//           backgroundColor: Colors.green,
//           centerTitle: true,
//           title: Text("我的收藏",style:TextStyle(
//               fontSize: 18,color: Colors.black
//           ) ,),
//         ),
//         body: ListView(
//           children: [
//             News(title: '“合理膳食，健康消费”倡议书发布'
//               , subtitle: '2024年1月13日早晨至上午，天津、河北中南部、河南中东部、山东、江苏、安徽北部、湖北中部等地有大雾天气，其中，河北中南部、山东北部和南部、江苏中北部等地的部分地区有能见度不足500米的浓雾，局地有能见度不足50米的特强浓雾。'
//               , date: 'Jan 1, 2022'
//               , imageUrl: 'https://p5.img.cctvpic.com/photoworkspace/2024/01/13/2024011314392261584.jpg'
//               , id: '澎湃新闻客户端'
//               , avatarUrl: 'https://ts4.cn.mm.bing.net/th?id=OIP-C.59ejMMLDLpwXNEfvdx4gpgHaHa&w=250&h=250&c=8&rs=1&qlt=90&o=6&dpr=1.3&pid=3.1&rm=2',
//             ),
//             News(title: '“合理膳食，健康消费”倡议书发布'
//                 , subtitle: '2024年1月13日早晨至上午，天津、河北中南部、河南中东部、山东、江苏、安徽北部、湖北中部等地有大雾天气，其中，河北中南部、山东北部和南部、江苏中北部等地的部分地区有能见度不足500米的浓雾，局地有能见度不足50米的特强浓雾。'
//                 , date: 'Jan 1, 2022'
//                 , imageUrl: 'https://p5.img.cctvpic.com/photoworkspace/2024/01/13/2024011314392261584.jpg'
//                 , id: '澎湃新闻客户端'
//                 , avatarUrl: 'https://ts4.cn.mm.bing.net/th?id=OIP-C.59ejMMLDLpwXNEfvdx4gpgHaHa&w=250&h=250&c=8&rs=1&qlt=90&o=6&dpr=1.3&pid=3.1&rm=2'
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
class MyBpppshoucang extends StatefulWidget{
  State<MyBpppshoucang> createState()=> _MyBpppshoucang();
}
class _MyBpppshoucang extends State<MyBpppshoucang>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
       // backgroundColor: Colors.white,
        appBar: AppBar(
          elevation: 0.0,
          backgroundColor: Colors.white,
          centerTitle: true,
          title: Text("植物收藏",style:TextStyle(
              fontSize: 20,color: Colors.black
          ) ,),
        ),
        body: ListView(
          children: [
            Container(
                height: 100,
                width: 260,
                child: Card(
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                        color: Colors.white, width: 1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Container(
                        height: 15,
                        width: 2,
                      ),
                      ListTile(
                        onTap: (){
                          Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context){
                            return MyApp2();
                          }));
                        },
                        leading: Container(
                            height: 90,
                            width: 90,
                            child: Image.asset("images/a.png",fit: BoxFit.cover,)
                        ),
                        title: Text(" 新陆中86号",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                      ),
                    ],
                  )
                )),
            Container(
                height: 100,
                width: 260,
                child: Card(
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                        color: Colors.white, width: 1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Container(
                        height: 15,
                        width: 2,
                      ),
                      ListTile(
                        onTap: (){
                          Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context){
                            return MyAppzhi();
                          }));
                        },
                        leading: Container(
                          height: 90,
                          width: 90,
                          child: Image.asset("images/b.png",fit: BoxFit.cover,)
                        ),
                        title: Text(" 新海59号",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                        // trailing: Icon(Icons.keyboard_arrow_right,size:60,),
                      ),
                    ],
                  )
                )),
            Container(
                height: 100,
                width: 260,
                child: Card(
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                        color: Colors.white, width: 1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Container(
                        height: 15,
                        width: 2,
                      ),
                      ListTile(
                        onTap: (){
                          Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context){
                            return MyAppzhi();
                          }));
                        },
                        leading: Container(
                          height:90,
                          width:90,
                          child: Image.asset("images/c.png",fit: BoxFit.cover,)
                        ),
                        title: Text("新海62号",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                        // trailing: Icon(Icons.keyboard_arrow_right,size:60,),
                      ),
                    ],
                  )
                )),
            Container(
                height: 100,
                width: 260,
                child: Card(
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                        color: Colors.white, width: 1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Container(
                        height: 15,
                        width: 2,
                      ),
                      ListTile(
                        onTap: (){
                          Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context){
                            return MyApp4();
                          }));
                        },
                        leading: Container(
                          height:90,
                          width:90,
                          child: Image.asset("images/d.png",fit: BoxFit.cover,)
                        ),
                        title: Text("新海63号",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                      ),
                    ],
                  )
                ))
          ],
        ),
      ),
    );
  }
}
class MyBppp3 extends StatefulWidget{
  State<MyBppp3> createState()=> _MyBppp3();
}
class _MyBppp3 extends State<MyBppp3>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        //backgroundColor: Colors.white,
        appBar: AppBar(
          elevation: 0.0,
            backgroundColor: Colors.green,
          centerTitle: true,
          title: Text("识别历史",style:TextStyle(
              fontSize: 18,color: Colors.black
          ) ,),
        ),
        body: ListView(
          children: [
            Container(
                height: 250,
                width: 260,
                child: Card(
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                        color: Colors.white, width: 1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            height: 200,
                            width: 270,
                            child: Image.network("https://img0.baidu.com/it/u=1025551015,183209349&fm=253&fmt=auto&app=138&f=JPEG?w=562&h=500",fit: BoxFit.cover,),
                          )
                        ],
                      ),
                      Row(children: [
                        Text("2024/03/23 19:54:36")
                      ],)
                    ],
                  ),
                )
            ),
            Container(
                height: 250,
                width: 260,
                child: Card(
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                        color: Colors.white, width: 1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            height: 200,
                            width: 270,
                            child: Image.network("https://img1.baidu.com/it/u=1146502952,1047528661&fm=253&fmt=auto&app=138&f=JPEG?w=500&h=375",fit: BoxFit.cover,),
                          )
                        ],
                      ),
                      Row(children: [
                        Text("2024/03/22 11:18:47")
                      ],)
                    ],
                  ),
                )
            ),
            Container(
                height: 250,
                width: 260,
                child: Card(
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                        color: Colors.white, width: 1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            height: 200,
                            width: 270,
                            child: Image.network("https://img1.baidu.com/it/u=2735753400,3496292258&fm=253&fmt=auto&app=138&f=JPEG?w=379&h=275",fit: BoxFit.cover,),
                          )
                        ],
                      ),
                      Row(children: [
                        Text("2024/03/14 19:58:11")
                      ],)
                    ],
                  ),
                )
            )
          ],
        ),
      ),
    );
  }
}
class MyBppp4 extends StatefulWidget{
  State<MyBppp4> createState()=> _MyBppp4();
}
class _MyBppp4 extends State<MyBppp4>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        //backgroundColor: Colors.white,
        appBar: AppBar(
          elevation: 0.0,
          backgroundColor: Colors.green,
          centerTitle: true,
          title: Text("版本信息",style:TextStyle(
              fontSize: 18,color: Colors.black
          ) ,),
        ),
      ),
    );
  }
}
class MyBppp5 extends StatefulWidget{
  State<MyBppp5> createState()=> _MyBppp5();
}
class _MyBppp5 extends State<MyBppp5>{
  late SharedPreferences _prefs;
  Future<File> _loadPrefs() async {
    _prefs = await SharedPreferences.getInstance();
    final imagePath = _prefs.getString('imagePath');
    if (imagePath != null) {
      return File(imagePath);
    } else {
      return File('https://img.zcool.cn/community/01ae605cd05713a8012141689d97ab.jpg@2o.jpg');
    }
  }
  @override
  Widget build(BuildContext context) {
    final nicknameModel = Provider.of<NicknameModel1>(context);
    // TODO: implement build
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        //backgroundColor: Colors.white,
        appBar: AppBar(
          elevation: 0.0,
          backgroundColor: Color.fromARGB(100, 44, 164, 208),
          centerTitle: true,
          title: Text("我的动态",style:TextStyle(
              fontSize: 18,color: Colors.black
          ) ,),
        ),
        body: ListView(
          children: [
            Container(
                height: 330,
                width: 260,
                child: Card(
                  shape: RoundedRectangleBorder(
                      side: BorderSide(
                          color: Colors.white, width: 1),
                      borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      ListTile(
                        leading: Container(
                            width: 50,
                            height:100,
                            child:InkWell(
                              onTap: (){Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context){
                                return MyApp1();
                              }));},
                              child:
                              FutureBuilder(
                                future: _loadPrefs(),
                                builder: (BuildContext context, AsyncSnapshot<File> snapshot) {
                                  if (snapshot.connectionState == ConnectionState.done) {
                                    return CircleAvatar(
                                        radius: 40,
                                        backgroundImage:FileImage(snapshot.data!) as ImageProvider<Object>?
                                    );
                                  } else {
                                    return CircularProgressIndicator();
                                  }
                                },
                              ),
                            )
                        ),
                        title: Text(nicknameModel.nickname,style: TextStyle(
                            fontSize: 18,fontWeight: FontWeight.bold
                        ),
                        ),
                        subtitle: Text("24-3-18"),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("  能帮我看一下这是什么问题吗？",style: TextStyle(fontSize: 18),),
                        ],
                      ),
                      Row(
                        children: [
                          Container(
                            height: 5,
                            width: 10,
                          ),
                          Container(
                            height: 200,
                            width: 270,
                            child: Image.network("https://img2.baidu.com/it/u=2474777696,3712628524&fm=253&fmt=auto&app=138&f=JPEG?w=500&h=363",fit: BoxFit.cover,),
                          )
                        ],
                      )
                    ],
                  ),
                ),
            )
          ],
        ),
      ),
    );
  }
}
class MyBppp6 extends StatefulWidget{
  State<MyBppp6> createState()=> _MyBppp6();
}
class _MyBppp6 extends State<MyBppp6>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        //backgroundColor: Colors.white,
        appBar: AppBar(
          elevation: 0.0,
          backgroundColor: Color.fromARGB(100, 44, 164, 208),
          centerTitle: true,
          title: Text("我的关注",style:TextStyle(
              fontSize: 18,color: Colors.black
          ) ,),
        ),
        body:ListView(
          children: [
            ListTile(
              leading: InkWell(
                onTap: (){},
                child: Container(
                  height: 60,
                  width: 60,
                  child: CircleAvatar(
                      radius: 40,
                      backgroundImage:NetworkImage("https://t7.baidu.com/it/u=3713375227,571533122&fm=193&f=GIF")
                  ),
                ),
              ),
              title: Text("农博士一",style: TextStyle(
                fontSize: 18,fontWeight: FontWeight.bold
              ),
              ),
              subtitle: Text("权威农业问题为您解答"),
            ),
            ListTile(
              leading: InkWell(
                onTap: (){},
                child: Container(
                  height: 60,
                  width: 60,
                  child: CircleAvatar(
                      radius: 40,
                      backgroundImage:NetworkImage("https://t7.baidu.com/it/u=124476473,2583135375&fm=193&f=GIF")
                  ),
                ),
              ),
              title: Text("农博士二",style: TextStyle(
                  fontSize: 18,fontWeight: FontWeight.bold
              ),
              ),
              subtitle: Text("权威农业问题为您解答"),
            ),
            ListTile(
              leading: InkWell(
                onTap: (){},
                child: Container(
                  height: 60,
                  width: 60,
                  child: CircleAvatar(
                      radius: 40,
                      backgroundImage:NetworkImage("https://t7.baidu.com/it/u=1811223786,2017754440&fm=193&f=GIF")
                  ),
                ),
              ),
              title: Text("农博士三",style: TextStyle(
                  fontSize: 18,fontWeight: FontWeight.bold
              ),
              ),
              subtitle: Text("权威农业问题为您解答"),
            ),
            ListTile(
              leading: InkWell(
                onTap: (){},
                child: Container(
                  height: 60,
                  width: 60,
                  child: CircleAvatar(
                      radius: 40,
                      backgroundImage:NetworkImage("https://t7.baidu.com/it/u=836228418,3299829885&fm=193&f=GIF")
                  ),
                ),
              ),
              title: Text("农博士四",style: TextStyle(
                  fontSize: 18,fontWeight: FontWeight.bold
              ),
              ),
              subtitle: Text("权威农业问题为您解答"),
            )
          ],
        ),
      ),
    );
  }
}
class MyBppp7 extends StatefulWidget{
  State<MyBppp7> createState()=> _MyBppp7();
}
class _MyBppp7 extends State<MyBppp7>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        //backgroundColor: Colors.white,
        appBar: AppBar(
          elevation: 0.0,
          backgroundColor: Color.fromARGB(100, 44, 164, 208),
          centerTitle: true,
          title: Text("我的粉丝",style:TextStyle(
              fontSize: 18,color: Colors.black
          ) ,),
        ),
        body: ListView(
          children: [
            ListTile(
              leading: InkWell(
                onTap: (){},
                child: Container(
                  height: 60,
                  width: 60,
                  child: CircleAvatar(
                      radius: 40,
                      backgroundImage:NetworkImage("https://img2.baidu.com/it/u=342698367,3170367310&fm=253&fmt=auto&app=120&f=JPEG?w=627&h=418")
                  ),
                ),
              ),
              title: Text("农户一",style: TextStyle(
                  fontSize: 18,fontWeight: FontWeight.bold
              ),
              ),
              subtitle: Text("小麦种植专业户"),
            ),
            ListTile(
              leading: InkWell(
                onTap: (){},
                child: Container(
                  height: 60,
                  width: 60,
                  child: CircleAvatar(
                      radius: 40,
                      backgroundImage:NetworkImage("https://img2.baidu.com/it/u=730807233,913491932&fm=253&fmt=auto&app=120&f=JPEG?w=750&h=500")
                  ),
                ),
              ),
              title: Text("农户二",style: TextStyle(
                  fontSize: 18,fontWeight: FontWeight.bold
              ),
              ),
              subtitle: Text("苹果种植专业户"),
            ),
            ListTile(
              leading: InkWell(
                onTap: (){},
                child: Container(
                  height: 60,
                  width: 60,
                  child: CircleAvatar(
                      radius: 40,
                      backgroundImage:NetworkImage("https://img2.baidu.com/it/u=1903771117,2391579827&fm=253&fmt=auto&app=120&f=JPEG?w=760&h=500")
                  ),
                ),
              ),
              title: Text("农户三",style: TextStyle(
                  fontSize: 18,fontWeight: FontWeight.bold
              ),
              ),
              subtitle: Text("桃子种植专业户"),
            ),
          ],
        ),
      ),
    );
  }
}