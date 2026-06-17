import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MainPage());
}

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: ListPage());
  }
}

// 列表页
class ListPage extends StatefulWidget {
  const ListPage({super.key});

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("基础路由")),
      body: ListView.builder(
        itemCount: 50,
        padding: EdgeInsets.all(10),
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              print("点击了列表 ${index}");
              // 开始跳转到详情页
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailPage(index: index + 1),
                ),
              );
            },
            child: Container(
              margin: EdgeInsets.only(top: 10),
              alignment: Alignment.center,
              width: double.infinity,
              height: 80,
              color: Colors.blueAccent,
              child: Text(
                "这是第 ${index + 1} 个组件",
                style: TextStyle(color: Colors.white),
              ),
            ),
          );
        },
      ),
    );
  }
}

// 详情页
class DetailPage extends StatefulWidget {
  final int index;
  const DetailPage({required this.index, super.key});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("详情页: ${widget.index}")),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: Colors.amberAccent,
        alignment: Alignment.topLeft,
        child: TextButton(
          onPressed: () {
            // 返回上一页
            Navigator.pop(context);
          },
          child: Text("返回上一页"),
        ),
      ),
    );
  }
}
