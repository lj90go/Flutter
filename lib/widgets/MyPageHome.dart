import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MyPagehome extends StatefulWidget
{

  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _MainPageState();
  }

}
class _MainPageState extends State<MyPagehome> {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      title: "FlutterMaterial",
      home: Scaffold(
        appBar: AppBar(
          title: const Text("头部区域"),
        ),
        body: const Center(
          child: const Text("内容区域"),
        ),
        bottomNavigationBar: Container(
          height: 80,
          alignment: Alignment.center,
          child: const Text("底部区域"),
        ),
      ),
    );
  }

}
