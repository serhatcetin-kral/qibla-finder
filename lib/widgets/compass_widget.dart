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
    final double relativeQibla = (qiblaDirection - heading + 360) % 360;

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

          // Compass letters
          const Positioned(top: 20, child: Text('N', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold))),
          const Positioned(bottom: 20, child: Text('S', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold))),
          const Positioned(left: 20, child: Text('W', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold))),
          const Positioned(right: 20, child: Text('E', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold))),

          // Phone heading arrow
          Transform.rotate(
            angle: -heading * pi / 180,
            child: const Icon(
              Icons.navigation,
              size: 100,
              color: Colors.grey,
            ),
          ),

          // Qibla arrow
          Transform.rotate(
            angle: relativeQibla * pi / 180,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Icon(
                  Icons.arrow_upward,
                  size: 80,
                  color: Colors.red,
                ),
                Text(
                  'Qibla',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}