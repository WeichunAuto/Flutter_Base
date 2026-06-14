import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MainPage());
}

// 第一个类：公有对外
class MainPage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    print("组件创建阶段-执行顺序1: createState阶段执行");
    return _MainPageState();
  }
}

// 第二个类：私有内部类，负责管理数据，处理业务逻辑，并且渲染视图；
class _MainPageState extends State {
  // 仅执行一次，一般做获取数据的处理
  @override
  void initState() {
    print("组件创建阶段-执行顺序2: initState阶段执行");
    super.initState();
  }

  // 当所依赖的 inheritedWidget 更新时调用，可能调用多次
  @override
  void didChangeDependencies() {
    print("组件创建阶段-执行顺序3: didChangeDependencies阶段执行");
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    print("组件创建阶段-执行顺序4: 视图渲染阶段执行。");
    return MaterialApp(
      title: "这是我自定义的-有状态组件",
      theme: ThemeData(scaffoldBackgroundColor: Colors.amber),
      home: Scaffold(
        appBar: AppBar(title: Text("头部区域")),
        body: Container(
          child: Center(
            // child: GestureDetector(
            //   onTap: () {
            //     print("点击了中部区域");
            //   },
            //   onDoubleTap: () {
            //     print("双击了中部区域");
            //   },
            //   onLongPress: () {
            //     print("长按了这个区域");
            //   },
            //   child: Text("这是中部区域"),
            // ),
            // 还有其他按钮如：ElevatedButton, TextButton, OutlineButton, FloatingButton, FloatingActionButton, IconButton 等。
            child: ElevatedButton(
              onPressed: () {
                print("按钮被点击了");
              },
              child: Text("这是一个按钮"),
            ),
          ),
        ),
        bottomNavigationBar: Container(
          height: 80,
          child: Center(child: Text("这是底部")),
        ),
      ),
    );
  }

  @override
  void didUpdateWidget(covariant StatefulWidget oldWidget) {
    print("组件更新阶段执行！");
    super.didUpdateWidget(oldWidget);
  }

  @override
  void deactivate() {
    print("组件销毁阶段执行：当State对象从树中暂时移除时调用。");
    super.deactivate();
  }

  @override
  void dispose() {
    print("组件销毁阶段执行：当State对象被永久移除时调用，释放资源，仅执行一次。");
    super.dispose();
  }
}
