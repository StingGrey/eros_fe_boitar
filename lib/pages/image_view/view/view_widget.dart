import 'dart:io';
import 'dart:math' as math;

import 'package:archive_async/archive_async.dart';
import 'package:eros_fe/adaptive/adaptive_environment.dart';
import 'package:eros_fe/common/controller/image_block_controller.dart';
import 'package:eros_fe/common/service/ehsetting_service.dart';
import 'package:eros_fe/component/exception/error.dart';
import 'package:eros_fe/const/eh_palette.dart';
import 'package:eros_fe/index.dart';
import 'package:eros_fe/network/api.dart';
import 'package:eros_fe/pages/gallery/controller/gallery_page_controller.dart';
import 'package:eros_fe/pages/image_view/controller/view_state.dart';
import 'package:eros_fe/pages/image_view/view/reader_image_gesture.dart';
import 'package:eros_fe/utils/gallery_image_export.dart';
import 'package:eros_fe/utils/share_service.dart';
import 'package:eros_fe/widget/app_modal.dart';
import 'package:eros_fe/widget/image/extended_saf_image_privider.dart';
import 'package:eros_fe/widget/liquid_glass_popup.dart';
import 'package:extended_image/extended_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:sleek_circular_slider/sleek_circular_slider.dart';

import '../common.dart';
import '../controller/view_controller.dart';

const double kPageViewPadding = 4.0;

class ViewErr509 extends StatelessWidget {
  const ViewErr509({super.key, required this.ser});
  final int ser;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 100,
            width: 100,
            constraints: const BoxConstraints(
              maxHeight: 100,
              maxWidth: 100,
            ),
            alignment: Alignment.center,
            child: Column(
              children: [
                Text(
                  '509',
                  style: TextStyle(
                    fontSize: 20,
                    color: CupertinoColors.systemPink.darkColor,
                  ),
                ),
                Expanded(
                  child: EhSvgFaIcon(
                    FontAwesomeIcons.fill,
                    size: 77,
                    color: CupertinoColors.systemPink.darkColor,
                  ),
                ),
              ],
            ),
          ),
          Text(
            '$ser',
            style: const TextStyle(
                color: CupertinoColors.secondarySystemBackground),
          ),
        ],
      ),
    );
  }
}

class ViewErr429 extends StatelessWidget {
  const ViewErr429({super.key, required this.ser});
  final int ser;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 100,
            width: 100,
            constraints: const BoxConstraints(
              maxHeight: 100,
              maxWidth: 100,
            ),
            alignment: Alignment.center,
            child: Column(
              children: [
                Text(
                  '429',
                  style: TextStyle(
                    fontSize: 20,
                    color: CupertinoColors.systemPink.darkColor,
                  ),
                ),
                Expanded(
                  child: EhSvgFaIcon(
                    FontAwesomeIcons.roadBarrier,
                    size: 77,
                    color: CupertinoColors.systemPink.darkColor,
                  ),
                ),
              ],
            ),
          ),
          Text(
            '$ser',
            style: const TextStyle(
                color: CupertinoColors.secondarySystemBackground),
          ),
        ],
      ),
    );
  }
}

class ViewAD extends StatelessWidget {
  const ViewAD({super.key, required this.ser});
  final int ser;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            margin: const EdgeInsets.only(bottom: 8),
            constraints: const BoxConstraints(
              maxHeight: 100,
              maxWidth: 100,
            ),
            alignment: Alignment.center,
            child: Column(
              children: [
                Text(
                  '',
                  style: TextStyle(
                    fontSize: 20,
                    color: CupertinoColors.systemPink.darkColor,
                  ),
                ),
                Expanded(
                  child: Center(
                    child: EhSvgIcon(
                      CupertinoIcons.xmark_shield_fill,
                      size: 80,
                      color: CupertinoColors.systemPink.darkColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Text(
            '$ser',
            style: const TextStyle(
                color: CupertinoColors.secondarySystemBackground),
          ),
        ],
      ),
    );
  }
}

class ViewError extends StatelessWidget {
  const ViewError({super.key, required this.ser, this.errInfo});
  final int ser;
  final String? errInfo;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      constraints: BoxConstraints(
        maxHeight: context.width * 0.8,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const EhSvgIcon(
            Icons.error,
            size: 60,
            color: Colors.red,
          ),
          Text(
            errInfo ?? '',
            maxLines: 20,
            style: const TextStyle(
                fontSize: 12, color: CupertinoColors.secondarySystemBackground),
          ),
          Text(
            '$ser',
            style: const TextStyle(
                color: CupertinoColors.secondarySystemBackground),
          ),
        ],
      ),
    );
  }
}

class ViewLoading extends StatelessWidget {
  const ViewLoading({
    super.key,
    this.ser,
    this.duration,
    this.progress,
    this.animationEnabled,
    this.debugLabel,
    this.label,
  });
  final int? ser;
  final Duration? duration;
  final double? progress;
  final bool? animationEnabled;
  final String? debugLabel;
  final String? label;

  @override
  Widget build(BuildContext context) {
    if (debugLabel != null && kDebugMode) {
      logger.d('build ViewLoading $debugLabel, label:$label');
    }
    final loadWidget = _ViewLoading(
      ser: ser,
      progress: progress,
      animationEnabled: animationEnabled ?? true,
      label: label,
    );

    if (duration == null) {
      return loadWidget;
    } else {
      return FutureBuilder<void>(
          future: Future.delayed(duration ?? const Duration(milliseconds: 100)),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.done) {
              return loadWidget;
            } else {
              return const SizedBox.shrink();
            }
          });
    }
  }
}

class ImageExt extends GetView<ViewExtController> {
  ImageExt({
    super.key,
    required this.url,
    required this.ser,
    required this.fadeAnimationController,
    required this.reloadImage,
    this.imageHeight,
    this.imageWidth,
    this.retryCount = 5,
    this.onLoadCompleted,
    required this.initGestureConfigHandler,
    required this.onDoubleTap,
    this.mode = ExtendedImageMode.none,
    this.enableSlideOutPage = false,
  });

  final String url;
  final int ser;
  final AnimationController fadeAnimationController;
  final VoidCallback reloadImage;
  final double? imageHeight;
  final double? imageWidth;
  final int retryCount;
  final ValueChanged<ExtendedImageState>? onLoadCompleted;
  final InitGestureConfigHandler initGestureConfigHandler;
  final DoubleTap? onDoubleTap;
  final ExtendedImageMode mode;
  final bool enableSlideOutPage;

  final EhSettingService ehSettingService = Get.find();

