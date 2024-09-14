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
      child: Container(
        height: 120,
        decoration: BoxDecoration(
          color: widget.cardColor,
          borderRadius: BorderRadius.circular(8),
        ),
        padding: const EdgeInsets.only(left: 15),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              SvgPicture.asset(
                widget.cardImage,
                width: 35,
                height: 35,
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                widget.cardText,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w400,
                    color: Colors
                        .black //Theme.of(context).colorScheme.inverseSurface,//appCustomDarkGray,
                    ),
              ),
              Text(
                widget.cardCount,
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w600, color: widget.countColor),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
