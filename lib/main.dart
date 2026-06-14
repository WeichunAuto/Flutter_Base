import 'package:dio/dio.dart';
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
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("子传父组件，通过回调函数")),
        body: Container(
          width: 300,
          height: 100,
          alignment: Alignment.center,
          child: TextButton(
            onPressed: () {
              Dio()
                  .get("https://geek.itheima.net/v1_0/channels")
                  .then((res) {
                    print(res);
                  })
                  .catchError((e) {});
            },
            child: Text("获取数据"),
          ),
        ),
      ),
    );
  }
}
