import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'Introduce.dart';
import 'news.dart';
import 'progress.dart';
import 'weather.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/rendering.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:io';
import 'package:flutter/foundation.dart';

class SearchBar extends StatelessWidget {
  final Widget leading;
  final MaterialStateProperty<double>? elevation;
  final String? hintText;

  const SearchBar({
    Key? key,
    required this.leading,
    this.elevation,
    this.hintText,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: TextField(
        decoration: InputDecoration(
          prefixIcon: leading,
          hintText: hintText,
          border: InputBorder.none,
        ),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  var _selectedImage;
  Future<void> _saveImagePath(String imagePath) async {
    await _prefs.setString('imagePath', imagePath);
  }
  void _updateSelectedImage(File image) {
    setState(() {
      _selectedImage = image;
    });
  }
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
  Color _containercolor = Colors.red;
  String _gender = '男';

// 轮播图图像提供 (下面)

  final List<String> images = [
    'https://tse4-mm.cn.bing.net/th/id/OIP-C.0fePhZkNEKLVja4LTdUshQHaEK?w=321&h=180&c=7&r=0&o=5&dpr=1.3&pid=1.7',
    'https://tse4-mm.cn.bing.net/th/id/OIP-C.A7YY7vr5pWU3a-g4g0oMiQHaDe?w=323&h=163&c=7&r=0&o=5&dpr=1.3&pid=1.7',
    'https://tse1-mm.cn.bing.net/th/id/OIP-C.umASfl-FSnLftACUdjsXxwHaDp?w=324&h=172&c=7&r=0&o=5&dpr=1.3&pid=1.7',
  ];

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;

    return Scaffold(
        key: _scaffoldKey,


// 侧边栏模块 (下面)

        endDrawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: <Widget>[
              const ListTile(
                  title: Center(child: Text('个人资料',style: TextStyle(fontSize: 30),),)
              ),
              const SizedBox(height: 28,),
              ListTile(
                  leading: const Text('头像',style: TextStyle(fontSize: 20),),
                  trailing: InkWell(
                    onTap: () {
                      showCupertinoModalPopup(
                        context: context,
                        builder: (BuildContext context) {
                          return CupertinoActionSheet(
                            actions: <Widget>[
                              CupertinoActionSheetAction(
                                onPressed: () {
                                  Navigator.push(context, MaterialPageRoute(builder: (context){
                                    return Container(
                                      color: Colors.black,
                                      child: Center(
                                        child: Image.network('https://tse4-mm.cn.bing.net/th/id/OIP-C.-lS01MJwL7IOkxHgGtBT3AHaHC?w=212&h=201&c=7&r=0&o=5&dpr=1.3&pid=1.7'),
                                      ),);
                                  }));
                                },
                                child: const Text('查看头像'),
                              ),
                              CupertinoActionSheetAction(
                                onPressed: () {
                                  Navigator.pop(context);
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
                    child: ClipOval(
                      child: Image.network('https://tse4-mm.cn.bing.net/th/id/OIP-C.-lS01MJwL7IOkxHgGtBT3AHaHC?w=212&h=201&c=7&r=0&o=5&dpr=1.3&pid=1.7',fit: BoxFit.cover,width: 50,height: 50,
                      ),
                    ),
                  )
              ),
              const Divider(),
              ListTile(
                  leading: const Text('个人主页背景',style: TextStyle(fontSize: 20),),
                  trailing: InkWell(
                    onTap: () {
                      showCupertinoModalPopup(
                        context: context,
                        builder: (BuildContext context) {
                          return CupertinoActionSheet(
                            actions: <Widget>[
                              Wrap(
                                children: [
                                  Padding(
                                      padding: const EdgeInsets.all(20),
                                      child: GestureDetector(
                                        onTap: () {
                                          setState((){
                                            _containercolor = Colors.white;
                                            Navigator.pop(context);
                                          });
                                        },
                                        child: Container(
                                          height: 36,
                                          width: 36,
                                          decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(4)),
                                        ),
                                      )
                                  ),
                                  Padding(
                                      padding: const EdgeInsets.all(20),
                                      child: GestureDetector(
                                        onTap: () {
                                          setState((){
                                            _containercolor = Colors.black;
                                            Navigator.pop(context);
                                          });
                                        },
                                        child: Container(
                                          height: 36,
                                          width: 36,
                                          decoration: BoxDecoration(color: Colors.black,borderRadius: BorderRadius.circular(4)),
                                        ),
                                      )
                                  ),
                                  Padding(
                                      padding: const EdgeInsets.all(20),
                                      child: GestureDetector(
                                        onTap: () {
                                          setState((){
                                            _containercolor = Colors.red;
                                            Navigator.pop(context);
                                          });
                                        },
                                        child: Container(
                                          height: 36,
                                          width: 36,
                                          decoration: BoxDecoration(color: Colors.red,borderRadius: BorderRadius.circular(4)),
                                        ),
                                      )
                                  ),
                                  Padding(
                                      padding: const EdgeInsets.all(20),
                                      child: GestureDetector(
                                        onTap: () {
                                          setState((){
                                            _containercolor = Colors.blue;
                                            Navigator.pop(context);
                                          });
                                        },
                                        child: Container(
                                          height: 36,
                                          width: 36,
                                          decoration: BoxDecoration(color: Colors.blue,borderRadius: BorderRadius.circular(4)),
                                        ),
                                      )
                                  ),
                                  Padding(
                                      padding: const EdgeInsets.all(20),
                                      child: GestureDetector(
                                        onTap: () {
                                          setState((){
                                            _containercolor = Colors.green;
                                            Navigator.pop(context);
                                          });
                                        },
                                        child: Container(
                                          height: 36,
                                          width: 36,
                                          decoration: BoxDecoration(color: Colors.green,borderRadius: BorderRadius.circular(4)),
                                        ),
                                      )
                                  ),
                                  Padding(
                                      padding: const EdgeInsets.all(20),
                                      child: GestureDetector(
                                        onTap: () {
                                          setState((){
                                            _containercolor = Colors.purple;
                                            Navigator.pop(context);
                                          });
                                        },
                                        child: Container(
                                          height: 36,
                                          width: 36,
                                          decoration: BoxDecoration(color: Colors.purple,borderRadius: BorderRadius.circular(4)),
                                        ),
                                      )
                                  ),
                                  Padding(
                                      padding: const EdgeInsets.all(20),
                                      child: GestureDetector(
                                        onTap: () {
                                          setState((){
                                            _containercolor = Colors.yellow;
                                            Navigator.pop(context);
                                          });
                                        },
                                        child: Container(
                                          height: 36,
                                          width: 36,
                                          decoration: BoxDecoration(color: Colors.yellow,borderRadius: BorderRadius.circular(4)),
                                        ),
                                      )
                                  ),
                                  Padding(
                                      padding: const EdgeInsets.all(20),
                                      child: GestureDetector(
                                        onTap: () {
                                          setState((){
                                            _containercolor = Colors.cyan;
                                            Navigator.pop(context);
                                          });
                                        },
                                        child: Container(
                                          height: 36,
                                          width: 36,
                                          decoration: BoxDecoration(color: Colors.cyan,borderRadius: BorderRadius.circular(4)),
                                        ),
                                      )
                                  ),
                                ],
                              )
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
                    child: Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(color: _containercolor,borderRadius: BorderRadius.circular(4)),
                    ),
                  )
              ),
              const Divider(),
              ListTile(
                onTap: () {

                },
                leading: const Text('昵称',style: TextStyle(fontSize: 20),),
                trailing: const Icon(Icons.chevron_right_rounded,color: Colors.grey,size: 40,),
              ),
              const Divider(),
              ListTile(
                onTap: () {
                  showCupertinoModalPopup(
                    context: context,
                    builder: (BuildContext context) {
                      return CupertinoActionSheet(
                        actions: <Widget>[
                          CupertinoActionSheetAction(
                            onPressed: () {
                              setState(() {
                                _gender = '男';
                                Navigator.pop(context);
                              });
                            },
                            child: const Text('男'),
                          ),
                          CupertinoActionSheetAction(
                            onPressed: () {
                              setState(() {
                                _gender = '女';
                                Navigator.pop(context);
                              });
                            },
                            child: const Text('女'),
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
                leading: const Text('性别',style: TextStyle(fontSize: 20),),
                trailing: Text(_gender,style: const TextStyle(fontSize: 20),),
              ),
              const SizedBox(height: 20,),
              const ListTile(
                  leading: Text('出生年月',style: TextStyle(fontSize: 20),),
                  trailing: Opacity(
                    opacity: 0.5,
                    child: Text('2005/1/1',style: TextStyle(fontSize: 16),),
                  )
              ),
              const Divider(),
              ListTile(
                onTap: () {

                },
                leading: const Text('个性签名',style: TextStyle(fontSize: 20),),
                trailing: const Icon(Icons.chevron_right_rounded,color: Colors.grey,size: 40,),
              ),
              Opacity(
                opacity: 0.4,
                child: Container(
                  height: 4,
                  color: Colors.grey[400],
                ),
              ),
              const ListTile(
                  leading: Text('ID号',style: TextStyle(fontSize: 20),),
                  trailing: Opacity(
                    opacity: 0.5,
                    child: Text('123456789',style: TextStyle(fontSize: 16),),
                  )
              ),
            ],
          ),
        ),


        body: ListView(
          children: [
            const SizedBox(height: 8,),

// 搜索栏和头像模块 (下面)

            Container(
              // color: Colors.green[100],
                height: 80,
                child: Center(
                  child: Container(
                    width: width,
                    child: Row(
                      children: [
                        Expanded(
                            flex: 4,
                            child: Container(
                              height: 40,
                              margin: const EdgeInsets.fromLTRB(36, 0, 8, 0),
                              child:  SearchBar(leading: const Icon(Icons.search),elevation: const MaterialStatePropertyAll(3),hintText: '搜索',),
                            )
                        ),
                        Expanded(
                            flex: 1,
                            child: Container(
                              child: Center(
                                  child: InkWell(
                                    onTap: () {
                                      _scaffoldKey.currentState?.openEndDrawer();
                                    },
                                    child: Container(
                                      height: 56,
                                      width: 56,
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(400),
                                          color: Color.fromRGBO(143, 196, 238, 100),
                                          image: const DecorationImage(image: NetworkImage('https://tse4-mm.cn.bing.net/th/id/OIP-C.-lS01MJwL7IOkxHgGtBT3AHaHC?w=212&h=201&c=7&r=0&o=5&dpr=1.3&pid=1.7'),fit: BoxFit.fill),
                                          boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.25),spreadRadius: 4,blurRadius: 7,offset: const Offset(0, 2),),]
                                      ),

                                      // child: Icon(Icons.person_outline_rounded,color: Colors.white,),
                                    ),
                                  )
                              ),
                            )
                        )
                      ],
                    ),
                  ),
                )
            ),

            const SizedBox(height: 12,),

// 功能模块 (下面)

            Container(
                alignment: Alignment.centerLeft,
                // color: Colors.green[100],
                height: 112,
                child: Center(
                  child: Container(
                    width: width,
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              InkWell(
                                onTap: () {
                                  // 页面跳转入口(下面)
                                  Navigator.push(context, MaterialPageRoute(builder: (context){
                                    return const IntroducePage();
                                  }));
                                },
                                child: Container(
                                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(400),color: const Color.fromRGBO(143, 196, 238, 100),
                                        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.25),spreadRadius: 4,blurRadius: 7,offset: const Offset(0, 2),),]
                                    ),
                                    height: 64,
                                    width: 64,
                                    child: const Icon(Icons.content_copy,color: Colors.white,size: 52,)
                                ),
                              ),
                              const SizedBox(height: 8,),
                              const Text('棉花简介',style: TextStyle(color:Colors.black,fontSize: 16,fontWeight: FontWeight.w500),),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              InkWell(
                                onTap: () {
                                  // 页面跳转入口(下面)
                                  Navigator.push(context, MaterialPageRoute(builder: (context){
                                    return const WeatherPage();
                                  }));
                                },
                                child: Container(
                                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(400),color: const Color.fromRGBO(143, 196, 238, 100),
                                        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.25),spreadRadius: 4,blurRadius: 7,offset: const Offset(0, 2),),]
                                    ),
                                    height: 64,
                                    width: 64,
                                    child: const Icon(Icons.cloud,color: Colors.white,size: 52,)
                                ),
                              ),
                              const SizedBox(height: 8,),
                              const Text('预警',style: TextStyle(color:Colors.black,fontSize: 16,fontWeight: FontWeight.w500),),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              InkWell(
                                onTap: () {
                                  // 页面跳转入口(下面)
                                  Navigator.push(context, MaterialPageRoute(builder: (context){
                                    return const ProgressPage();
                                  }));
                                },
                                child: Container(
                                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(400),color:Color.fromRGBO(143, 196, 238, 100),
                                        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.25),spreadRadius: 4,blurRadius: 7,offset: const Offset(0, 2),),]
                                    ),
                                    height: 64,
                                    width: 64,
                                    child: const Icon(Icons.schedule,color: Colors.white,size: 36,)
                                ),
                              ),
                              const SizedBox(height: 8,),
                              const Text('种植进度',style: TextStyle(color:Colors.black,fontSize: 16,fontWeight: FontWeight.w500),),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              FutureBuilder(
                                future: _loadPrefs(),
                                builder: (BuildContext context, AsyncSnapshot<File> snapshot) {
                                  if (snapshot.connectionState == ConnectionState.done) {
                                    return InkWell(
                                      onTap: () {
                                        showCupertinoModalPopup(
                                          context: context,
                                          builder: (BuildContext context) {
                                            return CupertinoActionSheet(
                                              actions: <Widget>[
                                                CupertinoActionSheetAction(
                                                  onPressed: () async {
                                                    Navigator.of(context).pop();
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
                                                    Navigator.of(context).pop();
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
                                      // 使用条件运算符来检查 _selectedImage 是否为 null，并使用默认头像路径
                                      child: Column(
                                        children: [
                                          Container(
                                              decoration: BoxDecoration(borderRadius: BorderRadius.circular(400),color: const Color.fromRGBO(143, 196, 238, 100),
                                                  boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.25),spreadRadius: 4,blurRadius: 7,offset: const Offset(0, 2),),]
                                              ),
                                              height: 64,
                                              width: 64,
                                              child: const Icon(Icons.camera_alt_rounded,color: Colors.white,size: 40,)
                                          ),
                                          const SizedBox(height: 8,),
                                          const Text('病虫害识别',style: TextStyle(color: Colors.black,fontSize: 16,fontWeight: FontWeight.w500),),
                                        ],
                                      )
                                    );
                                  } else {
                                    return CircularProgressIndicator();
                                  }
                                },
                              ),
                              // InkWell(
                              //   onTap: () {
                              //     // 页面跳转入口(下面)
                              //     Navigator.push(context, MaterialPageRoute(builder: (context){
                              //       return const Identify();
                              //     }));
                              //   },
                              //   child: Container(
                              //       decoration: BoxDecoration(borderRadius: BorderRadius.circular(400),color: const Color.fromARGB(255, 103, 134, 89),
                              //           boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.25),spreadRadius: 4,blurRadius: 7,offset: const Offset(0, 2),),]
                              //       ),
                              //       height: 64,
                              //       width: 64,
                              //       child: const Icon(Icons.camera_alt_rounded,color: Colors.white,size: 40,)
                              //   ),
                              // ),
                              // const SizedBox(height: 8,),
                              // const Text('病虫害识别',style: TextStyle(color: Color.fromARGB(255, 103, 134, 89),fontSize: 16,fontWeight: FontWeight.w500),),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                )
            ),

            const SizedBox(height: 20,),

// 轮播图模块 (下面)

            Container(
              // color: Colors.green[100],
                height: 220,
                child: Center(
                    child: Container(
                        height: 220,
                        width: 0.92*width,
                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(16),
                            boxShadow: [BoxShadow(
                              color: Colors.grey.withOpacity(0.35),
                              spreadRadius: 4,
                              blurRadius: 7,
                              offset: const Offset(0, 2),
                            ),]),   //color: Colors.red[100],
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: CarouselSlider(
                            options: CarouselOptions(
                              aspectRatio: 16 / 9, // 设置宽高比例
                              viewportFraction: 1, // 设置显示的轮播项占满容器
                              autoPlay: true,
                              enlargeCenterPage: true,
                            ),
                            items: images.map((String imageUrl) {
                              return Builder(
                                builder: (BuildContext context) {
                                  return Container(
                                    decoration: const BoxDecoration(
                                      color: Colors.amber,
                                    ),
                                    child: Image.network(
                                      imageUrl,
                                      fit: BoxFit.cover,
                                    ),
                                  );
                                },
                              );
                            }).toList(),
                          ),
                        )

                    )
                )
            ),

            const SizedBox(height: 40,),

// 新闻模块 (下面)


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
        )
    );
  }
}