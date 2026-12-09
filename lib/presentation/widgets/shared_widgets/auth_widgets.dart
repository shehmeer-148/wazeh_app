import 'package:flutter/material.dart';

class AuthLogoHeader extends StatelessWidget {
  const AuthLogoHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Image.asset(
        'images/wazeh_logo.png',
        width: 120,
        height: 120,
        fit: BoxFit.contain,
        semanticLabel: 'Wazeh',
      ),
    );
  }
}
