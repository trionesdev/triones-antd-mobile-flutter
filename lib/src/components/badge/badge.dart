import 'package:flutter/widgets.dart';
import '../base/palette.dart';
import '../theme/theme.dart';

///@component Badge 徽标
class AntBadge extends StatefulWidget {
  const AntBadge({
    super.key,
    this.child,
    this.label,
    this.labelText,
    this.count,
    this.visible,
    this.maxCount = 999,
    this.offset,
    this.alignment,
    this.backgroundColor,
    this.textStyle,
  });

  /// @description 背景色
  /// @default null
  final Color? backgroundColor;

  /// @description 徽标内容
  /// @default null
  final Widget? label;

  /// @description 徽标内容文本
  /// @default null
  final String? labelText;

  /// @description 徽标数字
  /// @default null
  final int? count;

  /// @description 最大数
  /// @default 999
  final int? maxCount;

  /// @description 文本样式
  /// @default null
  final Alignment? alignment;

  /// @description 偏移
  /// @default null
  final Offset? offset;

  /// @description 文本样式
  /// @default null
  final TextStyle? textStyle;

  /// @description 是否可见
  /// @default true
  final bool? visible;

  /// @description 子组件
  /// @default null
  final Widget? child;

  @override
  State<StatefulWidget> createState() => _AntBadgeState();
}

class _AntBadgeState extends State<AntBadge> {
  Widget? get label {
    if (widget.label != null) {
      return widget.label!;
    }
    if (widget.labelText != null) {
      return Text(widget.labelText!);
    }
    if (widget.count != null) {
      if (widget.count! > widget.maxCount!) {
        return Text("${widget.maxCount}+");
      }
      return Text("${widget.count}");
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final Widget child = widget.child ?? const SizedBox.shrink();
    if (!(widget.visible ?? true)) {
      return child;
    }
    final Widget? content = label;
    final Color background =
        widget.backgroundColor ?? AntTheme.of(context).colorError;
    final Widget badge = content == null
        ? Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: background, shape: BoxShape.circle),
          )
        : Container(
            constraints: const BoxConstraints(minWidth: 16),
            height: 16,
            padding: const EdgeInsets.symmetric(horizontal: 4),
            decoration: ShapeDecoration(
              color: background,
              shape: const StadiumBorder(),
            ),
            child: Center(
              widthFactor: 1,
              child: DefaultTextStyle(
                style: const TextStyle(
                  fontSize: 11,
                  height: 16 / 11,
                  color: AntPalette.white,
                  decoration: TextDecoration.none,
                ).merge(widget.textStyle),
                child: content,
              ),
            ),
          );
    if (widget.child == null) {
      return badge;
    }

    // 默认位于子组件右上角
    final Offset offset =
        widget.offset ??
        (content == null ? Offset.zero : const Offset(4, -4));
    final Alignment alignment = widget.alignment ?? Alignment.topRight;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        child,
        Positioned.fill(
          child: Align(
            alignment: alignment,
            child: Transform.translate(offset: offset, child: badge),
          ),
        ),
      ],
    );
  }
}
