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
        appBar: AppBar(title: Text("SingalChildScrollView 组件")),
        // SingleChildScrollView 让单个子组件拥有滚动能力，有且只能有一个子组件。
        // SingleChildScrollView 是一次性加载所有子组件，可能会影响性能
        body: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Column(
            children: List.generate(100, (index) {
              return Container(
                margin: EdgeInsets.only(top: 10),
                alignment: Alignment.center,
                width: double.infinity,
                height: 80,
                color: Colors.blueAccent,
                child: Text(
                  "这是第 ${index + 1} 个组件",
                  style: TextStyle(color: Colors.white),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
