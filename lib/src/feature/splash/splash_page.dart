import 'dart:async';

import 'package:apteka/src/core/router/app_router.gr.dart';
import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';

@RoutePage()
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(milliseconds: 100), () {
      _zoomImage();
      Timer(Duration(seconds: 1), () {
        context.pop();
        context.pushRoute(OnboardingRoute());
      });
    });
  }

  double _scale = 0.5;

  void _zoomImage() {
    setState(() {
      _scale = _scale == 1.0 ? 2.0 : 1.0; // Переключаем между 100% и 150%
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: GestureDetector(
          child: AnimatedScale(
            scale: _scale,
            duration: Duration(milliseconds: 800), // Длительность анимации
            curve: Curves.easeInOut, // Тип плавности
            child: Image.asset('assets/images/logo.png', width: 200),
          ),
        ),
      ),
    );
  }
}
