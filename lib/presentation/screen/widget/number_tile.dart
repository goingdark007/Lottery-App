import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

class NumberTile extends StatelessWidget{

  final int number;
  final bool isSelected;
  final VoidCallback onTap;

  const NumberTile({
    super.key,
    required this.number,
    required this.isSelected,
    required this.onTap
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          gradient: LinearGradient(colors: isSelected ? AppColors.accentGradient : AppColors.tileGradient),
          border: Border.all(
              color: isSelected ? AppColors.accentCyanLight : AppColors.whiteOpacity30,
              width: 2,
          ),
          boxShadow: isSelected ?
              [
                BoxShadow(
                  color: AppColors.cyanShadow,
                  blurRadius: 15,
                  spreadRadius: 2,
                  offset: const Offset(0, 4)
                )
              ] :
              [ ]
        ),
        child: Center(
          child: Text(number.toString(),
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: isSelected ? AppColors.white : AppColors.whiteOpacity90,
              fontSize: 16
            ),
          ),
        ),
      ),
    );
  }

}