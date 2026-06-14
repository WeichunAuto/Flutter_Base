import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(
    MaterialApp(
      title: "第一个Demo",
      theme: ThemeData(scaffoldBackgroundColor: Colors.redAccent),
      home: Scaffold(
        appBar: AppBar(title: Text("这是我的标题")),
        body: Container(child: Center(child: Text("这是身体"))),
        bottomNavigationBar: Container(
          height: 80,
          child: Center(child: Text("这是底部区域")),
        ),
      ),
    ),
  );
}
