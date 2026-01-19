import 'package:flutter/material.dart';
// import 'package:untitled7/MyIcon.dart';
// import 'Micon.dart';
void main(){
  runApp(MaterialApp(
    home: Scaffold(
      body: mainDPage(),
    ),
  ));
}
class mainDPage extends StatefulWidget{
  State<mainDPage> createState()=>_mainDPageState();
}
class _mainDPageState extends State<mainDPage>{
  bool isClick=false;
  final TextEditingController _questionController=TextEditingController();
  List<Message> chatMessages=[];
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      drawerEnableOpenDragGesture: false,
      appBar: AppBar(
        elevation: 0.0,
        centerTitle: true,
        backgroundColor: Color.fromARGB(100, 44, 164, 208),
        title: Column(
          children: [
            Text("客服",style: TextStyle(fontSize: 18,color: Colors.black,fontWeight: FontWeight.bold),)
            ,Text("提供专业服务",style: TextStyle(fontSize: 15,color: Colors.black54),)
          ],
        ),
        actions: [
          Column(
            children: [
              InkWell(
                onTap: (){},
                child: Column(
                  children: [
                    Icon(Icons.add),
                    Text("服务进度")
                  ],
                ),
              )
            ],
          )
        ],
      ),
      body:
      Column(
        children: [
          Center(
              child:
              Container(
                  height:70,
                  width:250,
                  child: Center(
                      child: Container(
                        height: 35,
                        width: 150,
                        child: Card(
                            shape: RoundedRectangleBorder(
                                side: BorderSide(color:Colors.white,width: 1),
                                borderRadius: BorderRadius.circular(5)
                            ),
                            child: Text("  Hi，很高兴为您服务",style: TextStyle(color: Colors.black54),)
                        ),
                      )
                  )
              )
          ),
          Expanded(child: ListView.builder(
            itemCount: chatMessages.length,
            itemBuilder: (context,index){
              return ChatBubble(message: chatMessages[index]);
            },
          )
          ),
          Padding(padding:const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Expanded(child: TextField(
                onTap: (){
                  setState(() {
                    isClick=!isClick;
                  });
                },
                controller: _questionController,
                  decoration: InputDecoration(
                    hintText: "请输入您的问题",
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color.fromARGB(100, 44, 164, 208),
                      ),
                      borderRadius: BorderRadius.circular(20)
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color.fromARGB(100, 44, 164, 208),),
                      borderRadius: BorderRadius.circular(20)
                    ),
                    suffixIcon: IconButton(
                      onPressed: _askQuestion,
                      icon: Icon(Icons.send),
                    )
                  ),
              ))
            ],
          ),)
        ],
      ),
    );
  }
void _askQuestion(){
    String question=_questionController.text;
    if(question.isNotEmpty){
      chatMessages.add(Message(text:question, isUser:true));
      String answer=getAnswer(question);
      chatMessages.add(Message(text:answer, isUser:false));
      _questionController.clear();
      setState(() {
        
      });
    }
}
String getAnswer(String question){
    if(question.contains("Flutter")){
      return "Flutter是一个UI工具包";
    }else{
      return "您好，请问有什么可以帮到你";
    }
}
}
class Message{
  String text;
  bool isUser;
  Message({required this.text,required this.isUser});
}
class ChatBubble extends StatelessWidget{
  final Message message;
  const ChatBubble({super.key,required this.message});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Padding(padding: const EdgeInsets.symmetric(
      horizontal: 8,vertical: 4
    ),
      child: Row(
        mainAxisAlignment: message.isUser?MainAxisAlignment.end:MainAxisAlignment.start,
        children: [
          if(!message.isUser)
            CircleAvatar(
              backgroundImage: NetworkImage("https://img0.baidu.com/it/u=3859007094,625616484&fm=253&fmt=auto&app=138&f=JPEG?w=889&h=500"),
            ),
          SizedBox(width: 8,),
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: message.isUser?Colors.blue:Colors.green,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              message.text,
              style: TextStyle(
                color: Colors.white
              ),
            ),
          ),
          if(message.isUser)
            CircleAvatar(
              backgroundImage: NetworkImage("https://img0.baidu.com/it/u=2723682125,109064216&fm=253&fmt=auto&app=138&f=JPEG?w=800&h=500"),
            )
        ],
      ),
    );
  }
}