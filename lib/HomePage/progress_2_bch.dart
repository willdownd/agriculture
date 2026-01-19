

import 'package:flutter/material.dart';

class PestPage extends StatelessWidget {
  const PestPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: AlignmentDirectional.topCenter,
        children: [
          Center(
            child: Container(
              transform: Matrix4.translationValues(0, -300, 0),
              height: 400,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                image: DecorationImage(image: NetworkImage('https://tse1-mm.cn.bing.net/th/id/OIP-C.x0PZDH2jDcsAZCQt49VhCwAAAA?rs=1&pid=ImgDetMain'),fit: BoxFit.fill),
                color: Colors.green[100],
                shape: BoxShape.rectangle,
                borderRadius: BorderRadius.all(Radius.elliptical(150.0, 75.0)),
              ),
              child: Container(
                margin: EdgeInsets.all(40),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  // alignment: AlignmentDirectional.centerStart,
                  children: [
                    Text('黄萎病',style: TextStyle(fontSize: 48,color: Colors.black87),),
                    Text('棉花-黄萎病',style: TextStyle(fontSize: 24,color: Colors.black87),)
                  ],
                ),
              )
            ),
          ),

          Center(
            child: Container(
              transform: Matrix4.translationValues(0, 72, 0),
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.white),
              height: 520,
              width: 0.84*MediaQuery.of(context).size.width,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('一、病虫害照片',style: TextStyle(fontSize: 20),),
                  Container(
                    margin: EdgeInsets.all(20),
                    height: 180,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      image: DecorationImage(image: NetworkImage('https://tse4-mm.cn.bing.net/th/id/OIP-C.MNHqUdz7GeNiwIdLdlwm2AHaEp?rs=1&pid=ImgDetMain',),fit: BoxFit.fill)
                      ),
                  ),
                  Container(
                    padding: EdgeInsets.only(bottom: 16),
                    child: Text('二、简介',style: TextStyle(fontSize: 20),),
                  ),
                  Container(
                    padding: EdgeInsets.only(bottom: 16),
                    child: Text('三、危害症状',style: TextStyle(fontSize: 20),),
                  ),
                  Container(
                    padding: EdgeInsets.only(bottom: 16),
                    child: Text('四、发生规律',style: TextStyle(fontSize: 20),),
                  ),
                  Container(
                    padding: EdgeInsets.only(bottom: 16),
                    child: Text('五、防治措施',style: TextStyle(fontSize: 20),),
                  ),
                  
                  
                ],
              )
            )
          )
        ],
      ),

    );
  }
}