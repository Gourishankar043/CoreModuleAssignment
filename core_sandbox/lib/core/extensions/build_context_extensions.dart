
import 'package:flutter/widgets.dart';

extension BuildContextExtensions on BuildContext {
  /// Returns the bottom padding provided by MediaQuery.
  double get bottomSafeArea => MediaQuery.of(this).padding.bottom;
}
