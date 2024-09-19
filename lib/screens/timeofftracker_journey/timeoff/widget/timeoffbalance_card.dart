import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class TimeOffBalanceCard extends StatefulWidget {
  final double availableLeave;
  final double totalLeave;
  final String cardText;
  final Color cardColor;
  final Color textColor;
  final String cardImage;

  const TimeOffBalanceCard({
    super.key,
    required this.cardImage,
    required this.cardText,
    required this.cardColor,
    required this.textColor,
    required this.availableLeave,
    required this.totalLeave,
  });

  @override
  State<TimeOffBalanceCard> createState() => _TimeOffBalanceCardState();
}

class _TimeOffBalanceCardState extends State<TimeOffBalanceCard> {
  @override
  Widget build(BuildContext context) {
    return Card(
      color: widget.cardColor,
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: <Widget>[
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  SvgPicture.asset(
                    widget.cardImage,
                    width: 24,
                    height: 24,
                    colorFilter: ColorFilter.mode(
                      widget.textColor,
                      BlendMode.srcIn,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.cardText,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                          color: widget.textColor,
                        ),
                  ),
                  Text(
                    "${widget.totalLeave} Leaves",
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          color: widget.textColor,
                        ),
                  ),
                ],
              ),
            ),
            Container(
              alignment: Alignment.center,
              child: Text(
                "${widget.availableLeave}",
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: widget.textColor,
                    ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
