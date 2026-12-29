import 'dart:ui';
import 'package:flutter_test/flutter_test.dart';
import 'package:weather_view/main.dart';

void main() {
  testWidgets('Weather page displays forecast', (tester) async {
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const WeatherApp());
    expect(find.text('Weather'), findsOneWidget);
    expect(find.text('Tuesday - May 22'), findsOneWidget);
    await tester.ensureVisible(find.text('20°C'));
    await tester.tap(find.text('20°C'));
    await tester.pump();
    expect(find.text('Forecast: 20°C, cloudy'), findsOneWidget);
  });
}
