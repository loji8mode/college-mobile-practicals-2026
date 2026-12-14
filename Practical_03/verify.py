from pathlib import Path
from fractions import Fraction
import re
root = Path(__file__).resolve().parents[1]
text = (root / 'results' / 'табулювання_класом.txt').read_text()
sections = text.split('Зміна меж методами setRangeFrom та setRangeTo:')
for label, part, ticks, expected_mean in [
    ('[-3;3]', sections[0], [i for i in range(-6,7) if i], Fraction(-5369,5400)),
    ('[1;2]', sections[1], [2,3,4], Fraction(913,648))]:
    rows = [(Fraction(a),float(b)) for a,b in re.findall(r'^x=\s*([-\d.]+) y=\s*([-\d.]+)$',part,re.M)]
    xs = [Fraction(i,2) for i in ticks]
    assert [x for x,y in rows] == xs
    values = [x-1/(x*x)+1/(x*x*x) for x in xs]
    assert all(abs(y-float(v)) <= 5.1e-10 for (x,y),v in zip(rows,values))
    assert sum(values)/len(values) == expected_mean
    mean = float(re.search(r'mean=([-\d.]+)',part).group(1))
    assert abs(mean-float(expected_mean)) <= 5.1e-7
    print(f'PASS {label}: {len(rows)} точок; точне середнє {expected_mean} = {float(expected_mean):.12f}')
assert 'Пропущено x=0.0' in sections[0]
print('PASS: x=0 не включено до суми та кількості дійсних значень.')
