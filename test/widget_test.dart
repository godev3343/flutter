// test/widget_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:go_app/core/theme/app_colors.dart';

void main() {
  test('Vibe enum имеет 7 значений с русскими лейблами', () {
    expect(Vibe.values.length, 7);
    expect(Vibe.calm.label, 'Спокойно');
    expect(Vibe.networking.label, 'Нетворкинг');
  });
}