  bool get checkPHashHide => ehSettingService.enablePHashCheck;

  bool get checkQRCodeHide => ehSettingService.enableQRCodeCheck;

  @override
  Widget build(BuildContext context) {
    logger.t('ser:$ser, url:$url');

    return ExtendedImage.network(
      url,
      fit: BoxFit.contain,
      handleLoadingProgress: true,
      clearMemoryCacheIfFailed: true,
      enableSlideOutPage: enableSlideOutPage,
      mode: mode,
      timeLimit: const Duration(seconds: 10),
      initGestureConfigHandler: initGestureConfigHandler,
      onDoubleTap: onDoubleTap,
      loadStateChanged: (ExtendedImageState state) {
        switch (state.extendedImageLoadState) {
          case LoadState.loading:
            fadeAnimationController.reset();
            final ImageChunkEvent? loadingProgress = state.loadingProgress;
            final double? progress = loadingProgress?.expectedTotalBytes != null
                ? (loadingProgress?.cumulativeBytesLoaded ?? 0) /
                    (loadingProgress?.expectedTotalBytes ?? 1)
                : null;

            return _ViewLoading(progress: progress, ser: ser);

          ///if you don't want override completed widget
          ///please return null or state.completedWidget
          //return null;
          //return state.completedWidget;
          case LoadState.completed:
            fadeAnimationController.forward();

            onLoadCompleted?.call(state);

            Widget image = FadeTransition(
              opacity: fadeAnimationController,
              child: readerCompletedImage(state),
            );

            if (checkPHashHide || checkQRCodeHide) {
              image = ImageWithHide(
                url: url,
                ser: ser,
                checkPHashHide: checkPHashHide,
                checkQRCodeHide: checkQRCodeHide,
                child: image,
              );
            }

            return image;

          case LoadState.failed:
            logger.d('Failed url: $url');
            fadeAnimationController.reset();

            final reload =
                (controller.vState.errCountMap[ser] ?? 0) < retryCount;
            if (reload) {
              Future.delayed(const Duration(milliseconds: 100))
                  .then((_) => reloadImage());
              controller.vState.errCountMap
                  .update(ser, (int value) => value + 1, ifAbsent: () => 1);
              logger.d('$ser 重试 第 ${controller.vState.errCountMap[ser]} 次');
            }

            if (reload) {
              // return const SizedBox.shrink();
              return _ViewLoading(
                ser: ser,
                label: 'Try reload ...',
              );
            } else {
              return Container(
                alignment: Alignment.center,
                constraints: BoxConstraints(
                  maxHeight: context.width * 0.8,
                ),
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const EhSvgIcon(
                        Icons.error,
                        size: 50,
                        color: Colors.red,
                      ),
                      const Text(
                        'Load image failed',
                        style: TextStyle(
                            fontSize: 10,
                            color: CupertinoColors.secondarySystemBackground),
                      ),
                      Text(
                        '${ser + 1}',
                        style: const TextStyle(
                            color: CupertinoColors.secondarySystemBackground),
                      ),
                    ],
                  ),
                  onTap: () {
                    // state.reLoadImage();
                    reloadImage();
                  },
                ),
              );
            }

          default:
            return null;
        }
      },
    );
  }
}

class ImageExtProvider extends GetView<ViewExtController> {
  ImageExtProvider({
    super.key,
    required this.image,
    required this.ser,
    required this.fadeAnimationController,
    required this.reloadImage,
    this.imageHeight,
    this.imageWidth,
    this.retryCount = 5,
    this.onLoadCompleted,
    required this.initGestureConfigHandler,
    required this.onDoubleTap,
    this.mode = ExtendedImageMode.none,
    this.enableSlideOutPage = false,
  });

  final ImageProvider image;
  final int ser;
  final AnimationController fadeAnimationController;
  final VoidCallback reloadImage;
  final double? imageHeight;
  final double? imageWidth;
  final int retryCount;
  final ValueChanged<ExtendedImageState>? onLoadCompleted;
  final InitGestureConfigHandler initGestureConfigHandler;
  final DoubleTap? onDoubleTap;
  final ExtendedImageMode mode;
  final bool enableSlideOutPage;

  final EhSettingService ehSettingService = Get.find();

  @override
  Widget build(BuildContext context) {
    return ExtendedImage(
      image: image,
      fit: BoxFit.contain,
      handleLoadingProgress: true,
      clearMemoryCacheIfFailed: true,
      clearMemoryCacheWhenDispose: true,
      enableSlideOutPage: enableSlideOutPage,
      mode: mode,
      initGestureConfigHandler: initGestureConfigHandler,
      onDoubleTap: onDoubleTap,
      loadStateChanged: (ExtendedImageState state) {
        logger.t(
            'loadStateChanged ser:$ser, state:${state.extendedImageLoadState}, image:$image');
        switch (state.extendedImageLoadState) {
          case LoadState.loading:
            fadeAnimationController.reset();
            final ImageChunkEvent? loadingProgress = state.loadingProgress;
            final double? progress = loadingProgress?.expectedTotalBytes != null
                ? (loadingProgress?.cumulativeBytesLoaded ?? 0) /
                    (loadingProgress?.expectedTotalBytes ?? 1)
                : null;

            return _ViewLoading(
              progress: progress,
              ser: ser,
              label: 'Loading from network ...',
            );

          case LoadState.completed:
            fadeAnimationController.forward();
            onLoadCompleted?.call(state);

            Widget image = controller.vState.viewMode != ViewMode.topToBottom
                ? Hero(
                    tag: '$ser',
                    child: readerCompletedImage(state),
                    createRectTween: (Rect? begin, Rect? end) =>
                        MaterialRectCenterArcTween(begin: begin, end: end),
                  )
                : readerCompletedImage(state);

            image = FadeTransition(
              opacity: fadeAnimationController,
              child: image,
            );

            return image;

          case LoadState.failed:
            fadeAnimationController.reset();

            // logger.d('Failed e: ${state.lastException}\n${state.lastStack}');

            bool reload = false;
            reload = (controller.vState.errCountMap[ser] ?? 0) < retryCount;
            if (reload) {
              Future.delayed(const Duration(milliseconds: 100))
                  .then((_) => reloadImage());
              controller.vState.errCountMap
                  .update(ser, (int value) => value + 1, ifAbsent: () => 1);
              logger.d('$ser 重试 第 ${controller.vState.errCountMap[ser]} 次');
            }

            if (reload) {
              // return const SizedBox.shrink();
              return _ViewLoading(ser: ser, label: 'Try reload ...');
            } else {
              return Container(
                alignment: Alignment.center,
                constraints: BoxConstraints(
                  maxHeight: context.width * 0.8,
                ),
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const EhSvgIcon(
                        Icons.error,
                        size: 50,
                        color: Colors.red,
                      ),
                      const Text(
                        'Load image failed',
                        style: TextStyle(
                            fontSize: 10,
                            color: CupertinoColors.secondarySystemBackground),
                      ),
                      Text(
                        '${ser + 1}',
                        style: const TextStyle(
                            color: CupertinoColors.secondarySystemBackground),
                      ),
                    ],
                  ),
                  onTap: () {
                    // state.reLoadImage();
                    reloadImage();
                  },
                ),
              );
            }
        }
      },
    );
  }
}

