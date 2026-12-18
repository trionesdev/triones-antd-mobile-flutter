part of 'page.dart';

/// iOS / macOS 上从屏幕左边缘右滑返回。
class _AntBackGesture<T> extends StatefulWidget {
  const _AntBackGesture({required this.route, required this.child});

  final PageRoute<T> route;
  final Widget child;

  @override
  State<_AntBackGesture<T>> createState() => _AntBackGestureState<T>();
}

class _AntBackGestureState<T> extends State<_AntBackGesture<T>> {
  static const double _edgeWidth = 20;

  NavigatorState? _navigator;

  // ignore: invalid_use_of_protected_member
  AnimationController get _controller => widget.route.controller!;

  void _start(DragStartDetails details) {
    if (!widget.route.popGestureEnabled) return;
    _navigator = widget.route.navigator!..didStartUserGesture();
  }

  void _update(DragUpdateDetails details) {
    if (_navigator == null) return;
    final double sign =
        Directionality.of(context) == TextDirection.rtl ? -1 : 1;
    _controller.value -= sign * details.primaryDelta! / context.size!.width;
  }

  /// [velocity] 单位为「屏幕宽度 / 秒」，正值表示朝返回方向。
  void _end(double velocity) {
    final NavigatorState? navigator = _navigator;
    if (navigator == null) return;
    _navigator = null;
    final bool pop =
        velocity.abs() > 1 ? velocity > 0 : _controller.value < 0.5;
    if (pop && widget.route.isCurrent) {
      navigator.pop();
    } else {
      _controller.animateTo(
        1,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      );
    }
    if (_controller.isAnimating) {
      late final AnimationStatusListener listener;
      final AnimationController controller = _controller;
      listener = (_) {
        navigator.didStopUserGesture();
        controller.removeStatusListener(listener);
      };
      controller.addStatusListener(listener);
    } else {
      navigator.didStopUserGesture();
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool rtl = Directionality.of(context) == TextDirection.rtl;
    return Stack(
      fit: StackFit.passthrough,
      children: [
        widget.child,
        PositionedDirectional(
          start: 0,
          top: 0,
          bottom: 0,
          width: _edgeWidth,
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onHorizontalDragStart: _start,
            onHorizontalDragUpdate: _update,
            onHorizontalDragEnd:
                (details) => _end(
                  (rtl ? -1 : 1) *
                      details.velocity.pixelsPerSecond.dx /
                      MediaQuery.sizeOf(context).width,
                ),
            onHorizontalDragCancel: () => _end(0),
          ),
        ),
      ],
    );
  }
}
