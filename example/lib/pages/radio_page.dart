import 'package:antd_flutter_example/demo_block.dart';
import 'package:flutter/widgets.dart';
import 'package:trionesdev_antd_mobile/trionesdev_antd_mobile.dart';

class RadioPage extends StatefulWidget {
  const RadioPage({super.key});

  @override
  State<StatefulWidget> createState() => _RadioPageState();
}

class _RadioPageState extends State<RadioPage> {
  @override
  Widget build(BuildContext context) {
    return AntScaffold(
        appBar: AntAppBar(
          title: Text("Radio 单选框"),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              DemoBlock(
                title: "基础用法",
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AntRadio(onChange: (val) {
                      print(val);
                    },),
                    AntRadio(
                      label: Text("有描述的单选框"),
                      onChange: (val) {
                        print(val);
                      },
                    ),
                  ],
                ),
              ),
              DemoBlock(
                title: "选项组",
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AntRadioGroup(
                      defaultValue: "1",
                      onChange: (val) {
                        print(val);
                      },
                      children: [
                        AntRadio(
                          value: "1",
                          label: Text("第一项"),
                        ),
                        AntRadio(
                          value: "2",
                          label: Text("第二项"),
                        ),
                        AntRadio(
                          value: "3",
                          label: Text("第三项"),
                        ),
                      ],
                    )
                  ],
                ),
              ),
              DemoBlock(
                title: "沾满整行宽度",
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AntRadio(
                        block: true,
                        label: Container(
                          color: AntColors.grey,
                          child: Text(
                            "块级元素",
                          ),
                        )),
                    AntRadio(
                      label: Container(
                        color: AntColors.grey,
                        child: Text(
                          "非块级元素",
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              DemoBlock(
                title: "按钮样式",
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AntRadioButtonGroup(
                      defaultValue: "hongkong",
                      children: [
                        AntRadioButton(
                          label: Text("HongKong"),
                          value: "hongkong",
                        ),
                        AntRadioButton(
                          label: Text("ShangHai"),
                          value: "shanghai",
                        ),
                        AntRadioButton(
                          label: Text("NanJing"),
                          value: "nanjing",
                        ),
                        AntRadioButton(
                          label: Text("Suzhou"),
                          value: "suzhou",
                        ),
                      ],
                    )
                  ],
                ),
              )
            ],
          ),
        ));
  }
}
