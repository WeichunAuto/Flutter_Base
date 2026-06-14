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
        appBar: AppBar(title: Text("Wrap 组件")),
        body: Container(
          width: double.infinity, // 铺满屏幕
          height: double.infinity,
          padding: EdgeInsets.only(top: 30),
          decoration: BoxDecoration(color: Colors.amber),
          child: Wrap(
            direction: Axis.horizontal,
            alignment: WrapAlignment.center, // 居中对齐
            spacing: 10,
            runSpacing: 10,
            children: getList(),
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
