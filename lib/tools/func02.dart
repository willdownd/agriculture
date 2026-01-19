import 'dart:convert';
import 'package:agriculture/pages/SunPage.dart';
import 'package:agriculture/pages/otherPage.dart';
import 'package:agriculture/tools/recognition.dart';
import 'package:agriculture/tools/shidu.dart';
import 'package:agriculture/tools/turang.dart';
import 'package:agriculture/tools/wendu.dart';
import 'package:http/http.dart' as http;
import 'package:agriculture/pages/DataPage.dart';
import 'package:agriculture/tiezi/person.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/rendering.dart';
import 'dart:io';
import '../HomePage/Introduce.dart';
import '../HomePage/progress.dart';
import '../HomePage/weather.dart';
import '../MyPage/关于我们.dart';
import '../MyPage/小Q.dart';
import './func01.dart';
import 'dixing.dart';
// import 'package:percent_indicator/percent_indicator.dart';
//签到... 一栏
class Qian_Dao_Field extends StatelessWidget {
  const Qian_Dao_Field({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: 64,
      // decoration: BoxDecoration(color: Colors.red[100]),
      child: Container(
        margin: const EdgeInsets.fromLTRB(8, 4, 8, 4),
        // color: Colors.amber[100],

        child:Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            InkWell(
              onTap: (){
                Navigator.push(context,MaterialPageRoute(builder: (context){
                  return DataPage();
                })
                );
              },
              child: Icon_Item_1(imageurl: 'assets/qd_zong/qd.png'),
            ),
            MySearchBar(),
            InkWell(
              onTap: (){
                Navigator.push(context,MaterialPageRoute(builder: (context){
                  return MyAppbanben();
                })
                );
              },
              child: Icon_Item_1(imageurl: 'assets/qd_zong/bb.png'),
            ),
            InkWell(
              onTap: (){
                Navigator.push(context,MaterialPageRoute(builder: (context){
                  return mainDPage();
                })
                );
              },
              child: Icon_Item_1(imageurl: 'assets/qd_zong/kf.png'),
            ),
            InkWell(
              onTap: (){
                Navigator.push(context,MaterialPageRoute(builder: (context){
                  return PersonPage();
                })
                );
              },
              child: Icon_Item_1(imageurl: 'assets/qd_zong/xx.png'),
            ),
          ],
        )
      ),
    );
  }
}
class Xiao_Mai_Jian_Jie_Field1 extends StatefulWidget {
  const Xiao_Mai_Jian_Jie_Field1({super.key});
  @override
  State<Xiao_Mai_Jian_Jie_Field1> createState() => _Xiao_Mai_Jian_Jie_Field1State();
}

class _Xiao_Mai_Jian_Jie_Field1State extends State<Xiao_Mai_Jian_Jie_Field1> {
  List selectedPhotos = [];
  final _formKey=GlobalKey<FormState>();
  //修改头像
  var _selectedImage;
  late SharedPreferences _prefs;
  Future<File> _loadPrefs() async {
    _prefs = await SharedPreferences.getInstance();
    final imagePath = _prefs.getString('imagePath');
    if (imagePath != null) {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse('https://ei9jd801849.vicp.fun/'),
      );

      request.files.add(await http.MultipartFile.fromPath('image', imagePath));

      var response = await request.send();
      var responseData = await http.Response.fromStream(response);

      if (response.statusCode == 200) {
        var result = json.decode(responseData.body);
        print('识别结果: ${result['pest']}，置信度: ${result['confidence']}');
      } else {
        print('请求失败: ${responseData.body}');
      }
      return File(imagePath);
    } else {
      return File('images/a.jpg');
    }
  }
  Future<void> _saveImagePath(String imagePath) async {
    await _prefs.setString('imagePath', imagePath);
  }
  void _updateSelectedImage(File image) {
    setState(() {
      _selectedImage = image;
    });
  }
  final ImagePicker _picker = ImagePicker();
