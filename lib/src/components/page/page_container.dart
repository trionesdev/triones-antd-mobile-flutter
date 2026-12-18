import 'package:flutter/widgets.dart';

import '../base/palette.dart';
import '../scaffold/scaffold.dart';

class AntPageContainer extends StatefulWidget {
  const AntPageContainer({
    super.key,
    this.appBar,
    this.body,
    this.bottomNavigationBar,
    this.backgroundColor = AntPalette.white,
  });

  final PreferredSizeWidget? appBar;
  final Widget? body;
  final Widget? bottomNavigationBar;
  final Color? backgroundColor;

  @override
  State<StatefulWidget> createState() => _AntPageContainerState();
}

class _AntPageContainerState extends State<AntPageContainer> {
  @override
  Widget build(BuildContext context) {
    return AntScaffold(
      appBar: widget.appBar,
      body: widget.body,
      bottomNavigationBar: widget.bottomNavigationBar,
      backgroundColor: widget.backgroundColor,
    );
  }
}
