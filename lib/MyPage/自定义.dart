// // import 'package:agriculture/mypage.dart';
// import 'package:provider/provider.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:flutter/rendering.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// // import 'HomePage/myIcon.dart';
// import 'package:flutter/material.dart';
// import 'dart:io';
// import 'package:flutter/foundation.dart';
//
// class NicknameModel with ChangeNotifier {
//   late String _nickname2="未填写";
//   String get nickname2 => _nickname2;
//   set nickname2(String nickname) {
//     _nickname2= nickname;
//     _saveNickname2();
//     notifyListeners();
//   }
//   Future<void> _saveNickname2() async {
//     final prefs2 = await SharedPreferences.getInstance();
//     await prefs2.setString('nickname1', nickname2);
//   }
//   late String _nickname1;
//   String get nickname1 => _nickname1;
//   set nickname1(String nickname) {
//     _nickname1= nickname;
//     _saveNickname();
//     notifyListeners();
//   }
//   Future<void> _saveNickname() async {
//     final prefs1 = await SharedPreferences.getInstance();
//     await prefs1.setString('nickname2', nickname1);
//   }
//   late String _nickname3;
//   String get nickname3 => _nickname3;
//   set nickname3(String nickname) {
//     _nickname3= nickname;
//     _saveNickname3();
//     notifyListeners();
//   }
//   Future<void> _saveNickname3() async {
//     final prefs1 = await SharedPreferences.getInstance();
//     await prefs1.setString('nickname2', nickname1);
//   }
//   String _nickname = '新用户';
//   String get nickname => _nickname;
//   set nickname(String value) {
//     _nickname = value;
//     saveNickname(value);
//     notifyListeners(); // 通知所有监听者
//   }
//
//   Future<void> saveNickname(String value) async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setString('nickname3', nickname);
//   }
//   // 加载昵称的方法可以根据需要调用
//   Future<void> loadNickname() async {
//     final prefs = await SharedPreferences.getInstance();
//     final storedNickname = prefs.getString('nickname3');
//     if (storedNickname != null) {
//       nickname = storedNickname;
//     }
//     final prefs1 = await SharedPreferences.getInstance();
//     final storedNickname1 = prefs1.getString('nickname2');
//     if (storedNickname1 != null) {
//       nickname1 = storedNickname1;
//     }
//     final prefs2 = await SharedPreferences.getInstance();
//     final storedNickname2 = prefs2.getString('nickname1');
//     if (storedNickname2 != null) {
//       nickname2 = storedNickname2;
//     }
//     final prefs3 = await SharedPreferences.getInstance();
//     final storedNickname3 = prefs3.getString('nickname1');
//     if (storedNickname3 != null) {
//       nickname2 = storedNickname3;
//     }
//   }
//
// }
// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: MyAppbb(),
//     );
//   }
// }
//  class MyAppbb extends StatefulWidget{
//   State<MyAppbb> createState()=>_MyAppbb();
// }
// class _MyAppbb extends State<MyAppbb>{
//   var _selectedImage;
//   late SharedPreferences _prefs;
//   Future<File> _loadPrefs() async {
//     _prefs = await SharedPreferences.getInstance();
//     final imagePath = _prefs.getString('imagePath');
//     if (imagePath != null) {
//       return File(imagePath);
//     } else {
//       return File('https://img.zcool.cn/community/01ae605cd05713a8012141689d97ab.jpg@2o.jpg');
//     }
//   }
//   Future<void> _saveImagePath(String imagePath) async {
//     await _prefs.setString('imagePath', imagePath);
//   }
//   void _updateSelectedImage(File image) {
//     setState(() {
//       _selectedImage = image;
//     });
//   }
//   @override
//   String bb="";
//   String cc="";
//   var c=["男","女"];
//   String d="";
//   // var e="男";
//   // var f="女";
//   var l="";
//   var h;
//   void _moleButtomSheet(){
//     showModalBottomSheet(context: context, builder: (context){
//       return Container(
//         height: 170,
//         width: double.infinity,
//         child: Column(
//           children: [
//             ListTile(
//               title: Text(c[0]),
//               onTap: (){
//                 // Navigator.pop(context);
//                 setState(() {
//                   d="男";
//                   Navigator.pop(context);
//                 });
//               },
//             ),
//             Divider(color: Colors.black26,),
//             ListTile(
//               title: Text(c[1]),
//               onTap: (){
//                 //Navigator.pop(context);
//                 setState(() {
//                   d="女";
//                   Navigator.pop(context);
//                 });
//               },
//             )
//           ],
//         ),
//       );
//     });
//   }
//   var g="";
//   var a;
//   var b;
//   var e;
//    final _formKey=GlobalKey<FormState>();
//   @override
//   Widget build(BuildContext context) {
//     final nicknameModel = Provider.of<NicknameModel>(context);
//     return Form(
//         key: _formKey,
//         child:
//     Scaffold(
//         appBar: AppBar(
//           backgroundColor: Colors.green,
//           title: Text(
//               "资料填写"
//           ),
//           actions:[
//             Container(
//               alignment: Alignment.center
//               ,width: 50,
//               height: 10,
//               child: InkWell(
//                 onTap: (){
//                   Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context){
//                     return mypage();
//                   }));
//                   setState(() {
//                     nicknameModel.nickname=a;
//                     nicknameModel.nickname2=e;
//                   });
//                 },
//                 child: Text("确定",style: TextStyle(
//                     fontSize: 18
//                 ),),
//               ),
//             )
//           ],
//         ),
//         body:Form(
//     autovalidateMode: AutovalidateMode.onUserInteraction,
//             child:
//         ListView(
//             children: [
//               Container(
//                 height: 100,
//                 width: double.infinity,
//                 child: ElevatedButton(onPressed: (){}, child:ListTile(
//                     leading: Text(
//                       "头像"
//                       ,style: TextStyle(
//                         fontSize: 20
//                     ),
//                     ),
//                     trailing:
//                     FutureBuilder(
//                       future: _loadPrefs(),
//                       builder: (BuildContext context, AsyncSnapshot<File> snapshot) {
//                         if (snapshot.connectionState == ConnectionState.done) {
//                           return InkWell(
//                             onTap: () {
//                               showDialog(
//                                 context: context,
//                                 builder: (BuildContext context) {
//                                   return AlertDialog(
//                                     title: Text('选择头像'),
//                                     actions: [
//                                       TextButton(
//                                         child: Text('从相册选择',style: TextStyle(color: Colors.green)),
//                                         onPressed: () async {
//                                           Navigator.of(context).pop();
//                                           final pickedImage = await ImagePicker().pickImage(source:
//                                           ImageSource.gallery);
//                                           if (pickedImage != null) {
//                                             _updateSelectedImage(File(pickedImage.path));
//                                             _saveImagePath(pickedImage.path);
//                                           }
//
//                                         },
//                                       ),
//                                       TextButton(
//                                         child: Text('拍照',style: TextStyle(color: Colors.green)),
//                                         onPressed: () async {
//                                           Navigator.of(context).pop();
//                                           final pickedImage = await ImagePicker().pickImage(source: ImageSource.camera);
//                                           if (pickedImage != null) {
//                                             _updateSelectedImage(File(pickedImage.path));
//                                             _saveImagePath(pickedImage.path);
//                                           }
//                                         },
//                                       ),
//                                     ],
//                                   );
//                                 },
//                               );
//                             },
//                             // 使用条件运算符来检查 _selectedImage 是否为 null，并使用默认头像路径
//                             child: CircleAvatar(
//                               radius: 40,
//                               backgroundImage:
//                               snapshot.data != null ? FileImage(snapshot.data!) as
//                               ImageProvider<Object>?: AssetImage('https://img.zcool.cn/community/01ae605cd05713a8012141689d97ab.jpg@2o.jpg'),
//                             ),
//                           );
//                         } else {
//                           return CircularProgressIndicator();
//                         }
//                       },
//                     ),
//                 ),
//                   style: ButtonStyle(
//                       backgroundColor: MaterialStateProperty.all(Colors.white)
//                   ),
//                 ),
//               ),
//               Container(
//                 height: 7,
//                 width:double.infinity,
//               ),
//               ListTile(
//                leading: Container(
//                  height: 70,
//                  width: 80,
//                  child: Row(
//                    children: [
//                      Text("*",style: TextStyle(
//                          color: Colors.red
//                      ),),
//                      Text("昵称",style: TextStyle(
//                          fontSize: 20,
//                          color: Colors.black
//                      ),)
//                    ],
//                  ),
//                ),
//                 trailing: Container(
//                   height: 70,
//                   width: 80,
//                   child: TextFormField(
//                     initialValue:nicknameModel.nickname,
//                     onChanged: (newValue) {
//                       setState((){
//                         a= newValue;
//                       });
//                     },
//                     decoration: InputDecoration(
//                         border: InputBorder.none
//                     ),
//                   ) ,
//                 )
//               ),
//               Divider(color: Colors.black,),
//               ElevatedButton(onPressed:_moleButtomSheet, child:
//               Container(
//                 height: 70,
//                 width: double.infinity,
//                 child: Row(
//                   children: [
//                     Text("性别",style: TextStyle(color: Colors.black,fontSize: 20),),
//                     Container(
//                       height: 5,
//                       width: 250,
//                     ),
//                     Text(d,style: TextStyle(color: Colors.black,fontSize: 15),),
//                     Container(
//                       height: 5,
//                       width: 35,
//                     ),
//                     Icon(MyIcon.book8,size: 15,color: Colors.black,)
//                   ],
//                 ) ,
//               )
//                 ,style: ButtonStyle(
//                     backgroundColor:MaterialStateProperty.all(Colors.white)
//                 ),),
//               Divider(color: Colors.transparent,),
//               ElevatedButton(onPressed:(){
//               showDialog(
//                 context: context,
//                 builder: (context) {
//                   return AlertDialog(
//                     title: Text('个人简介'),
//                     content:
//                     Container(
//                       height:150,
//                       width:390,
//                       child: Card(
//                         child:
//                         TextFormField(
//                           initialValue:nicknameModel.nickname2,
//                           maxLines: 10,
//                           minLines: 1,//自动换行
//                           onChanged: (value) {
//                             setState(() {
//                               e= value;
//                             });
//                           },
//                           decoration: const InputDecoration(
//                             hintText: "个人简介",
//                             hintStyle: TextStyle(fontSize: 15),
//                             border: InputBorder.none,
//                           ),
//                         ),
//                       ),
//                     ),
//                     actions: <Widget>[
//                       TextButton(
//                         onPressed: (){
//                           setState(() {
//                             nicknameModel.nickname2=e;
//                           });
//                           Navigator.pop(context, true);
//                         },
//                         child: Text('确定',style: TextStyle(color: Colors.green),),
//                       ),
//                       TextButton(
//                         onPressed: () => Navigator.pop(context, false),
//                         child: Text('取消',style: TextStyle(color: Colors.green)),
//                       ),
//                     ],
//                   );
//                 },
//               );}
//                 , child:
//               Container(
//                 height: 70,
//                 width: double.infinity,
//                 child: Row(
//                   children: [
//                     Text("个人简介",style: TextStyle(color: Colors.black,fontSize: 20),),
//                     Container(
//                       height: 5,
//                       width: 250,
//                     ),
//                     //Text(nicknameModel.nickname2,style: TextStyle(color: Colors.black,fontSize: 15),),
//                     Icon(MyIcon.book8,size: 15,color: Colors.black,)
//                   ],
//                 ) ,
//               )
//                 ,style: ButtonStyle(
//                     backgroundColor:MaterialStateProperty.all(Colors.white)
//                 ),),
//             ]))
//
//     ));
//   }
//   }