class ImageWithHide extends StatefulWidget {
  const ImageWithHide({
    super.key,
    required this.url,
    required this.child,
    required this.ser,
    this.checkPHashHide = false,
    this.checkQRCodeHide = false,
    this.sourceRect,
  });
  final String url;
  final Widget child;
  final int ser;

  final bool checkPHashHide;
  final bool checkQRCodeHide;

  final Rect? sourceRect;

  @override
  State<ImageWithHide> createState() => _ImageWithHideState();
}

class _ImageWithHideState extends State<ImageWithHide> {
  final ImageBlockController imageHideController = Get.find();
  late Future<bool> _future;

  final ViewExtController viewController = Get.find();

  ViewExtState get vState => viewController.vState;

  Future<bool> _futureFunc() async {
    if (!widget.checkQRCodeHide) {
      return imageHideController.checkPHashHide(widget.url);
    } else if (!widget.checkPHashHide) {
      return imageHideController.checkQRCodeHide(widget.url);
    }
    return await imageHideController.checkPHashHide(widget.url) ||
        await imageHideController.checkQRCodeHide(widget.url);
  }

  @override
  void initState() {
    super.initState();
    _future = _futureFunc();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool?>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            if (snapshot.data ?? false) {
              final GalleryImage? _tmpImage = vState.imageMap?[widget.ser];
              if (_tmpImage != null) {
                vState.galleryPageController?.uptImageBySer(
                  ser: widget.ser,
                  imageCallback: (image) => image.copyWith(hide: true.oN),
                );

                Future.delayed(const Duration(milliseconds: 100)).then(
                    (value) => viewController.update(
                        [idSlidePage, '$idImageListView${widget.ser}']));
              }
              return ViewAD(ser: widget.ser);
            } else {
              return widget.child;
            }
          } else {
            return ViewLoading(
              ser: widget.ser,
              progress: 1.0,
              animationEnabled: false,
            );
          }
        });
  }
}

class _ViewLoading extends StatelessWidget {
  const _ViewLoading({
    super.key,
    this.progress,
    this.ser,
    this.animationEnabled = true,
    this.label,
  });

  final double? progress;
  final int? ser;
  final bool animationEnabled;
  final String? label;

  @override
  Widget build(BuildContext context) {
    return _ViewLoadingLine(
      progress: progress,
      ser: ser,
      animationEnabled: animationEnabled,
      label: label,
    );

    // return _ViewLoadingCupertino(
    //   progress: progress,
    //   ser: ser,
    //   animationEnabled: animationEnabled,
    // );
  }
}

class _ViewLoadingLine extends StatelessWidget {
  const _ViewLoadingLine({
    super.key,
    this.progress,
    this.ser,
    this.animationEnabled = true,
    this.label,
  });

