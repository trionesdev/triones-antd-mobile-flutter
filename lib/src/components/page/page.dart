import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

part 'back_gesture.dart';

class AntPageRoute<T> extends PageRoute<T> with AntRouteTransitionMixin<T> {
  /// Construct a page route whose contents are defined by [builder].
  AntPageRoute({
    required this.builder,
    super.settings,
    super.requestFocus,
    this.maintainState = true,
    super.fullscreenDialog,
    super.allowSnapshotting = true,
    super.barrierDismissible = false,
    super.traversalEdgeBehavior,
    super.directionalTraversalEdgeBehavior,
  }) {
    assert(opaque);
  }

  /// Builds the primary contents of the route.
  final WidgetBuilder builder;

  @override
  Widget buildContent(BuildContext context) => builder(context);

  @override
  final bool maintainState;

  @override
  String get debugLabel => '${super.debugLabel}(${settings.name})';
}

mixin AntRouteTransitionMixin<T> on PageRoute<T> {
  /// Builds the primary contents of the route.
  @protected
  Widget buildContent(BuildContext context);

  @override
  Duration get transitionDuration => const Duration(milliseconds: 300);

  @override
  Color? get barrierColor => null;

  @override
  String? get barrierLabel => null;

  @override
  bool canTransitionTo(TransitionRoute<dynamic> nextRoute) {
    // 下一页是全屏弹窗或非 Ant 页面时，当前页保持不动。
    return nextRoute is AntRouteTransitionMixin && !nextRoute.fullscreenDialog;
  }

  @override
  bool canTransitionFrom(TransitionRoute<dynamic> previousRoute) {
    return previousRoute is PageRoute && !fullscreenDialog;
  }

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) {
    return Semantics(
      scopesRoute: true,
      explicitChildNodes: true,
      child: buildContent(context),
    );
  }

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final bool cupertinoStyle =
        defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.macOS;
    // 手势拖动时需要线性跟手
    final bool linear = popGestureInProgress;
    Animation<double> curved(Animation<double> parent) =>
        linear
            ? parent
            : parent.drive(CurveTween(curve: Curves.easeInOutCubic));
    final TextDirection textDirection = Directionality.of(context);

    if (fullscreenDialog) {
      return SlideTransition(
        position: curved(
          animation,
        ).drive(Tween(begin: const Offset(0, 1), end: Offset.zero)),
        child: child,
      );
    }

    if (cupertinoStyle) {
      return SlideTransition(
        position: curved(
          secondaryAnimation,
        ).drive(Tween(begin: Offset.zero, end: const Offset(-1 / 3, 0))),
        textDirection: textDirection,
        transformHitTests: false,
        child: SlideTransition(
          position: curved(
            animation,
          ).drive(Tween(begin: const Offset(1, 0), end: Offset.zero)),
          textDirection: textDirection,
          child: _AntBackGesture<T>(route: this, child: child),
        ),
      );
    }

    return FadeTransition(
      opacity: curved(animation),
      child: SlideTransition(
        position: curved(
          animation,
        ).drive(Tween(begin: const Offset(0, 0.06), end: Offset.zero)),
        child: child,
      ),
    );
  }
}

class AntPage<T> extends Page<T> {
  /// Creates an Ant page.
  const AntPage({
    required this.child,
    this.maintainState = true,
    this.fullscreenDialog = false,
    this.allowSnapshotting = true,
    super.key,
    super.canPop,
    super.onPopInvoked,
    super.name,
    super.arguments,
    super.restorationId,
  });

  /// The content to be shown in the [Route] created by this page.
  final Widget child;

  /// {@macro flutter.widgets.ModalRoute.maintainState}
  final bool maintainState;

  /// {@macro flutter.widgets.PageRoute.fullscreenDialog}
  final bool fullscreenDialog;

  /// {@macro flutter.widgets.TransitionRoute.allowSnapshotting}
  final bool allowSnapshotting;

  @override
  Route<T> createRoute(BuildContext context) {
    return _PageBasedAntPageRoute<T>(
      page: this,
      allowSnapshotting: allowSnapshotting,
    );
  }
}

// A page-based version of AntPageRoute.
//
// This route uses the builder from the page to build its content. This ensures
// the content is up to date after page updates.
class _PageBasedAntPageRoute<T> extends PageRoute<T>
    with AntRouteTransitionMixin<T> {
  _PageBasedAntPageRoute({required AntPage<T> page, super.allowSnapshotting})
    : super(settings: page) {
    assert(opaque);
  }

  AntPage<T> get _page => settings as AntPage<T>;

  @override
  Widget buildContent(BuildContext context) {
    return _page.child;
  }

  @override
  bool get maintainState => _page.maintainState;

  @override
  bool get fullscreenDialog => _page.fullscreenDialog;

  @override
  String get debugLabel => '${super.debugLabel}(${_page.name})';
}
