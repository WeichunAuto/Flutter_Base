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
  List<String> _dishNameList = ["鱼香肉丝", "麻婆豆腐", "小炒肉", "咖喱鸡肉", "凉拌黄瓜", "红烧肉"];
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("父传子组件")),
        body: Column(
          children: [
            SectionChild(title: "菜单名如下"),
            SizedBox(height: 10),
            // 这里必须要用 Expanded 包裹，因为Column组件是无限高度的，而 GridView是一个可滚动组件，它必须知道：自身所在容器的高度。
            Expanded(child: DishBoxChild(dishNameList: _dishNameList)),
          ],
        ),
      ),
    );
  }
}

// 无状态的子组件
class DishBoxChild extends StatelessWidget {
  final List<String>
  _dishNameList; // 定义从父组件接收值的属性，必须使用 final 关键字，从父组件传过来的值不能随意更改。？ 表示运行为空
  const DishBoxChild({required this._dishNameList, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.amberAccent,
      alignment: Alignment.center,
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 200, // 子项目的最大宽度
          mainAxisSpacing: 10, // 主轴间距
          crossAxisSpacing: 20, // 交叉轴间距
          childAspectRatio: 2, // 子项目的 宽高比；默认值为1，即子项目形状为正方形
        ),

        itemCount: this._dishNameList.length,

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
              "${this._dishNameList[index]}",
              style: TextStyle(color: Colors.white),
            ),
          );
        },
      ),
    );
  }
}

// 有状态子组件
class SectionChild extends StatefulWidget {
  final String title; // 定义从父组件接收值的属性，必须使用 final 关键字，从父组件传过来的值不能随意更改
  const SectionChild({super.key, required this.title}); // required 表示该属性必填

  @override
  State<SectionChild> createState() => _SectionChildState();
}

class _SectionChildState extends State<SectionChild> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 50,
      alignment: Alignment.centerLeft,
      color: Colors.pinkAccent,
      child: Text(
        // 有状态子组件在对外的类接收属性，对内的类通过 widget 对象获取对应属性
        "我是有状态子组件：${widget.title}",
        style: TextStyle(fontSize: 22),
      ),
    );
  }
}
