import 'package:flutter/material.dart';
import '../../core/theme/colors.dart';
import '../../core/theme/designer_tokens.dart';

class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final String variant;
  final String size;
  final IconData? icon;
  final bool loading;
  final bool fullWidth;

  const PrimaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = 'primary',
    this.size = 'md',
    this.icon,
    this.loading = false,
    this.fullWidth = false,
  });

  _SizeSpec get _spec {
    switch (size) {
      case 'sm':
        return const _SizeSpec(py: 9, px: 14, fontSize: 13);
      case 'lg':
        return const _SizeSpec(py: 16, px: 22, fontSize: 16);
      case 'md':
      default:
        return const _SizeSpec(py: 13, px: 18, fontSize: 15);
    }
  }

  _StyleSpec get _style {
    switch (variant) {
      case 'tonal':
        return const _StyleSpec(
          bg: Color(0xFFF2DCC8),
          fg: AppColors.primary,
          border: null,
        );
      case 'ghost':
        return const _StyleSpec(
          bg: Colors.transparent,
          fg: AppColors.primary,
          border: AppColors.primary,
        );
      case 'success':
        return const _StyleSpec(
          bg: AppColors.success,
          fg: Colors.white,
          border: null,
        );
      case 'danger':
        return const _StyleSpec(
          bg: AppColors.danger,
          fg: Colors.white,
          border: null,
        );
      case 'white':
        return _StyleSpec(
          bg: td(Colors.white, const Color(0xFF2A211B)),
          fg: AppColors.primary,
          border: null,
        );
      case 'primary':
      default:
        return const _StyleSpec(
          bg: AppColors.primary,
          fg: Colors.white,
          border: null,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final spec = _spec;
    final style = _style;
    final isDisabled = onPressed == null || loading;

    Widget content = Row(
      mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (loading)
          SizedBox(
            width: spec.fontSize,
            height: spec.fontSize,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(style.fg),
            ),
          )
        else ...[
          if (icon != null) ...[
            Icon(icon, color: style.fg, size: spec.fontSize + 2),
            const SizedBox(width: 6),
          ],
          Text(
            label,
            style: TextStyle(
              fontFamily: 'Nunito',
              fontSize: spec.fontSize,
              fontWeight: FontWeight.w800,
              color: style.fg,
              letterSpacing: 0.1,
            ),
          ),
        ],
      ],
    );

    final decoration = BoxDecoration(
      color: isDisabled ? style.bg.withOpacity(0.55) : style.bg,
      borderRadius: BorderRadius.circular(999),
      border: style.border != null
          ? Border.all(color: style.border!, width: 1.5)
          : null,
      boxShadow: (variant == 'primary' || variant == 'success' ||
              variant == 'danger') &&
          !isDisabled
          ? [
              BoxShadow(
                color: style.bg.withOpacity(0.30),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ]
          : null,
    );

    return GestureDetector(
      onTap: isDisabled ? null : onPressed,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: fullWidth ? double.infinity : null,
        padding: EdgeInsets.symmetric(
          vertical: spec.py,
          horizontal: spec.px,
        ),
        decoration: decoration,
        child: content,
      ),
    );
  }
}

class _SizeSpec {
  final double py;
  final double px;
  final double fontSize;
  const _SizeSpec({required this.py, required this.px, required this.fontSize});
}

class _StyleSpec {
  final Color bg;
  final Color fg;
  final Color? border;
  const _StyleSpec({required this.bg, required this.fg, required this.border});
}
