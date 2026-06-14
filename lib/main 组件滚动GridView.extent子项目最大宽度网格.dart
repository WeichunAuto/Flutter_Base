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
        appBar: AppBar(title: Text("ListView.separated 组件")),
        // GridView.extent 指定子元素的最大 宽度 或 高度（具体的列数或行数，取决于（自适应,动态计算）屏幕的大小）。
        // GridView.extent 一次性创建所有子元素，不是懒加载，性能不好，适合小量数据。
        body: Stack(
          children: [
            GridView.extent(
              // scrollDirection: Axis.horizontal, // 指定横向滚动，默认纵向滚动
              maxCrossAxisExtent: 150, // 子元素最大 宽度 或 高度（取决于主轴方向，默认纵向）
              controller: _scrollController,
              padding: EdgeInsets.all(20),
              mainAxisSpacing: 10, // 主轴之间的间距
              crossAxisSpacing: 15, // 交叉轴之间的间距与
              children: List.generate(100, (index) {
                return Container(
                  // margin: EdgeInsets.only(top: 10),
                  alignment: Alignment.center,
                  width: double.infinity,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.blueAccent,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Text(
                    "这是第 ${index + 1} 个组件",
                    style: TextStyle(color: Colors.white),
                  ),
                );
              }),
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
