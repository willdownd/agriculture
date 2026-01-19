import 'package:agriculture/StartPage.dart';
import 'package:agriculture/chat/chatpage.dart';
import 'package:agriculture/pages/MainPage/ShouYe.dart';
import 'package:agriculture/tiezi/communication.dart';
import 'MyPage/MyIcon.dart';
import 'MyPage/main2.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/services.dart';
import 'package:agriculture/MyPage/总类.dart';

import 'MyPage/编辑.dart';
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final nicknameModel1 =NicknameModel1();
  await nicknameModel1.loadNickname(); // 加载昵称
  runApp(
    ChangeNotifierProvider<NicknameModel1>(
      create: (context) => nicknameModel1,
      child: MyApp(),
    ),
  );
  //runApp(MyApp());
}




class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        useMaterial3: true,
        primarySwatch: Colors.blue,
      ),
      color:  Color.fromRGBO(181, 231, 253, 100),
      home: StartPage(),
    );
  }
}

class Major extends StatefulWidget {
  @override
  State<Major> createState() => _MajorState();
}

class _MajorState extends State<Major> with SingleTickerProviderStateMixin {
  late TabController tabController;
  int currentIndex = 0;
  final pages = [
    ShouYe_Page(),
    chatPage(),
    Communication(),
    MyApp1()];
  @override
  void initState() {
    super.initState();
    tabController = TabController(
      vsync: this,
      length: 4,
    )..addListener(
          () {
        setState(
              () {
            currentIndex = tabController.index;
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      child: Scaffold(
        body: pages[currentIndex],
        // bottomNavigationBar: CurvedNavigationBar(
        //   height: 61,
        //
        //   backgroundColor: Colors.white,
        //   items: [
        //     Icon(Icons.work, size: 30,),
        //     Icon(Icons.question_mark, size: 30),
        //     Icon(Icons.question_answer, size: 30),
        //     Icon(Icons.private_connectivity, size: 30),
        //   ],
        //   onTap: (index) {
        //     setState(
        //           () {
        //         currentIndex = index;
        //       },
        //     );
        //   },
        // ),
        bottomNavigationBar:CurvedNavigationBar(
          backgroundColor: Colors.white,
          //color:Color.fromARGB(255, 103, 134, 89),
          //color: Colors.lightGreen,
          color: Color.fromRGBO(221, 234, 246, 100),
          animationDuration: Duration(milliseconds: 300),//移动速度
          items: [
            Icon(MyIcon1.book10, size: 30,color: Colors.black,),
            Icon(MyIcon1.book11, size: 30,color: Colors.black,),
            Icon(MyIcon1.book12, size: 30,color: Colors.black,),
            Icon(MyIcon1.book13, size: 30,color: Colors.black,),
          ],
          onTap: (index) {
            setState(
                  () {
                currentIndex = index;
              },
            );
          },
        ),
      ),
      onWillPop: () async {
        SystemNavigator.pop();
        return false;
      },
    );
  }
}


// class NicknameModel with ChangeNotifier {
//   String _nickname = 'tb0044678';
//   String get nickname => _nickname;
//   set nickname(String value) {
//     _nickname = value;
//     saveNickname(value);
//     notifyListeners(); // 通知所有监听者
//   }
//   late String _nickname1="昵称";
//   String get nickname1 => _nickname1;
//   set nickname1(String nickname) {
//     _nickname1= nickname;
//     _saveNickname();
//     notifyListeners();
//   }
//   late String _nickname2="";
//   String get nickname2 => _nickname2;
//   set nickname2(String nickname) {
//     _nickname2= nickname;
//     _saveNickname2();
//     notifyListeners();
//   }
//   Future<void> saveNickname(String value) async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setString('nickname3', nickname);
//   }
//   Future<void> _saveNickname() async {
//     final prefs1 = await SharedPreferences.getInstance();
//     await prefs1.setString('nickname2', nickname1);
//   }
//   Future<void> _saveNickname2() async {
//     final prefs2 = await SharedPreferences.getInstance();
//     await prefs2.setString('nickname1', nickname2);
//   }
//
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
//   }
// }

class MyIcon1{
  static const IconData book10 = IconData(
      0xe61d,
      fontFamily: "MyIcon11",
      matchTextDirection: true
  );
  static const IconData book11 = IconData(
      0xe679,
      fontFamily: "MyIcon11",
      matchTextDirection: true
  );
  static const IconData book12 = IconData(
      0xe635,
      fontFamily: "MyIcon11",
      matchTextDirection: true
  );
  static const IconData book13 = IconData(
      0xe603,
      fontFamily: "MyIcon11",
      matchTextDirection: true
  );
}




















