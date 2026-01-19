import 'package:flutter/material.dart';
import 'package:flutter_swiper_null_safety/flutter_swiper_null_safety.dart';
class otherPage extends StatefulWidget {
  const otherPage({super.key});

  @override
  State<otherPage> createState() => _otherPageState();
}

class _otherPageState extends State<otherPage> {
  List<Map> _imageList=[
    {"url":"https://img0.baidu.com/it/u=2982450149,3306229498&fm=253&fmt=auto&app=138&f=JPEG?w=667&h=500"},
    {"url":"https://img1.baidu.com/it/u=4161082251,1039708167&fm=253&fmt=auto&app=120&f=JPEG?w=626&h=425"},
    {"url":"https://img1.baidu.com/it/u=1143482890,4037186899&fm=253&fmt=auto?w=626&h=427"},
  ];
  @override
  Widget build(BuildContext context) {
    var MySwiperWidget=Swiper(
      itemBuilder: (BuildContext context,int index){
        return new Image.network(
          _imageList[index]["url"],
          fit: BoxFit.cover,
        );
      },
      itemCount: _imageList.length,
      pagination: new SwiperPagination(),
      index: 0,
      loop: true,
      scrollDirection: Axis.horizontal,
    );
    return Scaffold(
      appBar: AppBar(
        title: Text("出售"),
        centerTitle: true,
        automaticallyImplyLeading: false,
        backgroundColor:  Color.fromRGBO(181, 231, 253, 100),
      ),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: ListView(
          children: [
            Container(
              width: double.infinity,
             height: 230,
              decoration:ShapeDecoration(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusDirectional.circular(20))),
              child: MySwiperWidget,
            ),
            SizedBox(height: 5),
            Chip(
              avatar: Icon(Icons.volume_up,color: Colors.lightBlueAccent),
              label:Text("公告：注意查看买家和物流信息！记得及时发货"),
              deleteIcon: Icon(Icons.access_time_outlined),
              onDeleted:()=>print('onDeleted callback'),
              side: BorderSide.none,
            ),
            Container(
              width: double.infinity,
              height:70,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.orange[100],
              ),
              child: Padding(
                padding: EdgeInsets.fromLTRB(90, 15, 50, 5),
                child: Row(
                  children: [
                    IconButton(
                        onPressed: (){},
                        icon: Icon(Icons.person_search_rounded,color: Colors.orange[400],size: 40,),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "找买家",
                          style: TextStyle(color: Colors.orange[400]),
                        ),
                        Text(
                            "帮您找到新买家",
                          style: TextStyle(color: Colors.orange[500]),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(
                  flex: 1,
                  child: Container(
                  width: double.infinity,
                  height:70,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.blue[100],
                  ),
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(5, 15, 10,0),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: (){},
                          icon: Icon(Icons.local_shipping_outlined,color: Colors.blue[400],),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "物流服务",
                              style: TextStyle(color: Colors.blue[400]),
                            ),
                            Text(
                              "选择专业物流",
                              style: TextStyle(color: Colors.blue[500]),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                ),
                SizedBox(width: 10),
                Expanded(
                  flex: 1,
                  child: Container(
                    width: double.infinity,
                    height:70,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.blue[100],
                    ),
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(7, 15, 10, 5),
                      child: Row(
                        children: [
                          IconButton(
                            onPressed: (){},
                            icon: Icon(Icons.shopping_cart_outlined,color: Colors.blue[400],),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "采收服务",
                                style: TextStyle(color: Colors.blue[400]),
                              ),
                              Text(
                                "为您轻松采收",
                                style: TextStyle(color: Colors.blue[500]),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Center(
              child: Stack(
                children: [
                  // 背景的蓝色下划线
                  Positioned(
                    bottom: 7, // 将线条放在文字底部
                    left: 0,
                    right: 0,
                    child: Container(
                      width: 180,
                      height: 8, // 下划线的粗细
                      color: Colors.blue.withOpacity(0.5), // 蓝色下划线颜色及透明度
                    ),
                  ),
                  // 文字内容
                  Text(
                    '数据滚动',
                    style: TextStyle(
                      fontSize:30,
                      color: Colors.black, // 文字颜色
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            CottonPriceCard(),
            CottonPriceCard(),
          ],
        ),
      ),
    );
  }
}
class CottonPriceCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: ListTile(
        title: Text('扎花厂名称'),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('衣分40   8.6元/公斤'),
            SizedBox(height: 5),
            Text('采购量: 20000吨'),
            SizedBox(height: 5),
            Text('截止: 2022-09-13 11时'),
          ],
        ),
        trailing: Text('5.7km'),
      ),
    );
  }
}