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
        appBar: AppBar(title: Text("GridView.builder 组件")),
        // GridView.builder 只渲染可见区域的子项目（懒加载，性能好），适合大数据量。
        body: Stack(
          children: [
            GridView.builder(
              controller: _scrollController,
              padding: EdgeInsets.all(10),

              // // 按照列数固定，放大或缩小窗口始终固定4列。
              // gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              //   crossAxisCount: 4, // 4列
              //   mainAxisSpacing: 10, // 主轴间距
              //   crossAxisSpacing: 20, // 交叉轴间距
              // ),
              // 按照子项目的最大宽度动态计算列数
              gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 200, // 子项目的最大宽度
                mainAxisSpacing: 10, // 主轴间距
                crossAxisSpacing: 20, // 交叉轴间距
                childAspectRatio: 2, // 子项目的 宽高比；默认值为1，即子项目形状为正方形
              ),
              itemCount: 100, // 子项目个数
              itemBuilder: (context, index) {
                return Container(
                  alignment: Alignment.center,
                  // width: double.infinity,
                  // height: 80,
                  decoration: BoxDecoration(
                    color: Colors.blueAccent,
                    borderRadius: BorderRadius.circular(15),
                  ),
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
