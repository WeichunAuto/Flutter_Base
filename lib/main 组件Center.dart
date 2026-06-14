import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MainPage());
}

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("Center 组件示例")),
        body: Center(
          // center 组件不能设置宽高，center的最终大小取决于父组件传递给它的约束，center会向它的父组件申请尽可能大的空间。
          // 如果要实现一个固定宽高且居中的组件，可以使用center去包裹一个具有固定宽高的子组件。
          child: Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: Colors.blueAccent,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Center(
              child: Text("居中内容", style: TextStyle(color: Colors.white)),
            ),
          ),
        ),
      ),
    );
  }
}
