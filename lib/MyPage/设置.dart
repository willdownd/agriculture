import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/rendering.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:io';
import 'package:flutter/services.dart';
//意见反馈
class MyApp10 extends StatefulWidget{
  State<MyApp10> createState()=>_MyApp10();
}
class _MyApp10 extends State<MyApp10>{
  @override
  void _b(){
    if(selectedPhotos.length<=2){
      MyApp();
    }{
      setState(() {
        showDialog(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                title: Text('提示!',style: TextStyle(
                    fontWeight: FontWeight.bold,fontSize: 25
                ),),
                content: Text('最多上传三张图片'),
                actions: <Widget>[
                  TextButton(
                    onPressed: () {
                      // 执行操作
                      Navigator.of(context).pop();
                    },
                    child: Text('确认'),
                  ),
                ],
              );});
      });
    }
  }
  var i;
  File? _selectedImage;
  List selectedPhotos = [];
  Future getImage() async {
    final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
    setState(() {
      _selectedImage = File(pickedFile!.path);
      selectedPhotos.add(_selectedImage);
    });
  }
  _takePhoto() async {
    var pickedFile= await ImagePicker().pickImage(source: ImageSource.camera);
    setState(() {
      _selectedImage = File(pickedFile!.path);
      selectedPhotos.add(_selectedImage);
    });
  }
  late SharedPreferences _prefs;
  @override
  final picker = ImagePicker();
  void initState() {
    super.initState();
    _questionController.addListener(_checkButtonStatus);
  }
  void showMyDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('提示!',style: TextStyle(
              fontWeight: FontWeight.bold,fontSize: 25
          ),),
          content: Text('最多上传三张图片'),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                // 执行操作
                Navigator.of(context).pop();
              },
              child: Text('确认'),
            ),
          ],
        );
      },
    );
  }
  void _checkButtonStatus() {
    setState(() {
      aa=_questionController.text.isNotEmpty&&(isChecked!=false||isChecked1!=false||isChecked2!=false);
    });
  }
  @override
  bool aa=false;
  var a=[Colors.black12,Colors.green];
  var b;
  var _imgPath1;
  bool isChecked=false;
  bool isChecked1=false;
  bool isChecked2=false;
  String question="";
  TextEditingController _questionController=TextEditingController();
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        home:Scaffold(
            appBar: AppBar(
              elevation: 0.0,
              automaticallyImplyLeading: true,
              backgroundColor: Colors.white,
              centerTitle: true,
              title: Text("意见与反馈",style: TextStyle(fontSize: 20,color: Colors.black),),
            ),
            body: Container(
                height: double.infinity,
                width: double.infinity,
                child:Stack(
                    children:[
                      ListView(
                        padding: EdgeInsets.only(bottom:60),
                        children: [
                          Container(
                            height: 10,
                            width: double.infinity,
                          ),
                          // Row(
                          //   children: [
                          //     // Container(
                          //     //   height: 5,
                          //     //   width: 20,
                          //     // ),
                          //     // Container(
                          //     //   height: 80,
                          //     //   width: 80,
                          //     //   decoration: BoxDecoration(
                          //     //       borderRadius: BorderRadius.circular(10),
                          //     //       image: DecorationImage(
                          //     //           image: AssetImage("image/a.jpg",)
                          //     //           ,fit:BoxFit.cover
                          //     //       )
                          //     //   ),
                          //     // ),
                          //     // Container(
                          //     //   height: 5,
                          //     //   width: 30,
                          //     // ),
                          //     // Column(
                          //     //   children: [
                          //     //     Container(
                          //     //       height: 50,
                          //     //       width: 100,
                          //     //       child:  Text("     校淘",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
                          //     //     ),
                          //     //     Text("      Xiao    Tao",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),)
                          //     //   ],
                          //     // )
                          //   ],
                          // ),
                          Container(
                            height: 10,
                            width: double.infinity,
                          ),
                          Text(" 我的反馈",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                          Container(
                            height: 10,
                            width: double.infinity,
                          ),
                          Container(
                            height: 260,
                            width: 240,
                            child: Card(
                              shape: RoundedRectangleBorder(
                                  side: BorderSide(color: Colors.black12,width: 1),
                                  borderRadius: BorderRadius.circular(10)
                              ),
                              child: Column(
                                children: [
                                  Container(
                                    height: 5,
                                    width: double.infinity,
                                  ),
                                  Row(
                                    children: [
                                      Container(
                                        height: 3,
                                        width: 5,
                                      ),
                                      Text("单选反馈类型",style: TextStyle(color: Colors.black54,fontSize: 14),),
                                      Text("*",style: TextStyle(color: Colors.red),)
                                    ],
                                  ),
                                  ListTile(
                                    leading:Checkbox(
                                      value: isChecked,
                                      activeColor: Color.fromARGB(255, 58, 159, 196),
                                      checkColor: Colors.white,
                                      onChanged: (bool?value){
                                        setState(() {
                                          isChecked=value!;
                                        });
                                      },
                                    ),
                                    title: Text("性能体验",style: TextStyle(
                                        fontSize: 18,fontWeight: FontWeight.bold
                                    ),),
                                    subtitle: Text("APP卡顿，闪退，白屏，加载不了图片等问题",style: TextStyle(color: Colors.black54,fontSize: 12),),
                                  ),
                                  ListTile(
                                    leading:Checkbox(
                                      value: isChecked1,
                                      activeColor: Color.fromARGB(255, 58, 159, 196),
                                      checkColor: Colors.white,
                                      onChanged: (bool?value){
                                        setState(() {
                                          isChecked1=value!;
                                        });
                                      },
                                    ),
                                    title: Text("功能异常",style: TextStyle(
                                        fontSize: 18,fontWeight: FontWeight.bold
                                    ),),
                                    subtitle: Text("APP功能无法正常使用，记得要上传截图哦~",style: TextStyle(color: Colors.black54,fontSize: 12),),
                                  ),
                                  ListTile(
                                    leading:Checkbox(
                                      value: isChecked2,
                                      activeColor: Color.fromARGB(255, 58, 159, 196),
                                      checkColor: Colors.white,
                                      onChanged: (bool?value){
                                        setState(() {
                                          isChecked2=value!;
                                        });
                                      },
                                    ),
                                    title: Text("产品建议",style: TextStyle(
                                        fontSize: 18,fontWeight: FontWeight.bold
                                    ),),
                                    subtitle: Text("APP用着不爽？全部提过来叭~",style: TextStyle(color: Colors.black54,fontSize: 12),),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Container(
                            height: 330,
                            width: 260,
                            child: Card(
                                shape: RoundedRectangleBorder(
                                    side: BorderSide(color: Color.fromARGB(255,
                                        239, 245, 245),width: 1),
                                    borderRadius: BorderRadius.circular(10)
                                ),
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Container(
                                          height: 3,
                                          width: 5,
                                        ),
                                        Text("问题和建议",style: TextStyle(color: Colors.black54,fontSize: 14),),
                                        Text("*",style: TextStyle(color: Colors.red),)
                                      ],
                                    ),
                                    Container(
                                      height:150,
                                      width:390,
                                      child: Card(
                                        color:Color.fromARGB(255,
                                            239, 245, 245),
                                        child:
                                        TextField(
                                          controller: _questionController,
                                          maxLines: 10,
                                          minLines: 1,//自动换行
                                          onChanged: (value) {
                                            setState(() {
                                              question = value;
                                              value=_imgPath1;
                                            });
                                          },
                                          decoration: const InputDecoration(
                                            hintText: "请填写10个字以上的问题描述，以使我们提供更好的帮助",
                                            hintStyle: TextStyle(fontSize: 15),
                                            border: InputBorder.none,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        Container(
                                          height: 3,
                                          width: 5,
                                        ),
                                        Text("添加图片（问题截图，选填）",style: TextStyle(color: Colors.black54,fontSize: 17),),
                                      ],
                                    ),
                                    Container(
                                      height: 6,
                                      width: 5,
                                    ),
                                    Row(
                                      children: [
                                        Container(
                                            height:100,
                                            width:100,
                                            child: InkWell(
                                              onTap:(){
                                                _b();
                                              },
                                              child:Card(
                                                  shape: RoundedRectangleBorder(
                                                      side: BorderSide(color: Colors.black12,width: 1),
                                                      borderRadius: BorderRadius.circular(5)
                                                  ),
                                                  child:
                                                  Column(
                                                    children: [
                                                      Container(
                                                        height:10,
                                                        width: 5,
                                                      ),
                                                      Icon(Icons.camera_alt,size: 35,),
                                                      Text("添加图片",style: TextStyle(color: Colors.black54,fontSize: 20))
                                                    ],
                                                  )
                                              ),)),
                                        Expanded(
                                          child: GridView.builder(
                                            shrinkWrap: true,
                                            itemCount: selectedPhotos.length,
                                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                              crossAxisCount: 3,
                                              mainAxisSpacing: 10.0,
                                              crossAxisSpacing: 10.0,
                                              childAspectRatio: 1.0,
                                            ),
                                            itemBuilder: (BuildContext context, int index) {
                                              return Stack(
                                                alignment: Alignment.topRight,
                                                children: [
                                                  ClipRRect(
                                                    borderRadius: BorderRadius.circular(5.0),
                                                    child: GestureDetector(
                                                      onTap: () {
                                                        Navigator.of(context).pop();
                                                      },
                                                      child: Image.file(selectedPhotos[index]),
                                                    ),
                                                  ),
                                                  GestureDetector(
                                                    onTap: () {
                                                      setState(() {
                                                        selectedPhotos.removeAt(index);
                                                      });
                                                    },
                                                    child: Padding(
                                                      padding: const EdgeInsets.only(right: 5.0, top: 5.0),
                                                      child: Icon(Icons.close, size: 20, color: Colors.white),
                                                    ),
                                                  ),
                                                ],
                                              );
                                            },
                                          ),
                                        ),
                                      ],
                                    )
                                  ],
                                )
                            ),
                          )
                        ],
                      ),
                      Positioned(
                          bottom: 3,
                          left: 10,
                          right: 10,
                          child:
                          Container(
                              height:55,
                              width: 150,
                              child: ElevatedButton(
                                onPressed: aa? _login:null,
                                child: Text("提交",
                                  style: TextStyle(color: Colors.white,
                                      fontSize: 22),
                                ),
                                style: ButtonStyle(
                                    backgroundColor: MaterialStateProperty.resolveWith<Color>((Set<MaterialState>states){
                                      if(
                                      aa=_questionController.text.isNotEmpty&&(isChecked!=false||isChecked1!=false||isChecked2!=false)
                                      ){
                                        return Color.fromARGB(255, 58, 159, 196);
                                      }else{
                                        return Colors.black12;
                                      }
                                    })
                                ),
                              ))
                      )
                    ]))
        ));
  }
  void MyApp(){
    //出现底部弹窗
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
        return new Container(
          height:200,
          child: new Column(
            children: [
              new Container(
                width: double.infinity,
                height: 40,
                child: InkWell(
                  onTap: (){
                    Navigator.pop(context);
                  },
                  child: Icon(Icons.keyboard_double_arrow_down_sharp,size: 35,color: Colors.black12,),
                ),
                // margin: EdgeInsets.only(top: 10.0),
                // child: new GestureDetector(
                //   onTap: () {
                //     Navigator.pop(context);
                //   },
                // ),
              ),
              new Container(
                decoration: BoxDecoration(
                  border: Border(
                      bottom: BorderSide(
                          width: 1.0, color: Colors.black12)),
                ),
                height:50,
                width:double.infinity,
                child: new InkWell(
                  onTap: () {
                    print('点击了拍照');
                    _takePhoto();
                    Navigator.pop(context);
                  },
                  child: new Center(
                    child: new Text(
                      '拍照',
                      style: TextStyle(
                          fontSize:20,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
              new Container(
                height:50,
                width:double.infinity,
                child: new InkWell(
                  onTap: () {
                    print('点击了选择照片');
                    getImage();
                    Navigator.pop(context);
                  },
                  child: new Center(
                    child: new Text(
                      '选择照片',
                      style: TextStyle(
                          fontSize:20,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
  void _login() {
    // Navigator.of(context).push(MaterialPageRoute(builder:(BuildContext context){
    //   return MyApp22();
    // }
    // )
    // );
    // 处理登录逻辑
  }
}
//账号安全
class MyApp4 extends StatefulWidget{
  State<MyApp4>  createState()=>_MyApp4();
}
class _MyApp4 extends State<MyApp4>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return  Scaffold(
        appBar: AppBar(
          elevation: 0.0,
          automaticallyImplyLeading: true,
          backgroundColor: Colors.white,
          centerTitle: true,
          title: Text("账号安全",style: TextStyle(fontSize: 18,color: Colors.black,fontWeight: FontWeight.bold),),
        ),
        body: ListView(
          children: [
            Container(
              height: 15,
              width: 5,
            ),
            Text("   账号",style: TextStyle(fontSize: 13,color: Colors.black54),),
            Container(
              height: 10,
              width: 5,
            ),
            Container(
                height: 200,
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
                          title: Text("修改登录密码",style: TextStyle(fontSize: 15),),
                          trailing: Container(
                            height: 50,
                            width: 110,
                            child: Row(
                              children: [
                                Text("等级：",style: TextStyle(fontSize: 13,color: Colors.black54),),
                                Text("中",style: TextStyle(fontSize: 13,color: Colors.red),),
                                Icon(Icons.keyboard_arrow_right,color: Colors.black54,)
                              ],
                            ),
                          )
                      ),
                      ListTile(
                          onTap: (){},
                          title: Text("修改手机号码",style: TextStyle(fontSize: 15),),
                          trailing: Container(
                            height: 50,
                            width: 100,
                            child: Row(
                              children: [
                                Text("150****4567",style: TextStyle(fontSize: 13,color: Colors.black54),),
                                // Text("中",style: TextStyle(fontSize: 13,color: Colors.red),),
                                Icon(Icons.keyboard_arrow_right,color: Colors.black54,)
                              ],
                            ),
                          )
                      ),
                      ListTile(
                          onTap: (){},
                          title: Text("账号绑定管理",style: TextStyle(fontSize: 15),),
                          subtitle: Text("绑定/解绑微信、QQ等账号",style: TextStyle(fontSize: 13,color: Colors.black54),),
                          trailing: Container(
                            height: 50,
                            width: 26,
                            child: Row(
                              children: [
                                // Text("等级：",style: TextStyle(fontSize: 13,color: Colors.black54),),
                                // Text("中",style: TextStyle(fontSize: 13,color: Colors.red),),
                                Icon(Icons.keyboard_arrow_right,color: Colors.black54,)
                              ],
                            ),
                          )
                      )
                    ],
                  ),)
            )
          ],
        )
    );
  }

}