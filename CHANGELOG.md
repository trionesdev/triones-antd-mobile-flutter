## 0.0.1

* TODO: Describe initial release.

## 0.0.3

* 添加组件，VerificationCodeInput,Process

## 0.0.4

* 添加组件，Steps

## 0.0.5
* 修改SearchBar的图标
## 0.0.5-beta.0
* 添加DatePicker,DatePickerCell组件
## 0.0.5-beta.1
* 优化Cell组件
## 0.0.5-beta.2
* 优化Input组件，增加 variant 属性，支持 多种变体

## 0.0.5-beta.3
* 优化Input组件

## 0.0.5-beta.4
* 优化 AntVerificationCodeInput，Input 组件

## 未发布

支持 Flutter 3.50+，移除对 Material / Cupertino 的依赖。

### 不兼容变更

* 最低要求 Flutter 3.50.0。
* `AntApp` 改为基于 `WidgetsApp`：移除 `scaffoldMessengerKey`、`debugShowMaterialGrid`、
  `themeAnimationDuration`、`themeAnimationCurve`、`themeAnimationStyle`、
  `checkerboardRasterCacheImages`、`checkerboardOffscreenLayers` 参数。
* 移除 `AntThemeData.toMaterialThemeData()`、`toMaterialThemeMode()`、`AntScaffoldMessenger`。
* `AntApp` 内不再提供 `Theme`、`ScaffoldMessenger`、`MaterialLocalizations`。
  应用中如需使用 Material 组件，请引入 `material_ui` 包并自行包裹。
* `AntdLocalizations.localizationsDelegates` 不再包含 Material / Cupertino 的本地化代理。
* 移除 `photo_view` 依赖，图片预览改用 `InteractiveViewer`。
* 页面转场改为自实现：iOS / macOS 为水平滑动（支持左边缘右滑返回），其他平台为淡入上移。
  不再支持 Android 预测性返回动画。

### AntButton 优化

* 显式 `variant` 现在优先于 `type`：`type: primary` 搭配 `outlined` / `filled` / `text` / `link`
  时不再渲染成实心按钮，也修复了 `filled` 下的浅底白字。
* 增加按下、悬停、键盘聚焦反馈；`StateStyle` 的 `hovered`、`focused` 现在生效。
* 支持回车 / 空格触发。
* 按下时保留自定义背景色；过长文字单行省略。
* 图标默认尺寸随按钮大小变化（小 14 / 中 16 / 大 18），可在 `Icon` 上指定 `size` 覆盖。

### 修复

* `AntCollapsePanel` 销毁时不再抛出 `Looking up a deactivated widget's ancestor is unsafe`。
