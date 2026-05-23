import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Logo estilo HBO Max (texto "max")
class HboLogo extends StatelessWidget {
  const HboLogo({super.key, this.size = 28});

  final double size;

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) => AppTheme.purpleGradient.createShader(bounds),
      child: Text(
        'max',
        style: AppTheme.fontMaxLogo.copyWith(
          fontSize: size,
          color: Colors.white,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }
}
