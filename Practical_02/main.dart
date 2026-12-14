import 'dart:math' as math;

typedef Point = ({double x, double y});
typedef Table = ({List<Point> rows, double min, double max});

double calc(double x) => (x + 3) * (4 - x);

Table tabulateFor() {
  final rows = <Point>[];
  var minimum = double.infinity;
  var maximum = double.negativeInfinity;
  // Цілі десяті: -1 не входить, 5 входить у діапазон.
  for (var tick = -9; tick <= 50; tick++) {
    final x = tick / 10;
    final y = calc(x);
    if (!y.isFinite) {
      print('Пропущено невизначену точку x=$x');
      continue;
    }
    rows.add((x: x, y: y));
    minimum = math.min(minimum, y);
    maximum = math.max(maximum, y);
  }
  return (rows: rows, min: minimum, max: maximum);
}

Table tabulateWhile() {
  final rows = <Point>[];
  var minimum = double.infinity;
  var maximum = double.negativeInfinity;
  var tick = -9;
  while (tick <= 50) {
    final x = tick / 10;
    tick++;
    final y = calc(x);
    if (!y.isFinite) {
      print('Пропущено невизначену точку x=$x');
      continue;
    }
    rows.add((x: x, y: y));
    minimum = math.min(minimum, y);
    maximum = math.max(maximum, y);
  }
  return (rows: rows, min: minimum, max: maximum);
}

void main() {
  print('Практична робота № 2. Варіант 1');
  print('y=(x+3)*(4-x); x in (-1, 5]; h=0.1; for');
  final table = tabulateFor();
  for (final point in table.rows) {
    print(
      'x=${point.x.toStringAsFixed(1).padLeft(4)} '
      'y=${point.y.toStringAsFixed(2).padLeft(7)}',
    );
  }
  print('Кількість точок: ${table.rows.length}');
  print('Мінімум: ${table.min.toStringAsFixed(2)}');
  print('Максимум: ${table.max.toStringAsFixed(2)}');
  final other = tabulateWhile();
  final same =
      table.rows.length == other.rows.length &&
      List.generate(
        table.rows.length,
        (i) => table.rows[i] == other.rows[i],
      ).every((v) => v) &&
      table.min == other.min &&
      table.max == other.max;
  if (!same) throw StateError('Результати for та while різняться');
  print(
    'Порівняння for / while: усі 60 точок '
    'і екстремуми збігаються.',
  );
}
