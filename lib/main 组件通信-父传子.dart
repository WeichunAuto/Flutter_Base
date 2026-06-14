import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MainPage());
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("父传子组件")),
        body: Container(
          color: Colors.blue,
          alignment: Alignment.center,
          child: Column(
            children: [
              MyStatelessChild(name: "我是来自父组件的名字"), // 使用构造函数给子组件传值
              MyStatefulChild(message: "我是来自父组件的消息"),
            ],
          ),
        ),
      ),
    );
  }
}

// 无状态的子组件
class MyStatelessChild extends StatelessWidget {
  final String? name; // 定义从父组件接收值的属性，必须使用 final 关键字，从父组件传过来的值不能随意更改。？ 表示运行为空
  const MyStatelessChild({this.name, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      height: 100,
      color: Colors.amberAccent,
      child: Text("我是无状态子组件：${this.name}"),
    );
  }
}

// 有状态子组件
class MyStatefulChild extends StatefulWidget {
  final String message; // 定义从父组件接收值的属性，必须使用 final 关键字，从父组件传过来的值不能随意更改
  const MyStatefulChild({super.key, required this.message}); // required 表示该属性必填

  @override
  State<MyStatefulChild> createState() => _MyStatefulChildState();
}

class _MyStatefulChildState extends State<MyStatefulChild> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      height: 100,
      color: Colors.pinkAccent,
      child: Text(
        // 有状态子组件在对外的类接收属性，对内的类通过 widget 对象获取对应属性
        "我是有状态子组件：${widget.message}",
      ),
    );
  }
}
