import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MainPage());
}

// 命名路由需要在 MaterialAPP中预先注册路由表，并设置路由首页 initialRoute
class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: "/list", // 初始路由首页
      // 注册路由表
      routes: {
        "/list": (context) => ListPage(),
        "/details": (context) => DetailPage(),
      },
      home: ListPage(),
    );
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
      appBar: AppBar(title: Text("命名路由")),
      body: ListView.builder(
        itemCount: 50,
        padding: EdgeInsets.all(10),
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              print("点击了列表 ${index}");
              // 开始跳转到详情页
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(
              //     builder: (context) => DetailPage(index: index + 1),
              //   ),
              // );
              Navigator.pushNamed(
                context,
                "/details",
                arguments: {"index": index + 1}, // 传递参数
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
  // final int index;
  const DetailPage({super.key});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  bool _loaded = false;
  String _index = ""; // 接收路由传递过来的参数

  // 这里通常用于初始化请求数据
  @override
  void initState() {
    super.initState();
  }

  // 接收 Args 参数
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_loaded) {
      final args =
          ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
      _index = args["index"].toString();
      print("the _index = ${_index}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("详情页: ${_index}")), // 使用 args 参数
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
