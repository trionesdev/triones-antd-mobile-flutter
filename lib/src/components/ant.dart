import 'package:flutter/widgets.dart';

import 'base/palette.dart';
import 'base/surface.dart';

class Ant extends StatefulWidget {
  const Ant({super.key, this.child, this.color});
  final Color? color;
  final Widget? child;

  @override
  State<StatefulWidget> createState() => _AntState();
}

class _AntState extends State<Ant> {
  @override
  Widget build(BuildContext context) {
    return AntSurface(
      color: widget.color ?? AntPalette.white,
      child: widget.child ?? const SizedBox.shrink(),
    );
  }
}
