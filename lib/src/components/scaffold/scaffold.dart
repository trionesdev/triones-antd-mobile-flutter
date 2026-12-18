import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../base/palette.dart';
import '../base/surface.dart';

class AntScaffold extends StatefulWidget {
  const AntScaffold({
    super.key,
    this.appBar,
    this.body,
    this.bottomNavigationBar,
    this.backgroundColor = AntPalette.white,
    this.bottomSheet,
  });

  /// 顶部导航栏
  final PreferredSizeWidget? appBar;

  /// 主体内容
  final Widget? body;

  /// 底部导航栏
  final Widget? bottomNavigationBar;

  /// 背景色
  final Color? backgroundColor;
  final Widget? bottomSheet;

  @override
  State<StatefulWidget> createState() => _AntScaffoldState();
}

enum _Slot { appBar, body, bottomSheet, bottomBar }

class _AntScaffoldState extends State<AntScaffold> {
  @override
  Widget build(BuildContext context) {
    final MediaQueryData media = MediaQuery.of(context);
    final PreferredSizeWidget? appBar = widget.appBar;
    final bool hasBottomBar = widget.bottomNavigationBar != null;
    final bool keyboardVisible = media.viewInsets.bottom > 0;

    final MediaQueryData contentMedia = media
        .removePadding(
          removeTop: appBar != null,
          removeBottom: hasBottomBar || keyboardVisible,
        )
        .removeViewInsets(removeBottom: true);

    return AntSurface(
      color: widget.backgroundColor ?? AntPalette.white,
      child: CustomMultiChildLayout(
        delegate: _ScaffoldDelegate(bottomInset: media.viewInsets.bottom),
        children: [
          if (widget.body != null)
            LayoutId(
              id: _Slot.body,
              child: MediaQuery(data: contentMedia, child: widget.body!),
            ),
          if (widget.bottomSheet != null)
            LayoutId(
              id: _Slot.bottomSheet,
              child: MediaQuery(data: contentMedia, child: widget.bottomSheet!),
            ),
          if (appBar != null)
            LayoutId(
              id: _Slot.appBar,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: appBar.preferredSize.height + media.padding.top,
                ),
                child: appBar,
              ),
            ),
          if (hasBottomBar)
            LayoutId(
              id: _Slot.bottomBar,
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: widget.bottomNavigationBar!,
              ),
            ),
        ],
      ),
    );
  }
}

class _ScaffoldDelegate extends MultiChildLayoutDelegate {
  _ScaffoldDelegate({required this.bottomInset});

  final double bottomInset;

  @override
  void performLayout(Size size) {
    final BoxConstraints fullWidth = BoxConstraints.loose(
      size,
    ).tighten(width: size.width);

    double top = 0;
    if (hasChild(_Slot.appBar)) {
      top = layoutChild(_Slot.appBar, fullWidth).height;
      positionChild(_Slot.appBar, Offset.zero);
    }
    double barHeight = 0;
    if (hasChild(_Slot.bottomBar)) {
      barHeight = layoutChild(_Slot.bottomBar, fullWidth).height;
      positionChild(_Slot.bottomBar, Offset(0, size.height - barHeight));
    }
    final double bottom = size.height - math.max(barHeight, bottomInset);
    final BoxConstraints content = fullWidth.copyWith(
      maxHeight: math.max(0, bottom - top),
    );
    if (hasChild(_Slot.body)) {
      layoutChild(_Slot.body, content);
      positionChild(_Slot.body, Offset(0, top));
    }
    if (hasChild(_Slot.bottomSheet)) {
      final Size sheet = layoutChild(_Slot.bottomSheet, content);
      positionChild(_Slot.bottomSheet, Offset(0, bottom - sheet.height));
    }
  }

  @override
  bool shouldRelayout(_ScaffoldDelegate oldDelegate) =>
      oldDelegate.bottomInset != bottomInset;
}
