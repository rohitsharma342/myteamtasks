import 'package:flutter/material.dart';
import '../utils/theme.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isSecondary;
  final IconData? icon;
  final Color? backgroundColor;
  final Color? textColor;
  final EdgeInsetsGeometry? padding;

  const CustomButton({
    Key? key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.isSecondary = false,
    this.icon,
    this.backgroundColor,
    this.textColor,
    this.padding,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bgColor = backgroundColor ?? 
        (isSecondary ? AppTheme.surfaceColor : AppTheme.primaryColor);
    final fgColor = textColor ?? 
        (isSecondary ? AppTheme.textPrimaryColor : AppTheme.backgroundColor);

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,
          foregroundColor: fgColor,
          padding: padding ?? const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: isSecondary 
                ? const BorderSide(color: AppTheme.primaryColor, width: 1)
                : BorderSide.none,
          ),
        ),
        child: isLoading
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: _buildButtonContent(fgColor),
              ),
      ),
    );
  }

  List<Widget> _buildButtonContent(Color fgColor) {
    final widgets = <Widget>[];
    
    if (icon != null) {
      widgets.add(Icon(icon, size: 20));
      widgets.add(const SizedBox(width: 8));
    }
    
    widgets.add(
      Text(
        text,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: fgColor,
        ),
      ),
    );
    
    return widgets;
  }
}