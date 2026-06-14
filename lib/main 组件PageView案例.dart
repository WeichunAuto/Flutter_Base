import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MainPage());
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;
  PageController _controller = PageController(); // 给 PageView 声明一个Controller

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
              child: Stack(
                children: [
                  Container(
                    color: Colors.blue,
                    height: 260,
                    child: PageView.builder(
                      controller: _controller, // 绑定 controller
                      itemCount: 10,
                      itemBuilder: (context, index) {
                        return Container(
                          margin: EdgeInsets.symmetric(horizontal: 5),
                          color: const Color.fromARGB(255, 154, 121, 2),
                          alignment: Alignment.center,
                          child: Text(
                            "轮播图${index + 1}",
                            style: TextStyle(color: Colors.white, fontSize: 30),
                          ),
                        );
                      },
                    ),
                  ),

                  // 轮播点UI
                  Positioned(
                    bottom: 0,
                    left: 0, // left:0, right:0 可以左右拉伸容器
                    right: 0,
                    child: Container(
                      height: 60,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center, // 主轴居中
                        spacing: 10, // 子元素（轮播点）之间的间距
                        children: List.generate(10, (index) {
                          return GestureDetector(
                            onTap: () {
                              // 使UI重新渲染，必须要放在 setState() 中去。
                              setState(() {
                                _currentIndex = index;
                              });

                              print("_currentIndex = ${_currentIndex}");
                              // _controller.jumpToPage(index); // 使轮播图跳到指定图，不带动画效果
                              _controller.animateToPage(
                                // 使轮播图跳到指定图, 带动画效果
                                index,
                                duration: Duration(seconds: 1),
                                curve: Curves.bounceOut,
                              );
                            },
                            child: Container(
                              width: 10,
                              height: 10,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                                color: _currentIndex == index
                                    ? Colors.red
                                    : Colors.white,
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                  ),
                ],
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
