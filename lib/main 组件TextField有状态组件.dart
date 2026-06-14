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
  TextEditingController _usernameController = TextEditingController(); // 用户名控制器
  TextEditingController _pwdController = TextEditingController(); // 密码控制器

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("TextField 组件")),
        body: Container(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              TextField(
                controller: _usernameController, // 关联控制器
                onChanged: (value) => {
                  //输入框的 onChange() 事件
                  print("account: ${value}"),
                },
                onSubmitted: (value) =>
                    print("提交后的account: ${value}"), // 这个表单键盘回车调用的事件
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.only(left: 20), // 文本内容的左侧内边距
                  hintText: "请输入账号",
                  fillColor: const Color.fromARGB(255, 253, 245, 217),
                  filled: true,
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none, // 不显示边框
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
              SizedBox(height: 10),
              TextField(
                controller: _pwdController, // 关联控制器

                obscureText: true, //不显示实际输入内容，用来做密码框展示
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.only(left: 20), // 文本内容的左侧内边距
                  hintText: "请输入密码",
                  fillColor: const Color.fromARGB(255, 253, 245, 217),
                  filled: true,
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none, // 不显示边框
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Container(
                height: 50,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: TextButton(
                  onPressed: () {
                    print(
                      "用户名为：${_usernameController.text}, 密码为：${_pwdController.text}",
                    );
                  },
                  child: Text("登录", style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
