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
        appBar: AppBar(title: Text("Flex 组件")),
        body: Container(
          width: double.infinity, // 铺满屏幕
          decoration: BoxDecoration(color: Colors.amber),
          child: Flex(
            // direction: Axis.horizontal, // flex 方向
            direction: Axis.vertical,
            children: [
              Expanded(
                flex: 2, // 分配空间比例，占2份
                child: Container(color: Colors.blue, width: 100, height: 100),
              ),
              Expanded(
                flex: 4, // 分配空间比例，占4份
                child: Container(color: Colors.red, width: 150, height: 100),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
