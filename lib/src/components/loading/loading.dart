import 'package:flutter/widgets.dart';
import '../base/spinner.dart';
import '../base/palette.dart';

/// @component AntSpinLoading
class AntSpinLoading extends StatefulWidget {
  const AntSpinLoading({
    super.key,
    this.backgroundColor,
    this.color = AntPalette.grey,
  });

  /// @description 背景颜色
  /// @default null
  final Color? backgroundColor;

  /// @description 颜色
  /// @default null
  final Color? color;

  @override
  State<StatefulWidget> createState() => _AntSpinLoadingState();
}

class _AntSpinLoadingState extends State<AntSpinLoading> {
  @override
  Widget build(BuildContext context) {
    return UnconstrainedBox(
      child: AntSpinner(
        color: widget.color,
        backgroundColor: widget.backgroundColor,
      ),
    );
  }
}
