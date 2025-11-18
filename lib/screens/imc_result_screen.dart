import 'package:flutter/material.dart';
import 'package:imc_calculator_app/core/app_colors.dart';
import 'package:imc_calculator_app/core/text_styles.dart';

class ImcResultScreen extends StatelessWidget {
  final double height;
  final int peso;
  const ImcResultScreen({super.key, required this.height, required this.peso});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: toolbarResult(),
      body:  Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Text('Resultado IMC: ' + (peso / ((height / 100) * (height / 100))).toStringAsFixed(2), style: TextStyles.bodyText,),
        ],
      ),
    ));
  }

  AppBar toolbarResult() {
    return AppBar(
      foregroundColor: Colors.white,
      backgroundColor: AppColors.primary,
      title: Text('Resultado IMC'),
    );
  }
}