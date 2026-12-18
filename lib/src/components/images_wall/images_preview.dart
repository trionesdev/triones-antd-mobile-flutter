import 'package:flutter/widgets.dart';
import 'package:trionesdev_antd_mobile/trionesdev_antd_mobile.dart';
import '../base/palette.dart';

class ImagesPreview extends StatefulWidget {
  const ImagesPreview({
    super.key,
    required this.images,
    this.heroTags,
    this.initialIndex = 0,
    this.title,
  });

  final List<ImageProvider> images;
  final List<Object>? heroTags;
  final int initialIndex;
  final String? title;

  @override
  State<ImagesPreview> createState() => _ImagesPreviewState();
}

class _ImagesPreviewState extends State<ImagesPreview> {
  late final PageController _pageController;
  late int _index;

  /// 当前图片放大时禁止翻页，让拖动用于平移图片
  bool _zoomed = false;

  @override
  void initState() {
    super.initState();
    final maxIndex =
        widget.images.isEmpty ? 0 : widget.images.length - 1;
    _index = widget.initialIndex.clamp(0, maxIndex);
    _pageController = PageController(initialPage: _index);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.images.length;
    if (total == 0) {
      return const SizedBox.shrink();
    }

    return SafeArea(
      child: AntScaffold(
        appBar: AntAppBar(
          toolbarHeight: 50,
          title: Text(widget.title ?? '图片预览'),
        ),
        body: ColoredBox(
          color: AntPalette.black,
          child: PageView.builder(
            controller: _pageController,
            physics: _zoomed
                ? const NeverScrollableScrollPhysics()
                : const BouncingScrollPhysics(),
            itemCount: total,
            onPageChanged: (i) {
              setState(() {
                _index = i;
                _zoomed = false;
              });
            },
            itemBuilder: (context, index) {
              final tag = widget.heroTags?.elementAtOrNull(index) ?? index;
              return _ZoomableImage(
                image: widget.images[index],
                heroTag: tag,
                onZoomChanged: (zoomed) {
                  if (zoomed != _zoomed) {
                    setState(() => _zoomed = zoomed);
                  }
                },
              );
            },
          ),
        ),
        bottomNavigationBar: Container(
          alignment: Alignment.center,
          height: 48,
          padding: const EdgeInsets.all(8),
          decoration: const BoxDecoration(color: AntPalette.black54),
          child: Text(
            '${_index + 1}/$total',
            style: const TextStyle(color: AntPalette.white),
          ),
        ),
      ),
    );
  }
}

/// 支持双指缩放与双击放大的图片。
class _ZoomableImage extends StatefulWidget {
  const _ZoomableImage({
    required this.image,
    required this.heroTag,
    required this.onZoomChanged,
  });

  final ImageProvider image;
  final Object heroTag;
  final ValueChanged<bool> onZoomChanged;

  @override
  State<_ZoomableImage> createState() => _ZoomableImageState();
}

class _ZoomableImageState extends State<_ZoomableImage> {
  static const double _doubleTapScale = 2;

  final TransformationController _controller = TransformationController();
  Offset _tapPosition = Offset.zero;
  bool _zoomed = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_handleTransform);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTransform() {
    final bool zoomed = _controller.value.getMaxScaleOnAxis() > 1.01;
    if (zoomed != _zoomed) {
      setState(() => _zoomed = zoomed);
      widget.onZoomChanged(zoomed);
    }
  }

  void _toggleZoom() {
    if (_zoomed) {
      _controller.value = Matrix4.identity();
      return;
    }
    const double shift = 1 - _doubleTapScale;
    _controller.value = Matrix4.identity()
      ..translateByDouble(
        _tapPosition.dx * shift,
        _tapPosition.dy * shift,
        0,
        1,
      )
      ..scaleByDouble(_doubleTapScale, _doubleTapScale, 1, 1);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onDoubleTapDown: (details) => _tapPosition = details.localPosition,
      onDoubleTap: _toggleZoom,
      child: InteractiveViewer(
        transformationController: _controller,
        panEnabled: _zoomed,
        minScale: 1,
        maxScale: 4,
        child: SizedBox.expand(
          child: Hero(
            tag: widget.heroTag,
            child: Image(image: widget.image, fit: BoxFit.contain),
          ),
        ),
      ),
    );
  }
}
