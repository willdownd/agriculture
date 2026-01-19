

import 'package:flutter/material.dart';

import 'tool/func.dart';



class NewsItemCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String date;
  final String imageUrl;
  final String id;
  final String avatarUrl;

  NewsItemCard({
    required this.title,
    required this.subtitle,
    required this.date,
    required this.imageUrl, 
    required this.id, 
    required this.avatarUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3.0,
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Expanded(
            flex: 5,
            child: Container(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                    style: const TextStyle(
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    child: Text(subtitle,
                    style: const TextStyle(
                      fontSize: 14.0,
                      overflow: TextOverflow.ellipsis,
                    ),softWrap: true,maxLines: 2,
                  ),
                  ),
                  const Spacer(),
                  Text(date,
                    style: const TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                ],)


            ),
          ),
          Expanded(
            flex: 2,
            child: Center(
              child: Container(
                decoration: BoxDecoration(image: DecorationImage(image: NetworkImage(imageUrl),fit: BoxFit.fill),borderRadius: BorderRadius.circular(12)),
                height: 80,
                width: 100,
              ),
            ),
          )
        ],
      )
    );
  }
}


class News extends StatefulWidget {
  final String title;
  final String subtitle;
  final String date;
  final String imageUrl;
  final String id;
  final String avatarUrl;
  const News({super.key, required this.title, required this.subtitle,
    required this.date, required this.imageUrl, required this.id, required this.avatarUrl});

  @override
  State<News> createState() => _NewsState();
}

class _NewsState extends State<News> {

  bool flag = false;
  int counter = 0;
  @override
  Widget build(BuildContext context) {
    return Container(
            padding: const EdgeInsets.fromLTRB(0, 4, 0, 4),
            height: 132,
            child: Container(
                height: 120,
                width: 0.96*MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                  ),   //color: Colors.red[100],
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context){
                        return NewScreen(title: widget.title, subtitle: widget.subtitle, date: widget.date,
                          imageUrl: widget.imageUrl, id: widget.id, avatarUrl: widget.avatarUrl,);
                      }));
                    },
                    child: NewsItemCard(
                    title: widget.title,
                    subtitle: widget.subtitle,
                    date: widget.date,
                    imageUrl: widget.imageUrl,
                    id: widget.id,
                    avatarUrl: widget.avatarUrl,
                  ),
                  )
                )

          );
  }
}




