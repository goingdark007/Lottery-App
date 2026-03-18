
import 'package:flutter/material.dart';
import 'package:of20_lottery_project/domain/entities/lottery_result.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';

class ResultNumberCard extends StatelessWidget{

  final LotteryResult result;

  const ResultNumberCard({super.key, required this.result});

  @override
  Widget build(BuildContext context) {

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: AppColors.whiteOpacity30,
        border: Border.all(
          color: AppColors.whiteOpacity50,
          //width: 2
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.whiteOpacity20,
            blurRadius: 4,
            offset: const Offset(0, 2)
          )
        ]
      ),
      child: Column(
        mainAxisSize: .min,
        spacing: 20,
        children: [
          buildNumberCircle(AppStrings.yourNumber, result.userNumber, AppColors.blueAccent, Icons.person),
          Row(
            spacing: 20,
            children: [
              Expanded(child: Divider(thickness: 1, color: AppColors.white,)),
              Text(AppStrings.vsLabel, style: const TextStyle(fontSize: 18, color: AppColors.white, fontWeight: .w600),),
              Expanded(child: Divider(thickness: 1, color: AppColors.white,),)
            ],
          ),
          buildNumberCircle(AppStrings.winningNumber, result.winningNumber, AppColors.accentCyan, Icons.celebration_rounded)
        ],
      ),
    );

  }

  Column buildNumberCircle(
      String label,
      int number,
      Color color,
      IconData icon,
      ) {
    return Column(
      mainAxisSize: .min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: color, size: 22),
                const SizedBox(width: 6),
                Text(label,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColors.white,
                    fontSize: 18
                  ),
                )
              ],
            ),
            const SizedBox(height: 12),
            Container(
              height: 90,
              width: 90,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(colors: [color, color.withValues(alpha: 0.7)]),
              ),
              child: Center(
                child: Text('$number',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.white,
                    fontSize: 42
                  ),
                ),
              ),
            ),
          ]
        );
  }

}