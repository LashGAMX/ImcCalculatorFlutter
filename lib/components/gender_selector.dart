import 'package:flutter/material.dart';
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
        Column(
          children: [
            Image.asset('assets/images/male.png',height: 100,),
            Text('Hombre'.toUpperCase(),style: TextStyles.bodyText,),
          ],
        ),
        //Mujer
        Column(
          children: [
            Image.asset('assets/images/female.png',height: 100,),
            Text('Mujer'.toUpperCase(),style: TextStyles.bodyText,),
          ],
        ),
      ],
    );
  }
}