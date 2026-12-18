import 'package:antd_flutter_example/pages/action_sheet_page.dart';
import 'package:antd_flutter_example/pages/alert_page.dart';
import 'package:antd_flutter_example/pages/app_bar_page.dart';
import 'package:antd_flutter_example/pages/avatar_page.dart';
import 'package:antd_flutter_example/pages/badge_page.dart';
import 'package:antd_flutter_example/pages/breadcrumb_page.dart';
import 'package:antd_flutter_example/pages/button_page.dart';
import 'package:antd_flutter_example/pages/calendar_datetime_picker_page.dart';
import 'package:antd_flutter_example/pages/calendar_picker_cell_page.dart';
import 'package:antd_flutter_example/pages/calendar_picker_page.dart';
import 'package:antd_flutter_example/pages/card_page.dart';
import 'package:antd_flutter_example/pages/cascader_picker_page.dart';
import 'package:antd_flutter_example/pages/cell_page.dart';
import 'package:antd_flutter_example/pages/checkbox_page.dart';
import 'package:antd_flutter_example/pages/collapse_page.dart';
import 'package:antd_flutter_example/pages/dialog_page.dart';
import 'package:antd_flutter_example/pages/divider_page.dart';
import 'package:antd_flutter_example/pages/empty_page.dart';
import 'package:antd_flutter_example/pages/form_page.dart';
import 'package:antd_flutter_example/pages/grid_page.dart';
import 'package:antd_flutter_example/pages/image_page.dart';
import 'package:antd_flutter_example/pages/images_wall_page.dart';
import 'package:antd_flutter_example/pages/input_number_page.dart';
import 'package:antd_flutter_example/pages/input_page.dart';
import 'package:antd_flutter_example/pages/list_page.dart';
import 'package:antd_flutter_example/pages/mask_page.dart';
import 'package:antd_flutter_example/pages/modal_page.dart';
import 'package:antd_flutter_example/pages/picker_page.dart';
import 'package:antd_flutter_example/pages/popup_page.dart';
import 'package:antd_flutter_example/pages/progress_page.dart';
import 'package:antd_flutter_example/pages/radio_page.dart';
import 'package:antd_flutter_example/pages/rate_page.dart';
import 'package:antd_flutter_example/pages/scaffold_page.dart';
import 'package:antd_flutter_example/pages/search_bar_page.dart';
import 'package:antd_flutter_example/pages/segmented_page.dart';
import 'package:antd_flutter_example/pages/select_page.dart';
import 'package:antd_flutter_example/pages/space_page.dart';
import 'package:antd_flutter_example/pages/stepper_page.dart';
import 'package:antd_flutter_example/pages/switch_page.dart';
import 'package:antd_flutter_example/pages/tab_bar_page.dart';
import 'package:antd_flutter_example/pages/tabs_page.dart';
import 'package:antd_flutter_example/pages/tag_page.dart';
import 'package:antd_flutter_example/pages/text_area_page.dart';
import 'package:antd_flutter_example/pages/timeline_page.dart';
import 'package:antd_flutter_example/pages/toast_page.dart';
import 'package:antd_flutter_example/pages/upload_page.dart';
import 'package:antd_flutter_example/pages/verification_code_input_page.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:trionesdev_antd_mobile/trionesdev_antd_mobile.dart';

import 'pages/calendar_datetime_picker_cell_page.dart';
import 'pages/calendar_page.dart';
import 'pages/date_picker_cell_page.dart';
import 'pages/date_picker_page.dart';
import 'pages/steps_page.dart';

