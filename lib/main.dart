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
      initialRoute: "/goodsList",
      routes: {"/goodsList": (context) => GoodsList()}, // 登录页 和 购物车列表页 不在路由表里
      // 所有如果没有匹配到路由列表，则会进入这个回调函数
      onGenerateRoute: (settings) {
        print(settings.name);
        if (settings.name == "/cartList") {
          int loginStatus = 1;
          bool isLogin = loginStatus == 1 ? true : false;

          // 如果已登录，则进入购物车列表页
          if (isLogin) {
            return MaterialPageRoute(builder: (context) => CartList());

            // 如果未登录，则进入登录页
          } else {
            return MaterialPageRoute(builder: (context) => LoginPage());
          }
        }
      },

      // 如果既没有在路由列表中匹配到，也没有在 onGenerateRoute 处理，则进入这个回调函数。
      // 通常用来处理 404 页面，通过 settings.name 也可以返回不同的 404 页面。
      onUnknownRoute: (settings) =>
          MaterialPageRoute(builder: (context) => NotFound()),
    );
  }
}

// 商品列表页
class GoodsList extends StatefulWidget {
  const GoodsList({super.key});

  @override
  State<GoodsList> createState() => _GoodsListState();
}

class _GoodsListState extends State<GoodsList> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("商品列表页")),
      body: Center(
        child: TextButton(
          onPressed: () {
            Navigator.pushNamed(context, "/cartList");
            // Navigator.pushNamed(context, "/asdfba"); // 未知路由，进入404
          },
          child: Text("进入购物车列表页"),
        ),
      ),
    );
  }
}

// 购物车列表页
class CartList extends StatefulWidget {
  const CartList({super.key});

  @override
  State<CartList> createState() => _CartListState();
}

class _CartListState extends State<CartList> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("购物车列表页")),
      body: Center(
        child: TextButton(
          onPressed: () {
            Navigator.pushNamed(context, "/goPay");
          },
          child: Text("去支付"),
        ),
      ),
    );
  }
}

// 登录页
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("登录页")),
      body: Center(
        child: TextButton(
          onPressed: () {
            Navigator.pushNamed(context, "/goLosin");
          },
          child: Text("去登录"),
        ),
      ),
    );
  }
}

// 404 页面
class NotFound extends StatelessWidget {
  const NotFound({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text("这是404页面"));
  }
}
