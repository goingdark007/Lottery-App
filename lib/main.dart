import 'package:flutter/material.dart';
import 'package:of20_lottery_project/presentation/providers/lottery_provider.dart';
import 'package:provider/provider.dart';

import 'core/constants/app_colors.dart';
import 'presentation/screen/entry_screen.dart';
import 'presentation/screen/home_screen.dart';
import 'presentation/screen/result_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of our application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => LotteryProvider(),
      child: MaterialApp(
        title: 'Lottery App',
        theme: ThemeData(
          colorScheme: .fromSeed(seedColor: AppColors.winCyan),
        ),
        initialRoute: HomeScreen.routeName,
        routes: {
          HomeScreen.routeName : (context) => const HomeScreen(),
          EntryScreen.routeName : (context) => const EntryScreen(),
          ResultScreen.routeName : (context) => const ResultScreen(),
        },
      ),
    );
  }
}
