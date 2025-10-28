extension IntExt on int {
  int safeClamp(int a, int b) {
    final lower = a < b ? a : b;
    final upper = a > b ? a : b;
    // ignore: unnecessary_this
    return this.clamp(lower, upper);
  }
}
