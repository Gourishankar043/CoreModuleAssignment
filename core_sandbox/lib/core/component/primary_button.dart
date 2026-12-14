
import 'package:flutter/material.dart';
import 'package:win/core/component/debouncer.dart';

class PrimaryButton extends StatefulWidget {
  final VoidCallback? onPress;
  final bool isEnabled;
  final String? title;
  final Widget? leftIcon;
  final Widget? rightIcon;
  final EdgeInsets? padding;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color? disabledBackgroundColor;
  final TextStyle? titleStyle;
  final String? testId;
  final double leftIconTitleSpacing;
  final double rightIconTitleSpacing;
  final bool debounceEnabled;
  final Duration debounceDuration;

  const PrimaryButton({
    super.key,
    this.title,
    this.onPress,
    this.isEnabled = true,
    this.leftIcon,
    this.rightIcon,
    this.padding,
    this.backgroundColor,
    this.borderColor,
    this.disabledBackgroundColor,
    this.titleStyle,
    this.leftIconTitleSpacing = 10,
    this.rightIconTitleSpacing = 8,
    this.testId,
    this.debounceEnabled = false,
    this.debounceDuration = const Duration(milliseconds: 500),
  });

  @override
  State<PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<PrimaryButton> {
  bool _isPressed = false;


  Color _getDarkerColor(Color color) {
    return color.withValues(
      red: color.r * 0.85,
      green: color.g * 0.85,
      blue: color.b * 0.85,
    );
  }


  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final enabledBackground =
        widget.backgroundColor ?? colorScheme.primary;

    final effectiveBackgroundColor = widget.isEnabled
        ? (_isPressed ? _getDarkerColor(enabledBackground) : enabledBackground)
        : (widget.disabledBackgroundColor ??
        colorScheme.surfaceContainerHighest);

    final effectiveBorderColor =
        widget.borderColor ?? colorScheme.primary;

    final effectiveTextStyle = widget.titleStyle ??
        (theme.textTheme.labelLarge ?? const TextStyle()).copyWith(
          color: widget.isEnabled
              ? colorScheme.onPrimary
              : colorScheme.onSurface.withValues(alpha: 0.38),
        );

    return GestureDetector(
      onTapDown: widget.isEnabled
          ? (_) => setState(() => _isPressed = true)
          : null,
      onTapUp: widget.isEnabled
          ? (_) => setState(() => _isPressed = false)
          : null,
      onTapCancel: widget.isEnabled
          ? () => setState(() => _isPressed = false)
          : null,
      child: Debouncer(
        onPress: widget.isEnabled ? widget.onPress : null,
        enabled: widget.debounceEnabled,
        duration: widget.debounceDuration,
        child: Semantics(
          label: widget.testId,
          button: true,
          enabled: widget.isEnabled,
          child: Container(
            alignment: Alignment.center,
            padding: widget.padding ??
                const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 12,
                ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: effectiveBorderColor),
              color: effectiveBackgroundColor,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (widget.leftIcon != null) widget.leftIcon!,
                if (widget.title != null)
                  Flexible(
                    child: Padding(
                      padding: EdgeInsets.only(
                        left: widget.leftIcon != null
                            ? widget.leftIconTitleSpacing
                            : 0,
                        right: widget.rightIcon != null
                            ? widget.rightIconTitleSpacing
                            : 0,
                      ),
                      child: Text(
                        widget.title!,
                        style: effectiveTextStyle,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                if (widget.rightIcon != null) widget.rightIcon!,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
