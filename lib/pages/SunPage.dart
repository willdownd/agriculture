import 'package:flutter/material.dart';
class SunPage extends StatefulWidget {
  const SunPage({super.key});

  @override
  State<SunPage> createState() => _SunPageState();
}

class _SunPageState extends State<SunPage> {
  double lightIntensity = 0.0;

  // 模拟获取光照数据
  void fetchLightData() {
    setState(() {
      lightIntensity = (100 + (50 * (0.5 - (0.5 - DateTime.now().second / 60)))); // 模拟数据
    });
  }

  @override
  void initState() {
    super.initState();
    fetchLightData(); // 页面初始化时获取数据
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('光照监测'),
        //centerTitle: true,
        //automaticallyImplyLeading: false,
        //backgroundColor:  Color.fromRGBO(181, 231, 253, 100),
      ),
      body: Padding(
        padding: EdgeInsets.all(15),
        child: ListView(
            //crossAxisAlignment: CrossAxisAlignment.start,
            //mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text(
                "检测的棉田为：",
                style: TextStyle(fontSize: 24),
              ),
              SizedBox(height: 5),
              Image(
                image: NetworkImage(
                  "https://img0.baidu.com/it/u=4265360300,1595220305&fm=253&app=120&size=w931&n=0&f=JPEG&fmt=auto?sec=1728061200&t=8516208cf18c980c6a5ebb43306d6768",
                ),
              ),
              Row(
                children: [
                  Text(
                    '当前光照强度:',
                    style: TextStyle(fontSize: 24),
                  ),
                  Text(
                    '  ${lightIntensity.toStringAsFixed(2)} lx', // 显示光照强度
                    style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: fetchLightData, // 重新获取光照数据
                child: Text('刷新数据'),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Chip(
                    avatar: Icon(Icons.volume_up,color: Colors.lightBlueAccent,),
                    label: Text("小贴士:光照对棉花生长的影响:",style: TextStyle(fontSize: 18),),
                    side: BorderSide.none,
                  ),
                  Text("光照条件好的环境，棉花的生长会更好，棉花的产量和品质也会提高。"),
                  Text("一般来说，棉花的光补偿点为750~1000 lx，光饱和点为7~8万lx。 "),
                  Text("棉花的光合强度随光强增加而提高，但超过一定的光强后，光合作用就不再增加了。"),
                  Text(" 因此，棉花的适宜光强范围为8000~70000lx。"),
                ],
              ),
            ],
          ),
      ),
    );
  }
}
