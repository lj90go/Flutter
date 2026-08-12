import 'dart:nativewrappers/_internal/vm/lib/internal_patch.dart';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';

void main() {
  runApp(const MainPView());
  // Dio().get("https://geek.itheima.net/v1_0/channels")
  //     .then((res){
  //       print("url response");
  //       print(res);
  // }).catchError((error){
  //   print("request error");
  //   print(error);
  // });
}
class DioUtils {
  final Dio _dio = Dio();
  DioUtils() {
    // _dio.options.baseUrl = "https://geek.itheima.net/v1_0/";
    // _dio.options.connectTimeout = Duration(seconds: 10);
    // _dio.options.sendTimeout = Duration(seconds: 10);
    // _dio.options.receiveTimeout = Duration(seconds: 10);
    _dio.options
      ..baseUrl = "https://geek.itheima.net/v1_0/"
      ..receiveTimeout = Duration(seconds: 10)
      ..sendTimeout = Duration(seconds: 10)
      ..connectTimeout = Duration(seconds: 10);
    _addInterceptor();
  }
  void _addInterceptor() {
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (context,handler) {
        handler.next(context);
      },
      onResponse: (context,handler) {

      },
      onError: (context,handler){}
    ));

  }
  Future<Response<dynamic>> get(String url,{Map<String,dynamic>? params}) {
    return _dio.get(url,queryParameters: params);
  }
}
class MainPView extends StatelessWidget {
  const MainPView({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body:Container(
          alignment: Alignment.center,
          child: Column(
            children: [
              Text("父组件")
            ],
          ),
        )
        ,),
    );
  }
}

class PageViewPage extends StatefulWidget {
  const PageViewPage({super.key});

  @override
  State<PageViewPage> createState() => _PageViewPageState();
}

class _PageViewPageState extends State<PageViewPage> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("轮播图"),),
        body: Container(),
      ),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  TextEditingController _editingController = TextEditingController();
  TextEditingController _pwdController = TextEditingController();
  PageController _pageController = PageController();
  int _currentIndex = 0;

  @override
  void dispose() {
    // TODO: implement dispose
    _pwdController.dispose();
    _editingController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title:  Text("登陆页面",)),
        body:CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Container(
                color: Colors.blue,
                alignment: Alignment.center,
                height: 200,
                child: Stack(

                  children: [
                    PageView.builder(
                        itemCount: 10,
                        controller:_pageController ,
                        onPageChanged: (int index){
                          _currentIndex = index;
                          setState(() {

                          });
                        },
                        itemBuilder: (BuildContext context,int index){
                          return Container(
                            alignment: Alignment.center,
                            child: Text("轮播图${index+1}",
                              style: TextStyle(color: Colors.white, fontSize: 30),),
                          );
                        }),
                    Positioned(
                      height: 40,
                      left: 0,
                      right: 0, bottom: 0,
                        child: Container(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(10, (index){
                          return GestureDetector(
                            onTap: (){
                              _pageController.jumpToPage(index);
                              _currentIndex = index;
                              setState(() {

                              });
                            },
                            child: Container(
                              margin: EdgeInsets.only(left: 10),
                              width: 10,
                              height: 10,
                              decoration: BoxDecoration(
                                color: _currentIndex == index? Colors.red:Colors.white,
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                          );
                        }),
                      ),
                    ))
                  ],
                )
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(height: 10,),
            ),
            SliverPersistentHeader(delegate: _StickyCategory(),pinned: true,),
            SliverToBoxAdapter(
              child: SizedBox(height: 10,),
            ),
            SliverList.separated(
              itemCount: 100,
                itemBuilder: (BuildContext context,int index){
                return Container(
                  height: 100,
                  color: Colors.blue,
                  alignment: Alignment.center,
                  child: Text("列表项${index+1}",
                  style: TextStyle(color:Colors.white),),
                );

            } , separatorBuilder: (BuildContext context , int index){
              return Container(
                child: SizedBox(height: 10,),
              );
            })
          ],
        ),
      ),
    );
  }
}
class _StickyCategory extends SliverPersistentHeaderDelegate {
  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    // TODO: implement build
    return Container(
      color: Colors.white,
      child: ListView.builder(itemBuilder: (BuildContext context, int index){
        return Container(
          height: 60,
          width: 60,
          color: Colors.blue,
          alignment: Alignment.center,
          margin: EdgeInsets.only(right: 20),
          child: Text("分类:${index+1}",style: TextStyle(color:Colors.white),),
        );
      },itemCount: 30,scrollDirection: Axis.horizontal,
      ),
    );
  }

  @override
  // TODO: implement maxExtent
  double get maxExtent => 60;

  @override
  // TODO: implement minExtent
  double get minExtent => 60;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    // TODO: implement shouldRebuild
    return false;
  }

}


