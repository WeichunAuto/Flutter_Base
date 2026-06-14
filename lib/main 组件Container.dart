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
        body: Container(
          transform: Matrix4.rotationZ(0.06), // 这里旋转的是弧度，不是度数。
          alignment: Alignment.center, // 内容水平垂直居中
          margin: EdgeInsets.all(20), // 四个边的外边距
          width: 200,
          height: 200,
          // color: Colors.blueAccent
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 88, 190, 240),
            borderRadius: BorderRadius.circular(15), // 4个圆角
            border: Border.all(width: 3, color: Colors.amber), //边框3个像素
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withAlpha(50),
                blurRadius: 6,
                offset: Offset(2, 2),
              ),
            ], // 阴影
          ),
          child: Text(
            "Hello Container",
            style: TextStyle(color: Colors.white),
          ), // 文本内容和颜色
        ),
      ),
    );
  }
}
