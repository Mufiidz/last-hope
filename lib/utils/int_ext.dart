extension IntExt on int? {
  int orZero() => this ?? 0;

  /// Example: 0 MB
  int toMegaBytes() {
    final value = this ?? 0;
    return value * 1024 * 1024;
  }
}
