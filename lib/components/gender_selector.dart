import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:imc_calculator_app/core/app_colors.dart';
import 'package:imc_calculator_app/core/text_styles.dart';

class GenderSelector extends StatefulWidget {
  const GenderSelector({super.key});

  @override
  State<GenderSelector> createState() => _GenderSelectorState();
}

class _GenderSelectorState extends State<GenderSelector> {
  String? selectedGender;

  @override
  Widget build(BuildContext context) {
    return  Row(
      children: [
        //Hombre
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 16, bottom: 16 ,right: 16 ,left: 8),
            child: Container(
              decoration: BoxDecoration(
                color: selectedGender == "Hombre" ? AppColors.backgroundComponent : AppColors.backgroundComponentSelected,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [ 
                    Image.asset('assets/images/male.png',height: 100,),
                    SizedBox(height: 10,),
                    Text('Hombre'.toUpperCase(),style: TextStyles.bodyText,),
                  ],
                ),
              ),
            ),
          ),
        ),
        //Mujer
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: selectedGender == "Mujer" ? AppColors.backgroundComponent : AppColors.backgroundComponentSelected,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Container(
              child: Column(
                children: [
                  Image.asset('assets/images/female.png',height: 100,),
                  SizedBox(height: 10,),
                  Text('Mujer'.toUpperCase(),style: TextStyles.bodyText,),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}