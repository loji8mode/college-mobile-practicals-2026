typedef Point = ({double x, double y});

class Tabulator {
  final double step;
  double _from = -3;
  double _to = 3;
  final List<Point> _rows = [];
  final List<double> _skipped = [];
  double? _mean;

  Tabulator({required this.step}) {
    if (!step.isFinite || step <= 0) {
      throw ArgumentError('Крок має бути додатним і скінченним');
    }
  }

  double get rangeFrom => _from;
  double get rangeTo => _to;
  double? get mean => _mean;
  List<Point> get rows => List.unmodifiable(_rows);
  List<double> get skipped => List.unmodifiable(_skipped);

  void setRangeFrom(double value) => _setRange(value, _to);
  void setRangeTo(double value) => _setRange(_from, value);

  void _setRange(double from, double to) {
    if (!from.isFinite || !to.isFinite || from > to) {
      throw ArgumentError('Потрібні скінченні межі from <= to');
    }
    _from = from;
    _to = to;
    _clear();
  }

  void _clear() {
    _rows.clear();
    _skipped.clear();
    _mean = null;
  }

  void run() {
    _clear();
    final steps = (_to - _from) / step;
    if (!steps.isFinite || steps > 100000) {
      throw ArgumentError('Завелика кількість точок');
    }
    // Допуск у кількості кроків для похибки double.
    final last = (steps + 1e-10).floor();
    var index = 0;
    var sum = 0.0;
    while (index <= last) {
      var x = _from + index * step;
      if (index == last && (steps - last).abs() < 1e-10) {
        x = _to;
      }
      index++;
      if (x == 0) {
        _skipped.add(x);
        continue;
      }
      final y = _calc(x);
      if (!y.isFinite) {
        _skipped.add(x);
        continue;
      }
      _rows.add((x: x, y: y));
      sum += y;
    }
    if (_rows.isNotEmpty) _mean = sum / _rows.length;
  }

  double _calc(double x) => x - 1 / (x * x) + 1 / (x * x * x);

  @override
  String toString() =>
      'Tabulator([$_from; $_to], step=$step, '
      'count=${_rows.length}, '
      'mean=${_mean?.toStringAsFixed(6)})';
}
