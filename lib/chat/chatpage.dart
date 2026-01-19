import 'package:agriculture/HomePage/weather.dart';
import 'package:flutter/material.dart';
class chatPage extends StatefulWidget {
  chatPage({super.key});

  @override
  State<chatPage> createState() => _chatPageState();
}

class _chatPageState extends State<chatPage> {
  bool isClick = false;
  TextEditingController _questionController = TextEditingController();
  List<Message> chatMessages = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          automaticallyImplyLeading: false,
          title: Text(
            "AI",
            style: TextStyle(
                color: Color.fromRGBO(181, 231, 253, 100),
                fontSize: 55,
                fontWeight: FontWeight.w400,
                shadows: [
                  Shadow(
                    color: Colors.grey,
                    offset: Offset(3, 3),
                    blurRadius: 3,
                  ),
                ]),
          ),
          actions: [IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) =>chatPage()),
              );
            },
            icon: const Icon(Icons.add),
          ),
            MyCustomButton(),
          ],
        ),
        endDrawer:MyCustomDrawer(),
        body: Container(
          height: double.infinity,
          width: double.infinity,
          // decoration: BoxDecoration(
          //   gradient: LinearGradient(
          //     begin: Alignment.topCenter,
          //     end: Alignment.bottomCenter,
          //     colors: [Colors.amber, Colors.white],
          //   ),
          //),
          child: Padding(
            padding: EdgeInsets.all(10),
            child:Column(
              children: [
                Expanded(
                  child: ListView.builder(
                      itemCount: chatMessages.length,
                      itemBuilder: (context, index) {
                        return ChatBubble(message: chatMessages[index]);
                      }),
                ),
                Padding(
                  padding: EdgeInsets.all(8),
                  child: Row(
                    children: [
                      Expanded(
                          child: Container(
                            width: double.infinity,
                            height: 50,
                            decoration: BoxDecoration(
                              color:  Color.fromRGBO(181, 231, 253, 100),
                              borderRadius: BorderRadius.circular(40),
                            ),
                            child:TextField(
                              onTap: () {
                                setState(() {
                                  isClick = !isClick;
                                });
                              },
                              controller: _questionController,
                              decoration: InputDecoration(
                                hintText: "请输入你的问题",
                                border: OutlineInputBorder(
                                  borderSide: BorderSide.none,
                                  borderRadius: BorderRadius.circular(40.0),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide.none,
                                  borderRadius: BorderRadius.circular(40.0),
                                ),
                                prefixIcon: IconButton(
                                  onPressed: (){},
                                  icon: Icon(Icons.keyboard_voice),
                                ),
                                suffixIcon: IconButton(
                                  onPressed: _askQuestion,
                                  icon: Icon(Icons.send),
                                ),
                              ),
                            ),
                          )
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        )
    );
  }

  void _askQuestion() {
    String question = _questionController.text;
    if (question.isNotEmpty) {
      chatMessages.add(Message(text: question, isUser: true));
      String answer = getAnswer(question);
      chatMessages.add(Message(text: answer, isUser: false));
      _questionController.clear();
      setState(() {});
    }
    if(question.contains("我想查看天气情况预警")){
      Navigator.push(context, MaterialPageRoute(builder: (context){
        return WeatherPage();
      }));
    }
  }

  String getAnswer(String question) {
    if (question.contains("农作物长了斑点怎么办")||question.contains("农作物长了锈病怎么办")) {
      return "看具体情况才能提供解决措施，您能具体描述一下吗";
    } else if(question.contains("农作物就是长了黑色的斑点")){
      return "处理农作物上的黑色斑点需要综合运用农业防治、化学防治、生物防治和物理防治等多种方法，根据具体的病害类型和农作物的种类选择合适的治疗策略。";
    } else if(question.contains("我想查看天气预警情况")){
      return "好的";
    }
    else{
      return "您好，有什么可以帮助您的吗？";
    }
  }
}

class Message {
  String text;
  bool isUser;
  Message({required this.text, required this.isUser});
}

class ChatBubble extends StatelessWidget {
  ChatBubble({super.key, required this.message});
  final Message message;
  // late SharedPreferences _prefs;
  // Future<File> _loadPrefs() async {
  //   _prefs = await SharedPreferences.getInstance();
  //   final imagePath1= _prefs.getString('imagePath');
  //   if (imagePath1 != null) {
  //     return File(imagePath1);
  //   } else {
  //     return File('https://img.zcool.cn/community/01ae605cd05713a8012141689d97ab.jpg@2o.jpg');
  //   }
  // }
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        mainAxisAlignment:
        message.isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          if (!message.isUser)
            CircleAvatar(
              child: ClipOval(
                child: Image.network("https://img0.baidu.com/it/u=2833159519,2296821930&fm=253&fmt=auto&app=138&f=JPEG?w=500&h=500",fit: BoxFit.cover,),
              ),
            ),
          SizedBox(
            width: 8,
          ),
          Padding(
            padding: EdgeInsets.all(12),
            child: Card(
                color: message.isUser ? Colors.blue : Colors.white,
                child:Container(
                  width: message.isUser?130:230,
                  child:  Padding(
                    padding: EdgeInsets.all(5),
                    child: Text(
                      message.text,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 10,
                      style: TextStyle(
                        color:message.isUser?Colors.white:Colors.black,
                        fontSize:16,
                      ),
                    ),
                  )
                )
            ),
          ),
          if (message.isUser)
            CircleAvatar(
              child: ClipOval(
                child: Image.network("https://img1.baidu.com/it/u=1763465778,4182888173&fm=253&app=120&size=w931&n=0&f=PNG&fmt=auto?sec=1725814800&t=32a129d789fd9ce399d18f2251ae89ee"),
              ),
            ),
        ],
      ),
    );
  }
}

class MyCustomButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // 处理按钮点击事件
        Scaffold.of(context).openDrawer(); // 打开侧边栏
      },
      child: Container(
        child: IconButton(
          onPressed: () {
            Scaffold.of(context).openEndDrawer();
          },
          icon: const Icon(Icons.access_time_outlined),
        ),
      ),
    );
  }
}

class MyCustomDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Stack(
        children: [
          ListView(
            padding: EdgeInsets.fromLTRB(0, 20, 0, 0),
            children: const [
              ListTile(
                title: Row(
                  mainAxisSize: MainAxisSize.max,
                  //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    SizedBox(height: 10),
                    Text(
                      "对话列表",
                      style: TextStyle(
                        fontWeight: FontWeight.normal,
                        fontSize: 20,
                      ),
                    ),
                    Text("                   "),
                    Text(
                      "清空列表内容",
                      style: TextStyle(
                        fontWeight: FontWeight.w300,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              ListTile(
                leading: Icon(Icons.message),
                title: Text(
                  "你好",
                  style: TextStyle(
                    fontWeight: FontWeight.normal,
                  ),
                ),
                subtitle: Text(
                  '2024/07/31 21:07:51',
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                  ),
                ),
                trailing: Icon(Icons.close),
              ),
            ],
          ),
          Positioned(
            left: 80,
            bottom: 20,
            child: Container(
              width: 150,
              height: 40,
              decoration: BoxDecoration(
                color: Color.fromRGBO(181, 231, 253, 100),
                borderRadius: BorderRadius.circular(50),
              ),
              alignment: Alignment.center,
              child: TextButton(
                onPressed: () {},
                child: const Row(
                  children: [
                    Icon(Icons.add, color: Colors.white),
                    Text(
                      "  新建对话",
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
