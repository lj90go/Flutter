import 'dart:async';

// 模拟耗时异步任务
Future<String> fetchUserData() async {
  await Future.delayed(Duration(seconds: 1));
  return '用户数据';
}

Future<String> fetchOrders() async {
  await Future.delayed(Duration(seconds: 1));
  return '订单列表';
}

Future<String> fetchProducts() async {
  await Future.delayed(Duration(seconds: 1));
  return '商品列表';
}
Future<String> fetchLoginData() async {
  await Future.delayed(Duration(seconds: 1));
  return "数据信息";
}
// 1. 使用 async/await 避免套娃（推荐写法）
Future<void> way1AsyncAwait() async {
  try {
    String userData = await fetchUserData();
    String orders = await fetchOrders();
    String products = await fetchProducts();
    print('方式1-顺序执行: $userData, $orders, $products');
  } catch (e) {
    print('错误: $e');
  }
}

// 2. 使用 Future.wait 并行执行多个互不依赖的任务
Future<void> way2FutureWait() async {
  try {
    List<String> results = await Future.wait([
      fetchUserData(),
      fetchOrders(),
      fetchProducts(),
    ]);
    List<String> resultlss = await Future.wait([]);
    print('方式2-并行执行: ${results.join(', ')}');
  } catch (e) {
    print('错误: $e');
  }
}

// 3. 使用 async/await 处理有依赖关系的任务
Future<void> way3DependentTasks() async {
  try {
    // 先获取用户ID
    String userId = await fetchUserData();
    // 用用户ID获取订单
    String userOrders = await fetchOrders();
    print('方式3-依赖任务: $userId -> $userOrders');
  } catch (e) {
    print('错误: $e');
  }
}

// 4. 使用 Stream 和 Future 组合处理
void way4Stream() {
  Stream.fromFutures([
    fetchUserData(),
    fetchOrders(),
    fetchProducts(),
  ]).listen((result) {
    print('方式4-Stream接收: $result');
  }, onDone: () {
    print('方式4-全部完成');
  });
}

// 5. 使用 callback 链（不推荐，容易套娃）
void way5Callback() {
  fetchUserData().then((userData) {
    return fetchOrders().then((orders) {
      return fetchProducts().then((products) {
        print('方式5-callback套娃: $userData, $orders, $products');
      });
    });
  });
}

// 推荐做法：优先使用 async/await
Future<void> recommendedWay() async {
  // 并行执行互不依赖的任务
  final results = await Future.wait([
    fetchUserData(),
    fetchOrders(),
    fetchProducts(),
  ]);
  // results.asMap() 将 List 转换为 Map，键为元素索引，值为元素本身
  // 例如：['用户数据', '订单列表', '商品列表'].asMap() => {0: '用户数据', 1: '订单列表', 2: '商品列表'}
  // asMap().forEach((index, value) => ...) 可以同时遍历索引和对应的值
  // index 是元素在原始列表中的位置（从0开始），value 是该位置的元素值
  // 处理结果
  // 详细解释该写法（结合具体例子）：
  // 1. `results` 是 `Future.wait` 执行完成后返回的 `List<String>` 集合，例如此处实际值为：['用户数据', '订单列表', '商品列表']
  // 2. `results.asMap()`：将 `List` 转换为 `Map<int, String>`，键为元素在列表中的**索引（从0开始）**，值为元素本身，转换后的结果为：{0: '用户数据', 1: '订单列表', 2: '商品列表'}
  // 3. `Map.map((key, value) => ...)`：对 `Map` 进行**键值对转换**的方法，会遍历原 `Map` 的每一个键值对，通过传入的转换函数生成**新的键值对**，最终返回一个全新的 `Map`
  // 【举例】此处将原索引（0起始）转换为1起始的步骤编号，将值转换为带步骤标识的描述字符串，转换后的新Map为：{步骤1: 步骤1对应的数据: 用户数据, 步骤2: 步骤2对应的数据: 订单列表, 步骤3: 步骤3对应的数据: 商品列表}
  final transformedResults = results.asMap().map((index, value) => MapEntry('步骤${index + 1}', '步骤${index + 1}对应的数据: $value'));
  results.asMap().forEach((index, value) {
    print('结果${index + 1}: $value');
  });

  print('推荐方式完成: ${results.join(' | ')}');
}

void main() async {
  await way1AsyncAwait();
  await way2FutureWait();
  await way3DependentTasks();

  way4Stream();
  await Future.delayed(Duration(seconds: 2));

  way5Callback();
  await Future.delayed(Duration(seconds: 3));

  await recommendedWay();
}
