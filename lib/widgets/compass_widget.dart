import 'dart:math';
import 'package:flutter/material.dart';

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
      width: 280,
      height: 280,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 280,
            height: 280,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.teal, width: 4),
              color: Colors.teal.shade50,
            ),
          ),

          const Positioned(
            top: 18,
            child: Text(
              'N',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
          const Positioned(
            bottom: 18,
            child: Text(
              'S',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
          const Positioned(
            left: 18,
            child: Text(
              'W',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
          const Positioned(
            right: 18,
            child: Text(
              'E',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),

          Transform.rotate(
            angle: relativeAngle * pi / 180,
            child: const Icon(
              Icons.navigation,
              size: 110,
              color: Colors.red,
            ),
          ),

          const Positioned(
            bottom: 55,
            child: Text(
              'Qibla',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
          ),
        ],
      ),
    );
  }
}