import 'dart:ffi';

void main() {

  // Dart 基础语法学习示例

  // 变量声明
  String name = "Dart";
  int year = 2024;
  double pi = 3.14;
  num mth = 1.5;

  bool isAwesome = true;
  var dynamicVar = "可以是任意类型";
  const constVal = "常量";
  const vals = 1 ;
  final value = null;
  final time1 = year;
  String dateValue = "year${year}";
  print(dateValue);
  final times = DateTime.now();
  print("print \$");
  print (r"print \\\$");
  // 空安全 (Null Safety)
  String? nullableName; // 可为空
  String nonNullable = "必须有值";
  String msg = "这是一个消息";
  String? nullMsg = "这是一个可为空的消息"; // 可为空
  print(nullMsg);
  String greetings = "Hello,$name!";
  String multS = """
    这是一个多行字符串
    包含了 $name
  """;
  
print(  multS);
  // 字符串操作
  String greeting = """
    这是多行字符串
    用于学习 Dart
  """;

  // 列表 (List)
  List<String> fruits = ["苹果", "香蕉", "橙子"];
  fruits.add("葡萄");
  List students = ["zhang san","li si","wang wu"];
  students.add(1);
  // 优化排序：支持混合类型列表，统一转为字符串进行比较
  students.sort((a, b) => a.toString().compareTo(b.toString()));
  students.sort((pre, last) {
    return pre.toString().compareTo(last.toString());
  });
  students.sort((pre,last){
    return pre.toString().compareTo(last.toString());
  });
  students.every((item){
    return item.toString().startsWith("pattern");
  });
  // 筛选出所有非字符串元素（过滤掉字符串）
  var nonStringStudents = students.where((item) => item is  String).toList();
  print("筛选后的非字符串元素: $nonStringStudents");
  var newStudents = students.where((item){
    return false;
  });
  students.addAll(["any","time"]);
  students.forEach((stu){
    print(stu);
  });
  
  // 映射 (Map)
  Map<String, int> scores = {
    "数学": 95,
    "英语": 88,
    "物理": 92,
  };
  Map valueMap = {
    "name1":"jia huo",
    "name2":"friend",
    "number":6
  };

  valueMap.addAll({"year":year});
  valueMap.remove("number");
  valueMap.forEach((key,value){
    print("$key:$value");
  });
  var valDy = "11";
  dynamic free = "string";
  free = 1;
  dynamic freeNew = 1;
  // 集合 (Set)
  Set<int> uniqueNumbers = {1, 2, 3, 2, 1};

  // 控制流
  if (year >= 2024) {
    print("欢迎学习 Dart $year");
  } else {
    print("年份不对哦");
  }

  for (var fruit in fruits) {
    print("水果: $fruit");
  }

  // 函数
  int add(int a, int b) => a + b;
  print("求和: ${add(3, 5)}");

  // 可选参数
  void introduce(String name, [String? title]) {
    print(title != null ? "$title $name" : name);
  }

  // 命名参数
  void createUser({required String name, int age = 18}) {
    print("用户: $name, 年龄: $age");
  }

  // 调用函数
  introduce("张三", "工程师");
  createUser(name: "李四", age: 25);
  print("hello dart");

  String? userName ;
  userName?.startsWith("1");
  userName = userName??"hello";
  print(userName);
  userName!.startsWith("pattern");
  int num1 = 10;
  double num2 = 12.5;
  num num3 = 2.5;
  print(num2~/num3);
  print(num1==num3);
  var swt = "1";
  switch(swt) {
    case 1:
      break;
    case "1":
      print("num is 1");
      break;
    case "2":
      print("num is 2");
      break;
      default:
        print("num is defaule");
        break;
  }
  int plus(int a,int b) {
    return a + b;
  }
  int plusSimple(int a, int b) => a + b;
  Function test = () {
    print("function test");
  };
  func() => print("function");
  Person person = Person(18,"student");
  person.printPerson();
  person = Person.withAge(16, "");
  Parent parent = Parent(18, "name");
  Child child = Child(18, "child");
  child.study();
  Future f = Future((){
    return "Future";
  });
  f.then((value) {
    print(value);
  });
}

int plusNum(int a, int b) {
  return a + b;
}
class Person {
  // Dart 支持多个构造函数，通过命名构造函数实现
  // 命名构造函数：创建一个空的 Person 对象
  Person.empty() {
    name = "";
    age = 0;
  }

  // 命名构造函数：从 Map 数据创建 Person
  Person.fromMap(Map<String, dynamic> map) {
    name = map['name'] ?? '';
    age = map['age'] ?? 0;
  }

