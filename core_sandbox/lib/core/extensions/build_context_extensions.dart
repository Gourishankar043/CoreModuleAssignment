import 'package:flutter/widgets.dart';

extension BuildContextExtensions on BuildContext {

  double get bottomSafeArea => MediaQuery.of(this).padding.bottom;
}
