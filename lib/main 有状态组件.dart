import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MainPage());
}

// 第一个类：公有对外
class MainPage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _MainPageState();
  }
}

// 第二个类：私有内部类，负责管理数据，处理业务逻辑，并且渲染视图；
class _MainPageState extends State {
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "这是我自定义的-有状态组件",
      theme: ThemeData(scaffoldBackgroundColor: Colors.amber),
      home: Scaffold(
        appBar: AppBar(title: Text("头部区域")),
        body: Container(child: Center(child: Text("这是身体部分"))),
        bottomNavigationBar: Container(
          height: 80,
          child: Center(child: Text("这是底部")),
        ),
      ),
    );
  }
}