//调用相机和相册
  @override
  final picker = ImagePicker();
  var a;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 140,
      // color: Colors.pink[100],
      child: Container(
          margin: const EdgeInsets.fromLTRB(20, 0,20, 4),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 10,
                  offset: Offset(0, 10),
                ),
              ],
          ),
          child: Row(
            children: [
              InkWell(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context){
                    return const IntroducePage();
                  }));
                },
                child:  Icon_Item_2(imageurl: 'assets/xmjj.jpg', content: "棉花简介"),
              ),
              InkWell(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context){
                    return const ProgressPage();
                  }));
                },
                child:Icon_Item_2(imageurl: 'assets/zzsc.jpg', content: "种植进度"),
              ),
              InkWell(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context){
                    return const WeatherPage();
                  }));
                },
                child:Icon_Item_2(imageurl: 'assets/hz.jpg', content: "预警"),
              ),
              InkWell(
                onTap: () {
                  showCupertinoModalPopup(
                    context: context,
                    builder: (BuildContext context) {
                      return CupertinoActionSheet(
                        actions: <Widget>[
                          CupertinoActionSheetAction(
                            onPressed: () async {
                              // Navigator.pop(context, ImageSource.camera);
                              // // Navigator.push(context, MaterialPageRoute(builder: (context){
                              // //   return const IntroducePage();
                              // // }));
                              // final pickedImage = await ImagePicker().pickImage(source: ImageSource.camera);
                              // if (pickedImage != null) {
                              //   _updateSelectedImage(File(pickedImage.path));
                              //   _saveImagePath(pickedImage.path);
                              // }
                              //Navigator.pop(context);
                              final XFile? image = await _picker.pickImage(source: ImageSource.camera);
                              if (image != null) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ResultPage(image: File(image.path)),
                                  ),
                                );
                              }
                            },
                            child: const Text('拍照'),
                          ),
                          CupertinoActionSheetAction(
                            onPressed: () async {
                              // Navigator.pop(context, ImageSource.gallery);
                              // final pickedImage = await ImagePicker().pickImage(source:
                              // ImageSource.gallery);
                              // if (pickedImage != null) {
                              //   _updateSelectedImage(File(pickedImage.path));
                              //   _saveImagePath(pickedImage.path);
                              // }
                              //Navigator.pop(context);
                              final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
                              if (image != null) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ResultPage(image: File(image.path)),
                                  ),
                                );
                              }
                            },
                            child: const Text('从相册中选择'),
                          ),
                        ],
                        cancelButton: CupertinoActionSheetAction(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: const Text('取消'),
                        ),
                      );
                    },
                  );
                },
                child:Icon_Item_2(imageurl: 'assets/xmzp.jpg', content: "病虫害识别"),
              ),
            ],
          )
      ),
    );
  }
}

