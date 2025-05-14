import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cached_network_image_platform_interface/cached_network_image_platform_interface.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_network/image_network.dart';
import 'package:kernel_camp/data/service/base_service.dart';
import 'package:kernel_camp/theme/assets.dart';

class ImageView extends StatelessWidget {
  final String? imageUrl;
  final Widget? placeholder;
  final String defaultImage;
  final bool isLocal;
  final double width;
  final double height;

  const ImageView({
    this.imageUrl,
    this.placeholder,
    this.defaultImage = Assets.appLogoSquare,
    this.isLocal = false,
    required this.width,
    required this.height,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    if (imageUrl == null || imageUrl!.isEmpty) {
      return placeholder ?? _defaultImage;
    }

    Widget child;

    if (isLocal) {
      child = Image.file(
        File(imageUrl ?? ""),
        fit: BoxFit.cover,
      );
    } else {
      if (kIsWeb) {
        child = IgnorePointer(
          child: ImageNetwork(
            image: imageUrl ?? "",
            width: width,
            height: height,
            curve: Curves.easeIn,
            fitAndroidIos: BoxFit.cover,
            fitWeb: BoxFitWeb.cover,
            onLoading: CircularProgressIndicator(
              color: Theme.of(context).colorScheme.primary,
            ),
            onError: _defaultImage,
          ),
        );
      } else {
        child = CachedNetworkImage(
          imageUrl: imageUrl ?? "",
          errorWidget: (context, url, error) {
            return placeholder ?? _defaultImage;
          },
          progressIndicatorBuilder: (context, url, downloadProgress) {
            return Center(
              child: CircularProgressIndicator(
                value: downloadProgress.progress,
              ),
            );
          },
          fit: BoxFit.cover,
        );
      }
    }

    return SizedBox(
      width: width,
      height: height,
      child: child,
    );
  }

  Widget get _defaultImage => Opacity(
        opacity: 0.5,
        child: SvgPicture.asset(
          defaultImage,
          fit: BoxFit.contain,
        ),
      );
}

class ProxyImageView extends StatelessWidget {
  final String? imageUrl;
  final Widget? placeholder;
  final String defaultImage;
  final double width;
  final double height;

  const ProxyImageView({
    this.imageUrl,
    this.placeholder,
    this.defaultImage = Assets.appLogoSquare,
    required this.width,
    required this.height,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    if (imageUrl == null || imageUrl!.isEmpty) {
      return placeholder ?? _defaultImage;
    }

    Widget child;
    if (kIsWeb) {
      child = CachedNetworkImage(
        imageUrl: BaseService.getProxyUrl(imageUrl ?? ""),
        httpHeaders: BaseService.getHeader(),
        errorWidget: (context, url, error) {
          return placeholder ?? _defaultImage;
        },
        progressIndicatorBuilder: (context, url, downloadProgress) {
          return Center(
            child: CircularProgressIndicator(
              value: downloadProgress.progress,
            ),
          );
        },
        fit: BoxFit.cover,
        imageRenderMethodForWeb: ImageRenderMethodForWeb.HttpGet,
      );
    } else {
      child = CachedNetworkImage(
        imageUrl: imageUrl ?? "",
        errorWidget: (context, url, error) {
          return placeholder ?? _defaultImage;
        },
        progressIndicatorBuilder: (context, url, downloadProgress) {
          return Center(
            child: CircularProgressIndicator(
              value: downloadProgress.progress,
            ),
          );
        },
        fit: BoxFit.cover,
      );
    }

    return SizedBox(
      width: width,
      height: height,
      child: child,
    );
  }

  Widget get _defaultImage => Opacity(
        opacity: 0.5,
        child: SvgPicture.asset(
          defaultImage,
          fit: BoxFit.contain,
        ),
      );
}
