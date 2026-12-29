import 'dart:math' as math;
import 'package:flutter/material.dart';

void main() => runApp(const WeatherApp());

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      colorSchemeSeed: Colors.blue,
      scaffoldBackgroundColor: const Color(0xfff5f5f5),
    ),
    home: const WeatherPage(),
  );
}

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});
  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  bool fahrenheit = false;
  int rating = 3;
  String city = 'Murmansk';
  int selected = -1;
  String temp(int c) =>
      '${fahrenheit ? (c * 9 / 5 + 32).round() : c}°${fahrenheit ? 'F' : 'C'}';
  void settings() => showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Settings'),
      content: StatefulBuilder(
        builder: (context, update) => SwitchListTile(
          title: const Text('Fahrenheit'),
          value: fahrenheit,
          onChanged: (v) {
            setState(() => fahrenheit = v);
            update(() {});
          },
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Done'),
        ),
      ],
    ),
  );
  void chooseCity() => showModalBottomSheet<void>(
    context: context,
    builder: (context) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const ListTile(title: Text('Choose location')),
          for (final c in ['Murmansk', 'Almaty', 'Astana'])
            ListTile(
              leading: const Icon(Icons.location_city),
              title: Text(c),
              onTap: () {
                setState(() => city = c);
                Navigator.pop(context);
              },
            ),
        ],
      ),
    ),
  );
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: Material(
            color: const Color(0xfffafafa),
            child: Column(
              children: [
                SizedBox(
                  height: 64,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      const Text(
                        'Weather',
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: IconButton(
                          tooltip: 'Locations',
                          onPressed: chooseCity,
                          icon: const Icon(Icons.menu, color: Colors.black54),
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: IconButton(
                          tooltip: 'Settings',
                          onPressed: settings,
                          icon: const Icon(
                            Icons.settings,
                            color: Colors.black54,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.zero,
                    children: [
                      AspectRatio(
                        aspectRatio: 1.6,
                        child: CustomPaint(painter: LandscapePainter()),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(22, 20, 22, 22),
                        child: Column(
                          children: [
                            const Text(
                              'Tuesday - May 22',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 34,
                                fontWeight: FontWeight.bold,
                                color: Color(0xff222222),
                              ),
                            ),
                            const SizedBox(height: 12),
                            const Divider(height: 1),
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 13),
                              child: Text(
                                'A bright, clear day with sunshine over the hills. Clouds may appear later in the afternoon.',
                                style: TextStyle(
                                  color: Colors.black54,
                                  fontSize: 16,
                                  height: 1.35,
                                ),
                              ),
                            ),
                            const Divider(height: 1),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(
                                    Icons.wb_sunny,
                                    color: Color(0xffffcb28),
                                    size: 34,
                                  ),
                                  const SizedBox(width: 14),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${temp(15)} Clear',
                                        style: const TextStyle(
                                          color: Color(0xff6552a0),
                                          fontWeight: FontWeight.w600,
                                          fontSize: 16,
                                        ),
                                      ),
                                      Text(
                                        city == 'Murmansk'
                                            ? 'Murmanskaya oblast, Murmansk'
                                            : city,
                                        style: const TextStyle(
                                          color: Colors.black54,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const Divider(height: 1),
                            const SizedBox(height: 16),
                            LayoutBuilder(
                              builder: (context, box) => Wrap(
                                spacing: 8,
                                runSpacing: 10,
                                children: [
                                  for (int i = 0; i < 8; i++)
                                    SizedBox(
                                      width: (box.maxWidth - 24) / 4,
                                      height: 46,
                                      child: InkWell(
                                        borderRadius: BorderRadius.circular(5),
                                        onTap: () =>
                                            setState(() => selected = i),
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: selected == i
                                                ? const Color(0xffe0f1ff)
                                                : Colors.transparent,
                                            border: Border.all(
                                              color: selected == i
                                                  ? Colors.blue
                                                  : Colors.black26,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              5,
                                            ),
                                          ),
                                          child: FittedBox(
                                            fit: BoxFit.scaleDown,
                                            child: Row(
                                              children: [
                                                const Icon(
                                                  Icons.cloud,
                                                  color: Color(0xff64b5ef),
                                                  size: 28,
                                                ),
                                                const SizedBox(width: 4),
                                                Text(
                                                  temp(20 + i),
                                                  style: const TextStyle(
                                                    fontSize: 16,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            if (selected >= 0)
                              Padding(
                                padding: const EdgeInsets.only(top: 12),
                                child: Text(
                                  'Forecast: ${temp(20 + selected)}, cloudy',
                                ),
                              ),
                            const SizedBox(height: 18),
                            const Divider(height: 1),
                            const SizedBox(height: 12),
                            Wrap(
                              alignment: WrapAlignment.center,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                const Text(
                                  'Weather · Demo data',
                                  style: TextStyle(color: Colors.black54),
                                ),
                                const SizedBox(width: 10),
                                for (int i = 1; i <= 5; i++)
                                  InkWell(
                                    onTap: () => setState(() => rating = i),
                                    child: Icon(
                                      Icons.star,
                                      size: 22,
                                      color: i <= rating
                                          ? const Color(0xffffc928)
                                          : Colors.black87,
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

class LandscapePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 800, size.height / 500);
    final p = Paint();
    void shape(List<Offset> points, Color color) {
      final path = Path()..moveTo(points.first.dx, points.first.dy);
      for (final q in points.skip(1)) {
        path.lineTo(q.dx, q.dy);
      }
      path.close();
      canvas.drawPath(path, p..color = color);
    }

    canvas.drawRect(
      const Rect.fromLTWH(0, 0, 800, 500),
      p
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xff1764bd), Color(0xff58a3e5), Color(0xffc6e5ef)],
        ).createShader(const Rect.fromLTWH(0, 0, 800, 400)),
    );
    p.shader = null;
    final random = math.Random(42);
    for (int i = 0; i < 80; i++) {
      final x = random.nextDouble() * 850;
      final y = 260 + random.nextDouble() * 47 + math.sin(x / 55) * 10;
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(x, y),
          width: 12 + random.nextDouble() * 40,
          height: 2 + random.nextDouble() * 7,
        ),
        p
          ..color = Colors.white.withValues(
            alpha: .20 + random.nextDouble() * .25,
          ),
      );
    }
    final sun = const Offset(155, 102);
    canvas.drawCircle(
      sun,
      65,
      p
        ..shader = RadialGradient(
          colors: [
            Colors.white,
            Colors.white.withValues(alpha: .5),
            Colors.white.withValues(alpha: 0),
          ],
        ).createShader(Rect.fromCircle(center: sun, radius: 65)),
    );
    p.shader = null;
    for (int i = 0; i < 8; i++) {
      final a = i * math.pi / 4 + .2;
      final d = Offset(math.cos(a), math.sin(a));
      final n = Offset(-d.dy, d.dx);
      shape([
        sun + n * 3,
        sun + d * (i % 2 == 0 ? 95 : 54),
        sun - n * 3,
      ], Colors.white.withValues(alpha: .55));
    }
    canvas.drawCircle(sun, 12, p..color = Colors.white);
    shape([
      const Offset(0, 310),
      const Offset(64, 326),
      const Offset(150, 373),
      const Offset(255, 390),
      const Offset(360, 354),
      const Offset(480, 378),
      const Offset(610, 315),
      const Offset(800, 215),
      const Offset(800, 500),
      const Offset(0, 500),
    ], const Color(0xff486c79));
    shape([
      const Offset(0, 343),
      const Offset(95, 367),
      const Offset(210, 405),
      const Offset(333, 396),
      const Offset(477, 369),
      const Offset(590, 337),
      const Offset(704, 289),
      const Offset(800, 254),
      const Offset(800, 500),
      const Offset(0, 500),
    ], const Color(0xff466943));
    for (int i = 0; i < 900; i++) {
      final x = random.nextDouble() * 800;
      final base = 400 - math.pow(x / 800, 3) * 100;
      final y = base + random.nextDouble() * (457 - base);
      final r = 2 + random.nextDouble() * 9;
      canvas.drawCircle(
        Offset(x, y),
        r,
        p
          ..color = [
            const Color(0xff355a35),
            const Color(0xff527837),
            const Color(0xff668743),
            const Color(0xff406b3e),
          ][random.nextInt(4)],
      );
    }
    shape([
      const Offset(0, 430),
      const Offset(150, 436),
      const Offset(310, 448),
      const Offset(510, 440),
      const Offset(800, 424),
      const Offset(800, 500),
      const Offset(0, 500),
    ], const Color(0xff719d30));
    for (int i = 0; i < 1500; i++) {
      final x = random.nextDouble() * 800, y = 451 + random.nextDouble() * 49;
      canvas.drawLine(
        Offset(x, y),
        Offset(x + 2, y - 2),
        p
          ..color = [const Color(0xff80aa36), const Color(0xff648b29)][i % 2]
          ..strokeWidth = 1,
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant LandscapePainter oldDelegate) => false;
}
