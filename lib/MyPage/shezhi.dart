import 'package:flutter/material.dart';
import 'xiaobujian.dart';
import '关于我们.dart';
import '设置.dart';

class MyAppshezhi extends StatefulWidget{
  State<MyAppshezhi> createState()=>_MyAppshezhi();
}
class _MyAppshezhi extends State<MyAppshezhi>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        elevation: 0.0,
        backgroundColor: Colors.white,
        title: Text("设置",style: TextStyle(fontSize: 18,color: Colors.black),),
        centerTitle: true,
      ),
      body: ListView(
        children: [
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
                      onTap: (){
                        Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context){
                          return MyApp4();
                        }));
                      },
                      leading: Text("账号安全",style: TextStyle(fontSize: 15,color: Colors.black),),
                      trailing: Icon(Icons.keyboard_arrow_right,color: Colors.black54,),
                    ),
                    ListTile(
                      onTap: (){
                        Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context){
                          return MyApp5();
                        }));
                      },
                      leading: Text("隐私设置",style: TextStyle(fontSize: 15,color: Colors.black),),
                      trailing: Icon(Icons.keyboard_arrow_right,color: Colors.black54,),
                    )
                  ],
                )
            ),
          ),
          Container(
            height: 180,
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
                      onTap: (){
                        // Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context){
                        //   return MyApp6();
                        // }));
                      },
                      leading: Text("个人信息",style: TextStyle(fontSize: 15,color: Colors.black),),
                      trailing: Icon(Icons.keyboard_arrow_right,color: Colors.black54,),
                    ),
                    ListTile(
                      onTap: (){
                        Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context){
                          return MyApp7();
                        }));
                      },
                      leading: Text("消息通知",style: TextStyle(fontSize: 15,color: Colors.black),),
                      trailing: Icon(Icons.keyboard_arrow_right,color: Colors.black54,),
                    ),
                    ListTile(
                      onTap: (){
                        Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context){
                          return MyApp8();
                        }));
                      },
                      leading: Text("通用设置",style: TextStyle(fontSize: 15,color: Colors.black),),
                      trailing: Icon(Icons.keyboard_arrow_right,color: Colors.black54,),
                    ),
                    // ListTile(
                    //   onTap: (){},
                    //   leading: Text("消清理缓存",style: TextStyle(fontSize: 15,color: Colors.black),),
                    //   trailing: Icon(Icons.keyboard_arrow_right,color: Colors.black54,),
                    // )
                  ],
                )
            ),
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
                      onTap: (){
                        Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context){
                          return MyApp10();}));
                      },
                      leading: Text("意见反馈",style: TextStyle(fontSize: 15,color: Colors.black),),
                      trailing: Icon(Icons.keyboard_arrow_right,color: Colors.black54,),
                    ),
                    ListTile(
                      onTap: (){
                        Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context){
                          return MyAppxieyi();
                        }));
                      },
                      leading: Text("关于我们",style: TextStyle(fontSize: 15,color: Colors.black),),
                      trailing: Icon(Icons.keyboard_arrow_right,color: Colors.black54,),
                    )
                  ],
                )
            ),
          ),
          ElevatedButton(
              onPressed:(){},
              style: ButtonStyle(
                shape:MaterialStateProperty.all(RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15)
                ))
                ,backgroundColor:MaterialStateProperty.all(Colors.white)
              ),
              child:Text("切换账号",style: TextStyle(fontSize: 15,color: Colors.black),)
    ),
          ElevatedButton(
              onPressed:(){},
              style: ButtonStyle(
                  shape:MaterialStateProperty.all(RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15)
                  ))
                  ,backgroundColor:MaterialStateProperty.all(Colors.white)
              ),
              child:Text("退出登录",style: TextStyle(fontSize: 15,color: Colors.black26),)
          )
        ],
      ),
    );
  }

}