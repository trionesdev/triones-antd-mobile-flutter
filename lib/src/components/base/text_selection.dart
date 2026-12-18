import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

import '../theme/index.dart';
import 'palette.dart';

/// 圆点样式的文本选区手柄。
class AntTextSelectionControls extends TextSelectionControls
    with TextSelectionHandleControls {
  AntTextSelectionControls(this.color);

  final Color color;

  static const double _size = 22;

  @override
  Size getHandleSize(double textLineHeight) => const Size(_size, _size);

  @override
  Widget buildHandle(
    BuildContext context,
    TextSelectionHandleType type,
    double textLineHeight, [
    VoidCallback? onTap,
  ]) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: SizedBox.square(
        dimension: _size,
        child: Align(
          alignment: Alignment.topCenter,
          child: Container(
            width: 14,
            height: 14,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
        ),
      ),
    );
  }

  @override
  Offset getHandleAnchor(TextSelectionHandleType type, double textLineHeight) {
    return const Offset(_size / 2, 0);
  }
}

/// 复制 / 粘贴等操作菜单。
Widget buildAntContextMenu(
  BuildContext context,
  EditableTextState editableTextState,
) {
  final List<ContextMenuButtonItem> items =
      editableTextState.contextMenuButtonItems;
  if (items.isEmpty) {
    return const SizedBox.shrink();
  }
  final WidgetsLocalizations localizations = WidgetsLocalizations.of(context);
  String label(ContextMenuButtonItem item) =>
      item.label ??
      switch (item.type) {
        ContextMenuButtonType.cut => localizations.cutButtonLabel,
        ContextMenuButtonType.copy => localizations.copyButtonLabel,
        ContextMenuButtonType.paste => localizations.pasteButtonLabel,
        ContextMenuButtonType.selectAll => localizations.selectAllButtonLabel,
        ContextMenuButtonType.lookUp => localizations.lookUpButtonLabel,
        ContextMenuButtonType.searchWeb => localizations.searchWebButtonLabel,
        ContextMenuButtonType.share => localizations.shareButtonLabel,
        _ => '',
      };
  final TextSelectionToolbarAnchors anchors =
      editableTextState.contextMenuAnchors;
  final AntThemeData theme = AntTheme.of(context);
  const double margin = 8;
  final double topPadding = MediaQuery.paddingOf(context).top + margin;
  final Offset origin = Offset(margin, topPadding);

  return Padding(
    padding: EdgeInsets.fromLTRB(margin, topPadding, margin, margin),
    child: CustomSingleChildLayout(
      delegate: TextSelectionToolbarLayoutDelegate(
        anchorAbove: anchors.primaryAnchor - const Offset(0, margin) - origin,
        anchorBelow:
            (anchors.secondaryAnchor ?? anchors.primaryAnchor) +
            const Offset(0, 24) -
            origin,
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: theme.colorBgBase,
          borderRadius: BorderRadius.circular(theme.borderRadius),
          boxShadow: const [
            BoxShadow(color: AntPalette.black26, blurRadius: 8),
          ],
        ),
        child: Wrap(
          children: [
            for (final ContextMenuButtonItem item in items)
              if (label(item).isNotEmpty)
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: item.onPressed,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    child: Text(
                      label(item),
                      style: TextStyle(
                        fontSize: 14,
                        color: theme.colorText,
                        decoration: TextDecoration.none,
                      ),
                    ),
                  ),
                ),
          ],
        ),
      ),
    ),
  );
}