List<Widget> getList() {
  return List.generate(10, (index){
    return Container(
      width: 200,
        height: 200,
      color:Colors.red
    );
  });
}
class WrapWidget extends StatelessWidget {
  const WrapWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Stack(
          alignment: AlignmentDirectional.center,
          children: [
            Container(
              width: 450,
              height: 400,
              color: Colors.red,
            ),Container(
              width: 350,
              height: 200,
              child: Image.network("https://codex.theopenclaw.cn/assets/AionClaw-CXaC12F4.png",
              width: 100,height: 100,),
              color: Colors.blue,
            ),Container(
              width: 250,
              height: 100,
              color: Colors.grey,
              child: Image.asset(
                "lib/images/screen.png",
                width: 100,
                height: 100,
                fit: BoxFit.fill,
              ),
            ),Container(
              width: 150,
              height: 50,
              alignment: AlignmentGeometry.center,
              child: Text(
                "Hello,Flutter",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.white,
                  fontWeight: FontWeight(200),

                ),
              ),
              color: Colors.amber,
            )
          ],
        ),
      ),
    );
  }
}

class FlexWidget extends StatelessWidget {
  const FlexWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Container(
          color: Colors.orange,
          child: Flex(direction: Axis.horizontal,
            children: [
              Expanded(
                flex: 2,
                  child: Container(
                  color: Colors.red,
                    height: 100,
              )
              ),
              Expanded(
                  flex: 1,
                  child: Container(
                    color: Colors.blue,
                    height: 100,
                  )
              ),
              Flexible(
                fit: FlexFit.tight,
                  child: Container(
                color: Colors.grey,
                height: 100,
              ))
            ],
          ),
        ),
      ),
    );
  }
}

class ColumnPage extends StatelessWidget {
  const ColumnPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("Column")),
        body:
        Container(
          width: double.infinity,
          height: double.infinity,
          color: Colors.orange,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
              Container(
                width: 80,
                height: 100,
                color: Colors.blue,
              ),
              Container(
                width: 80,
                height: 100,
                color: Colors.blue,
              ),
              Container(
                width: double.infinity,
                height: 100,
                color: Colors.blue,
                child:Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      width: 80,
                      height: 100,
                      color: Colors.red,
                    ),
                    Container(
                      width: 80,
                      height: 100,
                      color: Colors.red,
                    ),
                    Container(
                      width: 80,
                      height: 100,
                      color: Colors.red,
                    )
                  ],
                )
              ),
            ],


        ),
        ),
      ),
    );
  }
}

class MainPage3 extends StatelessWidget {
  const MainPage3({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("Center实例"),),
        body: Center(
          child: Container(
            width: 100,height: 100,
              decoration: BoxDecoration(color: Colors.blue),
            child: Center(
              child: Text("居中内容",style: TextStyle(color:
              Colors.white,fontSize: 20),),
            ),
          ),
        ),
      ),
    );
  }
}

class MainPage2 extends StatelessWidget {
  const MainPage2({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Container(
          margin: EdgeInsets.all(20),
          alignment: Alignment.center,
          width: 200,
          height: 200,
          transform: Matrix4.rotationZ(0.05),
          decoration: BoxDecoration(
            color: Colors.blue,
            border: Border.all(width: 3,color: Colors.amber),
            borderRadius: BorderRadius.circular(15)
          ),
          child: Text("Hello Container",
            style: TextStyle(color: Colors.white,
            fontSize: 20),
          ),
        ),
      ),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int count = 0;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Row(
          children: [
            TextButton(onPressed: (){
              setState(() {
                count -= 1;
              });
            }, child: Text("减")),
            Text(count.toString()),
            TextButton(onPressed: (){
              setState(() {
                count += 1;
              });
            }, child: Text("加"))
          ],
        ),
      ),
    );
  }
}

