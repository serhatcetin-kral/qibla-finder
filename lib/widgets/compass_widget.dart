import 'dart:math';
import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
class CompassWidget extends StatelessWidget {
  final double heading;
  final double qiblaDirection;

  const CompassWidget({
    super.key,
    required this.heading,
    required this.qiblaDirection,
  });

  @override
  Widget build(BuildContext context) {
    final normalizedHeading = (heading + 360) % 360;
    final normalizedQibla = (qiblaDirection + 360) % 360;
    final relativeAngle = (normalizedQibla - normalizedHeading) % 360;

    return SizedBox(
      width: 320,
      height: 320,
      child: Stack(
        alignment: Alignment.center,
        children: [
          /// OUTER SHADOW CIRCLE
          Container(
            width: 320,
            height: 320,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 20,
                  spreadRadius: 2,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
          ),

          /// OUTER DECORATIVE RING
          Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.teal.shade300,
                width: 4,
              ),
              color: Colors.teal.shade50,
            ),
          ),

          /// INNER RING
          Container(
            width: 240,
            height: 240,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.teal.shade100,
                width: 2,
              ),
              color: Colors.white,
            ),
          ),

          /// NORTH LABEL
          const Positioned(
            top: 25,
            child: Text(
              'N',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),

          /// SOUTH LABEL
          const Positioned(
            bottom: 25,
            child: Text(
              'S',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),

          /// WEST LABEL
          const Positioned(
            left: 25,
            child: Text(
              'W',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),

          /// EAST LABEL
          const Positioned(
            right: 25,
            child: Text(
              'E',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),

          /// SMALL TICK MARKS
          ...List.generate(24, (index) {
            final angle = index * 15 * pi / 180;
            return Transform.rotate(
              angle: angle,
              child: Align(
                alignment: Alignment.topCenter,
                child: Container(
                  margin: const EdgeInsets.only(top: 18),
                  width: 2,
                  height: index % 3 == 0 ? 16 : 8,
                  color: index % 3 == 0
                      ? Colors.teal.shade400
                      : Colors.teal.shade200,
                ),
              ),
            );
          }),

          /// QIBLA ARROW
          Transform.rotate(
            angle: relativeAngle * pi / 180,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.navigation,
                  size: 110,
                  color: Colors.red,
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.red.shade200),
                  ),
                  child: Text(
                    AppLocalizations.of(context)!.qibla,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
          ),

          /// CENTER DOT
          Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.teal,
              border: Border.all(color: Colors.white, width: 3),
              boxShadow: [
                BoxShadow(
                  color: Colors.teal.withOpacity(0.3),
                  blurRadius: 8,
                  spreadRadius: 2,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}