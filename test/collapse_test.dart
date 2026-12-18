import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trionesdev_antd_mobile/trionesdev_antd_mobile.dart';

Widget _app(Widget child) => AntApp(home: AntScaffold(body: child));

const AntCollapsePanel _a = AntCollapsePanel(
  antKey: 'a',
  title: Text('A'),
  content: Text('内容A'),
);
const AntCollapsePanel _b = AntCollapsePanel(antKey: 'b', title: Text('B'));

void main() {
  testWidgets('移除单个面板和整个折叠面板都不报错', (tester) async {
    await tester.pumpWidget(_app(const AntCollapse(children: [_a, _b])));
    await tester.tap(find.text('A'));
    await tester.pump();
    expect(find.text('内容A'), findsOneWidget);

    await tester.pumpWidget(_app(const AntCollapse(children: [_a])));
    expect(tester.takeException(), isNull);
    expect(find.text('内容A'), findsOneWidget);

    await tester.pumpWidget(_app(const SizedBox.shrink()));
    expect(tester.takeException(), isNull);
  });

  testWidgets('不在 AntCollapse 内的面板可以销毁', (tester) async {
    await tester.pumpWidget(_app(_a));
    await tester.pumpWidget(_app(const SizedBox.shrink()));
    expect(tester.takeException(), isNull);
  });
}
