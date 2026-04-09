import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:geolocator/geolocator.dart';

import '../services/location_service.dart';
import '../services/qibla_service.dart';
import '../widgets/compass_widget.dart';
import '../widgets/app_drawer.dart';
import '../l10n/app_localizations.dart';

class QiblaCompassScreen extends StatefulWidget {
  const QiblaCompassScreen({super.key});

  @override
  State<QiblaCompassScreen> createState() => _QiblaCompassScreenState();
}

class _QiblaCompassScreenState extends State<QiblaCompassScreen> {
  double _heading = 0;
  double _qiblaDirection = 0;
  Position? _position;
  bool _loading = true;
  String _status = 'Loading...';

  StreamSubscription<CompassEvent>? _compassSubscription;

  @override
  void initState() {
    super.initState();
    _initQibla();
  }

  Future<void> _initQibla() async {
    final position = await LocationService.getCurrentLocation();

    if (position == null) {
      setState(() {
        _loading = false;
        _status = 'Location permission denied or GPS is off.';
      });
      return;
    }

    final qibla = QiblaService.calculateQiblaDirection(
      position.latitude,
      position.longitude,
    );

    _compassSubscription = FlutterCompass.events?.listen((event) {
      if (!mounted) return;

      if (event.heading == null) {
        setState(() {
          _loading = false;
          _status = 'Compass not available on this device';
        });
        return;
      }

      double newHeading = event.heading!;

      // Smooth compass movement
      _heading = (_heading * 0.8) + (newHeading * 0.2);

      setState(() {
        _qiblaDirection = qibla;
        _position = position;
        _loading = false;
        _status = 'Ready';
      });
    });
  }

  @override
  void dispose() {
    _compassSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    bool isFacingQibla = ((_heading - _qiblaDirection).abs() < 10);

    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(
        title: Text(loc.compassQibla),
        centerTitle: true,
      ),
      body: Center(
        child: _loading
            ? const CircularProgressIndicator()
            : Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CompassWidget(
                  heading: _heading,
                  qiblaDirection: _qiblaDirection,
                ),
                const SizedBox(height: 30),

                Text(
                  'Heading: ${_heading.toStringAsFixed(1)}°',
                  style: const TextStyle(fontSize: 20),
                ),
                const SizedBox(height: 10),

                Text(
                  'Qibla Direction: ${_qiblaDirection.toStringAsFixed(1)}°',
                  style: const TextStyle(fontSize: 20),
                ),
                const SizedBox(height: 20),

                Text(
                  isFacingQibla
                      ? "You are facing Qibla"
                      : "Adjust direction",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: isFacingQibla ? Colors.green : Colors.red,
                  ),
                ),

                const SizedBox(height: 20),

                if (_position != null)
                  Text(
                    'Lat: ${_position!.latitude.toStringAsFixed(4)}, '
                        'Lng: ${_position!.longitude.toStringAsFixed(4)}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 16),
                  ),

                const SizedBox(height: 20),

                Text(
                  _status,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 20),

                const Text(
                  'Move your phone in a figure 8 motion to calibrate the compass.\nKeep away from metal objects.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}