  final double? progress;
  final int? ser;
  final bool animationEnabled;
  final String? label;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxHeight: context.mediaQueryShortestSide,
        minWidth: context.width / 2 - kPageViewPadding,
      ),
      alignment: Alignment.center,
      child: SizedBox(
        width: (context.width * 0.5) + 100 - kPageViewPadding,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 60,
              child: Row(
                children: [
                  const SizedBox(
                    width: 50,
                  ),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: progress,
                        semanticsLabel: 'Loading',
                        backgroundColor: CupertinoDynamicColor.resolve(
                            CupertinoColors.secondarySystemFill, context),
                        valueColor: AlwaysStoppedAnimation<Color>(
                          CupertinoDynamicColor.resolve(
                              CupertinoColors.systemGrey, context),
                        ),
                      ),
                    ),
                  ),
                  Container(
                    width: 50,
                    padding: const EdgeInsets.all(8.0),
                    alignment: Alignment.center,
                    child: Text(
                      (progress ?? 0) > 0
                          ? '${((progress ?? 0) * 100).round()} %'
                          : '',
                      style: const TextStyle(
                        color: CupertinoColors.systemGrey6,
                        height: 1,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18.0),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: Text(
                      '${ser ?? ''}',
                      style: const TextStyle(
                        color: CupertinoColors.systemGrey6,
                        height: 1,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                label ?? '',
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: CupertinoColors.systemGrey6,
                  height: 1,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ViewLoadingCupertino extends StatelessWidget {
  const _ViewLoadingCupertino({
    super.key,
    this.progress,
    this.ser,
    this.animationEnabled = true,
  });

  final double? progress;
  final int? ser;
  final bool animationEnabled;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxHeight: context.mediaQueryShortestSide,
        minWidth: context.width / 2 - kPageViewPadding,
      ),
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                constraints: const BoxConstraints(
                  maxHeight: 100,
                  maxWidth: 100,
                ),
                child: const CupertinoActivityIndicator(
                  radius: 30,
                ),
              ),
              Text(
                progress != null ? '${((progress ?? 0) * 100).round()}' : '',
                style: const TextStyle(
                  color: CupertinoColors.systemGrey6,
                  height: 1,
                  fontSize: 10,
                ),
              )
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(18.0),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${ser ?? ''}',
                  style: const TextStyle(
                    color: CupertinoColors.systemGrey6,
                    height: 1,
                  ),
                ).paddingSymmetric(horizontal: 4),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ViewLoadingOld extends StatelessWidget {
  const _ViewLoadingOld({
    super.key,
    this.progress,
    required this.ser,
    this.animationEnabled = true,
  });

  final double? progress;
  final int ser;
  final bool animationEnabled;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxHeight: context.mediaQueryShortestSide,
        minWidth: context.width / 2 - kPageViewPadding,
      ),
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            constraints: const BoxConstraints(
              maxHeight: 100,
              maxWidth: 100,
            ),
            child: SleekCircularSlider(
              appearance: CircularSliderAppearance(
                animationEnabled: animationEnabled,
                infoProperties: InfoProperties(
                    mainLabelStyle:
                        const TextStyle(color: CupertinoColors.systemGrey6)),
                customWidths: CustomSliderWidths(progressBarWidth: 10),
              ),
              min: 0,
              max: 100,
              initialValue: (progress ?? 0) * 100,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                    height: 20,
                    width: 20,
                    child: progress == null
                        ? const CupertinoActivityIndicator(radius: 8)
                        : null),
                Text(
                  '$ser',
                  style: const TextStyle(
                    color: CupertinoColors.systemGrey6,
                    height: 1,
                  ),
                ).paddingSymmetric(horizontal: 4),
                const SizedBox(height: 20, width: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ViewTopBar extends GetView<ViewExtController> {
  const ViewTopBar({super.key});

  /// Every control shares one 44pt hit box so the row stays on one baseline.
  Widget _button({
    required Widget icon,
    required VoidCallback onTap,
  }) {
    return MouseRegionClick(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox.square(
          dimension: kTopBarButtonHeight,
          child: Center(child: icon),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final adaptive = AdaptiveEnvironment.maybeOf(context);
    final showInlineControls =
        adaptive?.isWide ?? MediaQuery.sizeOf(context).width >= 600;
    final padding = MediaQuery.paddingOf(context);
    return SizedBox(
      height: padding.top + kTopBarHeight,
      width: MediaQuery.sizeOf(context).width,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
            padding.left + 12, padding.top, padding.right + 12, 0),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Row(
              children: [
                _button(
                  onTap: Get.back,
                  icon: EhSvgFaIcon(
                    FontAwesomeIcons.chevronLeft,
                    semanticLabel: L10n.of(context).back,
                    color: CupertinoColors.systemGrey6,
                    size: 20,
                  ),
                ),
                const Spacer(),
                if (showInlineControls)
                  ControllerButtonBar(
                    controller: controller,
                    mainAxisAlignment: MainAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    showLable: false,
                    buttonHeight: kTopBarButtonHeight,
                  ),
                _button(
                  onTap: controller.cycleSurfacePreference,
                  icon: EhSvgIcon(
                    CupertinoIcons.square_split_1x2,
                    color: CupertinoColors.systemGrey6,
                    size: 22,
                    semanticLabel:
                        'Reading layout: ${controller.vState.surfacePreference.name}',
                  ),
                ),
                // 分享按钮
                _button(
                  onTap: () {
                    vibrateUtil.light();
                    controller.tapShare(context);
                  },
                  icon: EhSvgFaIcon(
                    FontAwesomeIcons.share,
                    semanticLabel: L10n.of(context).share,
                    color: CupertinoColors.systemGrey6,
                    size: 20,
                  ),
                ),
                // 菜单页面入口
                _button(
                  onTap: () async {
                    vibrateUtil.light();
                    controller.cancelVolumeKeydownListen();
                    await Get.toNamed(EHRoutes.readSetting);
                    controller.addVolumeKeydownListen();
                  },
                  icon: EhSvgFaIcon(
                    FontAwesomeIcons.ellipsis,
                    semanticLabel: L10n.of(context).read_setting,
                    color: CupertinoColors.systemGrey6,
                    size: 22,
                  ),
                ),
              ],
            ),
            GetBuilder<ViewExtController>(
              id: idViewTopBar,
              builder: (logic) {
                // The counter shares the row with fixed 44pt buttons.
                return IgnorePointer(
                  child: MediaQuery.withClampedTextScaling(
                    maxScaleFactor: 1.4,
                    child: Text(
                      '${logic.vState.currentItemIndex + 1}/${logic.vState.fileCount}',
                      style: const TextStyle(
                        color: CupertinoColors.systemGrey6,
                        fontFeatures: [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

const _kBottomTextStyle = TextStyle(color: Colors.white, fontSize: 10);

class ViewBottomBar extends GetView<ViewExtController> {
  const ViewBottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ViewExtController>(
      id: idViewBottomBar,
      builder: (logic) {
        final adaptive = AdaptiveEnvironment.maybeOf(context);
        final showInlineControls =
            adaptive?.isWide ?? MediaQuery.sizeOf(context).width >= 600;
        // The pane can resize before its controls migrate to the header. An
        // intrinsic height lets ReaderSurfaceLayout scroll transitional content
        // instead of clipping it into an independently animated fixed height.
        return SizedBox(
          width: MediaQuery.sizeOf(context).width,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                height: logic.vState.showThumbList ? kThumbListViewHeight : 0,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOut,
                child: const ThumbnailListView(),
              ),
              Padding(
                padding: EdgeInsets.only(
                  bottom: showInlineControls
                      ? 0
                      : kBottomBarHeight - kBottomBarButtonHeight,
                ),
                child: const BottomBarControlWidget(),
              ),
            ],
          ),
        );
      },
    );
  }
}

class BottomBarControlWidget extends GetView<ViewExtController> {
  const BottomBarControlWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ViewExtController>(
      id: idIconBar,
      builder: (logic) {
        final adaptive = AdaptiveEnvironment.maybeOf(context);
        final showInlineControls =
            adaptive?.isWide ?? MediaQuery.sizeOf(context).width >= 600;
        final padding = MediaQuery.paddingOf(context);
        return Padding(
          padding: EdgeInsets.only(
            left: padding.left + 10,
            right: padding.right + 10,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // 滑动控件
              GetBuilder<ViewExtController>(
                id: idViewPageSlider,
                builder: (logic) {
                  return SizedBox(
                    height: logic.vState.fileCount > 1
                        ? kSliderBarHeight
                        : kSliderBarHeight / 2,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: logic.vState.fileCount > 1
                          ? ViewPageSlider(
                              max: logic.vState.fileCount - 1.0,
                              sliderValue: math.min(logic.vState.sliderValue,
                                  logic.vState.fileCount - 1.0),
                              onChangedEnd: logic.handOnSliderChangedEnd,
                              onChanged: logic.handOnSliderChanged,
                              reverse:
                                  logic.vState.viewMode == ViewMode.rightToLeft,
                            )
                          : const SizedBox.shrink(),
                    ),
                  );
                },
              ),
              // 按钮栏
              if (!showInlineControls)
                ControllerButtonBar(
                  controller: logic,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  mainAxisSize: MainAxisSize.max,
                  // showLable: false,
                ),
            ],
          ),
        );
      },
    );
  }
}

class ControllerButtonBar extends StatelessWidget {
  const ControllerButtonBar({
    super.key,
    required this.controller,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.mainAxisSize = MainAxisSize.max,
    this.showLable = false,
    this.buttonHeight = kBottomBarButtonHeight,
  });

  final ViewExtController controller;
  final MainAxisAlignment mainAxisAlignment;
  final MainAxisSize mainAxisSize;
  final bool showLable;
  final double buttonHeight;

  static const buttonWidth = 44.0;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: mainAxisAlignment,
      mainAxisSize: mainAxisSize,
      children: <Widget>[
        // 保存按钮
        MouseRegionClick(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              vibrateUtil.light();
              controller.tapSave(context);
            },
            child: SizedBox(
              width: buttonWidth,
              height: buttonHeight,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  EhSvgFaIcon(
                    FontAwesomeIcons.solidFloppyDisk,
                    semanticLabel: L10n.of(context).save_current_image,
                    color: CupertinoColors.systemGrey6,
                    size: 22,
                  ),
                  // const Spacer(),
                  if (showLable)
                    Expanded(
                      child: Center(
                        child: Text(
                          L10n.of(context).save,
                          style: _kBottomTextStyle,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),

        // 双页切换按钮
        MouseRegionClick(
          disable: controller.vState.viewMode == ViewMode.topToBottom,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              if (controller.vState.viewMode != ViewMode.topToBottom) {
                controller.switchColumnMode();
              }
            },
            child: SizedBox(
              width: buttonWidth,
              height: buttonHeight,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GetBuilder<ViewExtController>(
                    id: idViewColumnModeIcon,
                    builder: (logic) {
                      return EhSvgFaIcon(
                        FontAwesomeIcons.bookOpen,
                        semanticLabel: '${L10n.of(context).double_page_model}: '
                            '${logic.vState.columnMode.name}',
                        size: 22,
                        color: () {
                          if (logic.vState.viewMode == ViewMode.topToBottom) {
                            return CupertinoColors.systemGrey;
                          }

                          switch (logic.vState.columnMode) {
                            case ViewColumnMode.single:
                              return CupertinoColors.systemGrey6;
                            case ViewColumnMode.oddLeft:
                              return CupertinoColors.activeBlue;
                            case ViewColumnMode.evenLeft:
                              return CupertinoColors.activeOrange;
                          }
                        }(),
                      );
                    },
                  ),
                  if (showLable)
                    Expanded(
                      child: Center(
                        child: Text(
                          'Double',
                          style: _kBottomTextStyle.copyWith(
                              color: controller.vState.viewMode ==
                                      ViewMode.topToBottom
                                  ? CupertinoColors.systemGrey
                                  : null),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),

        // 自动阅读按钮
        MouseRegionClick(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              vibrateUtil.light();
              controller.tapAutoRead(context);
            },
            onLongPress: () {
              vibrateUtil.medium();
              controller.longTapAutoRead(context);
            },
            child: GetBuilder<ViewExtController>(
              id: idAutoReadIcon,
              builder: (logic) {
                return SizedBox(
                  width: buttonWidth,
                  height: buttonHeight,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      EhSvgFaIcon(
                        FontAwesomeIcons.hourglassHalf,
                        semanticLabel: 'Auto read',
                        size: 22,
                        color: () {
                          // if (logic.vState.viewMode ==
                          //     ViewMode.topToBottom) {
                          //   return CupertinoColors.systemGrey;
                          // }

                          return logic.vState.autoRead
                              ? CupertinoColors.activeBlue
                              : CupertinoColors.systemGrey6;
                        }(),
                      ),
                      if (showLable)
                        const Expanded(
                          child: Center(
                            child: Text(
                              'Auto',
                              style: _kBottomTextStyle,
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
        // else
        //   const SizedBox(width: 40),

        // 缩略图预览按钮
        if (true)
          MouseRegionClick(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                vibrateUtil.light();
                controller.switchShowThumbList();
              },
              onLongPress: () {
                vibrateUtil.light();
                controller.thumbScrollTo();
              },
              child: SizedBox(
                width: buttonWidth,
                height: buttonHeight,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GetBuilder<ViewExtController>(
                      id: idShowThumbListIcon,
                      builder: (logic) {
                        return EhSvgFaIcon(
                          FontAwesomeIcons.solidImages,
                          semanticLabel: L10n.of(context).thumbnails,
                          size: 22,
                          color: logic.vState.showThumbList
                              ? CupertinoColors.activeBlue
                              : CupertinoColors.systemGrey6,
                          // color: CupertinoColors.systemGrey6,
                        );
                      },
                    ),
                    if (showLable)
                      const Expanded(
                        child: Center(
                          child: Text(
                            'Thumb',
                            style: _kBottomTextStyle,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class ThumbnailListView extends GetView<ViewExtController> {
  const ThumbnailListView({super.key, this.axis = Axis.horizontal});

  /// Horizontal is the filmstrip under the page; vertical is the desktop
  /// reader's sidebar, which rings every page of the current spread.
  final Axis axis;

  static const double sidebarThumbWidth = 96;
  static const double sidebarThumbHeight = 128;

  /// A sidebar row: the thumbnail, its page number and the row padding.
  static const double sidebarItemExtent = sidebarThumbHeight + 5 + 16 + 12;

  /// The first thumbnail to show so [current] sits in the middle of a
  /// [viewport] of [extent]-sized items, but without empty space past either
  /// end of the [count] thumbnails. The viewport may hold a fraction of an
  /// item too; counting it keeps [current] centred rather than one slot off.
  static int initialThumbIndex({
    required int current,
    required int count,
    required double viewport,
    required double extent,
  }) {
    if (count <= 0) {
      return 0;
    }
    final visible = viewport.isFinite && extent > 0
        ? math.max(1.0, viewport / extent)
        : 1.0;
    // The centre of [current] at the centre of the viewport.
    final leading = (current + 0.5 - visible / 2).round();
    final last = math.max(0, (count - visible).floor());
    return leading.clamp(0, last).toInt();
  }

  GalleryPageController? get galleryPageController =>
      controller.vState.galleryPageController;

  static const kBorderWidth = 2.0;
  static const kRadius = 4.0;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ViewExtController>(
      id: idThumbnailListView,
      builder: (logic) {
        final vertical = axis == Axis.vertical;
        return Stack(
          children: [
            SizedBox(
              height: vertical ? null : kThumbListViewHeight,
              // The strip is built when the controls appear, long after the
              // reader opened at its page: it starts at that page, not at 1.
              child: LayoutBuilder(builder: (context, constraints) {
                final extent = vertical
                    ? sidebarItemExtent
                    : kThumbImageWidth + 2 * kThumbItemMargin;
                final viewport = vertical
                    ? constraints.maxHeight
                    : constraints.maxWidth;
                return ScrollablePositionedList.builder(
                  itemScrollController: vertical
                      ? logic.thumbSidebarScrollController
                      : logic.thumbScrollController,
                  itemPositionsListener:
                      vertical ? null : logic.thumbPositionsListener,
                  initialScrollIndex: initialThumbIndex(
                    current: logic.vState.currentItemIndex,
                    count: logic.vState.fileCount,
                    viewport: viewport,
                    extent: extent,
                  ),
                  itemCount: controller.vState.fileCount,
                  scrollDirection: axis,
                  padding: vertical
                      ? const EdgeInsets.symmetric(vertical: 10)
                      : null,
                  reverse: !vertical &&
                      logic.vState.viewMode == ViewMode.rightToLeft,
                  itemBuilder: (context, index) {
                    // 缩略图
                    late Widget thumb;
                    switch (logic.vState.loadFrom) {
                      case LoadFrom.download:
                        final path = controller.vState.imagePathList[index];

                        thumb = path.isContentUri
                            ? ExtendedImage(
                                image: ExtendedSafImageProvider(Uri.parse(path)),
                                fit: BoxFit.cover,
                                filterQuality: FilterQuality.medium,
                              )
                            : ExtendedImage.file(
                                File(path),
                                fit: BoxFit.cover,
                                filterQuality: FilterQuality.medium,
                              );
                        break;
                      case LoadFrom.gallery:
                        thumb = FutureThumbl(itemSer: index + 1);
                        break;
                      case LoadFrom.archiver:
                        final asyncFile =
                            controller.vState.asyncArchiveFiles[index];
                        // thumb = Container(color: Colors.white);
                        thumb = FutureThumblArchive(
                          gid: controller.vState.gid,
                          asyncArchiveFile: asyncFile,
                        );
                        break;
                    }

                    if (vertical) {
                      return GestureDetector(
                        key: ValueKey<String>('reader-sidebar-thumb-$index'),
                        onTap: () => logic.jumpToPage(index),
                        child: Obx(() {
                          final state = logic.vState;
                          // Reading the index subscribes to page changes.
                          final current = state.currentItemIndex;
                          final isCurrent = state.viewMode == ViewMode.topToBottom
                              ? index == current
                              : state.pagination
                                  .imagesForPage(state.pageIndex)
                                  .contains(index);
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 6),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SizedBox(
                                  width: sidebarThumbWidth,
                                  height: sidebarThumbHeight,
                                  child: _buildThumb(
                                    isCurrent,
                                    thumb,
                                    ring: EhPalette.accent.darkColor,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  '${index + 1}',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w500,
                                    color: isCurrent
                                        ? EhPalette.accent.darkColor
                                        : const Color(0xFFA3A7AF),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                      );
                    }
                    return GestureDetector(
                      onTap: () => logic.jumpToPage(index),
                      child: Obx(() {
                        final isCurrent = index == logic.vState.currentItemIndex;
                        return Container(
                          margin: const EdgeInsets.symmetric(
                              horizontal: kThumbItemMargin),
                          width: kThumbImageWidth,
                          child: Column(
                            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                flex: (kThumbListViewHeight / 14).round(),
                                child: Container(
                                  alignment: Alignment.center,
                                  // child: _buildThumb(isCurrent, thumb),
                                  child: AnimatedCrossFade(
                                    firstChild: _buildThumb(false, thumb),
                                    secondChild: _buildThumb(true, thumb),
                                    duration: 400.milliseconds,
                                    crossFadeState: isCurrent
                                        ? CrossFadeState.showSecond
                                        : CrossFadeState.showFirst,
                                  ),
                                ),
                              ),
                              if (logic.vState.showThumbList)
                                Expanded(
                                  flex: 1,
                                  child: Text(
                                    '${index + 1}',
                                    style: _kBottomTextStyle,
                                  ),
                                ),
                            ],
                          ),
                        );
                      }),
                    );
                  },
                );
              }),
            ),

            // 暂时不使用。改为默认同步
            if (logic.vState.showThumbList && false)
              GestureDetector(
                onTap: () {
                  vibrateUtil.light();
                  logic.switchSyncThumb();
                },
                child: Container(
                  width: 30,
                  height: 30,
                  margin:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                    borderRadius: const BorderRadius.all(Radius.circular(40.0)),
                  ),
                  alignment: Alignment.center,
                  child: EhSvgFaIcon(
                    FontAwesomeIcons.lock,
                    size: 20,
                    color: logic.vState.syncThumbList
                        ? CupertinoColors.activeOrange
                        : CupertinoColors.systemGrey6,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  Container _buildThumb(bool isCurrent, Widget thumb, {Color? ring}) {
    return Container(
      decoration: BoxDecoration(
        border: isCurrent
            ? Border.all(
                color: ring ?? CupertinoColors.systemTeal,
                width: kBorderWidth,
              )
            : null,
        borderRadius: BorderRadius.circular(kRadius + kBorderWidth),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(kRadius),
        child: MouseRegionClick(child: thumb),
      ),
    );
  }
}

class FutureThumblArchive extends StatefulWidget {
  const FutureThumblArchive(
      {super.key, required this.asyncArchiveFile, this.gid});
  final AsyncArchiveFile asyncArchiveFile;
  final String? gid;

  @override
  State<FutureThumblArchive> createState() => _FutureThumblArchiveState();
}

class _FutureThumblArchiveState extends State<FutureThumblArchive> {
  late Future<File> _future;
  final ViewExtController viewExtController = Get.find();

  Future<File> getFileData(String? gid, AsyncArchiveFile file) async {
    return await viewExtController.getArchiveFile(gid, file);
  }

  @override
  void initState() {
    _future = getFileData(widget.gid, widget.asyncArchiveFile);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<File?>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            final _data = snapshot.data;
            logger.t('${_data.runtimeType}');
            if (_data != null) {
              return ExtendedImage.file(
                _data,
                fit: BoxFit.cover,
                filterQuality: FilterQuality.medium,
              );
            } else {
              logger.d('${snapshot.error} ${snapshot.stackTrace}');
              return buildErrorWidget();
            }
          } else {
            return buildPlaceholder();
          }
        });
  }

  Widget buildPlaceholder() {
    return const CupertinoActivityIndicator();
  }

  GestureDetector buildErrorWidget() {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        _future = getFileData(widget.gid, widget.asyncArchiveFile);
        setState(() {});
      },
      child: const EhSvgFaIcon(FontAwesomeIcons.rotateRight,
          color: CupertinoColors.destructiveRed),
    );
  }
}

class FutureThumbl extends StatefulWidget {
  const FutureThumbl({
    super.key,
    required this.itemSer,
  });

  final int itemSer;

  @override
  _FutureThumblState createState() => _FutureThumblState();
}

class _FutureThumblState extends State<FutureThumbl> {
  final ViewExtController logic = Get.find();
  late Future<GalleryImage?> _future;

  @override
  void initState() {
    _future = logic.fetchThumb(widget.itemSer);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<GalleryImage?>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            if (snapshot.hasError) {
              logger.e('${snapshot.error}\n${snapshot.stackTrace}');
              return builderrorWidget();
            }

            final image = snapshot.data;
            if (image != null &&
                image.thumbUrl != null &&
                image.thumbUrl!.isNotEmpty) {
              logger.t('${image.ser}  ${image.thumbUrl}');

              if (image.largeThumb ?? false) {
                return EhNetworkImage(
                  imageUrl: image.thumbUrl ?? '',
                  placeholder: (_, __) {
                    return buildPlaceholder();
                  },
                  errorWidget: (ctx, url, error) {
                    return builderrorWidget();
                  },
                );
              } else {
                return LayoutBuilder(builder:
                    (BuildContext context, BoxConstraints constraints) {
                  final imageSize = Size(image.thumbWidth!, image.thumbHeight!);
                  final size =
                      Size(constraints.maxWidth, constraints.maxHeight);
                  final FittedSizes fittedSizes =
                      applyBoxFit(BoxFit.contain, imageSize, size);

                  // logger.d(
                  //     '${fittedSizes.source} ${fittedSizes.destination} $_subWidth $_subHeight');

                  return ExtendedImageRect(
                    url: image.thumbUrl!,
                    height: fittedSizes.destination.height,
                    width: fittedSizes.destination.width,
                    sourceRect: Rect.fromLTWH(
                      image.offSet! + 1,
                      1.0,
                      image.thumbWidth! - 2,
                      image.thumbHeight! - 2,
                    ),
                    onLoadComplete: () =>
                        logic.handOnLoadCompletExtendedImageRect(
                            url: image.thumbUrl!),
                  );
                });
              }
            } else {
              logger.d('error ${image?.ser}');
              return builderrorWidget();
            }
          } else {
            return buildPlaceholder();
          }
        });
  }

  Widget buildPlaceholder() {
    return const CupertinoActivityIndicator();
  }

  GestureDetector builderrorWidget() {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        _future = logic.fetchThumb(widget.itemSer);
        setState(() {});
      },
      child: const EhSvgFaIcon(FontAwesomeIcons.redoAlt,
          color: CupertinoColors.destructiveRed),
    );
  }
}

/// 页面滑条
class ViewPageSlider extends StatefulWidget {
  const ViewPageSlider({
    super.key,
    required this.max,
    required this.sliderValue,
    required this.onChangedEnd,
    required this.onChanged,
    this.reverse = false,
  });

  final double max;
  final double sliderValue;
  final ValueChanged<double> onChangedEnd;
  final ValueChanged<double> onChanged;
  final bool reverse;

  @override
  State<ViewPageSlider> createState() => _ViewPageSliderState();
}

class _ViewPageSliderState extends State<ViewPageSlider> {
  late double _value;
  int _lastTickedPage = -1;

  @override
  void initState() {
    super.initState();
    _value = widget.sliderValue;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _value = widget.sliderValue;
  }

  @override
  Widget build(BuildContext context) {
    final minText = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Text(
        '${widget.sliderValue.round() + 1}',
        style: const TextStyle(color: CupertinoColors.systemGrey6),
      ),
    );

    final maxText = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Text(
        '${widget.max.round() + 1}',
        style: const TextStyle(color: CupertinoColors.systemGrey6),
      ),
    );

    return Row(
      children: <Widget>[
        if (widget.reverse) maxText else minText,
        Expanded(
          child: Transform.rotate(
            angle: widget.reverse ? math.pi : 0.0,
            child: CupertinoSlider(
              min: 0,
              max: widget.max,
              value: widget.sliderValue,
              // CupertinoSlider 自带的触感只在滑到两端时触发，这里按"跨过
              // 一页"给 selection tick，拖动跟手；松手时 light 收尾。
              onChangeStart: (double newValue) {
                _lastTickedPage = newValue.round();
              },
              onChanged: (double newValue) {
                setState(() {
                  _value = newValue;
                });
                final page = newValue.round();
                if (page != _lastTickedPage) {
                  _lastTickedPage = page;
                  vibrateUtil.selection();
                }
                widget.onChanged(newValue);
              },
              onChangeEnd: (double newValue) {
                vibrateUtil.light();
                widget.onChangedEnd(newValue);
              },
            ),
          ),
        ),
        if (widget.reverse) minText else maxText,
      ],
    );
  }
}

Future<void> showSaveActionSheet(
  BuildContext context, {
  String? imageUrl,
  String? origImageUrl,
  String? filePath,
  String? tempPath,
  String? cacheKey,
  String? originalCacheKey,
  LoadFrom loadType = LoadFrom.gallery,
  required String? gid,
  required int? ser,
  String? filename,
  bool isLocal = false,
  Future<void> Function(GalleryImageSource source, bool original)? saveImage,
}) async {
  final source = GalleryImageSource(
    url: imageUrl,
    originalUrl: origImageUrl,
    filePath: filePath,
    tempPath: tempPath,
    cacheKey: cacheKey,
    originalCacheKey: originalCacheKey,
    gid: gid,
    ser: ser,
    filename: filename,
    isLocal: isLocal,
  );
  // Capture localized strings while the reader context is still mounted.
  final l10n = L10n.of(context);
  final original = await showCupertinoModalPopup<bool>(
    context: context,
    builder: (sheetContext) => EhDarkCupertinoTheme(
      child: EhActionSheet(
        title: Text(l10n.save_into_album),
        cancelButton: CupertinoActionSheetAction(
          onPressed: () => Navigator.of(sheetContext).pop(),
          child: Text(l10n.cancel),
        ),
        actions: [
          CupertinoActionSheetAction(
            onPressed: () => Navigator.of(sheetContext).pop(false),
            child: Text(l10n.save_current_image),
          ),
          if (source.hasSeparateOriginal)
            CupertinoActionSheetAction(
              onPressed: () => Navigator.of(sheetContext).pop(true),
              child: Text(l10n.save_original_image),
            ),
        ],
      ),
    ),
  );
  if (original == null) {
    return;
  }
  // Test callers can exercise the same immutable menu selection without an
  // application-wide loading overlay. Production always uses the guarded API.
  if (saveImage != null) {
    await saveImage(source, original);
    return;
  }
  if (Api.isSavingPhoto) {
    showToast(l10n.image_save_busy);
    return;
  }
  try {
    AppModal.showLoading(
        builder: (_) => _downloadIndicator(), backType: SmartBackType.block);
    await Api.saveGalleryImageToPhoto(source, original: original);
    showToast(l10n.saved_successfully);
  } on ImageExportException catch (error, stack) {
    logger.e('Save image failed: ${error.failure}',
        error: error.cause, stackTrace: stack);
    final message = switch (error.failure) {
      ImageExportFailure.permission => l10n.image_save_permission,
      ImageExportFailure.invalidFile => l10n.image_save_invalid,
      ImageExportFailure.download => l10n.image_save_download,
      ImageExportFailure.unsupported => l10n.image_save_unsupported,
      ImageExportFailure.write => l10n.image_save_write,
      ImageExportFailure.busy => l10n.image_save_busy,
    };
    showToast(message);
  } catch (error, stack) {
    logger.e('Save image failed', error: error, stackTrace: stack);
    showToast(l10n.image_save_write);
  } finally {
    SmartDialog.dismiss(status: SmartStatus.loading);
  }
}

Future<void> showShareActionSheet(
  BuildContext context, {
  String? imageUrl,
  String? origImageUrl,
  String? filePath,
  LoadFrom loadType = LoadFrom.gallery,
  required String? gid,
  required int? ser,
  String? filename,
  bool isLocal = false,
}) {
  return showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext sheetContext) {
        final EhActionSheet dialog = EhActionSheet(
          title: Text(L10n.of(sheetContext).share_image),
          cancelButton: CupertinoActionSheetAction(
              onPressed: () {
                Get.back();
              },
              child: Text(L10n.of(sheetContext).cancel)),
          actions: <Widget>[
            CupertinoActionSheetAction(
              onPressed: () async {
                logger.t('重采样图片');
                final shareOrigin = ShareService.positionOrigin(sheetContext);
                Get.back();
                await ShareService.waitForModalDismissal();
                try {
                  if (filePath != null && filePath.isNotEmpty) {
                    await Api.shareLocalImage(
                      filePath,
                      gid: gid,
                      sharePositionOrigin: shareOrigin,
                    );
                  } else if (imageUrl != null && imageUrl.isNotEmpty) {
                    await Api.shareNetworkImage(
                      imageUrl,
                      gid: gid,
                      ser: ser,
                      filename: filename,
                      sharePositionOrigin: shareOrigin,
                    );
                  } else {
                    showToast('imageUrl is null or file is null');
                  }
                } on EhError catch (error, stackTrace) {
                  logger.e('share image failed',
                      error: error, stackTrace: stackTrace);
                  showToast(error.message);
                } catch (error, stackTrace) {
                  logger.e('share image failed',
                      error: error, stackTrace: stackTrace);
                  showToast('Share failed');
                }
              },
              child: Text(L10n.of(context).resample_image),
            ),
            if (!isLocal && origImageUrl != null && origImageUrl.isNotEmpty)
              CupertinoActionSheetAction(
                onPressed: () async {
                  logger.t('原图');
                  final shareOrigin = ShareService.positionOrigin(sheetContext);
                  Get.back();
                  await ShareService.waitForModalDismissal();

                  if (origImageUrl.isEmpty) {
                    showToast('origImageUrl is null');
                    return;
                  }

                  AppModal.showLoading(
                    builder: (_) => _downloadIndicator(),
                    backType: SmartBackType.block,
                  );
                  try {
                    await Api.shareNetworkImage(
                      origImageUrl,
                      gid: gid,
                      ser: ser,
                      filename: filename,
                      sharePositionOrigin: shareOrigin,
                      progressCallback: (int count, int total) {
                        // logger.d('$count $total');
                      },
                    );
                    logger.d('下载完成');
                    // showToast(L10n.current.saved_successfully);
                  } on EhError catch (e, stack) {
                    logger.e('下载失败', error: e, stackTrace: stack);
                    showToast(e.message);
                  } catch (e, stack) {
                    logger.e('下载失败', error: e, stackTrace: stack);
                    showToast(e.toString());
                  } finally {
                    SmartDialog.dismiss();
                  }
                },
                child: Text(L10n.of(sheetContext).original_image),
              ),
          ],
        );
        return EhDarkCupertinoTheme(child: dialog);
      });
}

Future<void> showImageSheet(
  BuildContext context,
  VoidCallback reload, {
  String? title,
  String? imageUrl,
  String? origImageUrl,
  String? filePath,
  String? tempPath,
  String? cacheKey,
  String? originalCacheKey,
  required String? gid,
  required int? ser,
  String? filename,
  bool isLocal = false,
}) {
  return showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext sheetContext) {
        final EhActionSheet dialog = EhActionSheet(
          title: title != null ? Text(title) : null,
          cancelButton: CupertinoActionSheetAction(
              onPressed: () {
                Get.back();
              },
              child: Text(L10n.of(sheetContext).cancel)),
          actions: <Widget>[
            CupertinoActionSheetAction(
                onPressed: () {
                  reload();
                  Get.back();
                },
                child: Text(L10n.of(sheetContext).reload_image)),
            CupertinoActionSheetAction(
                onPressed: () {
                  Get.back();
                  showSaveActionSheet(
                    context,
                    imageUrl: imageUrl,
                    filePath: filePath,
                    tempPath: tempPath,
                    cacheKey: cacheKey,
                    originalCacheKey: originalCacheKey,
                    origImageUrl: origImageUrl,
                    gid: gid,
                    ser: ser,
                    filename: filename,
                    isLocal: isLocal,
                  );
                },
                child: Text(L10n.of(sheetContext).save_into_album)),
            CupertinoActionSheetAction(
                onPressed: () async {
                  Get.back();
                  await ShareService.waitForModalDismissal();
                  if (context.mounted) {
                    await showShareActionSheet(
                      context,
                      imageUrl: imageUrl,
                      filePath:
                          filePath?.isNotEmpty == true ? filePath : tempPath,
                      origImageUrl: origImageUrl,
                      gid: gid,
                      ser: ser,
                      filename: filename,
                      isLocal: isLocal,
                    );
                  }
                },
                child: Text(L10n.of(sheetContext).share_image)),
          ],
        );
        return EhDarkCupertinoTheme(child: dialog);
      });
}

Widget _downloadIndicator() => Center(
      child: CupertinoTheme(
        data: const CupertinoThemeData(
          brightness: Brightness.dark,
        ),
        child: EhPopupSurface(
          child: Container(
              height: 80,
              width: 80,
              alignment: Alignment.center,
              child: const CupertinoActivityIndicator(
                radius: 20,
              )),
        ),
      ),
    );
