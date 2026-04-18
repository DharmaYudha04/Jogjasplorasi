import 'dart:async';

import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';

class SensorLabScreen extends StatefulWidget {
  const SensorLabScreen({super.key});

  @override
  State<SensorLabScreen> createState() => _SensorLabScreenState();
}

class _SensorLabScreenState extends State<SensorLabScreen> {
  StreamSubscription? _accSub;
  StreamSubscription? _gyroSub;
  AccelerometerEvent? acc;
  GyroscopeEvent? gyro;

  @override
  void initState() {
    super.initState();
    _accSub = accelerometerEventStream().listen((event) {
      if (mounted) setState(() => acc = event);
    });
    _gyroSub = gyroscopeEventStream().listen((event) {
      if (mounted) setState(() => gyro = event);
    });
  }

  @override
  void dispose() {
    _accSub?.cancel();
    _gyroSub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sensor Lab')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Text(
            'Halaman ini mendemokan 2 sensor utama: accelerometer dan gyroscope. Anda bisa gunakan ini sebagai bukti implementasi sensor saat presentasi.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 16),
          _sensorCard(
            context,
            title: 'Accelerometer',
            subtitle: 'Bisa dipakai untuk shake recommendation atau mendeteksi gerakan pengguna.',
            values: 'x: ${acc?.x.toStringAsFixed(2) ?? '-'}  y: ${acc?.y.toStringAsFixed(2) ?? '-'}  z: ${acc?.z.toStringAsFixed(2) ?? '-'}',
          ),
          const SizedBox(height: 12),
          _sensorCard(
            context,
            title: 'Gyroscope',
            subtitle: 'Bisa dipakai untuk mode explore atau interaksi berbasis orientasi perangkat.',
            values: 'x: ${gyro?.x.toStringAsFixed(2) ?? '-'}  y: ${gyro?.y.toStringAsFixed(2) ?? '-'}  z: ${gyro?.z.toStringAsFixed(2) ?? '-'}',
          ),
        ],
      ),
    );
  }

  Widget _sensorCard(BuildContext context, {required String title, required String subtitle, required String values}) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.75), borderRadius: BorderRadius.circular(24)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          Text(subtitle),
          const SizedBox(height: 10),
          Text(values, style: Theme.of(context).textTheme.titleMedium),
        ],
      ),
    );
  }
}
