import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trionesdev_antd_mobile/src/components/picker/picker_view.dart';
import 'package:trionesdev_antd_mobile/src/components/select/select_panel.dart';
import 'package:trionesdev_antd_mobile/trionesdev_antd_mobile.dart';

Widget _app(Widget home) => AntApp(
  locale: const Locale('zh'),
  localizationsDelegates: AntdLocalizations.localizationsDelegates,
  supportedLocales: const [Locale('zh'), Locale('en')],
  home: home,
);

/// 返回一个按钮页面，点击后执行 [onTap]。
Widget _trigger(void Function(BuildContext) onTap) => _app(
  AntScaffold(
    body: Builder(
      builder:
          (context) => Center(
            child: AntButton(text: 'open', onPressed: () => onTap(context)),
          ),
    ),
  ),
);

void main() {
  test('lib 不引用 material / cupertino', () {
    final Iterable<String> offenders = Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((f) => f.path.endsWith('.dart'))
        .where(
          (f) => RegExp(
            r'''^(import|export) ['"]package:(flutter/(material|cupertino)|material_ui|cupertino_ui)''',
            multiLine: true,
          ).hasMatch(f.readAsStringSync()),
        )
        .map((f) => f.path);
    expect(offenders, isEmpty);
  });

  testWidgets('AntScaffold 布局导航栏、内容与底部栏', (tester) async {
    await tester.pumpWidget(
      _app(
        AntScaffold(
          appBar: AntAppBar(titleText: '标题'),
          body: const SizedBox.expand(key: Key('body')),
          bottomNavigationBar: const SizedBox(key: Key('bar'), height: 50),
        ),
      ),
    );
    final Rect body = tester.getRect(find.byKey(const Key('body')));
    final Rect bar = tester.getRect(find.byKey(const Key('bar')));
    expect(body.top, 56);
    expect(body.bottom, bar.top);
    expect(bar.bottom, 600);
    expect(tester.getCenter(find.text('标题')).dx, 400);
    expect(tester.takeException(), isNull);
  });

  testWidgets('键盘弹出时内容区收缩', (tester) async {
    tester.view.viewInsets = const FakeViewPadding(bottom: 600);
    addTearDown(tester.view.resetViewInsets);
    await tester.pumpWidget(
      _app(const AntScaffold(body: SizedBox.expand(key: Key('body')))),
    );
    final double inset = 600 / tester.view.devicePixelRatio;
    expect(tester.getRect(find.byKey(const Key('body'))).bottom, 600 - inset);
  });

  testWidgets('路由跳转与返回按钮', (tester) async {
    await tester.pumpWidget(
      _trigger(
        (context) => Navigator.of(context).push(
          AntPageRoute<void>(
            builder: (_) => AntScaffold(appBar: AntAppBar(titleText: '第二页')),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('第二页'), findsOneWidget);
    await tester.tap(find.byIcon(AntIcons.leftOutline));
    await tester.pumpAndSettle();
    expect(find.text('第二页'), findsNothing);
  });

  testWidgets('iOS 左边缘右滑返回', (tester) async {
    await tester.pumpWidget(
      _trigger(
        (context) => Navigator.of(context).push(
          AntPageRoute<void>(
            builder: (_) => const AntScaffold(body: Text('第二页')),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.dragFrom(const Offset(5, 300), const Offset(600, 0));
    await tester.pumpAndSettle();
    expect(find.text('第二页'), findsNothing);
    // 返回后仍可正常交互
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('第二页'), findsOneWidget);
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

  testWidgets('AntInput 输入、占位文本与禁用', (tester) async {
    String? changed;
    await tester.pumpWidget(
      _app(
        AntScaffold(
          body: Column(
            children: [
              AntInput(placeholder: '请输入', onChange: (v) => changed = v),
              const AntInput(disabled: true, value: '禁用'),
              const AntTextArea(placeholder: '多行'),
            ],
          ),
        ),
      ),
    );
    expect(find.text('请输入'), findsOneWidget);
    await tester.enterText(find.byType(EditableText).first, 'abc');
    await tester.pump();
    expect(changed, 'abc');
    expect(find.text('请输入'), findsNothing);
    expect(
      tester.widget<EditableText>(find.byType(EditableText).at(1)).readOnly,
      isTrue,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('长按输入框弹出菜单并可全选', (tester) async {
    await tester.pumpWidget(
      _app(const AntScaffold(body: AntInput(value: 'hello world'))),
    );
    await tester.longPressAt(
      tester.getTopLeft(find.byType(EditableText)) + const Offset(8, 8),
    );
    await tester.pumpAndSettle();
    expect(find.text('全选'), findsOneWidget);
    await tester.tap(find.text('全选'));
    await tester.pumpAndSettle();
    final EditableText field = tester.widget(find.byType(EditableText));
    expect(field.controller.selection.end, 'hello world'.length);
    expect(tester.takeException(), isNull);
  });

  testWidgets('选择器从底部弹出，点击蒙层关闭', (tester) async {
    await tester.pumpWidget(
      _trigger(
        (context) => showPicker<void>(
          context: context,
          options: [AntPickerOption(label: '甲', value: 'a')],
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('甲'), findsOneWidget);
    expect(tester.getRect(find.byType(AntPickerView)).bottom, 600);
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    expect(find.byType(AntPickerView), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('对话框按钮关闭并回调', (tester) async {
    bool confirmed = false;
    await tester.pumpWidget(
      _trigger(
        (context) => AntModal.alert<void>(
          context: context,
          title: '提示',
          content: const Text('内容'),
          onConfirm: () => confirmed = true,
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('提示'), findsOneWidget);
    await tester.tap(find.text('确定'));
    await tester.pumpAndSettle();
    expect(confirmed, isTrue);
    expect(find.text('提示'), findsNothing);
  });

  testWidgets('禁用按钮不响应点击', (tester) async {
    int taps = 0;
    await tester.pumpWidget(
      _app(
        AntScaffold(
          body: Column(
            children: [
              AntButton(text: 'on', onPressed: () => taps++),
              AntButton(text: 'off', disabled: true, onPressed: () => taps++),
            ],
          ),
        ),
      ),
    );
    await tester.tap(find.text('on'));
    await tester.tap(find.text('off'));
    expect(taps, 1);
  });

  testWidgets('组件组合渲染无异常', (tester) async {
    await tester.pumpWidget(
      _app(
        AntScaffold(
          body: ListView(
            children: const [
              AntBadge(count: 1000, child: SizedBox(width: 40, height: 40)),
              AntBadge(child: SizedBox(width: 40, height: 40)),
              AntDivider(),
              AntDivider(child: Text('分割')),
              AntSpinLoading(),
            ],
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('999+'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    testWidgets('下拉刷新触发一次 (${platform.name})', (tester) async {
      int refreshed = 0;
      await tester.pumpWidget(
        _app(
          AntScaffold(
            body: SelectPanel(
              options: ValueNotifier<List<dynamic>>([
                for (int i = 0; i < 40; i++) {'label': '项$i', 'value': '$i'},
              ]),
              onRefresh: () async => refreshed++,
            ),
          ),
        ),
      );
      await tester.fling(find.text('项1'), const Offset(0, 400), 1000);
      await tester.pumpAndSettle();
      expect(refreshed, 1);
      expect(tester.takeException(), isNull);
      debugDefaultTargetPlatformOverride = null;
    }, variant: TargetPlatformVariant.only(platform));
  }
}