  // 命名构造函数：只设置姓名
  Person.withName(this.name) {
    age = 0;
  }

  // 命名构造函数：只设置年龄
  Person.withAge(this.age, this.name);
  var name = "";
  var age;
  var _sex = "girl";
  Person(int age,String name) {
    this.age = age;
    this.name = name;
  }
  void printPerson() {
    print("name:$name,age:$age");
  }
}

class Parent {
  String? name;
  int? age;
  Parent(this.age,this.name);
  void study() {
    print("parent study:$age,$name");
  }
}
class Child extends Parent {
  Child(super.age, super.name);
  @override
  void study() {
    // TODO: implement study
    super.study();
    print("child study");
  }
}
class PayBase {
  void pay() {
    print("基础支付");
  }
}
class WechatPay extends PayBase {
  @override
  void pay() {
    // TODO: implement pay
   print("微信支付");
  }
}

class AliPay extends PayBase {
  @override
  void pay() {
    // TODO: implement pay
    print("支付宝支付");
  }
}

abstract class PayAbBase {
  var name = "base";
  void pay();
}
class WPay implements PayAbBase {
  @override
  void pay() {
    // TODO: implement pay
  }

  @override
  String name = "wPay";

}
interface class PayIfBase {
  var name  = "base";
  void pay(){}
}
class Ali implements PayIfBase {
  @override
  void pay() {
    // TODO: implement pay
  }

  @override
  String name = "AliPay";

}
// Mixin（混入）是 Dart 中实现代码复用的机制，类似于多继承，但比继承更灵活
// 使用 mixin 关键字定义一个混入类，它不能被实例化
// 使用 with 关键字将 mixin 的功能混入到类中

// 第一个 Mixin：提供唱歌能力
// 演示多个mixin包含相同方法时的执行逻辑
// Dart 中 mixin 方法的查找顺序：从右到左（最后一个 with 的 mixin 优先级最高）

// 第一个 Mixin：提供唱歌能力


mixin SingingMixin {
  void sing(String songName) {
    print("🎵 正在演唱: $songName");
  }
}

// 第二个 Mixin：提供跳舞能力
mixin DancingMixin {
  void dance(String danceType) {
    print("💃 正在跳: $danceType");
  }
}

// 第三个 Mixin：提供表演能力（同时继承自其他 mixin）
mixin PerformingMixin on SingingMixin, DancingMixin {
  void perform(String songName, String danceType) {
    print("🎭 开始表演！");
    sing(songName);
    dance(danceType);
    print("🎭 表演结束！");
  }
}

// 第四个 Mixin：提供语言能力
mixin LanguageMixin {
  void speak(String language) {
    print("🗣️ 会说: $language");
  }
}

// 使用 with 关键字混入多个 mixin
// Performer 类同时拥有唱歌、跳舞、表演和语言能力
class Performer with SingingMixin, DancingMixin, PerformingMixin, LanguageMixin {
  final String name;
  Performer(this.name);

  void introduce() {
    print("我是表演者 $name");
  }
}

// 仅使用部分 mixin 的类
class Singer with SingingMixin, LanguageMixin {
  final String name;
  Singer(this.name);

  void introduce() {
    print("我是歌手 $name");
  }
}

// 演示 Mixin 的使用
void demoMixins() {
  print("===== Mixin 演示 =====");
  print("");

  // 创建表演者对象，拥有所有 mixin 的功能
  final performer = Performer("小明");
  performer.introduce();
  performer.sing("稻香");           // 来自 SingingMixin
  performer.dance("街舞");           // 来自 DancingMixin
  performer.perform("七里香", "芭蕾舞"); // 来自 PerformingMixin（依赖前两个 mixin）
  performer.speak("中文");          // 来自 LanguageMixin

  print("");

  // 创建歌手对象，只有唱歌和语言能力
  final singer = Singer("小红");
  singer.introduce();
  singer.sing("夜曲");              // 来自 SingingMixin
  singer.speak("英文");             // 来自 LanguageMixin
  // singer.dance("街舞");           // ❌ 错误：Singer 没有混入 DancingMixin
}
// End of Selection

mixin Base {
  void song(String name) {
    print("$name,在唱歌");
  }
}
class Student with Base{
  String? name;
  int? age;
  Student(this.name,this.age);

}
class Teacher with Base{
  String? name;
  int? age;
  Teacher(this.name,this.age);
  void vectorFun() {
    func<String>("value");
  }
  void func<T>(T value) {
    print(value);
  }
}