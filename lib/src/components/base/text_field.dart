import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../theme/index.dart';
import 'palette.dart';
import 'text_selection.dart';

/// 基于 [EditableText] 的无装饰输入框：占位文本、选区手势、手柄与菜单。
class AntTextFieldCore extends StatefulWidget {
  const AntTextFieldCore({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.style,
    required this.cursorColor,
    this.hintText,
    this.hintStyle,
    this.textAlign = TextAlign.start,
    this.readOnly = false,
    this.enabled = true,
    this.obscureText = false,
    this.keyboardType,
    this.minLines,
    this.maxLines = 1,
    this.inputFormatters,
    this.onChanged,
    this.onTapOutside,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final TextStyle style;
  final Color cursorColor;
  final String? hintText;
  final TextStyle? hintStyle;
  final TextAlign textAlign;
  final bool readOnly;
  final bool enabled;
  final bool obscureText;
  final TextInputType? keyboardType;
  final int? minLines;
  final int? maxLines;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;
  final TapRegionCallback? onTapOutside;

  @override
  State<AntTextFieldCore> createState() => _AntTextFieldCoreState();
}

class _AntTextFieldCoreState extends State<AntTextFieldCore>
    implements TextSelectionGestureDetectorBuilderDelegate {
  late final TextSelectionGestureDetectorBuilder _gestures =
      TextSelectionGestureDetectorBuilder(delegate: this);

  bool _showHandles = false;

  @override
  final GlobalKey<EditableTextState> editableTextKey =
      GlobalKey<EditableTextState>();

  @override
  bool get forcePressEnabled => defaultTargetPlatform == TargetPlatform.iOS;

  @override
  bool get selectionEnabled => widget.enabled;

  void _onSelectionChanged(
    TextSelection selection,
    SelectionChangedCause? cause,
  ) {
    final bool show =
        cause != SelectionChangedCause.keyboard &&
        _gestures.shouldShowSelectionToolbar &&
        widget.controller.text.isNotEmpty &&
        !(widget.readOnly && selection.isCollapsed);
    if (show != _showHandles) {
      setState(() => _showHandles = show);
    }
  }

  @override
  Widget build(BuildContext context) {
    widget.focusNode.canRequestFocus = widget.enabled;
    final AntThemeData theme = AntTheme.of(context);
    final TextStyle style = DefaultTextStyle.of(
      context,
    ).style.merge(widget.style);

    final Widget editable = EditableText(
      key: editableTextKey,
      controller: widget.controller,
      focusNode: widget.focusNode,
      style: style,
      strutStyle: StrutStyle.fromTextStyle(style),
      cursorColor: widget.cursorColor,
      backgroundCursorColor: AntPalette.grey,
      cursorWidth: 1,
      textAlign: widget.textAlign,
      readOnly: widget.readOnly || !widget.enabled,
      showCursor: !widget.readOnly && widget.enabled,
      obscureText: widget.obscureText,
      keyboardType: widget.keyboardType,
      minLines: widget.obscureText ? null : widget.minLines,
      maxLines: widget.obscureText ? 1 : widget.maxLines,
      inputFormatters: widget.inputFormatters,
      onChanged: widget.onChanged,
      onTapOutside: widget.onTapOutside,
      rendererIgnoresPointer: true,
      selectionColor: theme.colorPrimary.withValues(alpha: 0.3),
      selectionControls: AntTextSelectionControls(theme.colorPrimary),
      showSelectionHandles: _showHandles,
      onSelectionChanged: _onSelectionChanged,
      contextMenuBuilder: buildAntContextMenu,
    );

    return IgnorePointer(
      ignoring: !widget.enabled,
      child: TextFieldTapRegion(
        child: MouseRegion(
          cursor: SystemMouseCursors.text,
          child: _gestures.buildGestureDetector(
            behavior: HitTestBehavior.translucent,
            child: Stack(
              children: [
                if (widget.hintText != null)
                  Positioned.fill(
                    child: ValueListenableBuilder<TextEditingValue>(
                      valueListenable: widget.controller,
                      builder:
                          (context, value, _) =>
                              value.text.isEmpty
                                  ? Text(
                                    widget.hintText!,
                                    style: style.merge(widget.hintStyle),
                                    textAlign: widget.textAlign,
                                    maxLines: widget.maxLines,
                                    overflow: TextOverflow.ellipsis,
                                  )
                                  : const SizedBox.shrink(),
                    ),
                  ),
                RepaintBoundary(child: editable),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
