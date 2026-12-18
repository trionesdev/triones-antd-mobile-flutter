import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import 'palette.dart';
import 'spinner.dart';

/// 下拉刷新：在列表顶部继续下拉超过阈值后松手触发 [onRefresh]。
///
/// 同时兼容 Clamping（Android）与 Bouncing（iOS）两种滚动物理。
class AntPullToRefresh extends StatefulWidget {
  const AntPullToRefresh({
    super.key,
    required this.onRefresh,
    required this.child,
    this.enabled = true,
  });

  final Future<void> Function() onRefresh;
  final Widget child;
  final bool enabled;

  @override
  State<AntPullToRefresh> createState() => _AntPullToRefreshState();
}

class _AntPullToRefreshState extends State<AntPullToRefresh> {
  static const double _threshold = 64;

  double _pull = 0;
  bool _dragging = false;
  bool _refreshing = false;

  bool _onNotification(ScrollNotification notification) {
    if (!widget.enabled || _refreshing || notification.depth != 0) {
      return false;
    }
    final ScrollMetrics metrics = notification.metrics;
    if (metrics.axis != Axis.vertical) {
      return false;
    }
    if (notification is ScrollStartNotification) {
      _dragging = notification.dragDetails != null;
      _setPull(0);
    } else if (notification is OverscrollNotification) {
      if (notification.dragDetails != null && notification.overscroll < 0) {
        _setPull(_pull - notification.overscroll);
      }
    } else if (notification is ScrollUpdateNotification) {
      if (notification.dragDetails == null) {
        _release();
      } else if (metrics.pixels < metrics.minScrollExtent) {
        _setPull(metrics.minScrollExtent - metrics.pixels);
      } else if (_pull > 0) {
        _setPull(math.max(0, _pull - (notification.scrollDelta ?? 0)));
      }
    } else if (notification is ScrollEndNotification) {
      _release();
    }
    return false;
  }

  void _setPull(double value) {
    if (value != _pull) {
      setState(() => _pull = value);
    }
  }

  Future<void> _release() async {
    if (!_dragging) {
      return;
    }
    _dragging = false;
    if (_pull < _threshold) {
      _setPull(0);
      return;
    }
    setState(() => _refreshing = true);
    try {
      await widget.onRefresh();
    } finally {
      if (mounted) {
        setState(() {
          _refreshing = false;
          _pull = 0;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool visible = _refreshing || _pull > 0;
    return NotificationListener<ScrollNotification>(
      onNotification: _onNotification,
      child: Stack(
        children: [
          widget.child,
          if (visible)
            Positioned(
              top:
                  _refreshing
                      ? 16
                      : math.min(_pull, _threshold) / _threshold * 56 - 40,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                    color: AntPalette.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(color: AntPalette.black26, blurRadius: 4),
                    ],
                  ),
                  child: AntSpinner(
                    size: 20,
                    strokeWidth: 2.5,
                    value:
                        _refreshing
                            ? null
                            : math.min(_pull / _threshold, 1) * 0.8,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
