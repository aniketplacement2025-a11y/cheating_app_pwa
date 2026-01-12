import 'dart:async';

import 'package:cheating_pwa/screens/login_page.dart';
import 'package:flutter/material.dart';

import '../utils/Images.dart';
import '../utils/responsive_media_query.dart';

class SplashScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // Navigate to Onboarding after 3 seconds (reduced from 10 seconds for better UX)
    Timer(Duration(seconds: 10), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    // Check device type for responsive adjustments
    final bool isMobile = Responsive.isMobile(context);
    final bool isTablet = Responsive.isTablet(context);
    final bool isDesktop = Responsive.isDesktop(context);

    // Responsive logo size
    final double logoSize = Responsive.value<double>(
      context,
      mobile: 250.0,
      tablet: 300.0,
      desktop: 350.0,
    );

    return Scaffold(
      body: Center(
        child: Container(
          width: logoSize,
          height: logoSize*1.05,
          child: Image.asset(
             Images.logo,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
