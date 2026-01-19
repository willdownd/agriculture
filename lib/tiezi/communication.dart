import 'package:agriculture/tiezi/person.dart';
import 'package:agriculture/tiezi/post.dart';
import 'package:flutter/material.dart';

class Communication extends StatefulWidget {
  const Communication({super.key});

  @override
  State<Communication> createState() => _CommunicationState();
}

class _CommunicationState extends State<Communication> {
  List<Post> posts = [
    Post(
      avatarUrl: "https://pic1.zhimg.com/80/v2-696aa24d657a963dfecedfc9f25b6a24_720w.webp",
      nickname: '农户一',
      content:"请问，小麦田间管理的技术要点有哪些？",
      imageUrl:  "https://th.bing.com/th/id/R.4aaf9390b623e6f15d4ae458f25f1b91?rik=ylWC4fsv14zPXA&riu=http%3a%2f%2f5b0988e595225.cdn.sohucs.com%2fimages%2f20190320%2fe20b34f2515d4f8e9ebef53bc6c2d3cd.jpeg&ehk=eqR5TyqYHza5Jq9ENp0oV83%2b7OQHU23nia5UPw3p4WI%3d&risl=&pid=ImgRaw&r=0",
      likeCount: 12,
      comments: ['小小：深耕细耙‌，选用抗病性强的良种‌，种子处理，合理施肥，春季管理，化学除草'],
    ),
    Post(
      avatarUrl: "https://pic2.zhimg.com/80/v2-97de4a6d4184b811acd068eb5c652f25_720w.webp",
      nickname: '农户二',
      content: "各位老师帮忙看一下，这个西红柿是什么病，该怎么用药",
      imageUrl: "https://att.191.cn/attachment/Mon_1103/256_30486_c98d03a0ef613e0.bmp?1407",
      isLiked: true,
      likeCount: 101,
      comments:['用户：图片能再清晰一些吗？'],
    ),
    Post(
      avatarUrl: "https://pic2.zhimg.com/80/v2-97de4a6d4184b811acd068eb5c652f25_720w.webp",
      nickname: '农户三',
      content: '买到了好适合我的药膳，坚持一段时间，发现症状都缓解了',
      imageUrl:  "https://img2.baidu.com/it/u=934883208,1211422822&fm=253&app=138&size=w931&n=0&f=JPEG&fmt=auto?sec=1725901200&t=b3a41b11b98905422e6387e80fca826d",
      likeCount: 412,
      comments: ['用户：图片能再清晰一些吗？'],
    ),
    Post(
      avatarUrl: "https://pic2.zhimg.com/80/v2-97de4a6d4184b811acd068eb5c652f25_720w.webp",
      nickname: '农户三',
      content: '买到了好适合我的药膳，坚持一段时间，发现症状都缓解了',
      imageUrl:  "https://img2.baidu.com/it/u=934883208,1211422822&fm=253&app=138&size=w931&n=0&f=JPEG&fmt=auto?sec=1725901200&t=b3a41b11b98905422e6387e80fca826d",
      likeCount: 412,
      comments: ['用户：图片能再清晰一些吗？'],
    ),
    Post(
      avatarUrl: "https://pic2.zhimg.com/80/v2-97de4a6d4184b811acd068eb5c652f25_720w.webp",
      nickname: '农户三',
      content: '买到了好适合我的药膳，坚持一段时间，发现症状都缓解了',
      imageUrl:  "https://img2.baidu.com/it/u=934883208,1211422822&fm=253&app=138&size=w931&n=0&f=JPEG&fmt=auto?sec=1725901200&t=b3a41b11b98905422e6387e80fca826d",
      likeCount: 412,
      comments: ['用户：图片能再清晰一些吗？'],
    ),
  ];
  void _showCustomBottomSheet() {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext bc) {
        return Container(
          decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(25),
                topRight: Radius.circular(25),
              )),
          constraints: const BoxConstraints(maxHeight: 300),
          child: Column(
            children: [
              SizedBox(
                height: 50,
                child: Stack(
                  textDirection: TextDirection.rtl,
                  children: [
                    const Center(
                      child: Text(
                        '分享至',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16.0),
                      ),
                    ),
                    IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          Navigator.of(context).pop();
                        }),
                  ],
                ),
              ),
              const Divider(height: 1.0),
              Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(10.0),
                    scrollDirection: Axis.horizontal,
                    children: [
                      SizedBox(
                        child: Row(
                          children: [
                            buildButton('assets/私信.png', '私信好友', () {
                              Navigator.pushNamed(context, "sixin");
                            }),
                            SizedBox(width: 20),
                            buildButton('assets/微信.png', '微信好友', () {
                              Navigator.pushNamed(context, "weixin");
                            }),
                            SizedBox(width: 20),
                            buildButton('assets/朋友圈.png', '朋友圈', () {
                              Navigator.pushNamed(context, "pengyouquan");
                            }),
                            SizedBox(width: 20),
                            buildButton('assets/QQ.png', 'QQ好友', () {
                              Navigator.pushNamed(context, "QQfriend");
                            }),
                            SizedBox(width: 20),
                            buildButton('assets/QQ空间.png', 'QQ空间', () {
                              Navigator.pushNamed(context, "QQkongjian");
                            }),
                            SizedBox(width: 20),
                            buildButton('assets/微博.png', '微博', () {
                              Navigator.pushNamed(context, "weibo");
                            }),
                          ],
                        ),
                      ),
                    ],
                  )),
              const Divider(height: 1.0),
              Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(10.0),
                    scrollDirection: Axis.horizontal,
                    children: [
                      SizedBox(
                        child: Row(
                          children: [
                            buildButton('assets/收藏.png', '收藏', () {
                              Navigator.pushNamed(context, "shoucang");
                            }),
                            SizedBox(width: 20),
                            buildButton('assets/不喜欢.png', '不喜欢', () {
                              Navigator.pushNamed(context, "buxihuan");
                            }),
                            SizedBox(width: 20),
                            buildButton('assets/举报.png', '举报', () {
                              Navigator.pushNamed(context, "jubao");
                            }),
                            SizedBox(width: 20),
                            buildButton('assets/建群分享.png', '建群分享', () {
                              Navigator.pushNamed(context, "qunxiang");
                            }),
                            SizedBox(width: 20),
                            buildButton('assets/刷新.png', '刷新', () {
                              Navigator.pushNamed(context, "shuaxin");
                            }),
                          ],
                        ),
                      ),
                    ],
                  )),
            ],
          ),
        );
      },
    );
  }
  Widget buildButton(
      String backgroundImage, String text, VoidCallback onPressd) {
    return GestureDetector(
      onTap: onPressd,
      child: Column(children: [
        Container(
          margin: const EdgeInsets.all(10.0),
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.black26,
            borderRadius: BorderRadius.circular(30.0),
            image: DecorationImage(
              image: AssetImage(backgroundImage),
              fit: BoxFit.fill,
            ),
          ),
        ),
        Text(
          text,
          style: const TextStyle(
            color: Colors.black,
            fontSize: 13.0,
            fontWeight: FontWeight.bold,
          ),
        ),
      ]),
    );
  }
  TextEditingController commentController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor:Color.fromRGBO(221, 234, 246, 100),
        automaticallyImplyLeading: false,
        title:Container(
          width: 700,
          height: 40,
          margin: const EdgeInsets.fromLTRB(36, 0, 8, 0),
          child: SearchBar(
            leading: const Icon(Icons.search),
            elevation: const MaterialStatePropertyAll(3),
            hintText: '搜索',
          ),
        ),
        actions: [
          IconButton(
            onPressed: (){
              Navigator.push(
                  context, MaterialPageRoute(builder: (BuildContext context){
                return PersonPage();
              }));
            },
            icon:Icon(Icons.question_answer),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color.fromRGBO(221, 234, 246, 100), Colors.white],
          ),
        ),
        child: ListView.builder(
          itemCount: posts.length,
          itemBuilder: (context, index) {
            return _buildPostCard(posts[index]);
          },
        ),
      ),
      //发布新的帖子
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) =>PostPage()))
              .then((newPost) {
            if (newPost != null) {
              setState(() {
                posts.insert(0, newPost); // 将新帖子添加到列表的最上方
              });
            }
          }
          );
        },
        child: Icon(Icons.add),
        backgroundColor: Color.fromRGBO(181, 231, 253, 100),
      ),
    );
  }
  Widget _buildPostCard(Post post) {
    return Container(
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,// 设置背景颜色为粉色
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(5),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(post.avatarUrl),
                  radius: 30,
                ),
                SizedBox(width: 10),
                Text(
                  post.nickname,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          post.content.isNotEmpty
              ? Padding(
            padding: EdgeInsets.symmetric(horizontal: 5),
            child: Text(post.content, style: TextStyle(fontSize: 18)),
          )
              : SizedBox.shrink(),
          post.imageUrl.isNotEmpty
              ? Image.network(post.imageUrl)
              : SizedBox.shrink(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              SizedBox(
                child: Row(
                  children: [
                    IconButton(
                      icon: Icon(post.isLiked ? Icons.favorite : Icons.favorite_border),
                      onPressed: () {
                        setState(() {
                          post.isLiked = !post.isLiked;
                          if (post.isLiked) {
                            post.likeCount++;
                          } else {
                            post.likeCount--;
                          }
                        });
                      },
                    ),
                    Text('${post.likeCount}'),
                  ],
                ),
              ),
              IconButton(
                icon: Icon(Icons.comment),
                onPressed: () {
                  _showCommentDialog(post);
                },
              ),
              IconButton(
                icon: Icon(Icons.ios_share),
                onPressed:_showCustomBottomSheet,
              ),
            ],
          ),
          if (post.comments.isNotEmpty) ...post.comments.map((comment) {
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(comment,style:TextStyle(fontSize: 15) ,),
            );
          }).toList(),
        ],
      ),
    );
  }

  void _showCommentDialog(Post post) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('评论'),
          content: TextField(
            controller: commentController,
            decoration: InputDecoration(hintText: '请输入你的评论'),
          ),
          actions: [
            TextButton(
              onPressed: () {
                setState(() {
                  post.comments.add(commentController.text);
                  commentController.clear();
                  Navigator.pop(context);
                });
              },
              child: Text('发布'),
            ),
          ],
        );
      },
    );
  }
}
class Post {
  final String avatarUrl;
  final String nickname;
  final String content;
  final String imageUrl;
  bool isLiked;
  bool isBookmarked;
  int likeCount;
  List<String> comments;

  Post({
    required this.avatarUrl,
    required this.nickname,
    required this.content,
    required this.imageUrl,
    this.isLiked = false,
    this.isBookmarked = false,
    this.likeCount = 0,
    this.comments = const [],
  });
}

class SearchBar extends StatelessWidget {
  final Widget leading;
  final MaterialStateProperty<double>? elevation;
  final String? hintText;

  const SearchBar({
    Key? key,
    required this.leading,
    this.elevation,
    this.hintText,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: TextField(
        decoration: InputDecoration(
          prefixIcon: leading,
          hintText: hintText,
          border: InputBorder.none,
        ),
      ),
    );
  }
}
