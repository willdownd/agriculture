import 'package:flutter/material.dart';

class IntroducePage extends StatefulWidget {
  const IntroducePage({super.key});

  @override
  State<IntroducePage> createState() => _IntroducePageState();
}

class _IntroducePageState extends State<IntroducePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.fromLTRB(15, 0, 15, 0),
        child: ListView(
          children: [
            Container(
              alignment: Alignment.centerLeft,
              child: Text(
                '织梦之花',
                style: TextStyle(
                  fontSize: 50,
                  color: Color.fromRGBO(143, 196, 238, 100),
                  shadows: [
                    Shadow(
                      offset: Offset(2.0, 2.0), // 阴影偏移量
                      blurRadius: 10.0, // 模糊半径
                      color: Colors.grey, // 阴影颜色
                    ),
                  ],
                ),
              ),
            ),
            Container(
              alignment: Alignment.centerLeft,
              child: Text(
                '棉花舞动的纤维韵律',
                style: TextStyle(
                  fontSize: 30,
                  color: Color.fromRGBO(143, 196, 238, 100),
                  shadows: [
                    Shadow(
                      offset: Offset(2.0, 2.0), // 阴影偏移量
                      blurRadius: 8.0, // 模糊半径
                      color: Colors.grey, // 阴影颜色
                    ),
                  ],
                ),
              ),
            ),
            Container(
              height: 1.5,
              width: double.infinity,
              color: Color.fromRGBO(143, 196, 238, 100),
            ),
            SizedBox(height: 7),
            Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Container(
                    height: 28,
                    width: 150,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        end: Alignment.bottomRight,
                        begin: Alignment.topLeft,
                        colors: [
                          Color.fromRGBO(143, 196, 238, 100),
                          Color.fromRGBO(221, 234, 246, 100)
                        ],
                      ),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(
                      "纤维结构",
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Container(
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "细胞壁：",
                      style: TextStyle(
                        fontSize: 15,
                        color: Color.fromRGBO(143, 196, 238, 100),
                      ),
                    ),
                    Text(
                      "棉花纤维的主体是细胞壁，",
                    ),
                    Text("它主要由纤维素组成。"),
                    Text(
                      "纤维素是一种复杂的多糖，",
                    ),
                    Text("由许多葡萄糖分子组成。"),
                    Text(
                      "其纤维素排列方式决定了",
                    ),
                    Text("纤维的强度和柔软度。"),
                    Text(
                      "细胞间质：",
                      style: TextStyle(
                        fontSize: 15,
                        color: Color.fromRGBO(143, 196, 238, 100),
                      ),
                    ),
                    Text("细胞壁之间的空间为细胞间质."),
                    Text(
                      "它是由蜡质和其他透填的存在",
                    ),
                    Text("使得棉花维具有一定的弹性"),
                    Text(
                      "纤维末端：",
                      style: TextStyle(
                        fontSize: 15,
                        color: Color.fromRGBO(143, 196, 238, 100),
                      ),
                    ),
                    Text(
                      "棉花纤维的末端呈锥形，",
                    ),
                    Text(
                      "有助于防止过程整合纤维。",
                    ),
                  ],
                ),
                Image(
                  image: AssetImage("assets/mianhua.jpg"),
                  height: 280,
                  width: 125,
                  fit: BoxFit.cover,
                ),
              ],
            ),
            SizedBox(height: 5),
            Container(
              width: 250,
              height: 1,
              child: CustomPaint(
                painter: DashedLinePainter(),
              ),
            ),
            Row(
              children: [
                SizedBox(height: 20),
                Expanded(
                  flex: 1,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 28,
                        width: 80,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            end: Alignment.bottomRight,
                            begin: Alignment.topLeft,
                            colors: [
                              Color.fromRGBO(143, 196, 238, 100),
                              Color.fromRGBO(221, 234, 246, 100),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text(
                          "基本信息",
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "锦葵科植物",
                      ),
                      Text("陆地棉--商业棉花"),
                      Text("长绒棉--长纤维"),
                      Text("其他"),
                      SizedBox(height: 10),
                      Container(
                        height: 28,
                        width: 80,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            end: Alignment.bottomRight,
                            begin: Alignment.topLeft,
                            colors: [
                              Color.fromRGBO(143, 196, 238, 100),
                              Color.fromRGBO(221, 234, 246, 100)
                            ],
                          ),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text(
                          "主要品种",
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      SizedBox(height: 5),
                      Text("长绒棉"),
                      Text("短绒棉"),
                      Text("中绒棉"),
                      SizedBox(height: 20),
                    ],
                  ),
                ),
                Container(
                  width: 1, // 宽度为1
                  height: 270, // 高度为300
                  child: CustomPaint(
                    painter: VerticalDashedLinePainter(),
                  ),
                ),
                SizedBox(width: 10),
                SizedBox(height: 50),
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 28,
                        width: 80,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            end: Alignment.bottomRight,
                            begin: Alignment.topLeft,
                            colors: [
                              Color.fromRGBO(143, 196, 238, 100),
                              Color.fromRGBO(221, 234, 246, 100)
                            ],
                          ),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text(
                          "生长过程",
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      SizedBox(height: 5),
                      Text("1.种子播种                     2.发芽生长"),
                      Text("3.成长开花                     4.授粉结籽"),
                      Text("5.成品采摘"),
                      SizedBox(height: 20),
                      Container(
                        height: 28,
                        width: 80,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            end: Alignment.bottomRight,
                            begin: Alignment.topLeft,
                            colors: [
                              Color.fromRGBO(143, 196, 238, 100),
                              Color.fromRGBO(221, 234, 246, 100)
                            ],
                          ),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text(
                          "品种分布",
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Image(image:
                          AssetImage("assets/map.png"),
                            height: 105,
                            width:105,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("~新疆           ~河南"),
                              Text("~山西           ~陕西"),
                              Text("~四川"),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Container(
              width: 300,
              height: 1,
              child: CustomPaint(
                painter: DashedLinePainter(),
              ),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Container(
                    height: 28,
                    width: 80,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        end: Alignment.bottomRight,
                        begin: Alignment.topLeft,
                        colors: [
                          Color.fromRGBO(143, 196, 238, 100),
                          Color.fromRGBO(221, 234, 246, 100)
                        ],
                      ),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(
                      "注意事项",
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Container(
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            Text("①播种时间：棉花的播种时间选择，重点是看温度。"),
            Text("②播种深度:棉花的播种还要注意播种深度。"),
            Text("③播种密度：播种量，讲究一个合理密植。"),
            Text("④土壤改善：要注意的是，棉花种植，要避免盐碱地、土壤板结地。"),
          ],
        ),
      ),
    );
  }
}

class DashedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = Color.fromRGBO(143, 196, 238, 100) // 虚线颜色
      ..strokeWidth = 1.5; // 虚线宽度

    double dashWidth = 5, dashSpace = 3;
    double startX = 0;

    while (startX < size.width) {
      canvas.drawLine(
        Offset(startX, 0),
        Offset(startX + dashWidth, 0),
        paint,
      );
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}

class VerticalDashedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = Color.fromRGBO(143, 196, 238, 100) // 虚线颜色
      ..strokeWidth = 2; // 虚线宽度

    double dashHeight = 5, dashSpace = 3;
    double startY = 0;

    while (startY < size.height) {
      canvas.drawLine(
        Offset(0, startY),
        Offset(0, startY + dashHeight),
        paint,
      );
      startY += dashHeight + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
