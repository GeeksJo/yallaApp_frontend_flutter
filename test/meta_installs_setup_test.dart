import 'package:flutter_test/flutter_test.dart';
import 'package:game_kit_meta_installs/setup_check.dart';

void main() {
  test('the Facebook SDK cannot start by itself, and is a safe version', () {
    expect(metaInstallsSetupProblems(), isEmpty);
  });
}
