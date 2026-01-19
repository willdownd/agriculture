import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/rendering.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:io';
import 'package:flutter/services.dart';
//账号安全
// class MyApp4 extends StatefulWidget{
//   State<MyApp4>  createState()=>_MyApp4();
// }
// class _MyApp4 extends State<MyApp4>{
//   @override
//   Widget build(BuildContext context) {
//     // TODO: implement build
//     return  Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         centerTitle: true,
//         title: Text("账号安全",style: TextStyle(fontSize: 18,color: Colors.black,fontWeight: FontWeight.bold),),
//       ),
//       body: ListView(
//         children: [
//           Container(
//             height: 15,
//             width: 5,
//           ),
//           Text("   账号",style: TextStyle(fontSize: 13,color: Colors.black54),),
//           Container(
//             height: 10,
//             width: 5,
//           ),
//           Container(
//             height: 200,
//             width: double.infinity,
//             child: Card(
//               color: Colors.white,
//               shape: RoundedRectangleBorder(
//                   side: BorderSide(color: Color.fromARGB(100, 250, 224, 100),width: 1),
//                   borderRadius: BorderRadius.circular(13)
//               ),
//               child:Column(
//                 children: [
//                   ListTile(
//                     onTap: (){},
//                     title: Text("修改登录密码",style: TextStyle(fontSize: 15),),
//                     trailing: Container(
//                       height: 50,
//                       width: 90,
//                       child: Row(
//                         children: [
//                           Text("等级：",style: TextStyle(fontSize: 13,color: Colors.black54),),
//                           Text("中",style: TextStyle(fontSize: 13,color: Colors.red),),
//                           Icon(Icons.keyboard_arrow_right,color: Colors.black54,)
//                         ],
//                       ),
//                     )
//                   ),
//                   ListTile(
//                     onTap: (){},
//                     title: Text("修改手机号码",style: TextStyle(fontSize: 15),),
//                     trailing: Container(
//                       height: 50,
//                       width: 120,
//                       child: Row(
//                         children: [
//                           Text("150****4567",style: TextStyle(fontSize: 13,color: Colors.black54),),
//                           // Text("中",style: TextStyle(fontSize: 13,color: Colors.red),),
//                           Icon(Icons.keyboard_arrow_right,color: Colors.black54,)
//                         ],
//                       ),
//                     )
//                   ),
//                   ListTile(
//                     onTap: (){},
//                     title: Text("账号绑定管理",style: TextStyle(fontSize: 15),),
//                     subtitle: Text("绑定/解绑微信、QQ等账号",style: TextStyle(fontSize: 13,color: Colors.black54),),
//                     trailing: Container(
//                       height: 50,
//                       width: 28,
//                       child: Row(
//                         children: [
//                           // Text("等级：",style: TextStyle(fontSize: 13,color: Colors.black54),),
//                           // Text("中",style: TextStyle(fontSize: 13,color: Colors.red),),
//                           Icon(Icons.keyboard_arrow_right,color: Colors.black54,)
//                         ],
//                       ),
//                     )
//                   )
//                 ],
//               ),)
//           )
//         ],
//       )
//     );
//   }
//
// }
//隐私设置
class MyApp5 extends StatefulWidget{
  State<MyApp5>  createState()=>_MyApp5();
}
class _MyApp5 extends State<MyApp5>{
  bool flag=true;
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
        appBar: AppBar(
          elevation: 0.0,
          backgroundColor: Colors.white,
          centerTitle: true,
          title: Text("隐私设置",style: TextStyle(fontSize: 18,color: Colors.black,fontWeight: FontWeight.bold),),
        ),
        body: ListView(
          children: [
            Container(
              height: 15,
              width: 5,
            ),
            Text("   个人信息管理",style: TextStyle(fontSize: 13,color: Colors.black54),),
            Container(
              height: 10,
              width: 5,
            ),
            Container(
                height: 130,
                width: double.infinity,
                child: Card(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                      side: BorderSide(color: Color.fromARGB(100, 250, 224, 100),width: 1),
                      borderRadius: BorderRadius.circular(13)
                  ),
                  child:Column(
                    children: [
                      ListTile(
                        onTap: (){},
                        title: Text("个人信息查询",style: TextStyle(fontSize: 15),),
                        trailing: Container(
                          height: 50,
                          width: 30,
                          child: Row(
                            children: [
                              // Text("等级：",style: TextStyle(fontSize: 13,color: Colors.black54),),
                              // Text("中",style: TextStyle(fontSize: 13,color: Colors.red),),
                              Icon(Icons.keyboard_arrow_right,color: Colors.black54,)
                            ],
                          ),
                        )
                      ),
                      ListTile(
                        onTap: (){},
                        title: Text("个人信息下载",style: TextStyle(fontSize: 15),),
                        trailing:Container(
                          height: 50,
                          width: 30,
                          child:  Row(
                            children: [
                              //Text("150****4567",style: TextStyle(fontSize: 13,color: Colors.black54),),
                              // Text("中",style: TextStyle(fontSize: 13,color: Colors.red),),
                              Icon(Icons.keyboard_arrow_right,color: Colors.black54,)
                            ],
                          ),
                        )
                      ),
                    ],
                  ),)
            ),
            Container(
              height: 15,
              width: 5,
            ),
            Text("   系统管理",style: TextStyle(fontSize: 13,color: Colors.black54),),
            Container(
              height: 10,
              width: 5,
            ),
            Container(
                height: 70,
                width: double.infinity,
                child: Card(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                      side: BorderSide(color: Color.fromARGB(100, 250, 224, 100),width: 1),
                      borderRadius: BorderRadius.circular(13)
                  ),
                  child:Column(
                    children: [
                      ListTile(
                        onTap: (){},
                        title: Text("系统权限管理",style: TextStyle(fontSize: 15),),
                        trailing: Container(
                          height: 50,
                          width: 30,
                          child: Row(
                            children: [
                              // Text("等级：",style: TextStyle(fontSize: 13,color: Colors.black54),),
                              // Text("中",style: TextStyle(fontSize: 13,color: Colors.red),),
                              Icon(Icons.keyboard_arrow_right,color: Colors.black54,)
                            ],
                          ),
                        )
                      ),
                    ],
                  ),)
            ),
            Container(
              height: 15,
              width: 5,
            ),
            Text("   个人信息管理",style: TextStyle(fontSize: 13,color: Colors.black54),),
            Container(
              height: 10,
              width: 5,
            ),
            Container(
                height: 120,
                width: double.infinity,
                child: Card(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                      side: BorderSide(color: Color.fromARGB(100, 250, 224, 100),width: 1),
                      borderRadius: BorderRadius.circular(13)
                  ),
                  child:Column(
                    children: [
                      ListTile(
                        onTap: (){},
                        title: Text("个人主页管理",style: TextStyle(fontSize: 15),),
                        trailing:Container(
                          height: 50,
                          width: 30,
                          child:  Row(
                            children: [
                              // Text("等级：",style: TextStyle(fontSize: 13,color: Colors.black54),),
                              // Text("中",style: TextStyle(fontSize: 13,color: Colors.red),),
                              Icon(Icons.keyboard_arrow_right,color: Colors.black54,)
                            ],
                          ),
                        )
                      ),
                      ListTile(
                        onTap: (){},
                        title: Text("个人主页权限管理",style: TextStyle(fontSize: 15),),
                        trailing: Container(
                          height: 50,
                          width: 30,
                          child: Row(
                            children: [
                              //Text("150****4567",style: TextStyle(fontSize: 13,color: Colors.black54),),
                              // Text("中",style: TextStyle(fontSize: 13,color: Colors.red),),
                              Icon(Icons.keyboard_arrow_right,color: Colors.black54,)
                            ],
                          ),
                        )
                      ),
                    ],
                  ),)
            ),
            Container(
              height: 15,
              width: 5,
            ),
            Text("   个人信息管理",style: TextStyle(fontSize: 13,color: Colors.black54),),
            Container(
              height: 10,
              width: 5,
            ),
            Container(
                height: 170,
                width: double.infinity,
                child: Card(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                      side: BorderSide(color: Color.fromARGB(100, 250, 224, 100),width: 1),
                      borderRadius: BorderRadius.circular(13)
                  ),
                  child:Column(
                    children: [
                      ListTile(
                          onTap: (){},
                          title: Text("推荐管理",style: TextStyle(fontSize: 15),),
                          trailing: Container(
                            height: 50,
                            width: 65,
                            child: Row(
                              children: [
                                // Text("等级：",style: TextStyle(fontSize: 13,color: Colors.black54),),
                                // Text("中",style: TextStyle(fontSize: 13,color: Colors.red),),
                                Switch(value:this.flag, onChanged:(value){
                                  setState(() {
                                    this.flag=value;
                                  });
                                },activeColor: Colors.blue,
                                )
                              ],
                            ),
                          )
                      ),
                      ListTile(
                          onTap: (){},
                          title: Text("个性化内容推荐",style: TextStyle(fontSize: 15),),
                          subtitle: Text("开启后，可以看到更多感兴趣的内容",style: TextStyle(fontSize: 13,color: Colors.black54),),
                          trailing: Container(
                            height: 50,
                            width:65,
                            child: Row(
                              children: [
                                //Text("150****4567",style: TextStyle(fontSize: 13,color: Colors.black54),),
                                // Text("中",style: TextStyle(fontSize: 13,color: Colors.red),),
                                Switch(value:this.flag, onChanged:(value){
                                  setState(() {
                                    this.flag=value;
                                  });
                                },activeColor: Colors.blue,
                                )
                              ],
                            ),
                          )
                      ),

                    ],
                  ),)
            ),
            Container(
              height: 15,
              width: 5,
            ),
          ],
        )
    );
  }

}
class MyApp7 extends StatefulWidget{
  State<MyApp7>  createState()=>_MyApp7();
}
class _MyApp7 extends State<MyApp7>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        elevation: 0.0,
        centerTitle: true,
        backgroundColor: Colors.white,
        title: Text("消息通知",style: TextStyle(fontSize: 18,color: Colors.black,fontWeight: FontWeight.bold),),
      ),
      body:ListView(
        children: [
          Container(
            height: 15,
            width: 5,
          ),
          Text("   应用未打开时",style: TextStyle(fontSize: 13,color: Colors.black54),),
          Container(
            height: 10,
            width: 5,
          ),
          Container(
              height: 140,
              width: double.infinity,
              child: Card(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                      side: BorderSide(color: Color.fromARGB(100, 250, 224, 100),width: 1),
                      borderRadius: BorderRadius.circular(13)
                  ),
                  child:Column(
                    children: [
                      ListTile(
                          onTap: (){},
                          title: Text("系统通知",style: TextStyle(fontSize: 15),),
                          trailing: Container(
                            height: 30,
                            width: 78,
                            child: Row(
                              children: [
                                 Text("已开启",style: TextStyle(fontSize: 13,color: Colors.black54),),
                                // Text("中",style: TextStyle(fontSize: 13,color: Colors.red),),
                                Icon(Icons.keyboard_arrow_right,color: Colors.black54,)
                              ],
                            ),
                          )
                      ),
                    ],
                  )

              )),
          Container(
            height: 15,
            width: 5,
          ),
          Text("   应用内通知",style: TextStyle(fontSize: 13,color: Colors.black54),),
          Container(
            height: 10,
            width: 5,
          ),
          Container(
              height:70,
              width: double.infinity,
              child: Card(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                      side: BorderSide(color: Color.fromARGB(100, 250, 224, 100),width: 1),
                      borderRadius: BorderRadius.circular(13)
                  ),
                  child:Column(
                    children: [
                      ListTile(
                          onTap: (){},
                          title: Text("横幅通知",style: TextStyle(fontSize: 15),),
                          trailing: Container(
                            height: 50,
                            width: 78,
                            child: Row(
                              children: [
                                // Text("等级：",style: TextStyle(fontSize: 13,color: Colors.black54),),
                                // Text("中",style: TextStyle(fontSize: 13,color: Colors.red),),
                                Icon(Icons.keyboard_arrow_right,color: Colors.black54,)
                              ],
                            ),
                          )
                      ),
                    ],
                  )

              )),
          Container(
            height: 15,
            width: 5,
          ),
          Text("   短信通知",style: TextStyle(fontSize: 13,color: Colors.black54),),
          Container(
            height: 10,
            width: 5,
          ),
          Container(
              height:70,
              width: double.infinity,
              child: Card(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                      side: BorderSide(color: Color.fromARGB(100, 250, 224, 100),width: 1),
                      borderRadius: BorderRadius.circular(13)
                  ),
                  child:Column(
                    children: [
                      ListTile(
                          onTap: (){},
                          title: Text("短信通知",style: TextStyle(fontSize: 15),),
                          trailing: Container(
                            height: 50,
                            width: 78,
                            child: Row(
                              children: [
                                // Text("等级：",style: TextStyle(fontSize: 13,color: Colors.black54),),
                                // Text("中",style: TextStyle(fontSize: 13,color: Colors.red),),
                                Icon(Icons.keyboard_arrow_right,color: Colors.black54,)
                              ],
                            ),
                          )
                      ),
                    ],
                  )

              )),
          Container(
            height: 15,
            width: 5,
          ),
          Text("   消息页设置",style: TextStyle(fontSize: 13,color: Colors.black54),),
          Container(
            height: 10,
            width: 5,
          ),
          Container(
              height:70,
              width: double.infinity,
              child: Card(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                      side: BorderSide(color: Color.fromARGB(100, 250, 224, 100),width: 1),
                      borderRadius: BorderRadius.circular(13)
                  ),
                  child:Column(
                    children: [
                      ListTile(
                          onTap: (){},
                          title: Text("消息页设置",style: TextStyle(fontSize: 15),),
                          trailing: Container(
                            height: 50,
                            width: 78,
                            child: Row(
                              children: [
                                // Text("等级：",style: TextStyle(fontSize: 13,color: Colors.black54),),
                                // Text("中",style: TextStyle(fontSize: 13,color: Colors.red),),
                                Icon(Icons.keyboard_arrow_right,color: Colors.black54,)
                              ],
                            ),
                          )
                      ),
                    ],
                  )

              )),
        ],
      ),
    );
  }

}
class MyApp8 extends StatefulWidget{
  State<MyApp8>  createState()=>_MyApp8();
}
class _MyApp8 extends State<MyApp8>{
  bool flag=true;
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 0.0,
        backgroundColor: Colors.white,
        title: Text("通用设置",style: TextStyle(
          fontWeight: FontWeight.bold,fontSize: 18
        ),),
      ),
      body: ListView(
        children: [
          Container(
            height: 15,
            width: 5,
          ),
          Text("   首页底部导航栏管理",style: TextStyle(fontSize: 13,color: Colors.black54),),
          Container(
            height: 10,
            width: 5,
          ),
          Container(
              height:70,
              width: double.infinity,
              child: Card(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                    side: BorderSide(color: Color.fromARGB(100, 250, 224, 100),width: 1),
                    borderRadius: BorderRadius.circular(13)
                ),
                child:Column(
                  children: [
                    ListTile(
                        onTap: (){},
                        title: Text("在首页底部导航栏展示视频入口",style: TextStyle(fontSize: 15),),
                        trailing: Container(
                          height: 50,
                          width: 78,
                          child: Row(
                            children: [
                              // Text("等级：",style: TextStyle(fontSize: 13,color: Colors.black54),),
                              // Text("中",style: TextStyle(fontSize: 13,color: Colors.red),),
                              Switch(value:this.flag, onChanged:(value){
                                setState(() {
                                  this.flag=value;
                                });
                              },activeColor: Colors.blue,
                              )
                            ],
                          ),
                        )
                    ),
                  ],
                ),)
          ),
          Container(
            height: 15,
            width: 5,
          ),
          Text("   其他功能管理",style: TextStyle(fontSize: 13,color: Colors.black54),),
          Container(
            height: 10,
            width: 5,
          ),
          Container(
              height: 250,
              width: double.infinity,
              child: Card(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                    side: BorderSide(color: Color.fromARGB(100, 250, 224, 100),width: 1),
                    borderRadius: BorderRadius.circular(13)
                ),
                child:Column(
                  children: [
                    ListTile(
                        onTap: (){},
                        title: Text("允许读取剪贴板",style: TextStyle(fontSize: 15),),
                        trailing: Container(
                          height: 50,
                          width: 78,
                          child: Row(
                            children: [
                              // Text("等级：",style: TextStyle(fontSize: 13,color: Colors.black54),),
                              // Text("中",style: TextStyle(fontSize: 13,color: Colors.red),),
                              Switch(value:this.flag, onChanged:(value){
                                setState(() {
                                  this.flag=value;
                                });
                              },activeColor: Colors.blue,
                              )
                            ],
                          ),
                        )
                    ),
                    ListTile(
                        onTap: (){},
                        title: Text("截屏后展示反馈入口",style: TextStyle(fontSize: 15),),
                        trailing: Container(
                          height: 50,
                          width: 78,
                          child: Row(
                            children: [
                              // Text("等级：",style: TextStyle(fontSize: 13,color: Colors.black54),),
                              // Text("中",style: TextStyle(fontSize: 13,color: Colors.red),),
                              Switch(value:this.flag, onChanged:(value){
                                setState(() {
                                  this.flag=value;
                                });
                              },activeColor: Colors.blue,
                              )
                            ],
                          ),
                        )
                    ),
                    ListTile(
                        onTap: (){},
                        title: Text("无线局域网环境下自动更新",style: TextStyle(fontSize: 15),),
                        trailing: Container(
                          height: 50,
                          width: 78,
                          child: Row(
                            children: [
                              // Text("等级：",style: TextStyle(fontSize: 13,color: Colors.black54),),
                              // Text("中",style: TextStyle(fontSize: 13,color: Colors.red),),
                              Switch(value:this.flag, onChanged:(value){
                                setState(() {
                                  this.flag=value;
                                });
                              },activeColor: Colors.blue,
                              )
                            ],
                          ),
                        )
                    ),
                    ListTile(
                        onTap: (){},
                        title: Text("网络诊断工具",style: TextStyle(fontSize: 15),),
                        trailing: Container(
                          height: 50,
                          width: 60,
                          child: Row(
                            children: [
                              // Text("等级：",style: TextStyle(fontSize: 13,color: Colors.black54),),
                              // Text("中",style: TextStyle(fontSize: 13,color: Colors.red),),
                              Icon(Icons.keyboard_arrow_right,color: Colors.black54,)
                            ],
                          ),
                        )
                    ),
                  ],
                ),)
          ),
        ],
      ),
    );
  }

}
class MyApp9 extends StatefulWidget{
  State<MyApp9> createState()=>_MyApp9();
}
class _MyApp9 extends State<MyApp9>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        home:
        Scaffold(
          appBar: AppBar(
            elevation: 0.0,
            backgroundColor: Color.fromARGB(100, 44, 164, 208),
            centerTitle: true,
            title: Text("关于我们",style: TextStyle(
                color: Colors.black,
                fontSize: 20
            ),),
          ),
          body: Center(
            child: Column(
              children: [
                Container(
                  height:100,
                  width: double.infinity,
                ),
                Center(child:Container(
                  height: 80,
                  width: double.infinity,
                  child: Row(
                    children: [
                      Container(height: 5,
                        width: 100,)
                      ,Container(
                        height: 80,
                        width: 80,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            image: DecorationImage(
                                image: AssetImage("image/a.jpg",)
                                ,fit:BoxFit.cover
                            )
                        ),
                      ),
                      Container(
                        height: 5,
                        width: 8,
                      ),
                      Column(
                        children: [
                          Container(
                            height: 40,
                            width: 130,
                            child: Text("易联校园",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
                          )
                          ,Text("Yi Lian Xiao Yuan")
                        ],
                      )
                    ],
                  ),)
                ),
                //,Text("App版本"),
                Container(
                  height: 20,
                  width: double.infinity,
                ),
                Container(
                  height: 285,
                  width: 333,
                  child:  Text("易联校园是为满足大学生校园生活需求而开发的APP。我们发现大学生在校园内存在购买新品和二手物品、接单跑腿、找代写服务、交流经验等需求，但现有平台功能分散，使用不便，并且传统的二手物品交易方式多以社交群内交易为主，面临不确定和不安全的问题。我们则集成了这些功能，完善了不足，为大学生提供便捷的校园生活服务。APP的竞品包括交易平台、跑腿服务APP等，但它们功能单一，缺乏综合性。易联校园面向大学生，主要功能包括新品/二手交易、跑腿接单、代写服务、论坛等。性能上，易联校园注重用户体验，操作简便、响应和配送迅速。"
                    ,style: TextStyle(fontSize: 15),),
                ),
                OutlinedButton(onPressed: (){
                  // Navigator.of(context).push(MaterialPageRoute(builder:(BuildContext context){
                  //   return MyApp2();
                  // }));
                },
                    child: Text("检测更新",
                      style: TextStyle(color: Colors.amberAccent,
                          fontSize: 20),
                    ),
                    style: OutlinedButton.styleFrom(
                        minimumSize: Size.square(40),
                        padding: EdgeInsets.symmetric(horizontal: 150,vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        side: BorderSide(color: Colors.amberAccent,width: 2)
                    )
                ),
                Container(
                  height: 10,
                  width: double.infinity,
                )
                ,Row(
                  children: [
                    Container(height: 5,
                      width: 65,)
                    ,InkWell(
                      onTap: (){
                        // Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context){
                        //   return XieYiPage();
                        // }));
                      },
                      child: Text("《用户协议和隐私保护协议》",style: TextStyle(color: Colors.blue,
                          fontSize: 18),),
                    ),
                  ],
                )
              ],
            ),
          ),
        ));
  }
}


