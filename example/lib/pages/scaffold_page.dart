import 'package:flutter/widgets.dart';
import 'package:trionesdev_antd_mobile/trionesdev_antd_mobile.dart';

class ScaffoldPage extends StatefulWidget {
  const ScaffoldPage({super.key});

  @override
  State<StatefulWidget> createState() => _ScaffoldPageState();
}

class _ScaffoldPageState extends State<ScaffoldPage> {
  @override
  Widget build(BuildContext context) {
    return AntScaffold(
      appBar: AntAppBar(title: Text("Scaffold 脚手架"),),
      bottomNavigationBar: AntTabBar(
        children: [
          AntTabBarItem(
            icon: Icon(AntIcons.homeOutline),
            label: Text("首页"),
            antKey: 'index',
          ),
          AntTabBarItem(
            icon: Icon(AntIcons.searchOutline),
            label: Text("搜索"),
            antKey: 'search',
          ),
          AntTabBarItem(
            icon: Icon(AntIcons.userOutline),
            label: Text("我的"),
            antKey: 'my',
          ),
        ],
      ),
    );
  }
}
