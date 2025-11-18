import 'package:flutter/material.dart';
import 'package:imc_calculator_app/core/app_colors.dart';

class HeightSelector extends StatefulWidget {
  final int value;
  final Function(double) onHeightChanged;

  const HeightSelector({super.key, required this.value, required this.onHeightChanged });

  @override
  State<HeightSelector> createState() => _HeightSelectorState();
}

class _HeightSelectorState extends State<HeightSelector> {
  double height = 170.0; // Altura inicial en cm

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16,),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.backgroundComponent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Text(
              'Altura',
              style: TextStyle(
                fontSize: 24,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            Text(
              '${widget.value.toInt()} cm',
              style: TextStyle(
                fontSize: 32,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Slider(
              value: widget.value.toDouble(),
              min: 100.0,
              max: 220.0,
              divisions: 120,
              activeColor: AppColors.primary,
              label: '${widget.value.toInt()} cm',
              onChanged: widget.onHeightChanged,
            ),
          ],
        ),
      ),
    );
  }
}