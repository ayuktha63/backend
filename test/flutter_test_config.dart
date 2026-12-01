import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Loads the app's real fonts so widget tests lay text out as devices do
/// (the default test font renders every glyph as a wide square).
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  final jakarta = FontLoader('PlusJakartaSans');
  for (final weight in ['Regular', 'Medium', 'SemiBold', 'Bold', 'ExtraBold']) {
    jakarta.addFont(rootBundle.load('assets/fonts/PlusJakartaSans-$weight.ttf'));
  }
  await jakarta.load();
  await (FontLoader('Phosphor')..addFont(rootBundle.load('assets/fonts/Phosphor.ttf'))).load();
  await (FontLoader('PhosphorFill')..addFont(rootBundle.load('assets/fonts/Phosphor-Fill.ttf'))).load();
  await (FontLoader('MaterialIcons')..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'))).load();
  await testMain();
}
