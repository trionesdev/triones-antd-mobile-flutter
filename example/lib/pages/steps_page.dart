import 'package:antd_flutter_example/demo_block.dart';
import 'package:flutter/widgets.dart';
import 'package:trionesdev_antd_mobile/trionesdev_antd_mobile.dart';

class StepsPage extends StatefulWidget {
  const StepsPage({super.key});

  @override
  State<StatefulWidget> createState() => _StepsPageState();
}

class _StepsPageState extends State<StepsPage> {
  @override
  Widget build(BuildContext context) {
    return AntScaffold(
      appBar: AntAppBar(title: const Text("Steps 步骤条")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            DemoBlock(
              title: "基础用法",
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                child: AntSteps(
                  current: 1,
                  // itemMinWidth: 120,
                  stretch: false,
                  children: [
                    AntStepItem(
                      title: Text("步骤1"),
                      icon: Icon(AntIcons.clockCircleFill, color: AntColors.blue),
                    ),
                    AntStepItem(
                      title: Text("步骤2"),
                      subTitle: Text("描述信息"),
                      icon: Icon(AntIcons.clockCircleFill, color: AntColors.grey),
                    ),
                    AntStepItem(
                      title: Text("步骤3"),
                      subTitle: Text("描述信息"),
                      icon: Icon(AntIcons.clockCircleFill, color: AntColors.grey),
                    ),
                    AntStepItem(
                      title: Text("步骤4"),
                      subTitle: Text("描述信息"),
                      icon: Icon(AntIcons.clockCircleFill, color: AntColors.grey),
                    ),
                    AntStepItem(
                      title: Text("步骤5"),
                      subTitle: Text("描述信息"),
                      icon: Icon(AntIcons.clockCircleFill, color: AntColors.grey),
                    ),
                    AntStepItem(
                      title: Text("步骤6", softWrap: false),
                      subTitle: Text("描述信息", softWrap: false, maxLines: 1),
                      icon: Icon(AntIcons.clockCircleFill, color: AntColors.grey),
                    ),
                  ],
                ),
              ),
            ),
            DemoBlock(
              title: "基础用法（拉伸）",
              child: AntSteps(
                current: 1,
                stretch: true,
                children: [
                  AntStepItem(title: Text("步骤1")),
                  AntStepItem(title: Text("步骤2"), subTitle: Text("描述信息")),
                  AntStepItem(title: Text("步骤3"), subTitle: Text("描述信息")),
                  AntStepItem(title: Text("步骤3"), subTitle: Text("描述信息")),
                  AntStepItem(title: Text("步骤3"), subTitle: Text("描述信息")),
                  AntStepItem(title: Text("步骤3"), subTitle: Text("描述信息")),
                ],
              ),
            ),
            DemoBlock(
              title: "横向步骤条失败",
              child: AntSteps(
                current: 2,
                stretch: true,
                children: [
                  AntStepItem(title: Text("步骤1")),
                  AntStepItem(title: Text("步骤2"), subTitle: Text("描述信息")),
                  AntStepItem(
                    title: Text("步骤3"),
                    subTitle: Text("描述信息"),
                    status: AntStepStatus.error,
                  ),
                  AntStepItem(title: Text("步骤4"), subTitle: Text("描述信息")),
                ],
              ),
            ),
            DemoBlock(
              title: "纵向步骤条",
              child: AntSteps(
                direction: AntStepsDirection.vertical,
                children: [
                  AntStepItem(title: Text("步骤1")),
                  AntStepItem(title: Text("步骤2"), subTitle: Text("描述信息")),
                  AntStepItem(title: Text("步骤3"), subTitle: Text("描述信息")),
                  AntStepItem(title: Text("步骤4"), subTitle: Text("描述信息")),
                  AntStepItem(title: Text("步骤5"), subTitle: Text("描述信息")),
                  AntStepItem(title: Text("步骤6"), subTitle: Text("描述信息")),
                  AntStepItem(
                    title: Text("步骤7"),
                    subTitle: Text(
                      "描述信息收拾收拾双手合十试婚纱胡莎莎婚纱啥啥啥是收拾收拾手抓手抓手抓手抓手抓手抓手抓手抓手抓手抓手抓手抓手抓手抓手抓手抓手抓手抓手抓手抓手抓手抓手抓手抓手抓手抓手抓手抓手",
                    ),
                  ),
                ],
              ),
            ),
            DemoBlock(
              title: "自定义图标及大小",
              child: AntSteps(
                direction: AntStepsDirection.vertical,
                iconSize: 16,
                current: 2,
                children: [
                  AntStepItem(
                    title: Text("步骤1"),
                    icon: Icon(
                      AntIcons.checkCircleFill,
                      size: 16,
                      color: AntColors.blue,
                    ),
                  ),
                  AntStepItem(
                    title: Text("步骤2"),
                    subTitle: Text("描述信息"),
                    icon: Icon(
                      AntIcons.checkCircleFill,
                      size: 16,
                      color: AntColors.blue,
                    ),
                  ),
                  AntStepItem(
                    title: Text("步骤3"),
                    subTitle: Text("描述信息"),
                    icon: Icon(
                      AntIcons.checkCircleFill,
                      size: 16,
                      color: AntColors.blue,
                    ),
                  ),
                  AntStepItem(
                    title: Text("步骤4"),
                    subTitle: Text("描述信息"),
                    icon: Icon(
                      AntIcons.checkCircleFill,
                      size: 16,
                      color: AntColors.grey,
                    ),
                  ),
                  AntStepItem(
                    title: Text("步骤5"),
                    subTitle: Text("描述信息"),
                    icon: Icon(
                      AntIcons.checkCircleFill,
                      size: 16,
                      color: AntColors.grey,
                    ),
                  ),
                ],
              ),
            ),
            DemoBlock(
              title: "扩展使用",
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                child: AntSteps(
                  current: 1,
                  // itemMinWidth: 120,
                  stretch: false,
                  children: [
                    AntStepItem(
                      // title: Text("步骤1"),
                      icon: AntProgress(
                        type: AntProgressType.circle,
                        percent: 50,
                        diameter: 30,
                        strokeWidth: 2,
                      ),
                    ),
                    AntStepItem(
                      // title: Text("步骤1"),
                      icon: AntProgress(
                        type: AntProgressType.circle,
                        percent: 50,
                        diameter: 30,
                        strokeWidth: 2,
                      ),
                    ),
                    AntStepItem(
                      // title: Text("步骤1"),
                      icon: AntProgress(
                        type: AntProgressType.circle,
                        percent: 50,
                        diameter: 30,
                        strokeWidth: 2,
                      ),
                    ),
                    AntStepItem(
                      // title: Text("步骤1"),
                      icon: AntProgress(
                        type: AntProgressType.circle,
                        percent: 50,
                        diameter: 30,
                        strokeWidth: 2,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