void main() {
  // debugPaintSizeEnabled = true;
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return AntApp(
      title: 'Flutter Demo',
      locale: Locale('zh'),
      localizationsDelegates: [
        AntdLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      supportedLocales: [Locale('zh'), Locale('en')],
      theme: AntThemeData(
        // colorPrimary: AntColors.gold,
      ),
      routes: {
        '/scaffold': (context) => ScaffoldPage(),
        '/avatar': (context) => AvatarPage(),
        '/button': (context) => ButtonPage(),
        '/calendar-datetime-picker-cell': (context) => CalendarDatetimePickerCellPage(),
        '/input': (context) => InputPage(),
        '/form': (context) => FormPage(),
        '/app-bar': (context) => AppBarPage(),
        '/grid': (context) => GridPage(),
        '/tab-bar': (context) => TabBarPage(),
        '/list': (context) => ListPage(),
        '/space': (context) => SpacePage(),
        '/search-bar': (context) => SearchBarPage(),
        '/segmented': (context) => SegmentedPage(),
        '/select': (context) => SelectPage(),
        '/tag': (context) => TagPage(),
        '/popup': (context) => PopupPage(),
        '/picker': (context) => PickerPage(),
        '/cascader-picker': (context) => CascaderPickerPage(),
        '/cell': (context) => CellPage(),
        '/calendar-picker-cell': (context) => CalendarPickerCellPage(),
        '/calendar-picker': (context) => CalendarPickerPage(),
        '/calendar': (context) => CalendarPage(),
        '/card': (context) => CardPage(),
        '/calendar-datetime-picker': (context) => CalendarDatetimePickerPage(),
        '/modal': (context) => ModalPage(),
        '/toast': (context) => ToastPage(),
        '/divider': (context) => DividerPage(),
        '/alert': (context) => AlertPage(),
        '/steps': (context) => StepsPage(),
        '/switch': (context) => SwitchPage(),
        '/mask': (context) => MaskPage(),
        '/badge': (context) => BadgePage(),
        '/upload': (context) => UploadPage(),
        '/images-wall': (context) => ImagesWallPage(),
        '/action-sheet': (context) => ActionSheetPage(),
        '/timeline': (context) => TimelinePage(),
        '/empty': (context) => EmptyPage(),
        '/breadcrumb': (context) => BreadcrumbPage(),
        '/tabs': (context) => TabsPage(),
        '/progress': (context) => ProgressPage(),
        '/radio': (context) => RadioPage(),
        '/checkbox': (context) => CheckboxPage(),
        '/date-picker-cell': (context) => DatePickerCellPage(),
        '/date-picker': (context) => DatePickerPage(),
        '/dialog': (context) => DialogPage(),
        '/rate': (context) => RatePage(),
        '/input-number': (context) => InputNumberPage(),
        '/stepper': (context) => StepperPage(),
        '/text-area': (context) => TextAreaPage(),
        '/image': (context) => ImagePage(),
        '/collapse': (context) => CollapsePage(),
        '/verification-code-input': (context) => VerificationCodeInputPage(),
      },
      home: const MyHomePage(title: 'Ant Mobile Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  static const StateStyle _itemStyle = StateStyle(
    style: Style(
      padding: StylePadding(left: 16, right: 16, top: 16, bottom: 16),
    ),
  );

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return SafeArea(
      child: AntScaffold(
        appBar: AntAppBar(showBack: false, titleText: widget.title),
        body: ListView(
          children: [
            AntListItem(
              style: _itemStyle,
              title: Text('Scaffold 脚手架'),
              onTap: () {
                Navigator.pushNamed(context, '/scaffold');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('Avatar 头像'),
              onTap: () {
                Navigator.pushNamed(context, '/avatar');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('Button 按钮'),
              onTap: () {
                Navigator.pushNamed(context, '/button');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('CalendarDatetimePickerCell 日历时间选择单元格'),
              onTap: () {
                Navigator.pushNamed(context, '/calendar-datetime-picker-cell');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('Input 输入框'),
              onTap: () {
                Navigator.pushNamed(context, '/input');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('Form 表单'),
              onTap: () {
                Navigator.pushNamed(context, '/form');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('AppBar 导航栏'),
              onTap: () {
                Navigator.pushNamed(context, '/app-bar');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('Grid 栅格'),
              onTap: () {
                Navigator.pushNamed(context, '/grid');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('TabBar 标签栏'),
              onTap: () {
                Navigator.pushNamed(context, '/tab-bar');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('List 列表'),
              onTap: () {
                Navigator.pushNamed(context, '/list');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('Space 间距'),
              onTap: () {
                Navigator.pushNamed(context, '/space');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('SearchBar 搜索栏'),
              onTap: () {
                Navigator.pushNamed(context, '/search-bar');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('Select 列表选择器'),
              onTap: () {
                Navigator.pushNamed(context, '/select');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('Tag 标签'),
              onTap: () {
                Navigator.pushNamed(context, '/tag');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('Popup 弹框'),
              onTap: () {
                Navigator.pushNamed(context, '/popup');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('Picker 选择器'),
              onTap: () {
                Navigator.pushNamed(context, '/picker');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('CascasderPicker 级联选择器'),
              onTap: () {
                Navigator.pushNamed(context, '/cascader-picker');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('Cell 单元格'),
              onTap: () {
                Navigator.pushNamed(context, '/cell');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('CalendarPickerCell 日历选择器单元格'),
              onTap: () {
                Navigator.pushNamed(context, '/calendar-picker-cell');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('CalendarPicker 日历选择器'),
              onTap: () {
                Navigator.pushNamed(context, '/calendar-picker');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('Calendar 日历'),
              onTap: () {
                Navigator.pushNamed(context, '/calendar');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('Card 卡片'),
              onTap: () {
                Navigator.pushNamed(context, '/card');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('CalendarDatetimePicker 日历时间选择器'),
              onTap: () {
                Navigator.pushNamed(context, '/calendar-datetime-picker');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('Modal 模态框'),
              onTap: () {
                Navigator.pushNamed(context, '/modal');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('Toast 轻提示'),
              onTap: () {
                Navigator.pushNamed(context, '/toast');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('Divider 分割线'),
              onTap: () {
                Navigator.pushNamed(context, '/divider');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('Alert 告警提示'),
              onTap: () {
                Navigator.pushNamed(context, '/alert');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('Steps 步骤条'),
              onTap: () {
                Navigator.pushNamed(context, '/steps');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('Switch 开关'),
              onTap: () {
                Navigator.pushNamed(context, '/switch');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('Segmented 分段控制器'),
              onTap: () {
                Navigator.pushNamed(context, '/segmented');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('Mask 背景蒙层'),
              onTap: () {
                Navigator.pushNamed(context, '/mask');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('Badge 徽标'),
              onTap: () {
                Navigator.pushNamed(context, '/badge');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('Upload 上传'),
              onTap: () {
                Navigator.pushNamed(context, '/upload');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('ImagesWall 图片墙'),
              onTap: () {
                Navigator.pushNamed(context, '/images-wall');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('ActionSheet 操作面板'),
              onTap: () {
                Navigator.pushNamed(context, '/action-sheet');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('Timeline 时间轴'),
              onTap: () {
                Navigator.pushNamed(context, '/timeline');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('Empty 空状态'),
              onTap: () {
                Navigator.pushNamed(context, '/empty');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('Breadcrumb 面包屑'),
              onTap: () {
                Navigator.pushNamed(context, '/breadcrumb');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('TabBar 导航栏'),
              onTap: () {
                Navigator.pushNamed(context, '/tab-bar');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('Tabs 标签页'),
              onTap: () {
                Navigator.pushNamed(context, '/tabs');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('Progress 进度条'),
              onTap: () {
                Navigator.pushNamed(context, '/progress');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('Radio 单选框'),
              onTap: () {
                Navigator.pushNamed(context, '/radio');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('Checkbox 复选框'),
              onTap: () {
                Navigator.pushNamed(context, '/checkbox');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('Dialog 对话框'),
              onTap: () {
                Navigator.pushNamed(context, '/dialog');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('Rate 评分'),
              onTap: () {
                Navigator.pushNamed(context, '/rate');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('InputNumber 数字输入框'),
              onTap: () {
                Navigator.pushNamed(context, '/input-number');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('Stepper 步进器'),
              onTap: () {
                Navigator.pushNamed(context, '/stepper');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('TextArea 文本域'),
              onTap: () {
                Navigator.pushNamed(context, '/text-area');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('Image 图片'),
              onTap: () {
                Navigator.pushNamed(context, '/image');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('Collapse 折叠面板'),
              onTap: () {
                Navigator.pushNamed(context, '/collapse');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('DatePickerCell 日期选择器单元格'),
              onTap: () {
                Navigator.pushNamed(context, '/date-picker-cell');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('DatePicker 日期选择器'),
              onTap: () {
                Navigator.pushNamed(context, '/date-picker');
              },
            ),
            AntListItem(
              style: _itemStyle,
              title: Text('VerificationCodeInput 验证码输入框'),
              onTap: () {
                Navigator.pushNamed(context, '/verification-code-input');
              },
            ),
          ],
        ), // This trailing comma makes auto-formatting nicer for build methods.
      ),
    );
  }
}
