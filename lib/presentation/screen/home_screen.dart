import 'package:flutter/material.dart';
import 'package:of20_lottery_project/core/constants/app_strings.dart';
import 'package:of20_lottery_project/presentation/core/widget/container_decoration.dart';

import '../../core/constants/app_colors.dart';
import '../core/widget/gradient_scaffold.dart';
import 'entry_screen.dart';

class HomeScreen extends StatelessWidget{

  static const String routeName = '/home-screen';

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return GradientScaffold(
      title: AppStrings.appTitle,
      showBackButton: false,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            const SizedBox(height: 150),
            buildCircularContainer(),
            const SizedBox(height: 40),
            ContainerDecoration(
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: .start,
                      children: [
                        SizedBox(
                          width: 200,
                          child: Text(
                            AppStrings.homeTitle,
                            maxLines: 2,
                            style: TextStyle(
                                color: AppColors.white,
                                fontWeight: .bold,
                                fontSize: 45
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      AppStrings.homeTagline,
                      style: TextStyle(
                          color: AppColors.whiteOpacity70,
                          fontSize: 26
                      ),
                    ),
                    Text(
                      AppStrings.homeEmoji,
                      style: TextStyle(
                          color: AppColors.white,
                          fontSize: 22
                      ),
                    )
                  ],
                ),
            ),
            const SizedBox(height: 40),
            SizedBox(
              height: 50,
              width: 330,
              child: FilledButton(
                  onPressed: () => Navigator.pushNamed(context, EntryScreen.routeName),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.accentCyan,
                    foregroundColor: AppColors.primaryPurpleDark
                  ),
                  child: Row(
                    mainAxisAlignment: .center,
                    spacing: 10,
                    children: [
                      Icon(Icons.play_arrow_rounded, size: 30),
                      const SizedBox(width: 5),
                      Text(AppStrings.playLotteryButton,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold
                        ),
                      )
                    ],
                  )
              ),
            )
          ]
        ),
      )
    );

  }

  Container buildCircularContainer() {
    return Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(colors: AppColors.accentGradient),
            border: Border.all(
              color: AppColors.accentCyanLight
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.whiteOpacity70,
                blurRadius: 16,
                //offset: const Offset(0, 2)
              )
            ]
          ),
          child: Icon(Icons.casino, size: 120, color: AppColors.white,)
        );
  }

}