import 'package:flutter/widgets.dart';
import 'package:trionesdev_antd_mobile/trionesdev_antd_mobile.dart';
import '../base/palette.dart';
import '../base/text_field.dart';
import '../base/widget_states.dart';

class AntTextArea extends StatefulWidget {
  const AntTextArea({
    super.key,
    this.placeholder,
    this.minLines=2,
    this.maxLines,
    this.value,
    this.onChange,
    this.decoration,
    this.style,
    this.onBlur,
    this.onFocus,
  });

  final int? minLines;
  final int? maxLines;
  final String? placeholder;
  final String? value;
  final Function? onChange;
  final BoxDecoration? decoration;
  final StateStyle? style;
  final Function? onBlur;
  final Function? onFocus;

  @override
  State<StatefulWidget> createState() => _AntTextAreaState();
}

class _AntTextAreaState extends State<AntTextArea> with AntWidgetStateMixin {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  bool passwordVisible = true;

  @override
  void didUpdateWidget(AntTextArea oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value) {
      if (widget.value != _controller.text) {
        _controller.text = widget.value ?? '';
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _controller.text = widget.value ?? "";
    _focusNode.addListener(() {
      setMaterialState(WidgetState.focused, _focusNode.hasFocus);
      if (_focusNode.hasFocus) {
        widget.onFocus?.call();
      } else {
        widget.onBlur?.call();
      }
    });
  }

  @override
  void dispose() {
    _focusNode.removeListener(() {});
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    StateStyle style = _AntTextAreaStyle(context: context);
    style = style.merge(widget.style);

    return Container(
      decoration:
          widget.decoration ?? style.resolve(materialStates)?.decoration,
      // height: widget.height,
      padding: style.resolve(materialStates)?.computedPadding,
      child: AntTextFieldCore(
        minLines: widget.minLines,
        maxLines: widget.maxLines,
        controller: _controller,
        focusNode: _focusNode,
        cursorColor: AntPalette.black,
        keyboardType: TextInputType.multiline,
        style: TextStyle(fontSize: style.resolve(materialStates)?.fontSize),
        hintText: widget.placeholder,
        hintStyle: const TextStyle(color: AntPalette.grey),
        onChanged: (value) => widget.onChange?.call(value),
        onTapOutside: (_) => _focusNode.unfocus(),
      ),
    );
  }
}

class _AntTextAreaStyle extends StateStyle {
  const _AntTextAreaStyle({required this.context});

  final BuildContext context;

  @override
  Style get style {
    AntThemeData themeData = AntTheme.of(context);
    return Style(
      fontSize: 14,
      borderRadius: themeData.borderRadius,
      padding: StylePadding(left: 0, right: 0, top: 0, bottom: 0),
    );
  }
}
