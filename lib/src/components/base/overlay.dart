import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../theme/index.dart';
import 'palette.dart';
import 'surface.dart';

/// 从底部弹出的面板。下拉或点击蒙层关闭。
Future<T?> showAntBottomSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool isScrollControlled = false,
  bool enableDrag = true,
  Color? backgroundColor,
  BorderRadiusGeometry? borderRadius,
}) {
  final NavigatorState navigator = Navigator.of(context);
  final CapturedThemes themes = InheritedTheme.capture(
    from: context,
    to: navigator.context,
  );
  return navigator.push<T>(
    RawDialogRoute<T>(
      barrierDismissible: true,
      barrierLabel: 'Dismiss',
      barrierColor: AntPalette.black54,
      transitionDuration: const Duration(milliseconds: 250),
      pageBuilder: (routeContext, _, _) {
        final AntThemeData theme = AntTheme.of(context);
        final Size screen = MediaQuery.sizeOf(routeContext);
        return themes.wrap(
          Align(
            alignment: Alignment.bottomCenter,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                // 宽屏上限制面板宽度
                minWidth: math.min(screen.width, 640),
                maxWidth: math.min(screen.width, 640),
                maxHeight:
                    isScrollControlled ? screen.height : screen.height * 9 / 16,
              ),
              child: _DragToDismiss(
                enabled: enableDrag,
                child: AntSurface(
                  color: backgroundColor ?? theme.colorBgBase,
                  child: ClipRRect(
                    borderRadius:
                        borderRadius ??
                        BorderRadius.vertical(
                          top: Radius.circular(theme.borderRadius),
                        ),
                    child: Builder(builder: builder),
                  ),
                ),
              ),
            ),
          ),
        );
      },
      transitionBuilder: (_, animation, _, child) {
        return SlideTransition(
          position: animation.drive(
            Tween<Offset>(
              begin: const Offset(0, 1),
              end: Offset.zero,
            ).chain(CurveTween(curve: Curves.easeOutCubic)),
          ),
          child: child,
        );
      },
    ),
  );
}

/// 居中弹出的对话框。
Future<T?> showAntDialogRoute<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool barrierDismissible = true,
}) {
  final CapturedThemes themes = InheritedTheme.capture(
    from: context,
    to: Navigator.of(context, rootNavigator: true).context,
  );
  return showGeneralDialog<T>(
    context: context,
    barrierDismissible: barrierDismissible,
    barrierLabel: 'Dismiss',
    barrierColor: AntPalette.black54,
    transitionDuration: const Duration(milliseconds: 150),
    pageBuilder: (context, _, _) {
      return themes.wrap(SafeArea(child: Builder(builder: builder)));
    },
    transitionBuilder:
        (_, animation, _, child) => FadeTransition(
          opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
          child: child,
        ),
  );
}

/// 对话框外框：保留屏幕边距、避开键盘，并限制最小宽度。
class AntDialogFrame extends StatelessWidget {
  const AntDialogFrame({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedPadding(
      duration: const Duration(milliseconds: 100),
      padding:
          MediaQuery.viewInsetsOf(context) +
          const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 280),
          child: AntSurface(color: AntPalette.transparent, child: child),
        ),
      ),
    );
  }
}

class _DragToDismiss extends StatefulWidget {
  const _DragToDismiss({required this.enabled, required this.child});

  final bool enabled;
  final Widget child;

  @override
  State<_DragToDismiss> createState() => _DragToDismissState();
}

class _DragToDismissState extends State<_DragToDismiss> {
  double _offset = 0;

  void _end(DragEndDetails details) {
    final double height = context.size?.height ?? 0;
    if ((details.primaryVelocity ?? 0) > 700 || _offset > height / 2) {
      Navigator.of(context).maybePop();
    } else {
      setState(() => _offset = 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.enabled) {
      return widget.child;
    }
    return GestureDetector(
      onVerticalDragUpdate: (details) {
        setState(() => _offset = math.max(0, _offset + details.delta.dy));
      },
      onVerticalDragEnd: _end,
      onVerticalDragCancel: () => setState(() => _offset = 0),
      child: Transform.translate(
        offset: Offset(0, _offset),
        child: widget.child,
      ),
    );
  }
}
