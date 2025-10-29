import 'package:flutter/material.dart';
import 'dart:async';

class TypewriterText extends StatefulWidget {
  final String text;
  final Duration typeSpeed;
  final TextStyle? style;
  final VoidCallback? onComplete;

  const TypewriterText({
    super.key,
    required this.text,
    this.typeSpeed = const Duration(milliseconds: 50),
    this.style,
    this.onComplete,
  });

  @override
  State<TypewriterText> createState() => TypewriterTextState();
}

class TypewriterTextState extends State<TypewriterText> {
  String _displayText = '';
  int _currentIndex = 0;
  Timer? _typeTimer;
  bool _isCompleted = false;

  @override
  void initState() {
    super.initState();
    _startTypewriter();
  }

  void _startTypewriter() {
    _isCompleted = false;
    _typeTimer?.cancel();
    _typeTimer = Timer.periodic(widget.typeSpeed, (timer) {
      if (_currentIndex < widget.text.length) {
        setState(() {
          _displayText += widget.text[_currentIndex];
          _currentIndex++;
        });
      } else {
        timer.cancel();
        _isCompleted = true;
        widget.onComplete?.call();
      }
    });
  }

  // 外部控制方法：设置新文本
  void setText(String newText) {
    if (mounted) {
      setState(() {
        _displayText = '';
        _currentIndex = 0;
        _isCompleted = false;
      });

      // 重新开始打字效果
      _startTypewriter();
    }
  }

  // 外部控制方法：重置当前文本
  void reset() {
    setText(widget.text);
  }

  // 外部控制方法：跳过动画，立即显示完整文本
  void skipAnimation() {
    if (mounted) {
      setState(() {
        _displayText = widget.text;
        _currentIndex = widget.text.length;
        _isCompleted = true;
      });
      _typeTimer?.cancel();
      widget.onComplete?.call();
    }
  }

  // 外部控制方法：暂停/继续打字
  void togglePause() {
    if (_typeTimer?.isActive == true) {
      _typeTimer?.cancel();
    } else if (!_isCompleted) {
      _startTypewriter();
    }
  }

  @override
  void dispose() {
    _typeTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      // decoration: BoxDecoration(
      //   color: Colors.grey[100],
      //   borderRadius: BorderRadius.circular(8),
      //   border: Border.all(color: Colors.grey[300]!),
      // ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              _displayText,
              style: widget.style ?? const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}