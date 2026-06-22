import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class PremiumBlurOverlay extends StatelessWidget {
  final Widget child;
  final bool isPremiumRequired;

  const PremiumBlurOverlay({
    super.key,
    required this.child,
    this.isPremiumRequired = true,
  });

  @override
  Widget build(BuildContext context) {
    if (!isPremiumRequired) return child;

    return Stack(
      children: [
        child,
        Positioned.fill(
          child: ClipRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
              child: Container(
                color: AppTheme.surfaceDark.withValues(alpha: 0.5),
                child: const Center(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.lock, color: AppTheme.primaryGold, size: 20),
                      SizedBox(width: 8),
                      Text(
                        'CONTENIDO PREMIUM',
                        style: TextStyle(
                          color: AppTheme.primaryGold,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
