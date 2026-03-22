/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: directives_ordering,unnecessary_import,implicit_dynamic_list_literal,deprecated_member_use

import 'package:flutter/widgets.dart';

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/app_logo.png
  AssetGenImage get appLogo =>
      const AssetGenImage('assets/images/app_logo.png');

  /// File path: assets/images/arugula.png
  AssetGenImage get arugula => const AssetGenImage('assets/images/arugula.png');

  /// File path: assets/images/beetroot.png
  AssetGenImage get beetroot =>
      const AssetGenImage('assets/images/beetroot.png');

  /// File path: assets/images/broccoli.png
  AssetGenImage get broccoli =>
      const AssetGenImage('assets/images/broccoli.png');

  /// File path: assets/images/car_right.svg
  String get carRight => 'assets/images/car_right.svg';

  /// File path: assets/images/carrot.png
  AssetGenImage get carrot => const AssetGenImage('assets/images/carrot.png');

  /// File path: assets/images/cauliflower.png
  AssetGenImage get cauliflower =>
      const AssetGenImage('assets/images/cauliflower.png');

  /// File path: assets/images/corn.png
  AssetGenImage get corn => const AssetGenImage('assets/images/corn.png');

  /// File path: assets/images/cucumber.png
  AssetGenImage get cucumber =>
      const AssetGenImage('assets/images/cucumber.png');

  /// File path: assets/images/eggplant.png
  AssetGenImage get eggplant =>
      const AssetGenImage('assets/images/eggplant.png');

  /// File path: assets/images/garlic.png
  AssetGenImage get garlic => const AssetGenImage('assets/images/garlic.png');

  /// File path: assets/images/green_chilli.png
  AssetGenImage get greenChilli =>
      const AssetGenImage('assets/images/green_chilli.png');

  /// File path: assets/images/lettuce.png
  AssetGenImage get lettuce => const AssetGenImage('assets/images/lettuce.png');

  /// File path: assets/images/onion.png
  AssetGenImage get onion => const AssetGenImage('assets/images/onion.png');

  /// File path: assets/images/peas.png
  AssetGenImage get peas => const AssetGenImage('assets/images/peas.png');

  /// File path: assets/images/peeper.png
  AssetGenImage get peeper => const AssetGenImage('assets/images/peeper.png');

  /// File path: assets/images/potato.png
  AssetGenImage get potato => const AssetGenImage('assets/images/potato.png');

  /// File path: assets/images/tomato.png
  AssetGenImage get tomato => const AssetGenImage('assets/images/tomato.png');

  /// List of all assets
  List<dynamic> get values => [
        appLogo,
        arugula,
        beetroot,
        broccoli,
        carRight,
        carrot,
        cauliflower,
        corn,
        cucumber,
        eggplant,
        garlic,
        greenChilli,
        lettuce,
        onion,
        peas,
        peeper,
        potato,
        tomato
      ];
}

class Assets {
  Assets._();

  static const $AssetsImagesGen images = $AssetsImagesGen();
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.low,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({
    AssetBundle? bundle,
    String? package,
  }) {
    return AssetImage(
      _assetName,
      bundle: bundle,
      package: package,
    );
  }

  String get path => _assetName;

  String get keyName => _assetName;
}
