library auth_background;

/// Auth Background widget
import 'package:flutter/material.dart';

class AuthBackground extends StatelessWidget {
  final Widget child;
  
  const AuthBackground({
    super.key,
    required this.child,
  });
  
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset(
            "images/bg.png",
            fit: BoxFit.cover,
          ),
        ),
        child,
      ],
    );
  }
}
