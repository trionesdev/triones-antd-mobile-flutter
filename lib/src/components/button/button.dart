library;

import 'package:flutter/widgets.dart';
import 'package:trionesdev_antd_mobile/src/components/constants.dart';
import '../../../trionesdev_antd_mobile.dart';
import '../base/palette.dart';
import '../base/widget_states.dart';

enum AntButtonType { primary, text, link }

enum AntButtonVariant { outlined, solid, filled, text, link }

enum AntButtonShape { circle, round }

/// @component Button 按钮
class AntButton extends StatefulWidget {
  const AntButton({
    super.key,
    this.type,
    this.block,
    this.color,
    this.danger,
    this.disabled,
    this.text,
    this.textStyle,
    this.icon,
    this.onPressed,
    this.variant,
    this.shape = AntButtonShape.round,
    this.size = AntSize.medium,
    this.style,
    this.child,
  });

  /// @description 按钮类型
  /// @default null
  final AntButtonType? type;

  /// @description 是否块级元素
  /// @default false
  final bool? block;

  /// @description 按钮颜色
  /// @default null
  final Color? color;

  /// @description 是否危险按钮
  /// @default false
  final bool? danger;

  /// @description 是否禁用
  /// @default false
  final bool? disabled;

  /// @description 按钮文字
  /// @default null
  final String? text;

  /// @description 按钮文字样式
  /// @default null
  final TextStyle? textStyle;

  /// @description 按钮图标
  /// @default null
  final Widget? icon;

  /// @description 点击事件
  /// @default null
  final VoidCallback? onPressed;

  /// @description 按钮变体
  /// @default null
  final AntButtonVariant? variant;

  /// @description 按钮形状
  /// @default round
  final AntButtonShape shape;

  /// @description 按钮大小
  /// @default middle
  final AntSize size;

  /// @description 按钮样式
  /// @default null
  final StateStyle? style;

  /// @description 子组件
  /// @default null
  final Widget? child;

  @override
  State<AntButton> createState() => _ButtonState();
}

class _ButtonState extends State<AntButton> with AntWidgetStateMixin {
  /// 按下、悬停、键盘聚焦时叠加在背景上的蒙层
  static const Color _pressedOverlay = Color(0x1F000000);
  static const Color _hoveredOverlay = Color(0x0A000000);

  late final Map<Type, Action<Intent>> _actions = <Type, Action<Intent>>{
    ActivateIntent: CallbackAction<ActivateIntent>(
      onInvoke: (_) => _handleTap(),
    ),
    ButtonActivateIntent: CallbackAction<ButtonActivateIntent>(
      onInvoke: (_) => _handleTap(),
    ),
  };

  bool get _isDisabled => widget.disabled == true || widget.onPressed == null;

  bool get _isIconOnly => widget.text == null && widget.child == null;

  double get _height => switch (widget.size) {
    AntSize.large => sizeLg,
    AntSize.medium => sizeMd,
    AntSize.small => sizeSm,
  };

  /// 图标默认尺寸；[Icon] 自身指定的 size 优先。
  double get _iconSize => switch (widget.size) {
    AntSize.large => 18,
    AntSize.medium => 16,
    AntSize.small => 14,
  };

  double get _horizontalPadding => switch (widget.size) {
    AntSize.large => 24,
    AntSize.medium => 18,
    AntSize.small => 12,
  };

  double? get _width {
    if (widget.shape != AntButtonShape.circle && widget.block == true) {
      return double.infinity;
    }
    return _isIconOnly ? _height : null;
  }

  /// 实际呈现的变体：显式 [AntButton.variant] 优先，否则由 [AntButton.type] 推断。
  AntButtonVariant get _variant =>
      widget.variant ??
      switch (widget.type) {
        AntButtonType.primary => AntButtonVariant.solid,
        AntButtonType.text => AntButtonVariant.text,
        AntButtonType.link => AntButtonVariant.link,
        null => AntButtonVariant.outlined,
      };

  void _handleTap() {
    if (!_isDisabled) {
      widget.onPressed!();
    }
  }

  @override
  void didUpdateWidget(AntButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    // 禁用后收不到抬起 / 移出事件，需主动清除交互状态
    if (_isDisabled) {
      materialStates.remove(WidgetState.pressed);
    }
  }

