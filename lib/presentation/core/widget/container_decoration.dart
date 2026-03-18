import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

class ContainerDecoration extends StatelessWidget {

  final Widget child;

  const ContainerDecoration({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
          color: AppColors.whiteOpacity30,
          borderRadius: BorderRadius.circular(25),
          gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: AppColors.glassGradient
          ),
          border: Border.all(color: AppColors.whiteOpacity50),
          boxShadow: [
            BoxShadow(
                color: AppColors.whiteOpacity20,
                blurRadius: 8,
                offset: const Offset(0, 4)
            )
          ]
      ),
      child: child,
    );
  }
}