//小麦简介... 一栏
class Xiao_Mai_Jian_Jie_Field extends StatelessWidget {
   Xiao_Mai_Jian_Jie_Field({super.key});
   List selectedPhotos = [];
   final _formKey=GlobalKey<FormState>();
   //修改头像
   var _selectedImage;
   late SharedPreferences _prefs;
   Future<File> _loadPrefs() async {
     _prefs = await SharedPreferences.getInstance();
     final imagePath = _prefs.getString('imagePath');
     if (imagePath != null) {
       return File(imagePath);
     } else {
       return File('images/a.jpg');
     }
   }
   Future<void> _saveImagePath(String imagePath) async {
     await _prefs.setString('imagePath', imagePath);
   }
   void _updateSelectedImage(File image) {
     // setState(() {
     //   _selectedImage = image;
     // });
   }

//调用相机和相册
  @override
  final picker = ImagePicker();
  var a;
  @override
  Widget build(BuildContext context) {
    return Container(
    height: 140,
    // color: Colors.pink[100],
    child: Container(
      margin: const EdgeInsets.fromLTRB(20, 0,20, 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 10),
          )
        ]
      ),
      child: Row(
        children: [
          InkWell(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context){
                return const IntroducePage();
              }));
            },
            child:  Icon_Item_2(imageurl: 'assets/xmjj.jpg', content: "棉花简介"),
          ),
          InkWell(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context){
                return const ProgressPage();
              }));
            },
            child:Icon_Item_2(imageurl: 'assets/zzsc.jpg', content: "种植进度"),
          ),
          InkWell(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context){
                return const WeatherPage();
              }));
            },
            child:Icon_Item_2(imageurl: 'assets/hz.jpg', content: "预警"),
          ),
          InkWell(
            onTap: () {
              showCupertinoModalPopup(
                context: context,
                builder: (BuildContext context) {
                  return CupertinoActionSheet(
                    actions: <Widget>[
                      CupertinoActionSheetAction(
                        onPressed: () async {
                          Navigator.pop(context, ImageSource.camera);
                          final pickedImage = await ImagePicker().pickImage(source: ImageSource.camera);
                          if (pickedImage != null) {
                            _updateSelectedImage(File(pickedImage.path));
                            _saveImagePath(pickedImage.path);
                          }
                        },
                        child: const Text('拍照'),
                      ),
                      CupertinoActionSheetAction(
                        onPressed: () async {
                          Navigator.pop(context, ImageSource.gallery);
                          final pickedImage = await ImagePicker().pickImage(source:
                          ImageSource.gallery);
                          if (pickedImage != null) {
                            _updateSelectedImage(File(pickedImage.path));
                            _saveImagePath(pickedImage.path);
                          }

                        },
                        child: const Text('从相册中选择'),
                      ),
                    ],
                    cancelButton: CupertinoActionSheetAction(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text('取消'),
                    ),
                  );
                },
              );
            },
            child:Icon_Item_2(imageurl: 'assets/xmzp.jpg', content: "病虫害识别"),
          ),
        ],
      )
    ),
    );
  }
}


//综合组件1：上边部分 "背景" 及签到和小麦简介两栏的融合 + 底部空白 ========================================================================================================================
class Background_Image_Item_Zong extends StatelessWidget {
  const Background_Image_Item_Zong({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 290,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: AlignmentDirectional.topCenter,
          end: AlignmentDirectional.bottomCenter,
          colors: [
            Color.fromARGB(105, 83, 175, 250),
            Colors.white
          ]
        )
      ),
      child:  Column(
        children: [
         // Qian_Dao_Field(),
          //背景图片
          Container(
            height: 340 -64 -140,
            // decoration: BoxDecoration(
            //   // color: Colors.white,
            //   image: DecorationImage(image: AssetImage('images/background.png'),fit: BoxFit.cover)
            // ),
            child: Container(
              width: MediaQuery.of(context).size.width*0.8,
              decoration: BoxDecoration(
              // color: Colors.white,
              image: DecorationImage(image: AssetImage('assets/background.png'),fit: BoxFit.cover)
            ),
            ),
          ),
          Xiao_Mai_Jian_Jie_Field1(),
        ],
      )
    );
  }
}


