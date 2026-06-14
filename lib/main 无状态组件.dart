import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MainPage());
}

class MainPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "这是我自定义的-无状态组件",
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