  Style _defaultStyle(AntThemeData theme) {
    // 显式 color > danger 错误色
    final Color? tint =
        widget.color ?? (widget.danger == true ? theme.colorError : null);
    final Color accent = tint ?? theme.colorPrimary;
    final AntButtonVariant variant = _variant;

    return Style(
      color:
          variant == AntButtonVariant.solid
              ? AntPalette.white
              : tint ??
                  (widget.type == AntButtonType.primary
                      ? theme.colorPrimary
                      : AntPalette.black),
      backgroundColor: switch (variant) {
        AntButtonVariant.solid => accent,
        AntButtonVariant.filled => accent.withValues(alpha: 0.08),
        _ => AntPalette.transparent,
      },
      borderColor: tint ?? theme.colorBorder,
      borderRadius:
          widget.shape == AntButtonShape.circle ? 180 : theme.borderRadius,
      padding: StylePadding.symmetric(
        horizontal: widget.icon != null && _isIconOnly ? 0 : _horizontalPadding,
      ),
    );
  }

  /// 默认样式 → 自定义样式 → 各交互状态（先叠默认蒙层，再应用自定义状态样式）。
  Style _resolveStyle(AntThemeData theme) {
    final StateStyle? custom = widget.style;
    Style style = _defaultStyle(theme).merge(custom?.style);

    void apply(WidgetState state, Color overlay, Style? override) {
      if (!materialStates.contains(state)) {
        return;
      }
      style = style
          .merge(
            Style(
              backgroundColor: Color.alphaBlend(
                overlay,
                style.backgroundColor ?? AntPalette.transparent,
              ),
            ),
          )
          .merge(override);
    }

    apply(WidgetState.hovered, _hoveredOverlay, custom?.hovered);
    apply(WidgetState.focused, _pressedOverlay, custom?.focused);
    apply(WidgetState.pressed, _pressedOverlay, custom?.pressed);
    return style;
  }

  ShapeBorder _shapeBorder(Style style) {
    final BorderSide side =
        _variant == AntButtonVariant.outlined
            ? BorderSide(
              color: style.borderColor!,
              width: style.borderWidth ?? 1,
            )
            : BorderSide.none;
    if (widget.shape == AntButtonShape.circle && widget.text == null) {
      return CircleBorder(side: side);
    }
    return RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(style.borderRadius!),
      side: side,
    );
  }

  Widget? _label(Style style) {
    if (widget.child != null) {
      return widget.child;
    }
    if (widget.text == null) {
      return null;
    }
    return Text(
      widget.text!,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        color: style.color,
        fontSize: style.fontSize,
      ).merge(widget.textStyle),
    );
  }

  Widget _content(Style style) {
    final Widget? label = _label(style);
    return DefaultTextStyle.merge(
      style: TextStyle(
        color: style.color,
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
      child: IconTheme.merge(
        data: IconThemeData(color: style.color, size: _iconSize),
        child: Row(
          spacing: 4,
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (widget.icon != null) widget.icon!,
            if (label != null) Flexible(child: label),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Style style = _resolveStyle(AntTheme.of(context));
    final bool enabled = !_isDisabled;

    // 边框只做装饰、不占内容空间（Container 会把边框宽度算进内边距）
    Widget button = SizedBox(
      width: _width,
      height: _height,
      child: DecoratedBox(
        decoration: ShapeDecoration(
          color: style.backgroundColor,
          shape: _shapeBorder(style),
        ),
        child: Padding(
          padding: style.computedPadding,
          child: Center(widthFactor: 1, child: _content(style)),
        ),
      ),
    );

    if (!enabled) {
      button = Opacity(opacity: 0.4, child: button);
    }

    return Semantics(
      button: true,
      enabled: enabled,
      child: FocusableActionDetector(
        enabled: enabled,
        actions: _actions,
        mouseCursor: enabled ? SystemMouseCursors.click : MouseCursor.defer,
        onShowHoverHighlight:
            (value) => setMaterialState(WidgetState.hovered, value),
        onShowFocusHighlight:
            (value) => setMaterialState(WidgetState.focused, value),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: enabled ? widget.onPressed : null,
          onTapDown:
              enabled
                  ? (_) => setMaterialState(WidgetState.pressed, true)
                  : null,
          onTapUp:
              enabled
                  ? (_) => setMaterialState(WidgetState.pressed, false)
                  : null,
          onTapCancel:
              enabled
                  ? () => setMaterialState(WidgetState.pressed, false)
                  : null,
          child: button,
        ),
      ),
    );
  }
}
