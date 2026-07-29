// utils/context_extensions.dart

import 'package:flutter/material.dart';

extension ContextExtension on BuildContext {
  Size get size => MediaQuery.sizeOf(this);

  double get width => size.width;

  double get height => size.height;
}
