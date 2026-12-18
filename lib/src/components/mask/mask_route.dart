import 'package:flutter/widgets.dart';
import 'package:trionesdev_antd_mobile/trionesdev_antd_mobile.dart';
import '../base/palette.dart';

class AntMaskRoute<T> extends PopupRoute<T> {
  AntMaskRoute({
    this.child,
    this.onMaskClick,
    this.clickMaskClose,
  });

  final Widget? child;
  final Function? onMaskClick;
  final bool? clickMaskClose;

  @override
  Color? get barrierColor => AntPalette.black38;

  @override
  bool get barrierDismissible => true;

  @override
  String? get barrierLabel => null;

  @override
  Duration get transitionDuration => Duration(milliseconds: 200);

  @override
  Widget buildPage(BuildContext context, Animation<double> animation,
      Animation<double> secondaryAnimation) {
    return Ant(
      color: AntPalette.transparent,
      child: GestureDetector(
        onTap: () {
          if (clickMaskClose == true) {
            Navigator.of(context).pop();
          }
          onMaskClick?.call();
        },
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AntPalette.transparent,
          ),
          child: child,
        ),
      ),
    );
  }
}
