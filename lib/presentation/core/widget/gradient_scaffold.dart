import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

class GradientScaffold extends StatelessWidget{

  final String title;
  final Widget body;
  final bool showBackButton;
  final List<Color>? gradientColors;

  const GradientScaffold({
    super.key,
    required this.title,
    required this.body,
    required this.showBackButton,
    this.gradientColors,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.white),),
        centerTitle: true,
        backgroundColor: Colors.transparent,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: gradientColors ?? AppColors.primaryGradient
          )
        ),
        child: body,
      ),
    );
  }

}