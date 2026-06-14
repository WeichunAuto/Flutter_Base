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
        appBar: AppBar(title: Text("Images 组件")),
        body: Container(
          width: 400,
          height: double.infinity, // 高度铺满屏幕
          decoration: BoxDecoration(color: Colors.amber),
          alignment: Alignment.center,
          child: Column(
            children: [
              Image.asset(
                "lib/images/fishing.jpg",
                width: 200,
                height: 200,
                // fit: BoxFit.contain, // 默认的适配类型
                fit: BoxFit.cover, // 按比例缩放居中显示在容器中
                // fit: BoxFit.fill, // 拉伸填充, 图片会变形
                // fit: BoxFit.fitHeight, //适配高度
                // fit: BoxFit.fitWidth, // 适配宽度
              ),
              Image.network(
                "https://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/meituan/1.jpg", // 这里可能会有CORS的跨域问题，取决于服务器端的设置
                width: 200,
                height: 200,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
