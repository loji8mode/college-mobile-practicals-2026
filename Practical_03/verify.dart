import 'tabulator.dart';

var checks = 0;
void check(bool ok, String message) {
  if (!ok) throw StateError(message);
  checks++;
  print('PASS $checks: $message');
}

bool rejects(void Function() action) {
  try {
    action();
  } on ArgumentError {
    return true;
  }
  return false;
}

void main() {
  final t = Tabulator(step: 0.5);
  check(
    t.rangeFrom == -3 && t.rangeTo == 3,
    'Діапазон за замовчуванням [-3;3]',
  );
  check(t.mean == null, 'До запуску середнє відсутнє');
  t.run();
  check(
    t.rows.length == 12 && t.skipped.single == 0,
    '12 значень, нуль пропущено',
  );
  check(
    (t.mean! + 5369 / 5400).abs() < 1e-12,
    'Середнє відповідає точному -5369/5400',
  );
  check(
    t.rows.first.x == -3 && t.rows.last.x == 3,
    'Обидві межі включені',
  );
  t.setRangeFrom(1);
  t.setRangeTo(2);
  check(
    t.mean == null && t.rows.isEmpty,
    'Зміна меж скидає попередній результат',
  );
  t.run();
  check(
    t.rows.length == 3 &&
        t.skipped.isEmpty &&
        (t.mean! - 913 / 648).abs() < 1e-12,
    'Нові межі [1;2], точне середнє 913/648',
  );
  check(
    rejects(() => t.setRangeFrom(3)),
    'Зворотний діапазон відхилено',
  );
  check(
    rejects(() => t.setRangeTo(double.nan)),
    'NaN у межі відхилено',
  );
  check(
    t.rangeFrom == 1 && t.rangeTo == 2,
    'Помилкові межі не змінили стан',
  );
  t.setRangeFrom(0);
  t.setRangeTo(0);
  t.run();
  check(
    t.rows.isEmpty && t.skipped.single == 0 && t.mean == null,
    'Немає ділення на нуль для [0;0]',
  );
  check(
    rejects(() => Tabulator(step: 0)),
    'Нульовий крок відхилено',
  );
  check(
    rejects(() => Tabulator(step: -1)),
    'Від’ємний крок відхилено',
  );
  check(
    rejects(() => Tabulator(step: double.infinity)),
    'Нескінченний крок відхилено',
  );
  final decimal = Tabulator(step: 0.1);
  decimal.setRangeFrom(0);
  decimal.setRangeTo(0.3);
  decimal.run();
  check(
    decimal.rows.length == 3 && decimal.rows.last.x == 0.3,
    'Десятковий крок не втрачає закриту межу 0,3',
  );
  print('Успішно: $checks перевірок.');
}
