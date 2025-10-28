import 'package:test/test.dart';
import 'package:tide_prelude/tide_prelude.dart';

void main() {
  test('Result', () async {
    final result = Result.success(1);

    final value = await result.asyncFlatMap((a) async {
      return Result.success(a + 1);
    });
    expect(value, isA<Success<int, Exception>>());

    expect(value, equals(2));
  });
}
