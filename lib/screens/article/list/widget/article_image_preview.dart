import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:kernel_camp/theme/assets.dart';

class ArticleImagePreview extends StatelessWidget {
  final ImageProvider? imageProvider;
  final double? maxHeight;

  const ArticleImagePreview({
    super.key,
    required this.imageProvider,
    this.maxHeight = 140,
  });

  @override
  Widget build(BuildContext context) {
    final provider = imageProvider;
    if (provider == null) {
      return Container(
        constraints: BoxConstraints(maxHeight: maxHeight!),
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        child: Padding(
          padding: const EdgeInsets.all(48.0),
          child: SvgPicture.asset(
            Assets.appLogoRectangle,
            fit: BoxFit.contain,
          ),
        ),
      );
    }
    return Container(
      constraints: BoxConstraints(maxHeight: maxHeight!),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: provider,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
