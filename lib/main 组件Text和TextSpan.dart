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
        appBar: AppBar(title: Text("Text 组件")),
        body: Container(
          width: 400,
          height: double.infinity, // 高度铺满屏幕
          decoration: BoxDecoration(color: Colors.amber),
          alignment: Alignment.center,
          child: Column(
            children: [
              Container(
                width: double.infinity,
                height: 200,
                color: Colors.grey,
                child: Text(
                  "Displays All Tabs Playing Audio: With so many tabs open at once, it can be difficult to find the one that's playing sound. Volume Control makes it easy by displaying a list of all the tabs that are currently producing audio. This feature saves you time and hassle, as you won't need to click through each tab to locate the source of the sound. Whether it's background music, a video, or a notification sound, you can quickly identify and control the volume of each tab with ease.",
                  style: TextStyle(
                    color: Colors.blue,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic,
                    decoration: TextDecoration.lineThrough,
                    decorationColor: Colors.red,
                  ),
                  maxLines: 4, // 最多显示3行
                  overflow: TextOverflow.ellipsis, // 超出部分现实省略号
                ),
              ),
              Container(
                margin: EdgeInsets.only(top: 20), // 顶部距离上一个容器20
                width: double.infinity,
                height: 150,
                color: Colors.pinkAccent,
                // 富文本
                child: Text.rich(
                  TextSpan(
                    text: "Hello ",
                    children: [
                      TextSpan(
                        text: "Flutter ",
                        style: TextStyle(
                          // 子元素样式
                          fontSize: 35,
                          color: Colors.grey,
                          decoration: TextDecoration.underline,
                          decorationColor: Colors.green,
                        ),
                      ),
                      TextSpan(text: "! "), // 子元素样式默认继承父 TextSpan 样式
                    ],
                    // 父 TextSpan 样式
                    style: TextStyle(
                      color: Colors.deepPurple,
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
