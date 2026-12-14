
import 'package:flutter/material.dart';

class CustomSnackBarConfig {
  final String title;
  final String? subtitle;
  final Widget? leadingWidget;
  final Widget? trailingWidget;
  final VoidCallback? onTrailingTap;
  final bool showleadingWidget;
  final bool showtrailingWidget;
  final bool showTitle;
  final bool showSubtitle;
  final Color? backgroundColor;
  final Duration? duration;

  const CustomSnackBarConfig({
    required this.title,
    this.subtitle,
    this.leadingWidget,
    this.trailingWidget,
    this.onTrailingTap,
    this.showleadingWidget = true,
    this.showtrailingWidget = true,
    this.showTitle = true,
    this.showSubtitle = true,
    this.backgroundColor,
    this.duration,
  });
}
