import 'package:flutter/material.dart';
import 'package:imc_calculator_app/core/app_colors.dart';
import 'package:imc_calculator_app/core/text_styles.dart';

class NumberSelector extends StatefulWidget {
  final String title;
  final Function() onIncrement;
  final Function() onDecrement;
  final int value;

  const NumberSelector({super.key, required this.title, required this.onIncrement, required this.onDecrement, required this.value});

  @override
  State<NumberSelector> createState() => _NumberSelectorState();
}

class _NumberSelectorState extends State<NumberSelector> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.backgroundComponent,
        borderRadius: BorderRadius.circular(16)
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Text(widget.title, style: TextStyles.bodyText),
            Text("${widget.value}", style: TextStyle(  fontSize: 24,
                color: Colors.white,
                fontWeight: FontWeight.bold,)),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: FloatingActionButton(
                    heroTag: null,
                    onPressed: () {
                      widget.onDecrement();
                    }, 
                    shape: CircleBorder(),
                    backgroundColor: AppColors.primary,
                    child: Icon(Icons.remove, color: Colors.white,),
                    ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: FloatingActionButton(
                    heroTag: null,
                    onPressed:   () {
                      widget.onIncrement();
                    }, 
                    shape: CircleBorder(),
                    backgroundColor: AppColors.primary,
                    child: Icon(Icons.add, color: Colors.white,),
                    ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}