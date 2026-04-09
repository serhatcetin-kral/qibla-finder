import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:geolocator/geolocator.dart';
import 'package:vibration/vibration.dart';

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
  double _heading = 0.0;
  double _qiblaDirection = 0.0;
  Position? _position;

  bool _loading = true;
  String _statusKey = 'loading';

  StreamSubscription<CompassEvent>? _compassSubscription;
  bool _hasVibrated = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initQibla();
    });
  }

  Future<void> _initQibla() async {
    _compassSubscription?.cancel();

    if (!mounted) return;
    setState(() {
      _loading = true;
      _statusKey = 'loading';
      _position = null;
    });

    try {
      final position = await LocationService.getCurrentLocation();

      if (!mounted) return;

      if (position == null) {
        setState(() {
          _loading = false;
          _statusKey = 'locationDenied';
        });
        return;
      }

      final qibla = QiblaService.calculateQiblaDirection(
        position.latitude,
        position.longitude,
      );

      _position = position;
      _qiblaDirection = qibla;

      final compassStream = FlutterCompass.events;

      if (compassStream == null) {
        setState(() {
          _loading = false;
          _statusKey = 'compassUnavailable';
        });
        return;
      }

      _compassSubscription = compassStream.listen((event) async {
        if (!mounted) return;

        if (event.heading == null) {
          setState(() {
            _loading = false;
            _statusKey = 'compassUnavailable';
          });
          return;
        }

        final newHeading = (event.heading! + 360) % 360;

        setState(() {
          _heading = newHeading;
          _loading = false;
          _statusKey = 'ready';
        });

        final difference = (_heading - _qiblaDirection).abs();
        final isFacingQibla = difference < 10 || difference > 350;

        if (isFacingQibla && !_hasVibrated) {
          final hasVibrator = await Vibration.hasVibrator() ?? false;
          if (hasVibrator) {
            Vibration.vibrate(duration: 250);
          }
          _hasVibrated = true;
        }

        if (!isFacingQibla) {
          _hasVibrated = false;
        }
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _statusKey = 'error';
      });
    }
  }

  String _getLocalizedStatus(AppLocalizations loc) {
    switch (_statusKey) {
      case 'locationDenied':
        return loc.locationPermissionDenied;
      case 'compassUnavailable':
        return loc.compassNotAvailable;
      case 'ready':
        return loc.readyStatus;
      case 'loading':
        return loc.loadingStatus;
      case 'error':
        return 'Error';
      default:
        return loc.loadingStatus;
    }
  }

  Widget _buildPermissionDeniedView(AppLocalizations loc) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.location_off,
            size: 90,
            color: Colors.red.shade400,
          ),
          const SizedBox(height: 24),
          Text(
            loc.locationPermissionDenied,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Location is needed only to calculate the Qibla direction from your current position.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 28),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton.icon(
              onPressed: _initQibla,
              icon: const Icon(Icons.refresh),
              label: const Text('Try Again'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: OutlinedButton.icon(
              onPressed: () async {
                await Geolocator.openAppSettings();
              },
              icon: const Icon(Icons.settings),
              label: const Text('Open Settings'),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _compassSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    if (!_loading && _statusKey == 'locationDenied') {
      return Scaffold(
        drawer: const AppDrawer(),
        appBar: AppBar(
          title: Text(loc.compassQibla),
          centerTitle: true,
        ),
        body: _buildPermissionDeniedView(loc),
      );
    }

    final difference = (_heading - _qiblaDirection).abs();
    final isFacingQibla = difference < 10 || difference > 350;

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
              children: [
                CompassWidget(
                  heading: _heading,
                  qiblaDirection: _qiblaDirection,
                ),
                const SizedBox(height: 30),
                Text(
                  '${loc.headingLabel}: ${_heading.toStringAsFixed(1)}°',
                  style: const TextStyle(fontSize: 20),
                ),
                const SizedBox(height: 10),
                Text(
                  '${loc.qiblaDirectionLabel}: ${_qiblaDirection.toStringAsFixed(1)}°',
                  style: const TextStyle(fontSize: 20),
                ),
                const SizedBox(height: 20),
                Text(
                  isFacingQibla
                      ? loc.facingQibla
                      : loc.adjustDirection,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: isFacingQibla ? Colors.green : Colors.red,
                  ),
                ),
                const SizedBox(height: 20),
                if (_position != null)
                  Text(
                    '${loc.latLabel}: ${_position!.latitude.toStringAsFixed(4)}\n'
                        '${loc.lngLabel}: ${_position!.longitude.toStringAsFixed(4)}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 16),
                  ),
                const SizedBox(height: 20),
                Text(
                  _getLocalizedStatus(loc),
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                Text(
                  loc.calibrationMessage,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}