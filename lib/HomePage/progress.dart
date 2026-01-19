import 'package:flutter/material.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';
import 'progress_2_bch.dart';



class ProgressPage extends StatefulWidget {
  const ProgressPage({super.key});

  @override
  State<ProgressPage> createState() => _ProgressPageState();
}

class _ProgressPageState extends State<ProgressPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: ListView(
      children: [
        Container(
          alignment: Alignment.centerLeft,
          margin: EdgeInsets.all(20),
          child: Text(
            '种植进度',
            style: TextStyle(
              fontSize: 52,
              color: Color.fromRGBO(143, 196, 238, 100),
              shadows: [
                Shadow(
                  offset: Offset(2.0, 2.0), // 阴影偏移量
                  blurRadius: 16.0, // 模糊半径
                  color: Colors.grey, // 阴影颜色
                ),
              ],
            ),
          ),
        ),
        SizedBox(
          height: 280,
          width: MediaQuery.of(context).size.width,
          child: Center(
            child: CircularStepProgressIndicator(
              totalSteps: 100,
              currentStep: 50,
              stepSize: 20,
              selectedColor: const Color.fromRGBO(143, 196, 238, 100),
              unselectedColor: Colors.grey[200],
              padding: 0,
              width: 280,
              height: 280,
              selectedStepSize: 20,
              roundedCap: (_, __) => true,
              child: Center(
                  child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    transform: Matrix4.translationValues(0, 12, 0),
                    child: const Text('50%',
                        style: TextStyle(
                            fontSize: 40,
                            color: Color.fromRGBO(143, 196, 238, 100),)),
                  ),
                  Container(
                    transform: Matrix4.translationValues(0, -12, 0),
                    child: const Text('浇水',
                        style: TextStyle(
                            fontSize: 48,
                            color:Color.fromRGBO(143, 196, 238, 100),)),
                  ),
                ],
              )),
            ),
          ),
        ),
        const SizedBox(
          height: 40,
        ),
        Container(
            decoration: const BoxDecoration(),
            height: 200,
            child: Center(
              child: Container(
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        spreadRadius: 5,
                        blurRadius: 7,
                        offset: const Offset(0, 3),
                      ),
                    ]),
                height: 200,
                width: 0.90 * MediaQuery.of(context).size.width,
                child: Stack(
                  children: [
                    const Positioned(
                      top: 20,
                      left: 20,
                      child: Text(
                        '活动小提示',
                        style: TextStyle(color: Colors.black87, fontSize: 20),
                      ),
                    ),
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Text(
                            '根据土壤，天气等数据分析结果推测',
                            style: TextStyle(fontSize: 16),
                          ),
                          Text(
                            '您该浇水了',
                            style: TextStyle(
                                color: Color.fromRGBO(143, 196, 238, 100),
                                fontSize: 40),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            )),
        const SizedBox(
          height: 40,
        ),
        Container(
            decoration: const BoxDecoration(),
            height: 200,
            child: Center(
              child: Container(
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        spreadRadius: 5,
                        blurRadius: 7,
                        offset: const Offset(0, 3),
                      ),
                    ]),
                height: 200,
                width: 0.90 * MediaQuery.of(context).size.width,
                child: Stack(
                  children: [
                    const Positioned(
                      top: 20,
                      left: 20,
                      child: Text(
                        '病虫害小提示',
                        style: TextStyle(color: Colors.black87, fontSize: 20),
                      ),
                    ),
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Spacer(),
                          Text(
                            '根据您所在地区该植物种植情况等数据\n分析结果推测该时间为xx病多发时间',
                            style: TextStyle(fontSize: 16),
                          ),
                          Text(
                            '请您注意防治xx病',
                            style: TextStyle(
                                color:Color.fromRGBO(143, 196, 238, 100),
                                fontSize: 35),
                          ),
                          SizedBox(
                            height: 20,
                          )
                        ],
                      ),
                    ),
                    Positioned(
                      top: 20,
                      right: 20,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (context) {
                            return const PestPage();
                          }));
                        },
                        child: const Text(
                          '更多 >   ',
                          style: TextStyle(fontSize: 16, color: Colors.grey),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            )),
      ],
    ));
  }
}




