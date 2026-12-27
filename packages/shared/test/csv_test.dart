import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared/shared.dart';

void main() {
  test('quotes text, keeps numbers and defuses formulas', () {
    expect(
      utf8.decode(
        toCsv([
          ['المنتج', 'العدد'],
          ['فلتر "أصلي", كبير', 3],
          ['=HYPERLINK("x")', -5],
        ]).sublist(3),
      ),
      '"المنتج","العدد"\r\n'
      '"فلتر ""أصلي"", كبير",3\r\n'
      '"\'=HYPERLINK(""x"")",-5\r\n',
    );
  });
}
