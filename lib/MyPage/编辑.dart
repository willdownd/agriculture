import 'package:image_picker/image_picker.dart';
import 'package:flutter/rendering.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'main1.dart';
import 'main2.dart';
class NicknameModel1 with ChangeNotifier {
  String _nickname = 'tb0044678';
  String get nickname => _nickname;
  set nickname(String value) {
    _nickname = value;
    saveNickname(value);
    notifyListeners(); // 通知所有监听者
  }
  late String _nickname1="昵称";
  String get nickname1 => _nickname1;
  set nickname1(String nickname) {
    _nickname1= nickname;
    _saveNickname();
    notifyListeners();
  }
  late String _nickname2="兴趣爱好、生活方式等个人简介";
  String get nickname2 => _nickname2;
  set nickname2(String nickname) {
    _nickname2= nickname;
    _saveNickname2();
    notifyListeners();
  }
  late String _nickname3;
  String get nickname3 => _nickname3;
  set nickname3(String nickname) {
    _nickname3= nickname;
    _saveNickname3();
    notifyListeners();
  }
  late String _nickname4;
  String get nickname4 => _nickname4;
  set nickname4(String nickname) {
    _nickname4= nickname;
    _saveNickname4();
    notifyListeners();
  }
  late String _nickname5;
  String get nickname5 => _nickname5;
  set nickname5(String nickname) {
    _nickname5= nickname;
    _saveNickname5();
    notifyListeners();
  }
  late String _nickname6;
  String get nickname6 => _nickname6;
  set nickname6(String nickname) {
    _nickname6= nickname;
    _saveNickname6();
    notifyListeners();
  }
  late String _nickname7;
  String get nickname7 => _nickname7;
  set nickname7(String nickname) {
    _nickname7= nickname;
    _saveNickname7();
    notifyListeners();
  }
  late String _nickname8;
  String get nickname8 => _nickname8;
  set nickname8(String nickname) {
    _nickname8= nickname;
    _saveNickname8();
    notifyListeners();
  }
  Future<void> saveNickname(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('nickname3', nickname);
  }
  Future<void> _saveNickname() async {
    final prefs1 = await SharedPreferences.getInstance();
    await prefs1.setString('nickname2', nickname1);
  }
  Future<void> _saveNickname2() async {
    final prefs2 = await SharedPreferences.getInstance();
    await prefs2.setString('nickname1', nickname2);
  }
  Future<void> _saveNickname3() async {
    final prefs3 = await SharedPreferences.getInstance();
    await prefs3.setString('nickname4', nickname);
  }
  Future<void> _saveNickname4() async {
    final prefs3 = await SharedPreferences.getInstance();
    await prefs3.setString('nickname4', nickname);
  }
  Future<void> _saveNickname5() async {
    final prefs3 = await SharedPreferences.getInstance();
    await prefs3.setString('nickname4', nickname);
  }
  Future<void> _saveNickname6() async {
    final prefs3 = await SharedPreferences.getInstance();
    await prefs3.setString('nickname4', nickname);
  }
  Future<void> _saveNickname7() async {
    final prefs3 = await SharedPreferences.getInstance();
    await prefs3.setString('nickname4', nickname);
  }
  Future<void> _saveNickname8() async {
    final prefs3 = await SharedPreferences.getInstance();
    await prefs3.setString('nickname4', nickname);
  }
  // 加载昵称的方法可以根据需要调用
  Future<void> loadNickname() async {
    final prefs = await SharedPreferences.getInstance();
    final storedNickname = prefs.getString('nickname3');
    if (storedNickname != null) {
      nickname = storedNickname;
    }
    final prefs1 = await SharedPreferences.getInstance();
    final storedNickname1 = prefs1.getString('nickname2');
    if (storedNickname1 != null) {
      nickname1 = storedNickname1;
    }
    final prefs2 = await SharedPreferences.getInstance();
    final storedNickname2 = prefs2.getString('nickname1');
    if (storedNickname2 != null) {
      nickname2 = storedNickname2;
    }
  }
}
class MyApp11 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyApp3(),
    );
  }
}
class MyApp3 extends StatefulWidget{
  State<MyApp3> createState()=>_MyApp3();
}
class _MyApp3 extends State<MyApp3> {
  var a;
  var b;
  var c;
  var d;
  var e;
  late SharedPreferences _prefs;
  Future<File> _loadPrefs() async {
    _prefs = await SharedPreferences.getInstance();
    final imagePath1 = _prefs.getString('imagePath');
    if (imagePath1 != null) {
      return File(imagePath1);
    } else {
      return File('https://img.zcool.cn/community/01ae605cd05713a8012141689d97ab.jpg@2o.jpg');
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
  var _selectedImage;
  @override
  Widget build(BuildContext context) {
    final nicknameModel = Provider.of<NicknameModel1>(context);
    // TODO: implement build
    return Scaffold(
        appBar: AppBar(
          elevation: 0.0,
          leading: InkWell(
              onTap:(){
                Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context){
                  return MyApp1();
                }));
              } ,
              child: Column(
                children: [
                  Container(
                    height: 12,
                    width: 5,
                  ),
                  Row(
                    children: [
                      Text("取消",style: TextStyle(
                          fontSize: 18,
                          color: Colors.black
                      ),),
                      Container(
                        height: 5,
                        width: 5,
                      ),
                    ],
                  )
                ],
              )
          ),
          backgroundColor: Colors.white,
          centerTitle: true,
          title: Text("个人信息",style: TextStyle(
              fontSize: 20,
              color: Colors.black
          ),),
          actions: [InkWell(
              onTap:(){
                Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context){
                  return MyApp1();
                }));
              } ,
              child: Column(
                children: [
                  Container(
                    height: 12,
                    width: 5,
                  ),
                  Row(
                    children: [
                      Text("确定",style: TextStyle(
                          fontSize: 18,
                          color: Colors.black
                      ),),
                      Container(
                        height: 5,
                        width: 5,
                      ),
                    ],
                  )
                ],
              )
          )],
        ),
        body: Form(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child:Column(
            children: [
              Container(
                height: 35,
                width: 5,
              )
              ,Center(
                child: Container(
                  height:100 ,
                  width: 100,
                  child:FutureBuilder(
                    future: _loadPrefs(),
                    builder: (BuildContext context, AsyncSnapshot<File> snapshot1) {
                      if (snapshot1.connectionState == ConnectionState.done) {
                        return InkWell(
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  title: Text('选择头像'),
                                  actions: [
                                    TextButton(
                                      child: Text('从相册选择',style: TextStyle(color: Colors.green)),
                                      onPressed: () async {
                                        Navigator.of(context).pop();
                                        final pickedImage = await ImagePicker().pickImage(source:
                                        ImageSource.gallery);
                                        if (pickedImage != null) {
                                          _updateSelectedImage(File(pickedImage.path));
                                          _saveImagePath(pickedImage.path);
                                        }

                                      },
                                    ),
                                    TextButton(
                                      child: Text('拍照',style: TextStyle(color: Colors.green)),
                                      onPressed: () async {
                                        Navigator.of(context).pop();
                                        final pickedImage = await ImagePicker().pickImage(source: ImageSource.camera);
                                        if (pickedImage != null) {
                                          _updateSelectedImage(File(pickedImage.path));
                                          _saveImagePath(pickedImage.path);
                                        }
                                      },
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                          // 使用条件运算符来检查 _selectedImage 是否为 null，并使用默认头像路径
                          child:
                          // Container(
                          //   height: 50,
                          //   width: 50,
                          //   decoration: BoxDecoration(
                          //       image: DecorationImage(image:
                          //       FileImage(snapshot1.data!) as ImageProvider<Object>,fit: BoxFit.cover
                          //       )
                          //   ),
                          // )
                          CircleAvatar(
                            radius: 40,
                            backgroundImage:
                            snapshot1.data != null ? FileImage(snapshot1.data!) as
                            ImageProvider<Object>?: AssetImage('https://img.zcool.cn/community/01ae605cd05713a8012141689d97ab.jpg@2o.jpg'),
                          ),
                        );
                      } else {
                        return CircularProgressIndicator();
                      }
                    },
                  ),
                ),
              ),
              Container(
                height: 35,
                width: 5,
              ),
              ListTile(
                leading: Text("账号",style: TextStyle(
                    fontSize: 15,
                    color: Colors.black
                ),),
                title: Text(nicknameModel.nickname),
                trailing: Icon(Icons.keyboard_arrow_right,size: 15,),
                onTap: (){
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: Text('设置账号',style: TextStyle(
                            fontSize: 15,
                            color: Colors.black
                        ),),
                        content: TextFormField(
                          initialValue:nicknameModel.nickname,
                          // maxLines: 10,
                          // minLines: 1,//自动换行
                          onChanged: (value) {
                            setState(() {
                              a= value;
                            });
                          },
                          decoration: const InputDecoration(
                            hintText: "账号",
                            hintStyle: TextStyle(fontSize: 15),
                            border: InputBorder.none,
                          ),
                        ),
                        actions: <Widget>[
                          TextButton(
                            onPressed: (){
                              setState(() {
                                nicknameModel.nickname=a;
                              });
                              Navigator.pop(context, true);
                            },
                            child: Text('确定',style: TextStyle(color: Colors.green),),
                          ),
                          TextButton(
                            onPressed: () => Navigator.pop(context, false),
                            child: Text('取消',style: TextStyle(color: Colors.green)),
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
              ListTile(
                leading: Text("昵称",style: TextStyle(
                    fontSize: 15,
                    color: Colors.black
                ),),
                title: Text(nicknameModel.nickname1),
                trailing: Icon(Icons.keyboard_arrow_right,size: 15,),
                onTap: (){
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: Text('设置昵称',style: TextStyle(
                            fontSize: 15,
                            color: Colors.black
                        ),),
                        content: TextFormField(
                          initialValue:nicknameModel.nickname1,
                          // maxLines: 10,
                          // minLines: 1,//自动换行
                          onChanged: (value) {
                            setState(() {
                              b= value;
                            });
                          },
                          decoration: const InputDecoration(
                            hintText: "昵称",
                            hintStyle: TextStyle(fontSize: 15),
                            border: InputBorder.none,
                          ),
                        ),
                        actions: <Widget>[
                          TextButton(
                            onPressed: (){
                              setState(() {
                                nicknameModel.nickname1=b;
                              });
                              Navigator.pop(context, true);
                            },
                            child: Text('确定',style: TextStyle(color: Colors.green),),
                          ),
                          TextButton(
                            onPressed: () => Navigator.pop(context, false),
                            child: Text('取消',style: TextStyle(color: Colors.green)),
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
              ListTile(
                leading: Text("个性签名",style: TextStyle(
                    fontSize: 15,
                    color: Colors.black
                ),),
                title: Text(nicknameModel.nickname2),
                trailing: Icon(Icons.keyboard_arrow_right,size: 15,),
                onTap: (){
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: Text('个性签名'),
                        content:
                        Container(
                          height:150,
                          width:390,
                          child: Card(
                            child:
                            TextFormField(
                              initialValue:nicknameModel.nickname2,
                              maxLines: 10,
                              minLines: 1,//自动换行
                              onChanged: (value) {
                                setState(() {
                                  c= value;
                                });
                              },
                              decoration: const InputDecoration(
                                hintText: "个性签名",
                                hintStyle: TextStyle(fontSize: 15),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                        ),
                        actions: <Widget>[
                          TextButton(
                            onPressed: (){
                              setState(() {
                                nicknameModel.nickname2=c;
                              });
                              Navigator.pop(context, true);
                            },
                            child: Text('确定',style: TextStyle(color: Colors.green),),
                          ),
                          TextButton(
                            onPressed: () => Navigator.pop(context, false),
                            child: Text('取消',style: TextStyle(color: Colors.green)),
                          ),
                        ],
                      );
                    },
                  );
                },
              )
            ],
          ),)
    );
  }

}