import 'package:flutter_test/flutter_test.dart';
import 'package:truncgil_uxigl/truncgil_uxigl.dart';

void main() {
  test('tema modları paketten dışa aktarılır', () {
    expect(
      UxiThemeMode.values.map((mode) => mode.name),
      ['light', 'dark', 'system'],
    );
  });

  test('performans seviyeleri paketten dışa aktarılır', () {
    expect(
      UxiPerformanceTier.values.map((tier) => tier.name),
      ['high', 'balanced', 'reduced'],
    );
  });
}
