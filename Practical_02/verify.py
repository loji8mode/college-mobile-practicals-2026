from fractions import Fraction
from pathlib import Path
import re
root = Path(__file__).resolve().parents[1]
text = (root / 'results' / 'табулювання.txt').read_text()
rows = [(Fraction(a), Fraction(b)) for a, b in re.findall(r'^x=\s*([-\d.]+) y=\s*([-\d.]+)$', text, re.M)]
expected = [(Fraction(i, 10), (Fraction(i, 10)+3)*(4-Fraction(i, 10))) for i in range(-9,51)]
assert rows == expected, 'Точки не збігаються з незалежним точним обчисленням'
assert len(rows) == 60 and rows[0][0] == Fraction(-9,10) and rows[-1][0] == 5
assert min(y for x,y in rows) == -8
assert max(y for x,y in rows) == Fraction(49,4)
assert next(x for x,y in rows if y == Fraction(49,4)) == Fraction(1,2)
print('PASS: усі 60 точок збіглися з точними раціональними обчисленнями Python.')
print('PASS: -1 виключено, 5 включено; мінімум -8 при x=5, максимум 12.25 при x=0.5.')
(root / 'results' / 'таблиця.csv').write_text('x,y\n'+'\n'.join(f'{float(x):.1f},{float(y):.2f}' for x,y in rows)+'\n')
