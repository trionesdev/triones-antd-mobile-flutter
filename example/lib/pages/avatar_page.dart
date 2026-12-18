import 'package:antd_flutter_example/demo_block.dart';
import 'package:flutter/widgets.dart';
import 'package:trionesdev_antd_mobile/trionesdev_antd_mobile.dart';

class AvatarPage  extends StatefulWidget{
  const AvatarPage({super.key});

  @override
  State<StatefulWidget> createState()=>_AvatarPageState();
}

class _AvatarPageState extends State<AvatarPage>{

  @override
  Widget build(BuildContext context) {
    return AntScaffold(
      appBar: AntAppBar(
        title: Text('Avatar 头像'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            DemoBlock(title: "基本使用",child: Column(
              spacing: 10,
              children: [
                AntSpace(children: [
                  AntAvatar(shape: AntAvatarShape.circle,diameter: 64,icon: Icon(AntIcons.userOutline),),
                  AntAvatar(shape: AntAvatarShape.circle,diameter: 40,icon: Icon(AntIcons.userOutline),),
                  AntAvatar(shape: AntAvatarShape.circle,diameter: 32,icon: Icon(AntIcons.userOutline),),
                ],),
                AntSpace(children: [
                  AntAvatar(shape: AntAvatarShape.square,diameter: 64,icon: Icon(AntIcons.userOutline),),
                  AntAvatar(shape: AntAvatarShape.square,diameter: 40,icon: Icon(AntIcons.userOutline),),
                  AntAvatar(shape: AntAvatarShape.square,diameter: 32,icon: Icon(AntIcons.userOutline),),
                ],)
              ],
            ),)
          ],
        ),
      ),
    );
  }

}