//地形...和营养价值... 两栏
class Di_Xing_Field extends StatelessWidget {
  const Di_Xing_Field({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      decoration: const BoxDecoration(
        // color: Colors.green[100]
      ),
      child: Column(
        children: [
          Container(
            height: 100,
            // color: Colors.orange[100],
              child: Container(
                // color: Colors.purple[200],
                margin: const EdgeInsets.fromLTRB(16, 4, 16, 4),
                child:Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context){
                          return const Di_Xing_Page();
                        }));
                      },
                      child: Icon_Item_3(imageurl: 'assets/dx_zong/dx.png', content: "地形"),
                    ),
                    InkWell(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context){
                          return const Tu_Rang_Page();
                        }));
                      },
                      child:  Icon_Item_3(imageurl: 'assets/dx_zong/tr.png', content: "土壤"),
                    ),
                    InkWell(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context){
                          return const Shi_Du_Page();
                        }));
                      },
                      child: Icon_Item_3(imageurl: 'assets/dx_zong/sd.png', content: "湿度"),
                    ),
                    InkWell(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context){
                          return const Wen_Du_Page();
                        }));
                      },
                      child: Icon_Item_3(imageurl: 'assets/dx_zong/wd.png', content: "温度"),
                    ),
                    InkWell(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context){
                          return const SunPage();
                        }));
                      },
                      child: Icon_Item_3(imageurl: 'assets/dx_zong/gz.png', content: "光照"),
                    ),
                  ],
                ),
              )
          ),
          Container(
            height: 100,
            // color: Colors.green[100],
              child: Container(
                // color: Colors.purple[200],
                margin: const EdgeInsets.fromLTRB(16, 4, 16, 4),
                child:Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context){
                          return const SunPage();
                        }));
                      },
                      child: Icon_Item_3(imageurl: 'assets/dx_zong/yyjz.png', content: "价值"),
                    ),
                    InkWell(
                      onTap: (){},
                      child: Icon_Item_3(imageurl: 'assets/dx_zong/ys.png', content: "饮食"),
                    ),
                    InkWell(
                      onTap: (){},
                      child: Icon_Item_3(imageurl: 'assets/dx_zong/jg.png', content: "加工"),
                    ),
                    InkWell(
                      onTap: (){},
                      child: Icon_Item_3(imageurl: 'assets/dx_zong/mdly.png', content: "乐园"),
                    ),
                    InkWell(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context){
                          return const otherPage();
                        }));
                      },
                      child: Icon_Item_3(imageurl: 'assets/dx_zong/qt.png', content: "出售"),
                    ),
                  ],
                ),
              )
          ),
          
        ],
      )
    );
  }
}


//春小麦/冬小麦 一栏
class Chun_Dong_Field extends StatelessWidget {
  const Chun_Dong_Field({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height:66,
      decoration: const BoxDecoration(
        // color: Colors.purple[100]
      ),
      child: Container(
          margin: EdgeInsets.fromLTRB(20, 4,20, 4),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 159, 210, 252),
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 10,
                offset: Offset(0, 10),
              )
            ]
          ),
          child: Container(
          margin: EdgeInsets.all(2),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Row(
            children: [
              Icon_Item_4(flag: true),
              Icon_Item_4(flag: false)
            ],
          )
        ),
        ),
    );
  }
}


//天气左边
class Weather_Field_Left extends StatelessWidget {
  const Weather_Field_Left({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      // color: Colors.pink[200],
      width: (MediaQuery.of(context).size.width -20*2 -6*2 -4)/2,
      child: Container(
        margin: EdgeInsets.fromLTRB(16, 8, 16, 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 20,
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 12,vertical: 0),
                decoration: BoxDecoration(
                  color: Colors.amber[200],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text("2024/01/01",style: TextStyle(color: Colors.white,fontSize: 14,fontWeight: FontWeight.w500),),
                ),
              ),
            ),
            Container(
              height: 108,
              // color: Colors.yellow[200],
              child: Column(
                  children: [
                    SizedBox(height: 4,),
                    Container(
                      height: 24,
                      // color: Colors.green[400],
                      child: Row(
                        children: [
                          Container(
                            width: 24,
                            child: Center(
                              child: Container(
                                margin: EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                image: DecorationImage(image: AssetImage('assets/qd_zong/position.png',),fit: BoxFit.contain)
                              ),
                            ),
                            )
                          ),
                          Text("洛阳",style: TextStyle(color: Colors.black54,fontSize: 18,fontWeight: FontWeight.w700),),
                        ],
                      )
                    ),
                    Container(
                      height: 108 -24 -24 -4*2,
                      // color: Colors.cyan[400], 
                      child: Row(
                        children: [
                          SizedBox(width: 12,),
                          Container(
                            width: 108 -24 -24 -4*2,
                            // color: Colors.purple[400],
                            child: Text("15",style: TextStyle(fontSize: 40,fontWeight: FontWeight.w700,color: Colors.black54),),
                          ),
                          SizedBox(width: 4,),
                          Container(
                            // color: Colors.yellow[400],
                            width: 16,
                            child: Column(
                              children: [
                                Text("℃",style: TextStyle(color: Colors.black54,fontSize: 20,fontWeight: FontWeight.w700),),
                              ],
                            ),
                          ),
                          Container(
                            // color: Colors.red[400],
                            width: ((MediaQuery.of(context).size.width -20*2 -6*2 -4)/2) -16*2 -16 -12 -4 -(108 -24 -24 -4*2),
                            child: Center(
                              child: Container(
                                height: 24,
                                width: 24,
                                decoration: BoxDecoration(
                                  image: DecorationImage(image: AssetImage("assets/dx_zong/sun.png"),fit: BoxFit.fill)
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    Container(
                      alignment: Alignment.centerLeft,
                      height: 24,
                      // color: Colors.green[400],
                      child: Text("晴    春分",style: TextStyle(color: Colors.black54,fontSize: 18,fontWeight: FontWeight.w600),),
                    ),
                    SizedBox(height: 4,)
                  ],
                ),
            ),
            
            //中间分割线
            Container(
              height: 4,
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 1,vertical: 0.4),
                decoration: BoxDecoration(
                  color: Colors.amber[200],
                  borderRadius: BorderRadius.circular(2)
                ),

              ),
            ),
            Container(
              height: 208 -20 -108 -4 -8*2 -12*2 -6*2,
              // color: Colors.blue[200],
              child: Text("13°/20°",style: TextStyle(color: Colors.black54,fontSize: 16,fontWeight: FontWeight.w700),),
            )
          ],
        ),
      )
    );
  }
}


