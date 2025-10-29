import 'dart:io';
import 'package:flutter/material.dart';

class SmartImage extends StatelessWidget {
  final String path;
  final double width;
  final double height;
  final double borderRadius;

  const SmartImage({
    super.key,
    required this.path,
    required this.width,
    required this.height,
    this.borderRadius = 8.0,
  });

  @override
  Widget build(BuildContext context) {
    Widget imageWidget;

    // 判断路径类型
    if (path.startsWith('http')) {
      imageWidget = Image.network(
        path,
        width: width,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) =>
            _buildPlaceholder(), // 网络加载失败
      );
    } else if (File(path).existsSync()) {
      imageWidget = Image.file(
        File(path),
        width: width,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) =>
            _buildPlaceholder(), // 本地文件异常
      );
    } else if (path.isNotEmpty && !path.startsWith('assets/')) {
      // 非空但不是asset路径 => 认为是无效路径
      imageWidget = _buildPlaceholder();
    } else {
      // asset 图片
      imageWidget = Image.asset(
        path.isNotEmpty ? path : 'assets/placeholder.jpg',
        width: width,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) =>
            _buildPlaceholder(), // asset 丢失
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: imageWidget,
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      width: width,
      height: height,
      color: Colors.grey.shade200,
      alignment: Alignment.center,
      child: Icon(
        Icons.image_not_supported_outlined,
        color: Colors.grey.shade400,
        size: width * 0.4,
      ),
    );
  }
}