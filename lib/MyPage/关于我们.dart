import 'package:flutter/material.dart';
import '协议.dart';
class MyAppxieyi extends StatefulWidget{
  State<MyAppxieyi> createState()=>_MyAppxieyi();
}
class _MyAppxieyi extends State<MyAppxieyi>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:
      Scaffold(
      appBar: AppBar(
        elevation: 0.0,
        backgroundColor: Colors.white,
        centerTitle: true,
        title:
        Text(
          "关于我们",
          style: TextStyle(
          color: Colors.black,
          fontSize: 20
        ),
        ),
      ),
      body:Padding(
        padding: EdgeInsets.fromLTRB(10,30,10,30),
        child:  Center(
          child: Column(
            children: [
              Container(
                height:70,
                width: double.infinity,
              ),
              Center(child:Container(
                height: 80,
                width: double.infinity,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height:90,
                      width: 90,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          image: DecorationImage(
                              image: AssetImage("images/a.jpg",)
                              ,fit:BoxFit.cover
                          )
                      ),
                    ),
                    // Container(
                    //   height: 5,
                    //   width: 8,
                    // ),
                    // Column(
                    //   children: [
                    //    Container(
                    //      height: 63,
                    //      width: 120,
                    //      child: Image(image: AssetImage("assets/b.jpeg")),
                    //    )
                    //   ,Text("Mian Hua Wei Shi")
                    //   ],
                    // )
                  ],
                ),)
              ),
              //,Text("App版本"),
              Container(
                height: 30,
                width: double.infinity,
              ),
              Container(
                height: 250,
                width: 280,
                child:  Text("棉花卫士平台专注为农民教育培训在线学习、通过应用图像识别技术，系统能够快速且准确地识别出棉花的病虫害，为农民提供即时、高效的防治建议。棉花卫士聚焦农民职业教育培训服务，着力构建上下贯通、优势互补、管理科学、运转高效的现代农业科教信息管理与服务系统。为全国范围内的棉农提供精确、可靠的病虫害监控与防控服务"
                  ,style: TextStyle(fontSize: 15),),
              ),
              OutlinedButton(onPressed: (){
                // Navigator.of(context).push(MaterialPageRoute(builder:(BuildContext context){
                //   return MyApp2();
                // }));
              },
                  child: Text("检测更新",
                    style: TextStyle(color: Colors.lightBlueAccent,
                        fontSize: 20),
                  ),
                  style: OutlinedButton.styleFrom(
                    //  minimumSize: Size.square(40),
                    //  padding: EdgeInsets.symmetric(horizontal: 150,vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      side: BorderSide(color: Colors.lightBlueAccent,width: 2)
                  )
              ),
              Container(
                height: 10,
                width: double.infinity,
              ),
              Row(
                children: [
                  Container(height: 5,
                    width:50,),
                  InkWell(
                    onTap: (){
                      Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context){
                        return XieYiPage();
                      }));
                    },
                    child: Text("《用户协议和隐私保护协议》",style: TextStyle(color: Colors.blue,
                        fontSize: 18),),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    ));
  }
}
class MyAppbanben extends StatefulWidget{
  State<MyAppbanben> createState()=>_MyAppbanben();
}
class _MyAppbanben extends State<MyAppbanben>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        home:
        Scaffold(
          appBar: AppBar(
            elevation: 0.0,
            backgroundColor: Colors.white,
            centerTitle: true,
            title: Text("版本信息",style: TextStyle(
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
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height:90,
                        width: 90,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            image: DecorationImage(
                                image: AssetImage("images/a.jpg",)
                                ,fit:BoxFit.cover
                            )
                        ),
                      ),
                    ],
                  ),
                )
                ),
                Container(
                  height: 10,
                  width: double.infinity,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("最新V1.0",style: TextStyle(color: Colors.black54,fontSize: 14),)
                  ],
                ),
                //,Text("App版本"),
                Container(
                  height: 30,
                  width: double.infinity,
                ),
                ListTile(
                  onTap: (){},
                  title:Text("营业执照",style: TextStyle(fontSize:18,color: Colors.black ),),
                  trailing: Icon(Icons.chevron_right_rounded,color: Colors.black,),
                ),
                Divider(indent: 20,color: Colors.black54,),
                ListTile(
                  onTap: (){},
                  title:Text("平台信息",style: TextStyle(fontSize:18,color: Colors.black ),),
                  trailing: Icon(Icons.chevron_right_rounded,color: Colors.black,),
                ),
                Divider(indent: 20,color: Colors.black54,),
                ListTile(
                  onTap: (){},
                  title:Text("网络证照信息",style: TextStyle(fontSize:18,color: Colors.black ),),
                  trailing: Icon(Icons.chevron_right_rounded,color: Colors.black,),
                ),
                Divider(indent: 20,color: Colors.black54,),
                ListTile(
                  onTap: (){},
                  title:Text("软件许可及服务协议",style: TextStyle(fontSize:18,color: Colors.black ),),
                  trailing: Icon(Icons.chevron_right_rounded,color: Colors.black,),
                ),
                Divider(indent: 20,color: Colors.black54,),
              ],
            ),
          ),
        ));
  }
}
class MyApplishi extends StatefulWidget{
  State<MyApplishi> createState()=>MyApplishi_();
}
class MyApplishi_ extends State<MyApplishi>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: (){},
        child:Icon(Icons.add,color: Colors.white,size: 40,),
        backgroundColor:Color.fromARGB(255, 20, 154, 206),
      ),
      appBar: AppBar(
        backgroundColor:Color.fromARGB(100, 44, 164, 208),
        centerTitle: true,
        title: Text("识别历史",style: TextStyle(fontSize: 20),),
        actions: [
          InkWell(
            onTap: (){},
            child: Icon(Icons.delete_outline,color: Colors.black,),
          ),
          Container(
            height: 4,
            width: 10,
          )
        ],
      ),
      body: ListView(
        children: [
          Container(
            height: 20,
            width: 3,
          ),
          Row(
            children: [
              Container(width: 5,height: 3,),
              Expanded(child:Container(
                child: Center(
                  child: Text("2024年6月",style: TextStyle(fontSize: 16,color: Colors.black),),
                ),
                height: 35,
                width: 40,
                decoration: BoxDecoration(
                    color:Color.fromARGB(100, 44, 164, 208),
                    borderRadius: BorderRadius.all(Radius.circular(80))
                ),
              ),flex: 1,),
              Expanded(child: Container(width: 2,height: 2,),flex: 3,)
            ],
          ),
          Container(
            padding: EdgeInsets.all(15),
            height: 330,
            width: 250,
            child:InkWell(
              onTap: (){
                Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context){
                  return MyAppjiejue();
                }));
              },
              child:  Card(
                shape: RoundedRectangleBorder(
                  side: BorderSide(
                      color: Colors.white, width: 1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child:Column(
                  children: [
                    //立枯病
                    Container(
                      padding: EdgeInsets.all(20),
                      height: 250,
                      width: 400,
                      child: Image.asset("images/b.jpg",fit: BoxFit.cover,),
                    ),
                    Text("06月10日 17：30",style: TextStyle(fontSize: 16,color: Colors.black),)
                  ],
                ),
              ),
            )
          ),
          Row(
            children: [
              Container(width: 5,height: 3,),
              Expanded(child:Container(
                child: Center(
                  child: Text("2024年5月",style: TextStyle(fontSize: 16,color: Colors.black),),
                ),
                height: 35,
                width: 40,
                decoration: BoxDecoration(
                    color:Color.fromARGB(100, 44, 164, 208),
                    borderRadius: BorderRadius.all(Radius.circular(80))
                ),
              ),flex: 1,),
              Expanded(child: Container(width: 2,height: 2,),flex: 3,)
            ],
          ),
          Container(
              padding: EdgeInsets.all(15),
              height: 330,
              width: 250,
              child:InkWell(
                onTap: (){},
                child:  Card(
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                        color: Colors.white, width: 1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child:Column(
                    children: [
                      //立枯病
                      Container(
                        padding: EdgeInsets.all(20),
                        height: 250,
                        width: 400,
                        child: Image.asset("images/c.jpg",fit: BoxFit.cover,),
                      ),
                      Text("05月25日 15：32",style: TextStyle(fontSize: 16,color: Colors.black),)
                    ],
                  ),
                ),
              )
          ),
          Container(
              padding: EdgeInsets.all(15),
              height: 330,
              width: 250,
              child:InkWell(
                onTap: (){},
                child:  Card(
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                        color: Colors.white, width: 1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child:Column(
                    children: [
                      //立枯病
                      Container(
                        padding: EdgeInsets.all(20),
                        height: 250,
                        width: 400,
                        child: Image.asset("images/d.jpg",fit: BoxFit.cover,),
                      ),
                      Text("05月20日 11：25",style: TextStyle(fontSize: 16,color: Colors.black),)
                    ],
                  ),
                ),
              )
          ),
          Container(
              padding: EdgeInsets.all(15),
              height: 330,
              width: 250,
              child:InkWell(
                onTap: (){},
                child:  Card(
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                        color: Colors.white, width: 1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child:Column(
                    children: [
                      //立枯病
                      Container(
                        padding: EdgeInsets.all(20),
                        height: 250,
                        width: 400,
                        child: Image.asset("images/e.jpg",fit: BoxFit.cover,),
                      ),
                      Text("05月15日 9:45",style: TextStyle(fontSize: 16,color: Colors.black),)
                    ],
                  ),
                ),
              )
          )
        ],
      ),
    );
  }

}
//识别历史解决
class MyAppjiejue extends StatefulWidget{
  State<MyAppjiejue> createState()=>MyAppjiejue_();
}
class MyAppjiejue_ extends State<MyAppjiejue>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
   return Scaffold(
     body: ListView(
       children: [
         Container(
           height: 30,
           width: 2,
         ),
         Row(
           children: [
             Container(width: 5,height: 3,),
             Expanded(child:Container(
               child: Center(
                 child: Text("识别",style: TextStyle(fontSize: 16,color: Colors.black),),
               ),
               height: 35,
               width: 40,
               decoration: BoxDecoration(
                   color:Color.fromARGB(100, 44, 164, 208),
                   borderRadius: BorderRadius.all(Radius.circular(80))
               ),
             ),flex: 1,),
             Expanded(child: Container(width: 2,height: 2,),flex: 5,)
           ],
         ),
         Container(
             padding: EdgeInsets.all(15),
             height: 330,
             width: 250,
             child:InkWell(
               onTap: (){},
               child:  Card(
                 shape: RoundedRectangleBorder(
                   side: BorderSide(
                       color: Colors.white, width: 1),
                   borderRadius: BorderRadius.circular(10),
                 ),
                 child:Column(
                   children: [
                     //立枯病
                     Container(
                       padding: EdgeInsets.all(20),
                       height: 250,
                       width: 400,
                       child: Image.asset("images/b.jpg",fit: BoxFit.cover,),
                     ),
                     Text("06月10日 17：30",style: TextStyle(fontSize: 16,color: Colors.black),)
                   ],
                 ),
               ),
             )
         ),
         Row(
           children: [
             Container(width: 5,height: 3,),
             Expanded(child:Container(
               child: Center(
                 child: Text("病虫害",style: TextStyle(fontSize: 16,color: Colors.black),),
               ),
               height: 35,
               width: 65,
               decoration: BoxDecoration(
                   color:Color.fromARGB(100, 44, 164, 208),
                   borderRadius: BorderRadius.all(Radius.circular(80))
               ),
             ),flex: 1,),
             Expanded(child: Container(width: 2,height: 2,),flex: 5,)
           ],
         ),
         Container(
           height: 10,
           width: 10,
         ),
         Text("    立枯病",style: TextStyle(fontSize: 20,color: Colors.black,fontWeight: FontWeight.bold)),
         Container(
           height: 10,
           width: 10,
         ),
         Row(
           children: [
             Container(width: 5,height: 3,),
             Expanded(child:Container(
               child: Center(
                 child: Text("解决",style: TextStyle(fontSize: 16,color: Colors.black),),
               ),
               height: 35,
               width: 40,
               decoration: BoxDecoration(
                   color:Color.fromARGB(100, 44, 164, 208),
                   borderRadius: BorderRadius.all(Radius.circular(80))
               ),
             ),flex: 1,),
             Expanded(child: Container(width: 2,height: 2,),flex: 5,)
           ],
         ),
         Row(
           children: [
             Container(
               height: 40,
               width: 20,
             ),
             Container(
               height: 10,
               width: 10,
               decoration: BoxDecoration(
                   color: Colors.black,
                   shape: BoxShape.circle
               ),
             ),
             Container(
               height: 3,
               width: 10,
             ),
             Text("农业防治",style: TextStyle(fontSize: 20,color: Colors.black,fontWeight: FontWeight.bold))
           ],
         ),
         Container(
           padding: EdgeInsets.all(20),
           width: double.infinity,
           height: 700,
           child:Column(
             children: [
               Text("(1)提高播种质量：应选择成熟度好、籽粒饱满、纯度高的优良抗病品种，生存力强，播种后出苗加快、整齐而茁壮，不易受病菌侵染，故发病轻（种子的发芽率要在80%以上）。在5厘米地温稳定在14℃时，抓住冷尾暖头播种。",style: TextStyle(fontSize: 16,color: Colors.black),),
               Container(
                 height: 10,
                 width: 3,
               ),
               Text("(2)深耕灌水：秋季深耕可将棉田内部的枯枝落叶等连同病菌和害虫一起翻入土壤下层，对防治苗病有一定作用，秋耕宜早。进行春灌的棉田也要尽量提早，因为播前灌水会降低地温不利于棉苗生长。",style: TextStyle(fontSize: 16,color: Colors.black),),
               Container(
                 height: 10,
                 width: 3,
               ),
               Text("(3)合理施肥，精细整地：在整地时施足基肥，可施生物菌肥220-370千克/公顷，氮磷钾复合肥料900-1200千克/公顷，病虫害多发地增加用量。",style: TextStyle(fontSize: 16,color: Colors.black),),
               Container(
                 height: 10,
                 width: 3,
               ),
               Text("(4)加强田间管理：棉苗出齐后早间苗，留壮苗，拔弱苗、病苗。定苗时间以2-3片真叶时为宜，间苗、定苗时拔下的棉苗应带出棉田，集中烧毁,以减少田间病菌传染。中耕作业上应注意早中耕，勤中耕一般习惯要浅，中耕深度在1-2.5寸左右，使土壤疏松,通气良好,有利于棉苗根系发育,抑制根部发病。雨后要做到及时中耕，降低土壤湿度，提高土壤温度培育壮苗。",style: TextStyle(fontSize: 16,color: Colors.black),),
               Container(
                 height: 10,
                 width: 3,
               ),
               Text("(5)合理轮作：重茬棉田棉苗立枯病发病率高达50-60%，直接影响了棉花密植匀株，间接诱发中后期病害及铃病的发生，严重影响了棉花的产量和品质。与禾本作物轮作不仅可以降低苗病发病率，还有利于促进轮作双高产。",style: TextStyle(fontSize: 16,color: Colors.black),),
             ],
           )
         ),
         Row(
           children: [
             Container(
               height: 40,
               width: 20,
             ),
             Container(
               height: 10,
               width: 10,
               decoration: BoxDecoration(
                   color: Colors.black,
                   shape: BoxShape.circle
               ),
             ),
             Container(
               height: 3,
               width: 10,
             ),
             Text("化学防治",style: TextStyle(fontSize: 20,color: Colors.black,fontWeight: FontWeight.bold))
           ],
         ),
         Container(
             padding: EdgeInsets.all(20),
             width: double.infinity,
             height: 350,
             child:Column(
               children: [
                 Text("(1)棉种处理：播种前将棉种硫酸脱绒，以消灭表面的各种病菌，剔除小籽、瘪粒、杂籽及虫蛀籽，再进行晒种48小时，以提高种子发芽率及发芽势,增强棉苗抗病力。采用吡虫啉或噻虫嗪进行包衣可有效防治害虫。",style: TextStyle(fontSize: 16,color: Colors.black),),
                 Container(
                   height: 10,
                   width: 3,
                 ),
                 Text("(2)药剂防治：在棉苗发病初期喷洒70%百菌清可湿性粉剂600-800倍液，每隔10天防治1次，连续2-3次，或喷洒70%代森锰锌可湿性粉剂400-600倍液，每隔10天防治1次，连续2-3次。",style: TextStyle(fontSize: 16,color: Colors.black),),

               ],
             )
         ),
       ],
     ),
   );
  }

}
//赞过，我的收藏
class MyAppzanshou extends StatefulWidget{
  State<MyAppzanshou> createState()=>MyAppzanshou_();
}
class MyAppzanshou_ extends State<MyAppzanshou>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("赞过",style: TextStyle(fontSize: 20),),
        backgroundColor: Colors.white,
        elevation: 0.0,
      ),
      body: Center(
        child: Text("暂无赞过...",style: TextStyle(fontSize: 16,color: Colors.black54),),
      ),
    );
  }

}
class MyAppzanshou1 extends StatefulWidget{
  State<MyAppzanshou1> createState()=>MyAppzanshou1_();
}
class MyAppzanshou1_ extends State<MyAppzanshou1>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("我的收藏",style: TextStyle(fontSize: 20),),
        backgroundColor: Colors.white,
        elevation: 0.0,
      ),
      body: Center(
        child: Text("暂无收藏...",style: TextStyle(fontSize: 16,color: Colors.black54),),
      ),
    );
  }

}