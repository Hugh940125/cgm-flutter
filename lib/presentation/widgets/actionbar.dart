import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

// 风格枚举
enum AppBarStyle {
  material,  // Android 风格
  cupertino, // iOS 风格
  auto,      // 自动根据平台选择
}

class ActionBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onBackPressed;
  final List<Widget>? rightActions; // 改为支持多个操作项
  final VoidCallback? onRightPressed;
  final Color? backgroundColor;
  final Color? textColor;
  final bool showBackButton;
  final bool showLeading; // 控制是否显示左侧区域
  final bool showTrailing; // 控制是否显示右侧区域
  final double height;
  final AppBarStyle style;
  final Widget? customLeading; // 自定义左侧组件
  final Widget? titleWidget; // 自定义标题组件

  const ActionBar({
    super.key,
    required this.title,
    this.onBackPressed,
    this.rightActions,
    this.onRightPressed,
    this.backgroundColor,
    this.textColor,
    this.showBackButton = true,
    this.showLeading = true,
    this.showTrailing = true,
    this.height = kToolbarHeight,
    this.style = AppBarStyle.auto,
    this.customLeading,
    this.titleWidget,
  });

  @override
  Size get preferredSize => Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    switch (style) {
      case AppBarStyle.material:
        return _buildMaterialActionBar(context);
      case AppBarStyle.cupertino:
        return _buildCupertinoActionBar(context);
      case AppBarStyle.auto:
        final isIOS = Theme.of(context).platform == TargetPlatform.iOS;
        return isIOS
            ? _buildCupertinoActionBar(context)
            : _buildMaterialActionBar(context);
    }
  }

  // Material Design 风格
  Widget _buildMaterialActionBar(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor ?? Theme.of(context).appBarTheme.backgroundColor,
      foregroundColor: textColor ?? Theme.of(context).appBarTheme.foregroundColor,
      elevation: 0,
      leading: _buildLeading(context),
      title: titleWidget ?? Text(
        title,
        style: TextStyle(
          color: textColor ?? Theme.of(context).appBarTheme.foregroundColor,
          fontSize: 20,
          fontWeight: FontWeight.w500,
        ),
      ),
      centerTitle: true,
      actions: _buildActions(context),
    );
  }

  // Cupertino iOS 风格
  Widget _buildCupertinoActionBar(BuildContext context) {
    return CupertinoNavigationBar(
      backgroundColor: backgroundColor ?? CupertinoTheme.of(context).barBackgroundColor,
      leading: _buildCupertinoLeading(context),
      middle: titleWidget ?? Text(
        title,
        style: TextStyle(
          color: textColor ?? CupertinoTheme.of(context).textTheme.textStyle.color,
        ),
      ),
      trailing: _buildCupertinoTrailing(context),
    );
  }

  // 构建 Material 风格的左侧组件
  Widget? _buildLeading(BuildContext context) {
    if (!showLeading) return null;

    if (customLeading != null) {
      return customLeading;
    }

    if (showBackButton) {
      return IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: onBackPressed ?? () => Navigator.of(context).pop(),
      );
    }

    return null;
  }

  // 构建 Cupertino 风格的左侧组件
  Widget? _buildCupertinoLeading(BuildContext context) {
    if (!showLeading) return null;

    if (customLeading != null) {
      return customLeading;
    }

    if (showBackButton) {
      return CupertinoButton(
        padding: EdgeInsets.zero,
        onPressed: onBackPressed ?? () => Navigator.of(context).pop(),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              CupertinoIcons.back,
              color: textColor ?? CupertinoTheme.of(context).primaryColor,
              size: 24,
            ),
            const SizedBox(width: 4),
            Text(
              '返回',
              style: TextStyle(
                color: textColor ?? CupertinoTheme.of(context).primaryColor,
              ),
            ),
          ],
        ),
      );
    }

    return null;
  }

  // 构建 Material 风格的操作项
  List<Widget>? _buildActions(BuildContext context) {
    if (!showTrailing || rightActions == null || rightActions!.isEmpty) {
      return null;
    }

    return rightActions;
  }

  // 构建 Cupertino 风格的操作项
  Widget? _buildCupertinoTrailing(BuildContext context) {
    if (!showTrailing || rightActions == null || rightActions!.isEmpty) {
      return null;
    }

    // 如果有多个操作项，用 Row 包装
    if (rightActions!.length > 1) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: rightActions!,
      );
    }

    // 单个操作项直接返回
    return rightActions!.first;
  }
}

// 辅助类：创建操作项按钮
class ActionBarItem {
  // Material 风格图标按钮
  static Widget materialIconButton({
    required IconData icon,
    required VoidCallback onPressed,
    Color? color,
    double size = 24,
  }) {
    return IconButton(
      icon: Icon(icon),
      color: color,
      iconSize: size,
      onPressed: onPressed,
    );
  }

  // Cupertino 风格图标按钮
  static Widget cupertinoIconButton({
    required IconData icon,
    required VoidCallback onPressed,
    Color? color,
    double size = 24,
  }) {
    return CupertinoButton(
      padding: const EdgeInsets.all(8),
      onPressed: onPressed,
      child: Icon(
        icon,
        color: color,
        size: size,
      ),
    );
  }

  // 文本按钮
  static Widget textButton({
    required String text,
    required VoidCallback onPressed,
    TextStyle? style,
  }) {
    return TextButton(
      onPressed: onPressed,
      child: Text(
        text,
        style: style,
      ),
    );
  }

  // Cupertino 文本按钮
  static Widget cupertinoTextButton({
    required String text,
    required VoidCallback onPressed,
    TextStyle? style,
  }) {
    return CupertinoButton(
      onPressed: onPressed,
      child: Text(
        text,
        style: style,
      ),
    );
  }
}