import 'package:flutter_test/flutter_test.dart';
import 'package:mimicx/sjis_encoder.dart';

void main() {
  test('Unicode → JIS', () {
    expect(SjisEncoder.encodeJis('漢'.runes.first), 0x3441);
    expect(SjisEncoder.encodeJis('あ'.runes.first), 0x2422);
    expect(SjisEncoder.encodeJis('　'.runes.first), 0x2121);
    expect(SjisEncoder.encodeJis('ア'.runes.first), 0x2522);
    expect(SjisEncoder.encodeJis('ム'.runes.first), 0x2560); // SJIS 0x8380
    expect(SjisEncoder.encodeJis('熙'.runes.first), 0x7426); // SJIS 0xEAA4
  });
}
