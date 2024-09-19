import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class HomeOverviewCard extends StatefulWidget {
  final String cardImage;
  final String cardText;
  final String cardCount;
  final Color cardColor;
  final Color countColor;
  final VoidCallback? onTap;

  const HomeOverviewCard({
    super.key,
    required this.cardImage,
    required this.cardText,
    required this.cardCount,
    required this.cardColor,
    required this.countColor,
    this.onTap,
  });

  @override
  State<HomeOverviewCard> createState() => _HomeOverviewCardState();
}

class _HomeOverviewCardState extends State<HomeOverviewCard> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        widget.onTap?.call();
      },
      child: Card(
        color: widget.cardColor,
        margin: EdgeInsets.zero,
        elevation: 0,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SvgPicture.asset(
                  widget.cardImage,
                  width: 32,
                  height: 32,
                  colorFilter: ColorFilter.mode(
                    widget.countColor,
                    BlendMode.srcIn,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  widget.cardText,
                  style: Theme.of(context).textTheme.labelSmall,
                ),
                Text(
                  widget.cardCount,
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.w600, color: widget.countColor),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
