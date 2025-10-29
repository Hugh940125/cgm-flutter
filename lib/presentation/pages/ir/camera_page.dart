import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../common/entities/food_entities.dart';
import 'ir_result_page.dart';

class CustomCameraScreen extends StatefulWidget {
  @override
  _CustomCameraScreenState createState() => _CustomCameraScreenState();
}

class _CustomCameraScreenState extends State<CustomCameraScreen> {
  List<CameraDescription>? cameras;
  CameraController? _controller;
  bool _isLoading = true;
  String? _error;
  bool _isRecording = false;

  // 状态：跟踪是否已拍照/选择图片并显示照片预览
  XFile? _capturedImage;
  File? _selectedImage;
  bool _showPreview = false;

  // 新增状态：上传相关
  bool _isUploading = false;
  String? _uploadResult;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    try {
      // 请求相机权限
      await Permission.camera.request();

      // 获取可用相机列表
      cameras = await availableCameras();

      // 初始化相机控制器
      if (cameras != null && cameras!.isNotEmpty) {
        _controller = CameraController(cameras!.first, ResolutionPreset.medium);
        await _controller!.initialize();
      }

      setState(() {
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _error = '相机初始化失败: $e';
      });
    }
  }

  Future<void> _takePicture() async {
    if (_controller == null || !_controller!.value.isInitialized) {
      return;
    }

    try {
      setState(() {
        _isRecording = true;
      });

      final XFile picture = await _controller!.takePicture();

      setState(() {
        _isRecording = false;
        _capturedImage = picture;
        _selectedImage = null; // 清除可能存在的选择图片
        _showPreview = true; // 切换到照片预览模式
      });

      print('照片保存于: ${picture.path}');
    } catch (e) {
      setState(() {
        _isRecording = false;
      });
      print('拍照失败: $e');
    }
  }

  // 从相册选择图片
  Future<void> _pickImageFromGallery() async {
    try {
      // 请求相册权限
      await Permission.photos.request();

      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );

      if (image != null) {
        setState(() {
          _selectedImage = File(image.path);
          _capturedImage = null; // 清除可能存在的拍照图片
          _showPreview = true; // 切换到照片预览模式
        });

        print('选择的图片: ${image.path}');
      }
    } catch (e) {
      print('选择图片失败: $e');
      // 可以添加错误提示
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('选择图片失败: $e'), backgroundColor: Colors.red),
      );
    }
  }

  // 返回相机模式
  void _returnToCamera() {
    setState(() {
      _showPreview = false;
      _capturedImage = null;
      _selectedImage = null;
      _uploadResult = null;
    });
  }

  // 确认使用照片并模拟上传
  Future<void> _confirmPhoto() async {
    // 获取当前显示的图片路径
    String imagePath = _capturedImage?.path ?? _selectedImage?.path ?? '';

    if (imagePath.isEmpty) return;

    // 设置上传状态
    setState(() {
      _isUploading = true;
      _uploadResult = null;
    });

    try {
      // 模拟上传过程 - 替换为实际的上传逻辑
      await _simulateUpload(imagePath);

      // 上传成功
      setState(() {
        _isUploading = false;
        _uploadResult = 'success';
      });

      // 显示成功消息
      _showUploadResult(true);
    } catch (e) {
      // 上传失败
      setState(() {
        _isUploading = false;
        _uploadResult = 'error';
      });

      // 显示错误消息，并提供重试选项
      _showUploadResult(false, error: e.toString());
    }
  }

  // 模拟上传过程
  Future<void> _simulateUpload(String imagePath) async {
    // 模拟网络延迟
    await Future.delayed(Duration(seconds: 2));

    // 随机模拟成功或失败（在实际应用中移除这部分）
    // 为了演示重试功能，我们让前两次尝试都失败，第三次成功

    // 模拟实际上传逻辑
    print('开始上传图片: $imagePath');
    // 这里替换为实际的上传代码
    // await yourUploadFunction(File(imagePath));

    print('图片上传完成');
  }

  // 显示上传结果
  void _showUploadResult(bool success, {String? error}) {
    String title = success ? '上传成功' : '上传失败';
    String content = success ? '您的照片已成功上传' : '上传失败: $error\n\n是否要重新尝试上传？';

    showDialog(
      context: context,
      barrierDismissible: success, // 失败时不允许点击外部关闭
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(content),
          actions: success
              ? [
                  TextButton(
                    onPressed: () {
                      FoodEntity chickenSalad = FoodEntity(
                        name: "鸡胸肉沙拉",
                        weight: 350.0,
                        // 总重量350克
                        calories: 280.5,
                        // 总热量280.5大卡
                        protein: 35.2,
                        // 总蛋白质35.2克
                        fat: 8.5,
                        // 总脂肪8.5克
                        carb: 12.3,
                        // 总碳水12.3克
                        ingredients: [
                          FoodIngredientEntity(
                            name: "鸡胸肉",
                            weight: 150.0,
                            // 150克鸡胸肉
                            calories: 165.0,
                            // 165大卡
                            protein: 31.0,
                            // 31克蛋白质
                            fat: 3.6,
                            // 3.6克脂肪
                            carb: 0.0, // 0克碳水
                          ),
                          FoodIngredientEntity(
                            name: "生菜",
                            weight: 100.0,
                            // 100克生菜
                            calories: 15.0,
                            // 15大卡
                            protein: 1.4,
                            // 1.4克蛋白质
                            fat: 0.2,
                            // 0.2克脂肪
                            carb: 2.9, // 2.9克碳水
                          ),
                          FoodIngredientEntity(
                            name: "西红柿",
                            weight: 80.0,
                            // 80克西红柿
                            calories: 16.0,
                            // 16大卡
                            protein: 0.8,
                            // 0.8克蛋白质
                            fat: 0.2,
                            // 0.2克脂肪
                            carb: 3.5, // 3.5克碳水
                          ),
                          FoodIngredientEntity(
                            name: "橄榄油",
                            weight: 10.0,
                            // 10克橄榄油
                            calories: 88.5,
                            // 88.5大卡
                            protein: 0.0,
                            // 0克蛋白质
                            fat: 10.0,
                            // 10克脂肪
                            carb: 0.0, // 0克碳水
                          ),
                          FoodIngredientEntity(
                            name: "黄瓜",
                            weight: 50.0,
                            // 50克黄瓜
                            calories: 7.5,
                            // 7.5大卡
                            protein: 0.4,
                            // 0.4克蛋白质
                            fat: 0.1,
                            // 0.1克脂肪
                            carb: 1.8, // 1.8克碳水
                          ),
                        ],
                      );
                      var list = [
                        chickenSalad,
                        chickenSalad,
                        chickenSalad,
                        chickenSalad,
                      ];
                      final irResultEntity = IrResultEntity(
                        imageUrl:
                            _capturedImage?.path ?? _selectedImage?.path ?? '',
                        foodEntities: list,
                      );
                      // 导航到食物记录页面
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              FoodRecordPage(foodEntity: irResultEntity),
                        ),
                        ModalRoute.withName('/'),
                      );
                    },
                    child: Text('确定'),
                  ),
                ]
              : [
                  // 失败时提供重试和取消选项
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      // 重新尝试上传
                      _confirmPhoto();
                    },
                    child: Text('重试'),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      // 留在预览界面，用户可以手动再次尝试
                    },
                    child: Text('取消'),
                  ),
                ],
        );
      },
    );
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: _showPreview ? _buildPhotoPreview() : _buildCameraContent(),
      ),
    );
  }

  // 构建照片预览界面
  Widget _buildPhotoPreview() {
    // 确定显示的图片文件
    File? imageFile;
    if (_capturedImage != null) {
      imageFile = File(_capturedImage!.path);
    } else if (_selectedImage != null) {
      imageFile = _selectedImage;
    }

    if (imageFile == null) {
      // 如果没有图片，返回相机界面
      return _buildCameraContent();
    }

    return Stack(
      children: [
        // 照片全屏显示
        Positioned.fill(child: Image.file(imageFile, fit: BoxFit.cover)),

        // 顶部操作栏
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.black.withOpacity(0.7), Colors.transparent],
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // 返回相机按钮 - 上传时禁用
                IconButton(
                  icon: Icon(
                    Icons.close,
                    color: _isUploading ? Colors.grey : Colors.white,
                    size: 30,
                  ),
                  onPressed: _isUploading ? null : _returnToCamera,
                ),
                Column(
                  children: [
                    Text(
                      '照片预览',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                // 确认按钮 - 上传时显示加载指示器
                // _isUploading
                //     ? Container(
                //         width: 30,
                //         height: 30,
                //         padding: EdgeInsets.all(2),
                //         child: CircularProgressIndicator(
                //           strokeWidth: 3,
                //           valueColor: AlwaysStoppedAnimation<Color>(
                //             Colors.white,
                //           ),
                //         ),
                //       )
                //     :
                IconButton(
                  icon: Icon(Icons.check, color: Colors.white, size: 30),
                  onPressed: _confirmPhoto,
                ),
              ],
            ),
          ),
        ),

        // 上传中覆盖层
        if (_isUploading)
          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.5),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      strokeWidth: 4,
                    ),
                    SizedBox(height: 16),
                    Text(
                      '识别中...',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }

  // 构建相机界面
  Widget _buildCameraContent() {
    if (_isLoading) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
            SizedBox(height: 16),
            Text('初始化相机...', style: TextStyle(color: Colors.white)),
          ],
        ),
      );
    }

    if (_error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(_error!, style: TextStyle(color: Colors.white)),
            SizedBox(height: 20),
            ElevatedButton(onPressed: _initializeCamera, child: Text('重试')),
          ],
        ),
      );
    }

    if (_controller == null || !_controller!.value.isInitialized) {
      return Center(
        child: Text('相机未初始化', style: TextStyle(color: Colors.white)),
      );
    }

    return Column(
      children: [
        // 顶部操作栏
        Container(
          height: 60,
          color: Colors.black.withOpacity(0.7),
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // 关闭按钮
              IconButton(
                icon: Icon(Icons.close, color: Colors.white, size: 30),
                onPressed: () => Navigator.of(context).pop(),
              ),
              Text(
                '拍照',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              // 占位，保持对称
              SizedBox(width: 48),
            ],
          ),
        ),

        // 相机预览 - 占据大部分空间
        Expanded(child: CameraPreview(_controller!)),

        // 底部控制区域
        Container(
          height: 120,
          color: Colors.black.withOpacity(0.7),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // 左侧按钮 - 相册
              _buildIconButton(
                icon: Icons.photo_library,
                onPressed: _pickImageFromGallery,
              ),

              // 中间拍照按钮
              _buildCustomCaptureButton(),

              // 右侧按钮占位 (保持对称布局)
              SizedBox(width: 48),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCustomCaptureButton() {
    return GestureDetector(
      onTap: _isRecording ? null : _takePicture,
      child: Container(
        width: 70,
        height: 70,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: _isRecording ? Colors.grey : Colors.white,
            width: 3,
          ),
        ),
        child: Center(
          child: _isRecording
              ? CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  strokeWidth: 3,
                )
              : Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                ),
        ),
      ),
    );
  }

  Widget _buildIconButton({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return IconButton(
      icon: Icon(icon, color: Colors.white, size: 30),
      onPressed: onPressed,
    );
  }
}
