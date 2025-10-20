import 'package:flutter/material.dart';
import 'package:yummy_assignment/theme/app_colors.dart';

class DietChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback? onTap;

  const DietChip({
    Key? key,
    required this.label,
    this.selected = false,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        margin: EdgeInsets.only(right: 8, bottom: 8),
        decoration: BoxDecoration(
          color: selected ? AppColors.gold.withOpacity(0.18) : AppColors.chipBg,
          borderRadius: BorderRadius.circular(14),
          border: selected ? Border.all(color: AppColors.gold, width: 1.2) : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? AppColors.gold : AppColors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}