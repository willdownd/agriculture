// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'main2.dart';
// import '编辑.dart';
// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   final nicknameModel1 =NicknameModel1();
//   await nicknameModel1.loadNickname(); // 加载昵称
//   runApp(
//     ChangeNotifierProvider<NicknameModel1>(
//       create: (context) => nicknameModel1,
//       child: MyApp22(),
//     ),
//   );}
// class MyApp22 extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Nickname Sync Demo',
//       home: MyApp(),
//     );
//   }
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: MyApp1(),
//       title: 'Flutter Demo',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
//         useMaterial3: true,
//       ),
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }
