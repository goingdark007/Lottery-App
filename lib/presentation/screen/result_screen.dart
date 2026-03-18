import 'package:flutter/material.dart';
import 'package:of20_lottery_project/presentation/core/widget/gradient_scaffold.dart';
import 'package:of20_lottery_project/presentation/providers/lottery_provider.dart';
import 'package:of20_lottery_project/presentation/screen/widget/result_icon.dart';
import 'package:of20_lottery_project/presentation/screen/widget/result_number_card.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../domain/entities/lottery_result.dart';

class ResultScreen extends StatelessWidget{

  static const String routeName = '/result';

  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final LotteryProvider lotteryProvider = Provider.of<LotteryProvider>(context, listen: true);
    final LotteryResult? result = lotteryProvider.result;

    if(result == null) {
      return GradientScaffold(
          title: 'Result',
          body: Center(
            child: Text(AppStrings.noResultFound),
          ),
          showBackButton: true,
      );
    }

    return GradientScaffold(
        title: 'Result',
        showBackButton: true,
        gradientColors: result.isWinner ?  AppColors.winGradient : null,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              const SizedBox(height: 150),
              ResultIcon(isWinner: result.isWinner),
              const SizedBox(height: 20),
              Text(result.isWinner ? AppStrings.winMessage : AppStrings.loseMessage,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.white,
                  fontSize: 28
                )
              ),
              const SizedBox(height: 20),
              ResultNumberCard(result: result),
              const SizedBox(height: 40),
              SizedBox(
                width: double.maxFinite,
                height: 50,
                child: FilledButton(
                    onPressed: (){

                      lotteryProvider.reset();
                      Navigator.pop(context);

                    },
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.white,
                      foregroundColor: Colors.black
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 6,
                      children: [
                        Icon(Icons.refresh, size: 25),
                        Text(AppStrings.tryAgainButton,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18
                        )
                                          ),
                      ],
                    )
                ),
              )


            ],
          ),
        ),
    );

  }

}