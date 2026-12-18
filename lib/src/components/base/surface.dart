import 'package:flutter/widgets.dart';

import '../theme/index.dart';

/// 提供底色以及默认的文字、图标样式。
///
/// 页面、弹层等脱离应用根节点样式的地方都应使用它包裹内容。
class AntSurface extends StatelessWidget {
  const AntSurface({super.key, this.color, required this.child});

  final Color? color;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final AntThemeData theme = AntTheme.of(context);
    final Widget content = DefaultTextStyle(
      style: antDefaultTextStyle(theme),
      child: IconTheme(
        data: IconThemeData(color: theme.colorText, size: 24),
        child: child,
      ),
    );
    return color == null ? content : ColoredBox(color: color!, child: content);
  }
}

TextStyle antDefaultTextStyle(AntThemeData theme) {
  return TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: theme.colorText,
    decoration: TextDecoration.none,
  );
}
