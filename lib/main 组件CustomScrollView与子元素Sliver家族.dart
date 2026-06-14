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
        appBar: AppBar(title: Text("CustomScrollView 组件")),
        // CustomScrollView 的子元素必须是 Sliver 家族。
        body: CustomScrollView(
          slivers: [
            // 包裹普通的 Widget，相当于一个Container
            SliverToBoxAdapter(
              child: Container(
                color: Colors.blue,
                alignment: Alignment.center,
                height: 260,
                child: Text(
                  "轮播图",
                  style: TextStyle(color: Colors.white, fontSize: 30),
                ),
              ),
            ),

            // 吸顶组件和轮播图组件之间的间距
            // SizedBox 必须用 SliverToBoxAdapter 包裹
            SliverToBoxAdapter(child: SizedBox(height: 15)),

            SliverPersistentHeader(
              // 需要是一个继承 SliverPersistentHeaderDelegate 的对象实例
              delegate: _StickyCategory(),
              pinned: true, // 粘性，表示需要滚动吸顶
            ),

            // 吸顶组件和轮播图组件之间的间距
            // SizedBox 必须用 SliverToBoxAdapter 包裹
            SliverToBoxAdapter(child: SizedBox(height: 15)),

            // 相当于 ListView.separated()
            SliverList.separated(
              itemCount: 15,
              itemBuilder: (context, index) {
                return Container(
                  width: double.infinity,
                  height: 50,
                  alignment: Alignment.centerLeft,
                  color: Colors.blue,
                  child: Text(
                    "列表项 ${index + 1}",
                    style: TextStyle(color: Colors.amberAccent),
                  ),
                );
              },
              separatorBuilder: (context, index) {
                return Container(
                  width: double.infinity,
                  height: 15,
                  color: Colors.amber,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _StickyCategory extends SliverPersistentHeaderDelegate {
  // 吸顶的组件UI
  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    // TODO: implement build
    return Container(
      color: Colors.red,
      // height: 80,
      // margin: EdgeInsets.only(top: 10),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 10, // 10个分类
        itemBuilder: (context, index) {
          return Container(
            width: 100,
            color: Colors.blue,
            alignment: Alignment.center,
            margin: EdgeInsets.symmetric(horizontal: 5),
            padding: EdgeInsets.only(left: 5, right: 5),
            child: Text(
              "目录 ${index + 1}",
              style: TextStyle(color: Colors.white),
            ),
          );
        },
      ),
    );
  }

  @override
  // TODO: implement maxExtent
  double get maxExtent => 80; // 最大展开高度, 未吸顶时展开的高度

  @override
  // TODO: implement minExtent
  double get minExtent => 60; // 最小折叠高度, 吸顶时的高度

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    // TODO: implement shouldRebuild
    return false; // 在吸顶的前后，UI是否需要重新构建？
  }
}
