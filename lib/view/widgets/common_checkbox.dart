import 'package:flutter/material.dart';
import 'package:funfit_app/controllers/utils/app_colors.dart';

class CommonCheckBox extends StatelessWidget {
  Color color;
  bool value;
  void Function(bool?)? onTap;

  CommonCheckBox({super.key, this.color = AppColors.whiteColor, this.value = false, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Checkbox(checkColor: AppColors.blackColor, overlayColor: const WidgetStatePropertyAll(AppColors.whiteColor), activeColor: AppColors.whiteColor, fillColor: const WidgetStatePropertyAll(AppColors.whiteColor), value: value, onChanged: onTap),
        Expanded(
          child: FittedBox(
            child: Text(
              '30% of your expenses, looks good.',
              style: TextStyle(color: color),
            ),
          ),
        )
      ],
    );
  }
}