//天气右边
class Weather_Field_Right extends StatelessWidget {
  const Weather_Field_Right({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      // color: Colors.purple[200],
      width: (MediaQuery.of(context).size.width -20*2 -6*2 -4)/2,
      child: Container(
        margin: EdgeInsets.fromLTRB(16, 8, 16, 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 20,
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 12,vertical: 0),
                decoration: BoxDecoration(
                  color: Colors.amber[300],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text("To Do List",style: TextStyle(color: Colors.white,fontSize: 14,fontWeight: FontWeight.w500),),
                ),
              ),
            ),
            Container(
              height: 68,
              // color: Colors.yellow[200],
              child: Column(
                children: [
                  True_Flase_Item_Field(content_title: "棉花施肥"),
                  True_Flase_Item_Field(content_title: "棉花浇水"),
                  True_Flase_Item_Field(content_title: "签到任务")
                ],
              ),
            ),
            Container(
              height: 208 -20 -68 -8*2 -12*2 -6*2,
              // color: Colors.blue[200],
              child: Row(
                children: [
                  CircularPercentIndicator_Item(percent_value: 0.75, percent_content: "75.0%", content_title: "棉花成长", progressColor: Colors.amber[400],),
                  CircularPercentIndicator_Item(percent_value: 0.75, percent_content: "75.0%", content_title: "棉花成长", progressColor: Colors.blue[400],),
                  CircularPercentIndicator_Item(percent_value: 0.75, percent_content: "75.0%", content_title: "棉花成长", progressColor: Colors.green[400],),
                ],
              ),
            )
          ],
        ),
      )
    );
  }
}


//综合组件2：天气一整栏 ================================================================================================================================================================
class Weather_Field extends StatelessWidget {
  const Weather_Field({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 208,
      decoration: BoxDecoration(
        // color: Colors.red[200]
      ),
      child: Container(
          margin: EdgeInsets.fromLTRB(20, 12,20, 12),
          decoration: BoxDecoration(
            color: const Color.fromARGB(155, 159, 210, 252),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
          margin: EdgeInsets.all(6),
          decoration: BoxDecoration(
            // color: Colors.orange[100],
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [

              //左边
              Weather_Field_Left(),


              //中间竖直分割线
              Container(
                width: 4,
                child: Container(
                  color: Colors.black54,
                  margin: EdgeInsets.symmetric(horizontal: 1.2,vertical: 12),
                ),
              ),

              //右侧
              Weather_Field_Right()
            ],
          )
        ),
        ),
    );
  }
}