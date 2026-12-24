import 'dart:math';

import '../default_value.dart';

abstract class IdGenerator {
  static final Random _random = Random.secure();
  static String create({
    int length = 15,
    bool upperChar = false,
    bool lowerChar = true,
    bool numberChar = true,
  }) {
    if (length <= 0) {
      length = 15;
    }
    final chars = _chars(upperChar, lowerChar, numberChar);
    return String.fromCharCodes(
      Iterable.generate(
        length,
        (e) => chars.codeUnitAt(_random.nextInt(chars.length)),
      ),
    );
  }

  static String _chars([
    bool upperChar = false,
    bool lowerChar = true,
    bool numberChar = true,
  ]) {
    final chars = [
      if (upperChar) ..._range('A', 'Z'),
      if (lowerChar) ..._range('a', 'z'),
      if (numberChar) ..._range('0', '9'),
    ];

    return chars.isNotEmpty ? String.fromCharCodes(chars) : emptyString();
  }

  static Iterable<int> _range(String from, String to) => Iterable.generate(
    to.codeUnitAt(0) - from.codeUnitAt(0) + 1,
    (i) => from.codeUnitAt(0) + i,
  );
}
