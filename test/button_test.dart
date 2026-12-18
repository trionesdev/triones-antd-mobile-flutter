import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trionesdev_antd_mobile/trionesdev_antd_mobile.dart';

Widget _app(Widget child) =>
    AntApp(home: AntScaffold(body: Center(child: child)));

Color? _background(WidgetTester tester) {
  final DecoratedBox box = tester.widget(
    find.descendant(
      of: find.byType(AntButton),
      matching: find.byType(DecoratedBox),
    ),
  );
  return (box.decoration as ShapeDecoration).color;
}

void main() {
  testWidgets('primary + filled 使用浅底深字', (tester) async {
    await tester.pumpWidget(
      _app(
        AntButton(
          type: AntButtonType.primary,
          variant: AntButtonVariant.filled,
          text: 'ok',
          onPressed: () {},
        ),
      ),
    );
    final Color? text = tester.widget<Text>(find.text('ok')).style?.color;
    expect(text, isNot(const Color(0xFFFFFFFF)));
    expect(_background(tester)!.a, lessThan(0.1));
  });

  testWidgets('按下时背景变化，松手恢复，自定义背景色不丢失', (tester) async {
    const Color custom = Color(0xFF00AA00);
    await tester.pumpWidget(
      _app(
        AntButton(
          type: AntButtonType.primary,
          text: 'ok',
          style: const StateStyle(style: Style(backgroundColor: custom)),
          onPressed: () {},
        ),
      ),
    );
    expect(_background(tester), custom);
    final TestGesture gesture = await tester.startGesture(
      tester.getCenter(find.text('ok')),
    );
    await tester.pump(const Duration(milliseconds: 200));
    final Color pressed = _background(tester)!;
    expect(pressed, isNot(custom));
    expect(pressed.g, greaterThan(pressed.r));
    await gesture.up();
    await tester.pump();
    expect(_background(tester), custom);
  });

  testWidgets('键盘聚焦后回车和空格触发', (tester) async {
    int taps = 0;
    await tester.pumpWidget(
      _app(AntButton(text: 'ok', onPressed: () => taps++)),
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.pump();
    expect(taps, 2);
  });

  testWidgets('长文字截断而不溢出', (tester) async {
    await tester.pumpWidget(
      _app(
        SizedBox(
          width: 100,
          child: AntButton(text: '很长的按钮文字' * 5, onPressed: () {}),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('在不限宽的 Row 中按内容撑开', (tester) async {
    await tester.pumpWidget(
      _app(Row(children: [AntButton(text: 'ok', onPressed: () {})])),
    );
    expect(tester.takeException(), isNull);
    expect(tester.getSize(find.byType(AntButton)).width, lessThan(100));
  });

  for (final AntSize size in AntSize.values) {
    for (final AntButtonShape shape in AntButtonShape.values) {
      testWidgets('纯图标按钮不溢出 (${size.name}, ${shape.name})', (tester) async {
        await tester.pumpWidget(
          _app(
            AntButton(
              size: size,
              shape: shape,
              icon: const Icon(AntIcons.addOutline),
              onPressed: () {},
            ),
          ),
        );
        expect(tester.takeException(), isNull);
        final Size button = tester.getSize(find.byType(AntButton));
        final Size icon = tester.getSize(find.byType(Icon));
        expect(button.width, button.height);
        expect(icon.width, lessThan(button.width));
      });
    }
  }
}
