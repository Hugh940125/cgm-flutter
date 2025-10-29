import 'package:aidex_flutter/presentation/pages/home/home_page.dart';
import 'package:aidex_flutter/presentation/pages/ir/camera_page.dart';
import 'package:aidex_flutter/presentation/pages/ir/ir_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

final GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey =
    GlobalKey<ScaffoldMessengerState>();

void main() {
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent, // 透明背景
      statusBarIconBrightness: Brightness.light, // 状态栏图标变白
    ),
  );
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]).then((
    _,
  ) {
    runApp(const MyApp());
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      scaffoldMessengerKey: scaffoldMessengerKey,
      initialRoute: '/',
      routes: {
        '/': (context) => CurvedBottomBar(),
        '/irPage': (context) => IRPage(),
        '/cameraPage': (context) => CustomCameraScreen(),
        '/homePage': (context) => HomePage(),
      },
    );
  }
}

class CurvedBottomBar extends StatefulWidget {
  const CurvedBottomBar({super.key});

  @override
  CurvedBottomBarState createState() => CurvedBottomBarState();
}

class CurvedBottomBarState extends State<CurvedBottomBar> {
  int _currentIndex = 0;

  final _pages = const [
    // Center(child: Text('🏠 Home')),
    // Center(child: Text('🧭 Discovery')),
    Center(child: HomePage()),
    // Center(child: Text('💬 Message')),
    // Center(child: Text('👤 Profile')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true, // 让底部bar半透明区域可以渲染在body之上
      body: _pages[_currentIndex],
      bottomNavigationBar: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          // 背景：自定义蓝色弧形
          CustomPaint(
            size: const Size(double.infinity, 60),
            painter: BottomNavPainter(),
          ),
          // 图标栏
          SizedBox(
            height: 60,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                // _buildTab(Icons.home, "TAB1", 0),
                // _buildTab(Icons.map, "TAB2", 1),
                _buildTab(Icons.add, "事件记录", 0),
                // _buildTab(Icons.message, "TAB3", 3),
                // _buildTab(Icons.person, "TAB4", 4),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabIcon(IconData icon, String label, int index) {
    if (index == 2) {
      return Transform.translate(
        offset: const Offset(0, -12),
        child: Transform.scale(
          scale: 1.8,
          child: Icon(
            Icons.add_circle,
            color: _currentIndex == index ? Colors.white : Colors.white70,
            size: 24,
          ),
        ),
      );
    } else {
      return Icon(
        icon,
        color: _currentIndex == index ? Colors.white : Colors.white70,
        size: 24,
      );
    }
  }

  Widget _buildTab(IconData icon, String label, int index) {
    final isActive = _currentIndex == index;
    return InkWell(
      onTap: () => setState(() => _currentIndex = index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildTabIcon(icon, label, index),
          Text(
            label,
            style: TextStyle(
              color: isActive ? Colors.white : Colors.white70,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class BottomNavPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.blue
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(0, 0);
    path.lineTo(size.width * 0.5 - 30, 0);

    path.quadraticBezierTo(
      size.width * 0.5,
      0, // -40 控制中间凸起的高度
      size.width * 0.5 + 30,
      0,
    );

    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
