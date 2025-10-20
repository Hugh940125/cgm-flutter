import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _CustomBottomBarDemoState();
}

class _CustomBottomBarDemoState extends State<MyHomePage> {
  int _currentIndex = 0;

  final _pages = const [
    Center(child: Text('🏠 首页')),
    Center(child: Text('🔍 发现')),
    Center(child: Text('➕ 发布')),
    Center(child: Text('💬 消息')),
    Center(child: Text('👤 我的')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true, // 🔹 允许 body 延伸到底部（防止被底栏遮挡）
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        shape: const CircleBorder(),
        onPressed: () {
          setState(() => _currentIndex = 2);
        },
        child: const Icon(Icons.add, size: 32),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked, // 🔹 居中停靠
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(), // 🔹 自动生成圆弧缺口
        notchMargin: 2, // 🔹 弧线与按钮间距
        elevation: 2,
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildTabItem(icon: Icons.home, index: 0, label: '首页'),
              _buildTabItem(icon: Icons.search, index: 1, label: '发现'),
              const SizedBox(width: 48), // 中间空出给 FAB
              _buildTabItem(icon: Icons.message, index: 3, label: '消息'),
              _buildTabItem(icon: Icons.person, index: 4, label: '我的'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabItem({required IconData icon, required int index, required String label}) {
    final selected = index == _currentIndex;
    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: selected ? Colors.blue : Colors.grey),
          Text(label,
              style: TextStyle(
                color: selected ? Colors.blue : Colors.grey,
                fontSize: 12,
              )),
        ],
      ),
    );
  }
}
