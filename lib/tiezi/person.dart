import 'package:flutter/material.dart';
class PersonPage extends StatefulWidget {
  const PersonPage({super.key});

  @override
  State<PersonPage> createState() => _PersonPageState();
}

class _PersonPageState extends State<PersonPage> {
  final TextEditingController _searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(10),
        child: ListView(
          children: [
            SizedBox(
              height: 50,
              child: InkWell(
                onTap: (){},
                child:TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    prefixIcon: IconButton(
                      onPressed: (){},
                      icon: Icon(Icons.photo_camera_outlined,color:Color.fromRGBO(181, 231, 253, 100),),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(40),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: const Color.fromRGBO(213, 213, 213, 100),
                    suffixIcon:IconButton(
                      onPressed: (){
                      },
                      icon: Icon(Icons.search_outlined,color: Color.fromRGBO(181, 231, 253, 100),size: 30),
                    ),
                    hintText: '请输入关键字进行搜索',
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            ListTile(
              leading: Container(
                height: 45,
                width: 45,
                decoration:BoxDecoration(
                  borderRadius: BorderRadius.circular(400),
                  image: DecorationImage(image: AssetImage("assets/@.jpg")),
                ),
              ),
              title: Text("@我的"),
              trailing: Icon(Icons.arrow_forward_ios),
            ),
            ListTile(
              leading: Container(
                height: 45,
                width: 45,
                decoration:BoxDecoration(
                  borderRadius: BorderRadius.circular(400),
                  image: DecorationImage(image: AssetImage("assets/xiaoxi.jpg")),
                ),
              ),
              title: Text("评论"),
              trailing: Icon(Icons.arrow_forward_ios),
            ),
            ListTile(
              leading: Container(
                height: 45,
                width: 45,
                decoration:BoxDecoration(
                  borderRadius: BorderRadius.circular(400),
                  image: DecorationImage(image: AssetImage("assets/zan.jpg")),
                ),
              ),
              title: Text("赞"),
              trailing: Icon(Icons.arrow_forward_ios),
            ),
            ListTile(
              leading:Container(
                height: 45,
                width: 45,
                decoration:BoxDecoration(
                  borderRadius: BorderRadius.circular(400),
                  image: DecorationImage(
                    image: NetworkImage("https://img0.baidu.com/it/u=3762686575,934747082&fm=253&app=120&size=w931&n=0&f=JPEG&fmt=auto?sec=1714496400&t=6b3b499c1de73c2dd296a228d2e8eaac"),
                  )
                ),
              ),
              title: Text("慢慢等云开"),
              subtitle: Text(""),
            ),
            ListTile(
              leading:Container(
                height: 45,
                width: 45,
                decoration:BoxDecoration(
                    borderRadius: BorderRadius.circular(400),
                    image: DecorationImage(
                      image: NetworkImage("https://img1.baidu.com/it/u=1333417867,4012964063&fm=253&app=120&size=w931&n=0&f=JPEG&fmt=auto?sec=1714496400&t=acbd289a0ec893e2560c39246a0d35b2"),
                    )
                ),
              ),
              title: Text("Aurora"),
              subtitle: Text(""),
            ),
          ],
        ),
      ),
    );
  }
}
