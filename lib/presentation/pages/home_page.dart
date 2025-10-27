import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:io';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  HomePageState createState() => HomePageState();
}

class HomePageState extends State<HomePage> {
  XFile? _selectedImage;
  String? _imagePath;
  final ImagePicker _picker = ImagePicker();

  // 检查权限状态
  Future<bool> _checkPermission(Permission permission) async {
    final status = await permission.status;
    return status.isGranted;
  }

  // 请求权限
  Future<bool> _requestPermission(Permission permission) async {
    final status = await permission.request();
    return status.isGranted;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_selectedImage != null)
              Container(
                width: 200,
                height: 200,
                margin: const EdgeInsets.only(bottom: 5),
                // decoration: BoxDecoration(
                //   border: Border.all(color: Colors.grey),
                //   borderRadius: BorderRadius.circular(10),
                // ),
                child: Image.file(
                  File(_selectedImage!.path),
                  width: 200,
                  height: 200,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.error,
                      color: Colors.red,
                      size: 50,
                    );
                  },
                ),
              )
            else
              Container(
                width: 200,
                height: 200,
                margin: const EdgeInsets.only(bottom: 5),
                // decoration: BoxDecoration(
                //   border: Border.all(color: Colors.grey),
                //   borderRadius: BorderRadius.circular(10),
                // ),
                child: const Icon(
                  Icons.image,
                  size: 200,
                  color: Colors.grey,
                ),
              ),

            ElevatedButton(
              onPressed: _showImagePickerDialog,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 5),
                textStyle: const TextStyle(fontSize: 18),
              ),
              child: const Text('添加图片'),
            ),

            if (_imagePath != null)
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  '已选择: $_imagePath',
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                  textAlign: TextAlign.start,
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _showImagePickerDialog() {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('拍照'),
                onTap: () {
                  Navigator.of(context).pop();
                  _takePhoto();
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('从相册选择'),
                onTap: () {
                  Navigator.of(context).pop();
                  _pickImageFromGallery();
                },
              ),
              ListTile(
                leading: const Icon(Icons.cancel),
                title: const Text('取消'),
                onTap: () {
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // 修改后的拍照方法
  Future<void> _takePhoto() async {
    try {
      // 检查是否已有权限
      bool hasPermission = await _checkPermission(Permission.camera);

      if (!hasPermission) {
        // 请求权限
        hasPermission = await _requestPermission(Permission.camera);
      }

      if (hasPermission) {
        final XFile? image = await _picker.pickImage(
          source: ImageSource.camera,
          maxWidth: 1800,
          maxHeight: 1800,
          imageQuality: 90,
        );

        if (image != null) {
          setState(() {
            _selectedImage = image;
            _imagePath = image.path;
          });
          _showSnackBar('照片拍摄成功');
        }
      } else {
        _showSnackBar('需要相机权限才能拍照');
        _openAppSettings();
      }
    } catch (e) {
      print('拍照错误: $e');
      _showSnackBar('拍照失败: $e');
    }
  }

  // 修改后的相册选择方法
  Future<void> _pickImageFromGallery() async {
    try {
      // 在 Android 上使用 storage，在 iOS 上使用 photos
      Permission permission;
      if (Platform.isAndroid) {
        if (await Permission.storage.isGranted) {
          permission = Permission.storage;
        } else {
          permission = Permission.photos;
        }
      } else {
        permission = Permission.photos;
      }

      bool hasPermission = await _checkPermission(permission);

      if (!hasPermission) {
        hasPermission = await _requestPermission(permission);
      }

      if (hasPermission) {
        final XFile? image = await _picker.pickImage(
          source: ImageSource.gallery,
          maxWidth: 1800,
          maxHeight: 1800,
          imageQuality: 90,
        );

        if (image != null) {
          setState(() {
            _selectedImage = image;
            _imagePath = image.path;
          });
          _showSnackBar('图片选择成功');
        }
      } else {
        _showSnackBar('需要存储权限才能选择图片');
        _openAppSettings();
      }
    } catch (e) {
      print('选择图片错误: $e');
      _showSnackBar('选择图片失败: $e');
    }
  }

  void _openAppSettings() {
    openAppSettings().catchError((e) {
      print('打开设置失败: $e');
    });
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}