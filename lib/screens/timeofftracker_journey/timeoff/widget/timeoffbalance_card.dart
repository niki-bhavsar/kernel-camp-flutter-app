import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class TimeOffBalanceCard extends StatefulWidget {
  final double availableLeave;
  final double totalLeave;
  final String cardText;
  final Color cardColor;
  final String cardImage;

  const TimeOffBalanceCard(
      {super.key,
      required this.cardImage,
      required this.cardText,
      required this.cardColor,
      required this.availableLeave,
      required this.totalLeave});

  @override
  State<TimeOffBalanceCard> createState() => _TimeOffBalanceCardState();
}

class _TimeOffBalanceCardState extends State<TimeOffBalanceCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90,
      decoration: BoxDecoration(
        border:
            Border.all(color: Theme.of(context).colorScheme.surface, width: 1),
        color: widget.cardColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Container(
              padding: const EdgeInsets.only(left: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  SvgPicture.asset(
                    widget.cardImage,
                    width: 24,
                    height: 24,
                  ),
                  Text(
                    widget.cardText,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: Theme.of(context).colorScheme.surface,
                        ),
                  ),
                  Text(
                    "${widget.totalLeave} Leaves",
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w300,
                        color: Theme.of(context).colorScheme.surface),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
              child: Container(
            alignment: Alignment.center,
            child: Text(
              "${widget.availableLeave}",
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.surface),
            ),
          ))
        ],
      ),
    );
  }
}
