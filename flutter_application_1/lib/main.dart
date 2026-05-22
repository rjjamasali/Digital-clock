import 'package:flutter/material.dart';
import 'dart:async';

void main() {
  runApp(const DigitalClockApp());
}

class DigitalClockApp extends StatelessWidget {
  const DigitalClockApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Digital Clock',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0D0D0D),
      ),
      home: const DigitalClockScreen(),
    );
  }
}

class DigitalClockScreen extends StatefulWidget {
  const DigitalClockScreen({super.key});

  @override
  State<DigitalClockScreen> createState() => _DigitalClockScreenState();
}

class _DigitalClockScreenState extends State<DigitalClockScreen> {
  late Timer _timer;
  late DateTime _now;

  @override
  void initState() {
    super.initState();
    _now = DateTime.now();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() => _now = DateTime.now());
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final h = _now.hour.toString().padLeft(2, '0');
    final m = _now.minute.toString().padLeft(2, '0');
    final s = _now.second.toString().padLeft(2, '0');
    final time = '$h:$m:$s';

    final months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    final days = [
      'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'
    ];
    final date =
        '${days[_now.weekday - 1]}, ${months[_now.month - 1]} ${_now.day}, ${_now.year}';

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _ClockDisplay(time: time),
              const SizedBox(height: 24),
              _DateDisplay(date: date),
            ],
          ),
        ),
      ),
    );
  }
}

class _ClockDisplay extends StatelessWidget {
  final String time;

  const _ClockDisplay({required this.time});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Text(
          time,
          style: TextStyle(
            fontSize: 100,
            fontWeight: FontWeight.w300,
            fontFamily: 'monospace',
            letterSpacing: 6,
            color: Colors.cyan.withValues(alpha: 0.15),
          ),
        ),
        Text(
          time,
          style: TextStyle(
            fontSize: 100,
            fontWeight: FontWeight.w300,
            fontFamily: 'monospace',
            letterSpacing: 6,
            foreground: Paint()
              ..shader = const LinearGradient(
                colors: [Color(0xFF00E5FF), Color(0xFF7C4DFF)],
              ).createShader(Rect.fromLTWH(0, 0, 550, 0))
              ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
          ),
        ),
        Text(
          time,
          style: TextStyle(
            fontSize: 100,
            fontWeight: FontWeight.w300,
            fontFamily: 'monospace',
            letterSpacing: 6,
            foreground: Paint()
              ..shader = const LinearGradient(
                colors: [Color(0xFF00E5FF), Color(0xFF7C4DFF)],
              ).createShader(Rect.fromLTWH(0, 0, 550, 0)),
          ),
        ),
      ],
    );
  }
}

class _DateDisplay extends StatelessWidget {
  final String date;

  const _DateDisplay({required this.date});

  @override
  Widget build(BuildContext context) {
    return Text(
      date,
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w400,
        fontFamily: 'monospace',
        letterSpacing: 3,
        color: Colors.cyan.withValues(alpha: 0.7),
      ),
    );
  }
}
