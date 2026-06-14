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
        appBar: AppBar(title: Text("Align 组件示例")),
        body: Container(
          decoration: BoxDecoration(
            color: Colors.blueAccent,
            borderRadius: BorderRadius.circular(15),
          ),
          margin: EdgeInsets.fromLTRB(50, 0, 0, 0), // margin-left:50
          // Align 可以创建与子组件成比例的容器，在动态布局中很有用
          child: Align(
            // alignment: Alignment.center,
            child: Icon(Icons.star, size: 100, color: Colors.amber),
            widthFactor: 2, // 2倍宽：子组件 所在Align容器的宽高与子组件自身的宽高比例
            heightFactor: 3, //3倍宽
          ),
        ),
      ),
    );
  }
}
