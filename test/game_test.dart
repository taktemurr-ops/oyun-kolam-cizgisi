import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_kolam_cizgisi/oyun_kolam_cizgisi.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(kolamCizgisiConfig.title.length, 33);
    expect(kolamCizgisiConfig.tagline.length, 33);
    for (final s in kolamCizgisiConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(kolamCizgisiConfig.gameId, kolamCizgisiId);
    expect(kolamCizgisiRules.gameId, kolamCizgisiId);
  });

  test('bölümler kurulur ve doğrulanır', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(kolamCizgisiRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: kolamCizgisiId, optionalMechanics: kolamCizgisiRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(kolamCizgisiRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
