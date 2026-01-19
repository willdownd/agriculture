import 'package:agriculture/tiezi/post.dart';
import 'package:flutter/material.dart';

class  message extends StatefulWidget {
  const message({Key? key}) : super(key: key);

  @override
  _messageState createState() => _messageState();
}

class _messageState extends State<message> {
  @override
  Widget build(BuildContext context) {
    return Material(

      color: const Color(0xffffffff),
      child: CustomScrollView(
        slivers: <Widget>[
          SliverToBoxAdapter(
            child: Center(
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  margin: const EdgeInsets.only(left: 15, top: 35, right: 15),
                  padding: const EdgeInsets.only(top: 6, bottom: 6),
                  decoration: const BoxDecoration(
                    color: Color(0xffE4E2E8),
                    borderRadius: BorderRadius.all(
                      //圆角
                      Radius.circular(10.0),
                    ),
                  ),
                  child: Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Container(
                            width: 12.0,
                            height: 18.0,
                            margin: const EdgeInsets.only(right:16, top: 1),
                            child: Icon(
                                Icons.search

                            ),
                          ),
                          const Text(
                            "搜索",
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                fontSize: 18, color: Color.fromARGB(237, 86, 86, 86)),
                          ),
                        ],
                      )),
                )),
          ),
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.only(top: 5, bottom: 5),
              child: Row(
                children: <Widget>[
                  Container(
                    height: 40,
                    width: 40,
                    margin: const EdgeInsets.only(left: 15, right: 15, top: 2),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.blue,
                    ),
                    child: Icon(
                      IconData(0xe60c, fontFamily: "aite"),
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  Expanded(
                    child: Column(
                      children: <Widget>[
                        Container(
                          margin: const EdgeInsets.only(top: 12),
                          child: Row(
                            children: <Widget>[
                              const Text(
                                "@我的",
                                style: TextStyle(
                                    fontSize: 15, color: Colors.black),
                              ),
                              const Spacer(),
                              Container(
                                width: 12.0,
                                height: 15.0,
                                margin: const EdgeInsets.only(right: 20),
                                child: Icon(
                                  Icons.keyboard_arrow_right_sharp,
                                ),
                              )
                            ],
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.only(top: 18),
                          height: 0.5,
                          color: const Color(0xffE5E5E5),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: InkWell(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) {
                  return PostPage();
                }));
              },
              child: Row(
                children: <Widget>[
                  Container(
                    height: 40,
                    width: 40,
                    margin: const EdgeInsets.only(left: 15, right: 15, top: 2),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.green,
                    ),
                    child: Icon(
                      IconData(0xe8b9, fontFamily: "speaking"),
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  Expanded(
                    child: Column(
                      children: <Widget>[
                        Container(
                          margin: const EdgeInsets.only(top: 12),
                          child: Row(
                            children: <Widget>[
                              const Text(
                                "评论",
                                style: TextStyle(
                                    fontSize: 15, color: Colors.black),
                              ),
                              const Spacer(),
                              Container(
                                width: 12.0,
                                height: 15.0,
                                margin: const EdgeInsets.only(right: 20),
                                child: Icon(
                                  Icons.keyboard_arrow_right_sharp,
                                ),
                              )
                            ],
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.only(top: 18),
                          height: 0.5,
                          color: const Color(0xffE5E5E5),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: InkWell(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) {
                  return  PostPage();
                }));
              },
              child: Row(
                children: <Widget>[
                  Container(
                    height: 40,
                    width: 40,
                    margin: const EdgeInsets.only(left: 15, right: 15, top: 2),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.yellow,
                    ),
                    child: Icon(
                      IconData(0xe60d, fontFamily: "zan"),
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  Expanded(
                    child: Column(
                      children: <Widget>[
                        Container(
                          margin: const EdgeInsets.only(top: 12),
                          child: Row(
                            children: <Widget>[
                              const Text(
                                "赞",
                                style: TextStyle(
                                    fontSize: 15, color: Colors.black),
                              ),
                              const Spacer(),
                              Container(
                                width: 12.0,
                                height: 15.0,
                                margin: const EdgeInsets.only(right: 20),
                                child: Icon(
                                  Icons.keyboard_arrow_right_sharp,
                                ),
                              )
                            ],
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.only(top: 18),
                          height: 0.5,
                          color: const Color(0xffE5E5E5),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),

//消息布局
          SliverToBoxAdapter(
            child: InkWell(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) {
                  return const Drawer();
                }));
              },
              child: Container(
                height: 65,
                padding: const EdgeInsets.only(top: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Container(
                      margin: const EdgeInsets.only(left: 15, right: 15),
                      child: const CircleAvatar(
                        backgroundImage: NetworkImage(
                            "https://c-ssl.duitang.com/uploads/item/201208/30/20120830173930_PBfJE.thumb.700_0.jpeg"),
                        radius: 20.0,
                      ),
                    ),
                    Expanded(
                      child: Column(
                        children: <Widget>[
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              const Text(
                                "哈喽田师傅",
                                style: TextStyle(
                                    fontSize: 15, color: Colors.black),
                              ),
                              const Spacer(),
                              Container(
                                margin: const EdgeInsets.only(right: 15),
                                child: const Text(
                                  "19:22",
                                  style: TextStyle(
                                      fontSize: 12, color: Colors.grey),
                                ),
                              )
                            ],
                          ),
                          Container(
                            margin: const EdgeInsets.only(top: 3),
                            child: Row(
                              children: <Widget>[
                                const Text(
                                  "种这种冬小麦有什么技巧吗？",
                                  style: TextStyle(
                                      fontSize: 14, color: Colors.grey),
                                ),
                                const Spacer(),
                                Container(
                                  margin: const EdgeInsets.only(right: 15),
                                  width: 15,
                                  height: 15,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                        color: Colors.red, width: 0.5),
                                    // 边色与边宽度
                                    color: Colors.red,
                                    // 底色
                                    //        shape: BoxShape.circle, // 圆形，使用圆形时不可以使用borderRadius
                                    shape: BoxShape.circle, // 默认值也是矩形
                                    //    borderRadius: new BorderRadius.circular((20.0)), // 圆角度
                                  ),
                                  child: const Center(
                                    child: Text(
                                      "2",
                                      style: TextStyle(
                                          color: Colors.white, fontSize: 12),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                          Expanded(
                            child: Align(
                              alignment: Alignment.bottomCenter,
                              child: Container(
                                height: 0.5,
                                color: const Color(0xffE5E5E5),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: InkWell(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) {
                  return const Drawer();
                }));
              },
              child: Container(
                height: 65,
                padding: const EdgeInsets.only(top: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Container(
                      margin: const EdgeInsets.only(left: 15, right: 15),
                      child: const CircleAvatar(
                        backgroundImage: NetworkImage(
                            "https://uploadfile.huiyi8.com/up/a2/e3/83/a2e3832e52216b846c80313049591938.jpg"),
                        radius: 20.0,
                      ),
                    ),
                    Expanded(
                      child: Column(
                        children: <Widget>[
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              const Text(
                                "江佟",
                                style: TextStyle(
                                    fontSize: 15, color: Colors.black),
                              ),
                              const Spacer(),
                              Container(
                                margin: const EdgeInsets.only(right: 15),
                                child: const Text(
                                  "10:26",
                                  style: TextStyle(
                                      fontSize: 12, color: Colors.grey),
                                ),
                              )
                            ],
                          ),
                          Container(
                            margin: const EdgeInsets.only(top: 3),
                            child: Row(
                              children: const <Widget>[
                                Text(
                                  "多谢你的帮助，效果有了改善",
                                  style: TextStyle(
                                      fontSize: 14, color: Colors.grey),
                                ),
                                Spacer(),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Align(
                              alignment: Alignment.bottomCenter,
                              child: Container(
                                height: 0.5,
                                color: const Color(0xffE5E5E5),
                              ),
                            ),
                          )
                        ],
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
