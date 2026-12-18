import 'package:flutter/widgets.dart';

import '../theme/index.dart';

/// 水平分割线。[height] 为占位高度，[thickness] 为 0 时绘制 1 物理像素。
class AntHorizontalLine extends StatelessWidget {
  const AntHorizontalLine({
    super.key,
    this.height = 16,
    this.thickness,
    this.indent = 0,
    this.endIndent = 0,
    this.color,
  });

  final double height;
  final double? thickness;
  final double indent;
  final double endIndent;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Center(
        child: Container(
          height: thickness ?? 0,
          margin: EdgeInsetsDirectional.only(start: indent, end: endIndent),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: color ?? AntTheme.of(context).colorBorder,
                width: thickness ?? 0,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// 垂直分割线。
class AntVerticalLine extends StatelessWidget {
  const AntVerticalLine({super.key, this.width = 16, this.color});

  final double width;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Center(
        child: Container(
          width: 0,
          decoration: BoxDecoration(
            border: Border(
              left: BorderSide(
                color: color ?? AntTheme.of(context).colorBorder,
                width: 0,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
