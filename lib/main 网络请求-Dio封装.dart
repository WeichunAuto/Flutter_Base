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
  List _list = []; // 用来接收网络请求数据

  @override
  void initState() {
    print("组件创建阶段-执行顺序2: initState阶段执行");
    super.initState();
    _getChannels(); // 获取频道数据
  }

  void _getChannels() async {
    DioUtils dioUtils = new DioUtils();
    Response<dynamic> result = await dioUtils.get("/channels");
    Map<String, dynamic> res = result.data as Map<String, dynamic>;
    List data = res["data"]["channels"] as List;

    // cast() 强制将 List 中的元素类型转换为 Map<String, dynamic>
    _list = data.cast<Map<String, dynamic>>();
    print(_list);
    setState(() {}); // 刷新视图
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("子传父组件，通过回调函数")),
        body: GridView.count(
          padding: EdgeInsets.all(10),
          crossAxisCount: 3,
          mainAxisSpacing: 10, // 主轴之间的间距
          crossAxisSpacing: 15, // 交叉轴之间的间距与
          children: List.generate(_list.length, (index) {
            return ChannelItem(item: _list[index]);
          }),
        ),
      ),
    );
  }
}

// 频道 Item 的无状态子组件
class ChannelItem extends StatelessWidget {
  final Map<String, dynamic> item;
  const ChannelItem({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      height: 100,
      alignment: Alignment.center,
      color: Colors.blueAccent,
      child: Text("${item["name"]}"),
    );
  }
}

class DioUtils {
  final Dio _dio = new Dio(); // 内部 Dio 实例对象

  DioUtils() {
    // 做些基本操作
    // 配置基础地址 和 超时时间
    // _dio.options.baseUrl = "https://geek.itheima.net/v1_0";
    // _dio.options.connectTimeout = Duration(seconds: 10); // 请求连接 超时时间
    // _dio.options.sendTimeout = Duration(seconds: 10); // 请求发送 超时时间
    // _dio.options.receiveTimeout = Duration(seconds: 10); // 请求接收 超时时间

    // 简写 同上：.. 连续赋值写法
    _dio.options
      ..baseUrl = "https://geek.itheima.net/v1_0"
      ..connectTimeout = Duration(seconds: 10)
      ..sendTimeout = Duration(seconds: 10)
      ..receiveTimeout = Duration(seconds: 10);

    // 拦截器
    _addInterceptor(); // 注册添加拦截器
  }

  void _addInterceptor() {
    _dio.interceptors.add(
      InterceptorsWrapper(
        // 请求拦截器
        onRequest: (requestOptions, handler) {
          handler.next(requestOptions); // 放行请求
          // handler.reject(error); // 拒绝请求
        },
        // 响应拦截器
        onResponse: (response, handler) {
          // 如果响应状态码 >= 200 && < 300 则成功放行, 否则失败
          if (response.statusCode! >= 200 && response.statusCode! < 300) {
            handler.next(response);
          } else {
            // 拦截响应，抛出异常
            handler.reject(
              DioException(requestOptions: response.requestOptions),
            );
          }
        },
        // 发生错误时的拦截器
        onError: (error, handler) {
          handler.reject(error); // 直接抛出异常
        },
      ),
    );
  }

  // 对外暴露的 get 方法
  Future<Response<dynamic>> get(String url, {Map<String, dynamic>? params}) {
    return _dio.get(url, queryParameters: params);
  }
}
