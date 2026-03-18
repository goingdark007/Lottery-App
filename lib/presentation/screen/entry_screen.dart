import 'package:flutter/material.dart';
import 'package:of20_lottery_project/core/constants/app_colors.dart';
import 'package:of20_lottery_project/presentation/core/widget/gradient_scaffold.dart';
import 'package:of20_lottery_project/presentation/screen/widget/number_tile.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_strings.dart';
import '../core/widget/container_decoration.dart';
import '../providers/lottery_provider.dart';

class EntryScreen extends StatelessWidget{

  static const String routeName = '/entry';

  const EntryScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final LotteryProvider lotteryProvider = Provider.of<LotteryProvider>(context, listen: true);

    return GradientScaffold(
        title: AppStrings.entryTitle,
        showBackButton: false,
        body: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const SizedBox(width: double.infinity, height: 150),
              Icon(Icons.casino, size: 120, color: AppColors.accentCyan,),
              SizedBox(
                width: 300,
                child: Text(AppStrings.entryHeading,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontSize: 32,
                    )
                ),
              ),
              const SizedBox(height: 12),

              Text(
                AppStrings.entrySubheading,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppColors.whiteOpacity70,
                  fontSize: 18
               )
              ),
              const SizedBox(height: 22),

              ContainerDecoration(
                child: GridView.builder(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 10,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 5,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: 1,
                    ),
                    itemBuilder: (BuildContext context, int index) {
                      int number = index + 1;
                      return NumberTile(number: number, isSelected: lotteryProvider.selectedNumber == number, onTap: (){
                        //setState(() => selectedNumber = number);
                        lotteryProvider.selectNumber(number);
                      });
                    }
                ),
              ),
              const SizedBox(height: 35),
              SizedBox(
                height: 55,
                child: ElevatedButton(

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent.withAlpha(10),
                    foregroundColor: AppColors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    )
                  ),
                    onPressed: lotteryProvider.selectedNumber == null ? null :
                    () {
                      lotteryProvider.playLottery();
                      Navigator.pushNamed(context, '/result');
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.play_arrow_rounded, size: 30),
                        const SizedBox(width: 5),
                        Text(AppStrings.playLotteryAction,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold
                          ),
                        ),
                      ],
                    )
                ),
              ),
              const SizedBox(height: 22),
              Text(AppStrings.goodLuck,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.whiteOpacity90,
                  fontSize: 18
                ),
              )

            ],
          ),
        ),
    );
  }
}