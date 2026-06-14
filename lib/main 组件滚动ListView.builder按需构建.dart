import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MainPage());
}

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    ScrollController _scrollController = ScrollController(); // 滚动条控制器

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("ListView.builder 组件")),
        // ListView.builder() 懒加载（Lazy Loading）按需构建列表项,根据用户的滚动行为，动态创建和销毁列表项。
        // 这是处理长列表或动态数据的首选和推荐方式。
        body: Stack(
          children: [
            ListView.builder(
              itemCount: 150, // item 的个数，控制列表长度
              controller: _scrollController, // 绑定滚动条控制器

              scrollDirection: Axis.vertical, // 默认垂直方向，也可以设置成水平方向

              padding: EdgeInsets.all(20),

              // item 的 build 函数
              itemBuilder: (context, index) {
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
              },
            ),
            Positioned(
              top: 10,
              right: 10,
              child: GestureDetector(
                onTap: () {
                  print("去顶部");
                  _scrollController.jumpTo(
                    0,
                  ); // 去顶部，滑动不带动画；若需要动画，可以使用 animateTo
                },
                child: Container(
                  width: 60,
                  height: 60,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.redAccent,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Text(
                    "回到顶部",
                    style: TextStyle(fontSize: 12, color: Colors.white),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 10,
              right: 10,
              child: GestureDetector(
                onTap: () {
                  // _scrollController.jumpTo(
                  //   _scrollController.position.maxScrollExtent,
                  // ); // 跳到最底部，不带动画
                  _scrollController.animateTo(
                    _scrollController.position.maxScrollExtent,
                    duration: Duration(seconds: 1),
                    curve: Curves.bounceOut,
                  ); // 跳到底部，带动画
                },
                child: Container(
                  width: 60,
                  height: 60,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.redAccent,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    "回到底部",
                    style: TextStyle(fontSize: 12, color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
