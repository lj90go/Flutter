import 'package:flutter/material.dart';

class MyappWidget extends StatelessWidget
{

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

  const MyappWidget({super.key});
}