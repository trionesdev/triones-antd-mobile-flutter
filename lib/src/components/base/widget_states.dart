import 'package:flutter/widgets.dart';

/// 维护组件当前的 [WidgetState] 集合。
mixin AntWidgetStateMixin<T extends StatefulWidget> on State<T> {
  Set<WidgetState> materialStates = <WidgetState>{};

  void setMaterialState(WidgetState state, bool isSet) {
    final bool changed =
        isSet ? materialStates.add(state) : materialStates.remove(state);
    if (changed) {
      setState(() {});
    }
  }
}
