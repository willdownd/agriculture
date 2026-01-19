import 'package:flutter/material.dart';
class MyAppzhi extends StatefulWidget{
  State<MyAppzhi> createState()=>_MyApp1();
}
class _MyApp1 extends State<MyAppzhi>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        elevation: 0.0,
        centerTitle: true,
        title: Text("新海59号",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
      ),
      body: InkWell(
        onTap: (){
      showModalBottomSheet(
        context: context,
        //自定义底部弹窗布局
        shape: new RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20.0),
              topRight: Radius.circular(20.0)),
        ),
        builder: (BuildContext context) {
          //返回内部
          return ListView(
            children: [
              Container(
                  padding: EdgeInsets.all(10),
                height: 700,
                width: double.infinity,
                child: Column(
                  children: [
                  Text("特征特性",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                    Text("生育期130天左右；株型筒型，零式果枝，株型紧凑，株高100cm左右，茎杆粗壮，直立抗倒伏；花冠金黄色，叶片中等大小，叶色绿，叶裂深，铃长卵圆型，铃室3-4室，单铃重3.5g；平均衣分33.4%，絮色洁白，霜前花率98%。经石河子农业科学院棉花研究所鉴定，枯萎病病情指数4.4，高抗枯萎病，黄萎病病情指数5.3，高抗黄萎病。经农业部棉花品质监督检验测试中心（安阳）检测，HVICC纤维上半部平均长度39.42mm，断裂比强度45.4cN/tex，马克隆值4.1，断裂伸长率5.6%，整齐度指数89.4%，纺纱均。"),
                    Text("产量表现",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                    Text("2015～2016年自治区长绒棉品种区域试验，两年平均亩产皮棉114.25㎏，比对照增产15.7%。2016年生产试验，平均亩产皮棉122.2㎏，比对照增产11.9。"),
                    Text("栽培技术要点",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                    Text("1、中等肥力以上地块种植4月上中旬播种，亩密度14000～16000株。2、施足底肥，稳施蕾肥，重施花铃肥。3、根据棉田长势，综合运用水肥调控，株高控制在95～110cm。4、综合防治病虫害。"),
                    Text("适宜种植区域", style: TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),),
                    Text("经新疆维吾尔自治区第十届主要农作物品种审定委员会一次会议审议，同意通过审定。南疆早中熟陆地棉区。"),
                    Text("品种来源",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                    Text("自育品系3049×自育品系3021。")
                  ],
                ))
            ],
          );});
        },
        child: Container(
          height: 350,
          width: double.infinity,
          child: Image.asset("images/b.png",fit: BoxFit.cover,)
        ),
      )
    );
  }

}
class MyApp2 extends StatefulWidget{
  State<MyApp2> createState()=>_MyApp2();
}
class _MyApp2 extends State<MyApp2>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
        appBar: AppBar(
          elevation: 0.0,
          centerTitle: true,
          title: Text("新陆中86号",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
        ),
        body: InkWell(
          onTap: (){
            showModalBottomSheet(
                context: context,
                //自定义底部弹窗布局
                shape: new RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20.0),
                      topRight: Radius.circular(20.0)),
                ),
                builder: (BuildContext context) {
                  //返回内部
                  return ListView(
                    children: [
                      Container(
                          padding: EdgeInsets.all(10),
                          height: 700,
                          width: double.infinity,
                          child: Column(
                            children: [
                              Text("特征特性",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                              Text("早中熟常规棉,生育期136天。植株清秀，株型筒型，毛杆，叶片中等大小、上举，叶色、叶裂深，果枝中等长度，单株结铃较好。棉铃为卵圆形，较小。株高76厘米，果枝始节位5.6节，单株结铃5.9个，单铃重5.2克，衣分44%，子指10.3克，霜前花率95%。经石河子农业科学院棉花研究所鉴定，枯萎病指3.8，属高抗类型，黄萎病指43.3，属感病类型。经农业部棉花品质监督检验测试中心（安阳）检测，HVICC纤维上半部平均长度30.75毫米，断裂比强度31.55厘牛/特克斯，马克隆值4.3，断裂伸长率6.4%，反射率7。"),
                              Text("产量表现",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                              Text("2014-2015两年自治区中早熟常规棉组区域试验，两年平均亩产157.5公斤，比对照增产6.2%。2016年生产试验，平均亩产176.7公斤，比对照增产8.8%。"),
                              Text("栽培技术要点",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                              Text("播期：地膜覆盖栽培，适宜播期为4月10～4月20日。一般播种密度为每亩1.2万～1.3万株，收获株数每亩1万～1.1万株。根据土壤肥力情况适当调整。施肥：有机肥与无机肥相结合，N、P、K与微量元素相结合，全层施肥。苗期、花铃期进行叶面追肥，酌情施蕾肥，重施花铃肥，花铃期以氮肥为主。灌水：常规灌溉棉田全生育期浇水4～5次，6月20日左右开沟施肥，然后浇第一水，8月下旬停水。滴灌棉田于6月10开始灌第一水，8月上旬随水追肥，全生育期滴灌8～10次，9月初停水。化控：视苗情、天气、水肥进行化调。蕾期轻控，每亩用。"),
                              Text("适宜种植区域", style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),),
                              Text("经新疆维吾尔自治区第十届主要农作物品种审定委员会一次会议审议，同意通过审定。新疆早中熟棉区种植。"),
                              Text("品种来源",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                              Text("新陆中30号×09164。")
                            ],
                          ))
                    ],
                  );});
          },
          child: Container(
            height: 350,
            width: double.infinity,
            child: Image.asset("images/a.png",fit: BoxFit.cover,)
          ),
        )
    );
  }

}
class MyApp3 extends StatefulWidget{
  State<MyApp3> createState()=>_MyApp3();
}
class _MyApp3 extends State<MyApp3> {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
        appBar: AppBar(
          elevation: 0.0,
          centerTitle: true,
          title: Text("新海62号",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
        ),
        body: InkWell(
          onTap: () {
            showModalBottomSheet(
                context: context,
                //自定义底部弹窗布局
                shape: new RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20.0),
                      topRight: Radius.circular(20.0)),
                ),
                builder: (BuildContext context) {
                  //返回内部
                  return ListView(
                    children: [
                      Container(
                          padding: EdgeInsets.all(10),
                          height: 700,
                          width: double.infinity,
                          child: Column(
                            children: [
                              Text("特征特性", style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),),
                              Text(
                                  "该品系生育期128.5天，植株筒型，零式果枝，生长稳健，整齐度好，果枝短，单株成铃好，叶片中等大小，叶色深绿。铃长锥型，铃中等大小，单铃重3.55g。株高94cm左右，果枝数14台，籽指12.5g，衣分32.7％。霜前花率98%，开花早、絮畅、易拾花。经石河子农业科学院棉花研究所鉴定，该品种枯萎病病情指数3.8，高抗枯萎病，黄萎病病情指数5.5，高抗黄萎病。经农业部棉花品质监督检验测试中心（安阳）检测，HVICC检测纤维上半部平均长度38.8mm，断裂比强度46.2cN/tex，马克隆值4.1，整齐度指数。"),
                              Text("产量表现", style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),),
                              Text(
                                  "2015年-2016年两年区域试验结果：籽棉产量、皮棉产量和霜前皮棉产量分别为339.1kg/亩、111.2kg/亩和109.1kg/亩，分别比对照新海41号增产11.4%、12.6%和13.1%。2016年生产试验结果：籽棉、皮棉、霜前皮棉产量分别为367.6公斤/亩、119.6公斤/亩，117.9公斤/亩，分别比对照新海41号增产12.5%、16%和17%，增产显著。"),
                              Text("栽培技术要点", style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),),
                              Text(
                                  "1、精细整地，适期早播，适播期为4月5日-15日，保苗每亩1.3万-1.5万株为宜；2、施足底肥，增施有机肥，开花前喷施硼肥，开花后适当增加钾肥的使用量；3、全生育期滴灌滴水8-10次，原则上应适当延迟最后一水的停水时间（8月末停水为宜）；4、依棉田长势，适时、适量化调，株高控制在100cm左右为宜。长丰7号生长前稳后强，头水及6月中旬以后需勤控、塑造壮苗株型；5、病虫害防治：做好病虫测报防治，以预防为主、综合防治为原则，预防棉蚜、棉铃虫、红蜘蛛的大面积发生。"),
                              Text("适宜种植区域", style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),),
                              Text("经新疆维吾尔自治区第十届主要农作物品种审定委员会一次会议审议，同意通过审定。南疆早熟长绒棉区种植。"),
                              Text("品种来源", style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),),
                              Text("新海25×（新海14×吉扎70）F4。")
                            ],
                          ))
                    ],
                  );
                });
          },
          child: Container(
            height: 350,
            width: double.infinity,
            child: Image.asset("images/c.png",fit: BoxFit.cover,)
          ),
        )
    );
  }
}
class MyApp4 extends StatefulWidget{
  State<MyApp4> createState()=>_MyApp4();
}
class _MyApp4 extends State<MyApp4> {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
        appBar: AppBar(
          elevation: 0.0,
          centerTitle: true,
          title: Text("新海63号",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
        ),
        body: InkWell(
          onTap: () {
            showModalBottomSheet(
                context: context,
                //自定义底部弹窗布局
                shape: new RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20.0),
                      topRight: Radius.circular(20.0)),
                ),
                builder: (BuildContext context) {
                  //返回内部
                  return ListView(
                    children: [
                      Container(
                        padding: EdgeInsets.all(10),
                          height: 700,
                          width:double.infinity,
                          child: Column(
                            children: [
                              Text("特征特性", style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),),
                              Text(
                                  "该品系生育期137d左右；株型筒形，零式果枝，茎杆粗壮、直立；叶片中大，叶色深绿，叶片3-5裂；生长稳健，株高110cm左右；平均始果节位3.6台，果枝数14-15台，结铃性好，单株铃数12-13个；铃较大，铃型圆锥型，单铃重3.3g左右，子指12.4g；衣分32.1%-33.3%；早熟性好，吐絮集中，霜前花率95.5%。絮色洁白，含絮力好，吐絮畅、易采摘。纤维品质综合优良。经石河子农业科学院棉花研究所鉴定，该品种枯萎病病指3.8，高抗枯萎病，黄萎病病指5.2，高抗黄萎病。经农业部棉花品质监督检验测试中心。"),
                              Text("产量表现", style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),),
                              Text(
                                  "2014-2015年两年区试平均结果：籽棉、皮棉、霜前皮棉产量分别为337.6kg/亩、109.9kg/亩、104.9kg/亩，分别比对照新海41号增产14.6%、14.8%、15.3%，增产显著。生产试验结果，籽棉产量、皮棉产量和霜前皮棉产量分别为363.8kg/亩、119.9kg/亩和118.4kg/亩，分别比对照新海41号增产11.3%、16.3%和17.5%，增产显著。"),
                              Text("栽培技术要点", style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),),
                              Text(
                                  "1.中等肥力以上地块种植，4月中下旬播种，亩密度17000～18000株。2.注意防治病虫害。"),
                              Text("适宜种植区域", style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),),
                              Text("经新疆维吾尔自治区第十届主要农作物品种审定委员会一次会议审议，同意通过审定。新疆南疆早熟长绒棉区域。"),
                              Text("品种来源", style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),),
                              Text("H04-436×04-62。")
                            ],
                          )
                      )
                    ],
                  );
                });
          },
          child: Container(
            height: 350,
            width: double.infinity,
            child: Image.asset("images/d.png",fit: BoxFit.cover,)
          ),
        )
    );
  }
}