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
        appBar: AppBar(title: Text("Stack and Positioned 组件的组合使用")),
        body: Container(
          width: 400,
          height: double.infinity, // 高度铺满屏幕
          decoration: BoxDecoration(color: Colors.amber),
          // Stack 的子组件按照顺序，从下往上堆叠
          child: Stack(
            alignment: Alignment.center, // 居中堆叠
            children: [
              Container(width: 350, height: 350, color: Colors.blue),
              Positioned(
                // let 和 top 是相对于父容器的位置
                left: 10,
                top: 10,
                child: Container(width: 50, height: 50, color: Colors.red),
              ),
              Positioned(
                left: 10,
                bottom: 110,
                child: Container(
                  width: 50,
                  height: 50,
                  color: Colors.deepPurple,
                ),
              ),
              Positioned(
                right: 0,
                bottom: 70,
                child: Container(
                  width: 50,
                  height: 50,
                  color: Colors.deepPurple,
                ),
              ),
              Positioned(
                // left, right 为0，可以用来长度和高度方向上拉伸子容器
                right: 0,
                left: 0,
                bottom: 0,
                child: Container(width: 50, height: 50, color: Colors.brown),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> getList() {
    return List.generate(36, (index) {
      return Container(width: 50, height: 50, color: Colors.blue);
    });
  }
}
