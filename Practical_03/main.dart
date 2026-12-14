import 'tabulator.dart';

void printResult(Tabulator table) {
  for (final p in table.rows) {
    print(
      'x=${p.x.toStringAsFixed(1).padLeft(4)} '
      'y=${p.y.toStringAsFixed(9).padLeft(14)}',
    );
  }
  for (final x in table.skipped) {
    print(
      'Пропущено x=$x: ділення на нуль '
      'або нескінченний результат',
    );
  }
  print(table);
}

void main() {
  print('Практична робота № 3. Варіант 1');
  print('y=x-1/x^2+1/x^3; while; середнє арифметичне');
  final table = Tabulator(step: 0.5);
  table.run();
  printResult(table);
  print('Зміна меж методами setRangeFrom та setRangeTo:');
  table.setRangeFrom(1);
  table.setRangeTo(2);
  table.run();
  printResult(table);
}
