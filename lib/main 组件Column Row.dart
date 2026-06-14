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
        appBar: AppBar(title: Text("Column 组件示例")),
        body: Center(
          // center 组件不能设置宽高，center的最终大小取决于父组件传递给它的约束，center会向它的父组件申请尽可能大的空间。
          // 如果要实现一个固定宽高且居中的组件，可以使用center去包裹一个具有固定宽高的子组件。
          child: Container(
            width: 500,
            height: 500,

            // padding: EdgeInsets.only(left: 20, top: 0, right: 20, bottom: 0), // 左上右下 设置内边距
            // padding: EdgeInsets.fromLTRB(20, 0, 20, 0), // 同上
            // padding: EdgeInsets.symmetric(horizontal: 20, vertical: 0), // 同上
            padding: EdgeInsets.all(0),
            decoration: BoxDecoration(
              color: Colors.amber,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              // mainAxisAlignment: MainAxisAlignment.spaceBetween, // 两端对齐
              // mainAxisAlignment: MainAxisAlignment.spaceAround,
              // mainAxisAlignment: MainAxisAlignment.spaceEvenly, // 均分对齐
              // mainAxisAlignment: MainAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              // mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment:
                  CrossAxisAlignment.start, // 左右交叉轴，start，默认center
              children: [
                Container(width: 100, height: 100, color: Colors.pink),
                Container(
                  width: 100,
                  height: 100,
                  color: Colors.purple,
                  margin: EdgeInsets.only(top: 10, bottom: 10), // 设置与上下容器的间距
                ),
                Container(
                  width: 100,
                  height: 100,
                  color: Colors.pink,
                  margin: EdgeInsets.only(top: 10, bottom: 10),
                ),
                Container(
                  width: 600,
                  height: 150,
                  color: Colors.pink,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Container(
                        width: 100,
                        height: 100,
                        color: Colors.purple,
                        margin: EdgeInsets.only(right: 10), // 设置与上下容器的间距
                      ),
                      Container(
                        width: 100,
                        height: 100,
                        color: Colors.purple,
                        margin: EdgeInsets.only(right: 10), // 设置与上下容器的间距
                      ),
                      Container(
                        width: 100,
                        height: 100,
                        color: Colors.purple,
                        margin: EdgeInsets.only(right: 10), // 设置与上下容器的间距
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
