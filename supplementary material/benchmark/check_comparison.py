# Recalculate the two tables from the recorded trials and sample timings.
import csv
from decimal import Decimal, ROUND_HALF_UP
from collections import defaultdict
from math import comb, log2
from pathlib import Path
from statistics import median

HERE = Path(__file__).resolve().parent
DATA = HERE.parent / 'data' / 'benchmark'


def read(path):
    with path.open(encoding='utf-8-sig', newline='') as f:
        return list(csv.DictReader(f, delimiter='\t'))


def forecast(name):
    # Return projected seconds, minimum member bytes and intersection sample size.
    shape = {'4_tripotent': (40, 'four_tripotents'),
             '4_quadripotent': (85, 'four_quadripotents')}
    n, column = shape[name]
    counts = {int(r['k']): int(r[column]) for r in read(DATA / 'workload.tsv') if int(r[column])}
    model = {int(row['k']): {k: float(v) for k, v in row.items() if v and k != 'problem'}
             for row in read(DATA / 'comparison_model.tsv') if row['problem'] == name}
    assert set(counts) == set(model)
    for k, row in model.items():
        assert row.get('feasible', counts[k]) == counts[k]
        if k >= 5:
            assert row['previous_feasible'] == counts[k - 1]

    def middle(k, key):
        return median(model[k][f'{key}{i}_s'] for i in (1, 2, 3))

    elapsed = model[4].get('elapsed_s')
    if elapsed is None:
        elapsed = model[3]['elapsed_s'] + comb(n, 4) * middle(4, 'direct') / 1152 + middle(4, 'insert')
    elapsed += middle(5, 'insert')
    probes = (8, 11, 14)
    lookup = median(model[k]['ns22_s'] for k in probes)
    writing = median(model[k]['file_s'] / model[k]['buffer_s'] for k in probes)
    gaps = median(model[k]['gap_s'] for k in probes)
    rate = {k: middle(k, 'batch') / row['sample'] for k, row in model.items() if k >= 5}
    scale = median(model[k]['long_s'] / model[k]['long_count'] / rate[k] for k in (10, 12, 14))
    for k, unit in rate.items():
        row, total, prev = model[k], counts[k], counts[k - 1]
        factor = prev / row['parents']
        evaluated = total + (row['passed'] - row['nonempty']) * factor
        extra_checks = max(0, row['checks'] - (k - 2) * row['nonempty'])
        checks = (k - 2) * total + extra_checks * factor
        depth = max(16, log2(sum(counts[j] for j in range(1, k + 1))))
        elapsed += unit * evaluated * (scale if k >= 8 else 1) + prev * row['merge_s']
        elapsed += checks * lookup * depth / 22
        elapsed += total * (row['buffer_s'] * writing + gaps)
    storage = sum((40 + 8 * k) * f for k, f in counts.items())
    sample = sum(int(model[k]['sample']) for k in rate)
    return elapsed, storage, sample


def measurements():
    runs = defaultdict(list)
    groups = {}
    for row in read(DATA / 'comparison_trials.tsv'):
        name = row['problem']
        assert groups.setdefault(name, row['groups']) == row['groups']
        runs[name, row['method']].append(row)
    assert len(groups) == 15 and len(runs) == 28

    def mem(value):
        return f"{Decimal(value).quantize(Decimal('0.1'), rounding=ROUND_HALF_UP):,.1f}"

    def summarize(name, method):
        t = runs[name, method]
        assert sorted(r['trial'] for r in t) == ['1', '2', '3']
        assert len({(r['output_SHA256'], r['output_bytes']) for r in t}) == 1
        return median(float(r['elapsed_s']) for r in t), max(int(r['peak_RSS_bytes']) for r in t) / 2**20

    for name, number in groups.items():
        t2, m2 = summarize(name, 'A2')
        if (name, 'A1') in runs:
            t1, m1 = summarize(name, 'A1')
            a, b, ratio = f'{t1:.2f}', mem(m1), f'{t1 / t2:.2f}×'
        else:
            t1, storage, sample = forecast(name)
            assert sample == {'4_tripotent': 46342, '4_quadripotent': 42831}[name]
            a, b, ratio = f'{t1:,.0f}*', f'≥{storage // 2**20:,}†', f'{t1 / t2:,.0f}×*'
        yield f'| {name} | {int(number):,} | {a} | {t2:.2f} | {b} | {mem(m2)} | {ratio} |'


def catalogues():
    backup = HERE.parents[1] / 'backup'
    trip = next(r for r in read(backup / 'results/affine_catalogue_benchmarks.tsv')
                if r['inputs'] == '6' and r['spectrum'] == 'tripotent')
    line = next(r for r in (backup / 'docs/tripotent_isolated.md').read_text(encoding='utf-8').splitlines()
                if r.startswith('| 6 | 344 |'))
    fields = line.strip('| ').split('|')
    a = float(trip['launch_to_exit_seconds'])
    b = float(fields[-2])
    m = max(int(trip['windows_peak_working_set_bytes']), int(fields[-1].replace(',', '')))
    yield f'| Six tripotents | {a:.2f} | {b:.2f} | {a+b:.2f} | {m/2**20:,.1f} |'
    stages = [list(r.values()) for r in read(backup / 'results/quadripotent_benchmarks.tsv')]
    stages = [r for r in stages if r[0] == '5' and r[1] in ('affine_catalogue_ranks_0_to_4', 'isolated_catalogue_rank_5')]
    a, b = (float(r[3]) for r in sorted(stages))
    m = max(int(r[4]) for r in stages)
    yield f'| Five quadripotents | {a:.2f} | {b:.2f} | {a+b:.2f} | {m/2**20:,.1f} |'


if __name__ == '__main__':
    page = (HERE / 'README.md').read_text(encoding='utf-8')
    for line in [*measurements(), *catalogues()]:
        print(line)
        if line not in page:
            raise ValueError('Published table differs from the calculated row.')
