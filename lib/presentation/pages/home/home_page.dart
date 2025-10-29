import 'package:aidex_flutter/presentation/widgets/actionbar.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  HomePageState createState() => HomePageState();
}

class HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ActionBar(title: "事件记录", showBackButton: false),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              margin: const EdgeInsets.only(bottom: 5),
              child: ElevatedButton(
                onPressed: () => {Navigator.pushNamed(context, '/irPage')},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 5,
                  ),
                  textStyle: const TextStyle(fontSize: 18),
                ),
                child: const Text('图片识别'),
              ),
            ),
            Container(
              margin: const EdgeInsets.only(top: 5, bottom: 5),
              child: ElevatedButton(
                onPressed: () => {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 5,
                  ),
                  textStyle: const TextStyle(fontSize: 18),
                ),
                child: const Text('语音识别'),
              ),
            ),
            Container(
              margin: const EdgeInsets.only(top: 5),
              child: ElevatedButton(
                onPressed: () async => {
                  await Permission.camera.request().then(
                    (value) => {
                      if (value.isGranted && context.mounted)
                        {Navigator.pushNamed(context, '/cameraPage')},
                    },
                  ),
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 5,
                  ),
                  textStyle: const TextStyle(fontSize: 18),
                ),
                child: const Text('自定义相机'),
              ),
            ),
            // TypewriterText(
            //   text: '欢迎使用AI助手，我可以帮您解答各种问题...欢迎使用AI助手，我可以帮您解答各种问题...欢迎使用AI助手，我可以帮您解答各种问题...欢迎使用AI助手，我可以帮您解答各种问题...欢迎使用AI助手，我可以帮您解答各种问题...欢迎使用AI助手，我可以帮您解答各种问题...欢迎使用AI助手，我可以帮您解答各种问题...',
            //   typeSpeed: const Duration(milliseconds: 30),
            //   style: const TextStyle(fontSize: 18),
            // ),
          ],
        ),
      ),
    );
  }
}
