import 'package:flutter/material.dart';
import 'package:agriculture/MyPage//shezhi.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:io';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:agriculture/MyPage/编辑.dart';
import '关于我们.dart';
import '小Q.dart';
import '植物.dart';
import '浏览记录.dart';
import '编辑.dart';
import '设置.dart';
import 'MyIcon.dart';
const APPPBAR_SCROLL_OFFSET=100;
class MyApp1 extends StatefulWidget{
  State<MyApp1> createState()=>_MyApp1();
}
class _MyApp1 extends State<MyApp1>{
  var c=1;
  var d=4;
  var e=3;
  double appBarAlpha = 0;
  _onScroll(offset){
    double alpha = offset/APPPBAR_SCROLL_OFFSET;
    if(alpha<0){
      alpha =0 ;
    }else if(alpha>1){
      alpha = 1;
    }
    setState(() {
      appBarAlpha = alpha;
    });
    print(appBarAlpha);
  }
  @override
  Widget build(BuildContext context) {
    final size =MediaQuery.of(context).size;
    final width =size.width;
    final height =size.height;
    late SharedPreferences _prefs;
    Future<File> _loadPrefs() async {
      _prefs = await SharedPreferences.getInstance();
      final imagePath1= _prefs.getString('imagePath');
      if (imagePath1 != null) {
        return File(imagePath1);
      } else {
        return File('https://gips3.baidu.com/it/u=1039279337,1441343044&fm=3028&app=3028&f=JPEG&fmt=auto&q=100&size=f1024_1024');
      }
    }
    final nicknameModel = Provider.of<NicknameModel1>(context);
    // TODO: implement build
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          elevation: 0.0,
          backgroundColor:Color.fromARGB(100, 44, 164, 208),
          actions: [
            Column(
              children: [
                // Container(
                //   height: 15,
                //   width: 5,
                // ),
                Row(
                  children: [
                    InkWell(
                      child: Icon(MyIcon.book,color: Colors.black,),
                      onTap: (){
                      },
                    ),
                    Container(
                      height: 5,
                      width: 10,
                    ),
                    InkWell(
                      child: Icon(MyIcon.book1,size: 28,color: Colors.black,),
                      onTap: (){
                        showModalBottomSheet(
                            context: context,

                            //自定义底部弹窗布局
                            shape: new RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(20.0),
                                  topRight: Radius.circular(20.0)),
                            ),
                            builder: (BuildContext context) {
                              //返回内部
                              return Container(
                                height: 300,
                                width: double.infinity,
                                child: ListView(
                                  children: [
                                    Container(
                                      height: 15,
                                      width: 3,
                                    ),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text("分享至",style: TextStyle(fontSize: 20,color: Colors.black,),),
                                      ],
                                    ),
                                   Container(
                                     height: 20,
                                     width: 2,
                                   ),
                                   Container(
                                     height: 100,
                                     child: ListView(
                                       scrollDirection: Axis.horizontal,
                                       children: [
                                         Row(
                                           children: [
                                             Container(height: 2,
                                             width: 10,),
                                             Column(
                                               mainAxisAlignment: MainAxisAlignment.center,
                                               children: [
                                                 InkWell(
                                                   child: Icon(MyIcon.book13,size: 60,color: Colors.red,),
                                                   onTap: (){},
                                                 ),
                                                 Container(
                                                   height: 5,
                                                   width: 1,
                                                 ),
                                                 Text("私信好友",style: TextStyle(fontSize: 15,color: Colors.black),)
                                               ],
                                             ),
                                             Container(height: 2,
                                               width: 20,),
                                             Column(
                                               mainAxisAlignment: MainAxisAlignment.center,
                                               children: [
                                                 InkWell(
                                                   child: Icon(MyIcon.book14,size: 60,color:Colors.green ,),
                                                   onTap: (){},
                                                 ),
                                                 Container(
                                                   height: 5,
                                                   width: 1,
                                                 ),
                                                 Text("微信好友",style: TextStyle(fontSize: 15,color: Colors.black),)
                                               ],
                                             ),
                                             Container(height: 2,
                                               width: 20,),
                                             Column(
                                               mainAxisAlignment: MainAxisAlignment.center,
                                               children: [
                                                 InkWell(
                                                   child: Icon(MyIcon.book15,size: 60,color: Color.fromARGB(
                                                       255, 115, 210, 5),),
                                                   onTap: (){},
                                                 ),
                                                 Container(
                                                   height: 5,
                                                   width: 1,
                                                 ),
                                                 Text("朋友圈",style: TextStyle(fontSize: 15,color: Colors.black),)
                                               ],
                                             ),
                                             Container(height: 2,
                                               width: 20,),
                                             Column(
                                               mainAxisAlignment: MainAxisAlignment.center,
                                               children: [
                                                 InkWell(
                                                   child: Icon(MyIcon.book16,size: 60,color: Colors.blue,),
                                                   onTap: (){},
                                                 ),
                                                 Container(
                                                   height: 5,
                                                   width: 1,
                                                 ),
                                                 Text("QQ好友",style: TextStyle(fontSize: 15,color: Colors.black),)
                                               ],
                                             ),
                                             Container(height: 2,
                                               width: 20,),
                                             Column(
                                               mainAxisAlignment: MainAxisAlignment.center,
                                               children: [
                                                 InkWell(
                                                   child: Icon(MyIcon.book17,size: 60,color: Colors.amber,),
                                                   onTap: (){},
                                                 ),
                                                 Container(
                                                   height: 5,
                                                   width: 1,
                                                 ),
                                                 Text("QQ空间",style: TextStyle(fontSize: 15,color: Colors.black),)
                                               ],
                                             ),
                                             Container(height: 2,
                                               width: 20,),
                                             Column(
                                               mainAxisAlignment: MainAxisAlignment.center,
                                               children: [
                                                 InkWell(
                                                   child: Icon(MyIcon.book18,size: 60,color: Colors.red,),
                                                   onTap: (){},
                                                 ),
                                                 Container(
                                                   height: 5,
                                                   width: 1,
                                                 ),
                                                 Text("微博",style: TextStyle(fontSize: 15,color: Colors.black),)
                                               ],
                                             ),
                                             Container(height: 2,
                                               width: 20,),
                                           ],
                                         )
                                       ],
                                     ),
                                   ),
                                    Container(
                                      height: 10,
                                      width: 2,
                                    ),
                                    Divider(color: Colors.black54,endIndent: 15,indent: 15,),
                                    Row(
                                      children: [
                                        Container(height: 2,
                                          width: 10,),
                                        Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            InkWell(
                                              child: Icon(MyIcon.book21,size: 54,color: Colors.black12,),
                                              onTap: (){},
                                            ),
                                            Container(
                                              height: 5,
                                              width: 1,
                                            ),
                                            Text("复制链接",style: TextStyle(fontSize: 15,color: Colors.black),)
                                          ],
                                        ),
                                        Container(height: 2,
                                          width: 20,),
                                        Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            InkWell(
                                              child: Icon(MyIcon.book22,size: 60 ,color: Colors.black12,),
                                              onTap: (){},
                                            ),
                                            Text("我的二维码",style: TextStyle(fontSize: 15,color: Colors.black),)
                                          ],
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              );});
                      },
                    ),
                    Container(
                      height: 5,
                      width: 10,
                    ),
                  ],
                ),
              ],
            )
          ],
        ),
          body: Stack(
            children: [
              // Positioned(
              //   top: 0,
              //   height: 80,
              //   width: size.width,
              //   child:Column(
              //     children: [
              //       Container(
              //         height: 40,
              //         width: 5,
              //       ),
              //       Row(
              //         children: [
              //           Container(
              //             height: 5,
              //             width: 327,
              //           ),
              //           InkWell(
              //             child: Icon(MyIcon.book,color: Colors.black,),
              //             onTap: (){
              //             },
              //           ),
              //           Container(
              //             height: 5,
              //             width: 20,
              //           ),
              //           InkWell(
              //             child: Icon(MyIcon.book1,size: 28,),
              //             onTap: (){
              //               // showModalBottomSheet(
              //               //     context: context,
              //               //     //自定义底部弹窗布局
              //               //     shape: new RoundedRectangleBorder(
              //               //       borderRadius: BorderRadius.only(
              //               //           topLeft: Radius.circular(20.0),
              //               //           topRight: Radius.circular(20.0)),
              //               //     ),
              //               //     builder: (BuildContext context) {
              //               //       //返回内部
              //               //       return ListView(
              //               //         children: [
              //               //
              //               //         ],
              //               //       );});
              //             },
              //           ),
              //         ],
              //       ),
              //     ],
              //   )
              // ),
              MediaQuery.removePadding(
                removeTop: true,
                context: context,
                child: NotificationListener(
                    onNotification: (scrollNotification){
                      if(scrollNotification is ScrollUpdateNotification && scrollNotification.depth == 0){
                        _onScroll(scrollNotification.metrics.pixels);
                      }
                      return true;
                    },
                    child:ListView(children: [
                          Column(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                        colors: [Color.fromARGB(100, 44, 164, 208),Colors.white]
                                    )
                                ),
                                height: 350,
                                width: double.infinity,
                                child: Column(
                                  children: [
                                    Container(
                                      height: 50,
                                      width: 5,
                                    ),
                                    Row(children: [
                                      Container(
                                        height: 15,
                                        width: 15,
                                      ),
                                      Container(
                                          width:80,
                                          height:80,
                                          child:InkWell(
                                            onTap: (){Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context){
                                              return MyApp11();
                                            }));},
                                            child:
                                            FutureBuilder(
                                              future: _loadPrefs(),
                                              builder: (BuildContext context, AsyncSnapshot<File> snapshot) {
                                                if (snapshot.connectionState == ConnectionState.done) {
                                                  // return Container(
                                                  //   height: 40,
                                                  //   width: 40,
                                                  //   decoration: BoxDecoration(
                                                  //     image: DecorationImage(image:
                                                  //     FileImage(snapshot.data!) as ImageProvider<Object>,fit: BoxFit.cover
                                                  //     )
                                                  //   ),
                                                  // );
                                                  return CircleAvatar(
                                                      radius: 0,
                                                      backgroundImage:FileImage(snapshot.data!) as ImageProvider<Object>?
                                                  );
                                                } else {
                                                  return CircularProgressIndicator();
                                                }
                                              },
                                            ),
                                          )
                                      ),
                                      Container(
                                        height: 15,
                                        width: 22,
                                      ),
                                      Container(
                                        height:80,
                                        width: 180,
                                        child:Column(
                                          //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Row(
                                              children: [
                                                Text(nicknameModel.nickname1,style: TextStyle(fontWeight:FontWeight.bold
                                                    ,fontSize:23 ),),
                                              ],
                                            ),
                                            Container(
                                              height: 10,
                                              width: 8,
                                            ),
                                            Row(
                                              children: [
                                                Text("账号: ",style: TextStyle(color: Colors.black,fontSize:18, ),),
                                                Text(nicknameModel.nickname,style: TextStyle(color: Colors.black26
                                                    ,fontSize:18 ),),
                                              ],
                                            ),
                                            Container(
                                              height: 5,
                                              width: 8,
                                            ),

                                          ],
                                        ) ,
                                      ),
                                    ],),
                                    Container(
                                      height: 15,
                                      width: 2,
                                    ),
                                    Row(
                                      children: [
                                        Container(width: 16,height: 3,),
                                        Text(nicknameModel.nickname2,style: TextStyle(color: Colors.black26
                                            ,fontSize:16 ),),
                                      ],
                                    ),
                                    Container(
                                      height: 23,
                                      width: 3,
                                    ),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Column(
                                          children: [
                                            Text("$c",style: TextStyle(
                                                fontSize: 18
                                            )),
                                            InkWell(
                                              onTap: (){
                                                Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context){
                                                  return MyBppp5();
                                                }));
                                              },
                                              child: Text("动态",style: TextStyle(
                                                  fontSize: 18
                                              )),
                                            )
                                          ],
                                        ),
                                        Column(
                                          children: [
                                            Text("$d",style: TextStyle(
                                                fontSize: 18
                                            )),
                                            InkWell(
                                              onTap: (){
                                                Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context){
                                                  return MyBppp6();
                                                }));
                                              },
                                              child: Text("关注",style: TextStyle(
                                                  fontSize: 18
                                              )),
                                            )
                                          ],
                                        ),
                                        Column(
                                          children: [
                                            Text("$e",style: TextStyle(
                                                fontSize: 18
                                            )),
                                            InkWell(
                                              onTap: (){
                                                Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context){
                                                  return MyBppp7();
                                                }));
                                              },
                                              child: Text("粉丝",style: TextStyle(
                                                  fontSize: 18
                                              )),
                                            )
                                          ],
                                        ),
                                        MaterialButton(
                                          //背景颜色
                                          color: Colors.white,
                                          //边框样式
                                          shape: const RoundedRectangleBorder(
                                            //边框颜色
                                              side:BorderSide(
                                                color: Colors.black,
                                                width: 1.5,
                                              ),
                                              //边框圆角
                                              borderRadius: BorderRadius.all(
                                                Radius.circular(100),
                                              )
                                          ),
                                          //按钮高度
                                          height: 36,
                                          //按钮最小宽度
                                          minWidth: 60
                                          //点击事件
                                          ,onPressed:(){
                                          Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context){
                                            return MyApp11();
                                          }));
                                        },
                                          child: Text("编辑资料",style: TextStyle(color: Colors.black,fontSize: 17),),
                                        ),
                                        MaterialButton(
                                          //背景颜色
                                          color: Colors.white,
                                          //边框样式
                                          shape: const RoundedRectangleBorder(
                                            //边框颜色
                                              side:BorderSide(
                                                color: Colors.black,
                                                width: 1.5,
                                              ),
                                              //边框圆角
                                              borderRadius: BorderRadius.all(
                                                Radius.circular(100),
                                              )
                                          ),
                                          //按钮高度
                                          height: 36,
                                          //按钮最小宽度
                                          minWidth: 30
                                          //点击事件
                                          ,onPressed:(){
                                          Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context){
                                            return MyAppshezhi();
                                          }));
                                        },
                                          child: Icon(MyIcon.book2,size: 20,color: Colors.black,)
                                        )
                                      ],
                                    ),
                                    Container(
                                      height: 30,
                                      width: 5,
                                    ),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Opacity(opacity: 0.8,child:
                                        InkWell(
                                          onTap: (){
                                            Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context){
                                              return MyAppzanshou1();
                                            }));
                                          },
                                          child: Container(
                                            height: 55,
                                            width: 100,
                                            decoration: BoxDecoration(
                                                border: Border.all(color: Colors.black12,width: 0.3),
                                                color: Color.fromARGB(100, 234, 241, 241),
                                                borderRadius: BorderRadius.all(
                                                    Radius.circular(5)
                                                )
                                            ),
                                            child:Column(
                                              children: [
                                                Container(
                                                  height: 2,
                                                  width: 1,
                                                ),
                                                Row(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Icon(MyIcon.book3),
                                                    Text("浏览记录",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15,color: Colors.black),),
                                                  ],
                                                ),
                                                Container(
                                                  height: 7,
                                                  width: 2,
                                                ),
                                                Text("看过的资讯",style: TextStyle(fontSize: 11),),
                                              ],
                                            ),
                                          ),
                                        )
                                        ),
                                        Opacity(opacity: 1,child:
                                        InkWell(
                                          onTap: (){
                                            Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context){
                                              return mainDPage();
                                            }));
                                          },
                                          child: Container(
                                            height: 55,
                                            width: 100,
                                            decoration: BoxDecoration(
                                                border: Border.all(color: Colors.black12,width: 0.3),
                                                color: Color.fromARGB(100, 234, 241, 241),
                                                borderRadius: BorderRadius.all(
                                                    Radius.circular(5)
                                                )
                                            ),
                                            child:Column(
                                              children: [
                                                Container(
                                                  height: 2,
                                                  width: 1,
                                                ),
                                                Row(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Icon(MyIcon.book4),
                                                    Text("  客服",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15),),
                                                  ],
                                                ),
                                                Container(
                                                  height: 7,
                                                  width: 2,
                                                ),
                                                Text("Hi,很高兴为您服务",style: TextStyle(fontSize: 11),),
                                              ],
                                            ),
                                          ),
                                        )
                                        ),
                                        Opacity(opacity: 1,child:
                                        InkWell(
                                          onTap: (){
                                            Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context){
                                              return MyAppzanshou();
                                            }));
                                          },
                                          child: Container(
                                            height: 55,
                                            width: 100,
                                            decoration: BoxDecoration(
                                                border: Border.all(color: Colors.black12,width: 0.3),
                                                color: Color.fromARGB(100, 234, 241, 241),
                                                borderRadius: BorderRadius.all(
                                                    Radius.circular(5)
                                                )
                                            ),
                                            child:Column(
                                              children: [
                                                Container(
                                                  height: 2,
                                                  width: 1,
                                                ),
                                                Row(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Icon(MyIcon.book5,size: 23,),
                                                    Text("  赞过",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15),),
                                                  ],
                                                ),
                                                Container(
                                                  height: 7,
                                                  width: 2,
                                                ),
                                                Text("赞过的帖子",style: TextStyle(fontSize: 11),),
                                              ],
                                            ),
                                          ),
                                        )
                                        ),

                                      ],
                                    )
                                  ],
                                ),
                              )
                              ,Stack(
                                children: [
                                  Container(
                                    padding:EdgeInsets.all(10),
                                    height: 500,
                                    width: 500,
                                    decoration: BoxDecoration(
                                      color: Colors.white
                                    ),
                                    child: Column(
                                      children: [
                                        Center(
                                            child: Container(
                                              height: 220,
                                              width: double.infinity,
                                              child: Card(
                                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15),
                                                    side: BorderSide(color:Colors.black12,width:1 )),
                                                child: Column(
                                                  children: [
                                                    Container(
                                                      height: 18,
                                                      width: 5,
                                                    ),
                                                    ListTile(
                                                      onTap: (){
                                                        Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context){
                                                          return MyAppzanshou1();
                                                        }));},
                                                      leading: Icon(MyIcon.book6,color: Colors.black,),
                                                      title: Text("我的收藏",style: TextStyle(fontSize: 20,color: Colors.black),),
                                                      trailing: Icon(MyIcon.book9,size: 35,),
                                                    ),
                                                    ListTile(
                                                      onTap: (){
                                                        Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context){
                                                          return MyBpppshoucang();}));},
                                                      leading: Icon(MyIcon.book7,color: Colors.black,),
                                                      title: Text("植物收藏",style: TextStyle(fontSize: 20,color: Colors.black),),
                                                      trailing: Icon(MyIcon.book9,size: 35,),
                                                    ),
                                                    ListTile(
                                                      onTap: (){
                                                        Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context){
                                                          return MyApplishi();}));},
                                                      leading: Icon(MyIcon.book8,color: Colors.black,),
                                                      title: Text("识别历史",style: TextStyle(fontSize: 20,color: Colors.black),),
                                                      trailing: Icon(MyIcon.book9,size: 35,),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            )
                                        ),
                                        Container(
                                          height: 7,
                                          width: 3,
                                        ),
                                        Center(
                                            child: Container(
                                              height: 220,
                                              width: double.infinity,
                                              child: Card(
                                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15),
                                                    side: BorderSide(color:Colors.black12,width:1 )),
                                                child: Column(
                                                  children: [
                                                    Container(
                                                      height: 18,
                                                      width: 5,
                                                    ),
                                                    ListTile(
                                                      onTap: (){
                                                        Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context){
                                                          return MyApp10();}));},
                                                      leading: Icon(MyIcon.book10,color: Colors.black,),
                                                      title: Text("意见反馈",style: TextStyle(fontSize: 20,color: Colors.black),),
                                                      trailing: Icon(MyIcon.book9,size: 35,),
                                                    ),
                                                    ListTile(
                                                      onTap: (){
                                                        Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context){
                                                          return MyAppbanben();}));},
                                                      leading: Icon(MyIcon.book11,color: Colors.black,),
                                                      title: Text("版本信息",style: TextStyle(fontSize: 20,color: Colors.black),),
                                                      trailing: Icon(MyIcon.book9,size: 35,),
                                                    ),
                                                    ListTile(
                                                      onTap: (){
                                                        Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context){
                                                          return MyAppxieyi();}));},
                                                      leading: Icon(MyIcon.book12,color: Colors.black,),
                                                      title: Text("关于我们",style: TextStyle(fontSize: 20,color: Colors.black),),
                                                      trailing: Icon(MyIcon.book9,size: 35,),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            )
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              )
                            ],
                          )
                    ])),
              ),
              // Opacity(
              //   opacity: appBarAlpha,
              //   child: Container(
              //     height: 80,
              //     decoration: BoxDecoration(color: Colors.white),
              //     child:
              //     AppBar(
              //       elevation: 0.0,
              //       backgroundColor: Color.fromARGB(255, 195, 223, 234),
              //     )
              //   ),
              // )
            ],
          ),
      ),

        );
  }

}
