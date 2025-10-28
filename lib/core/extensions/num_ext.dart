extension NumExt on num {
  num safeClamp(num a, num b) {
    final lower = a < b ? a : b;
    final upper = a > b ? a : b;
    return clamp(lower, upper);
  }
}
