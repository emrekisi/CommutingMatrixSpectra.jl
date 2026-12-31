"""Verify the stored measurements, or repeat the Julia runs in a new directory."""
import argparse
import csv
from collections import defaultdict
from math import comb, isclose
from pathlib import Path
from statistics import median
import subprocess

HERE = Path(__file__).resolve().parent
DATA = HERE.parent / 'data' / 'benchmark'
MIB = 2**20
LARGE = {'4_tripotent', '4_quadripotent'}
LABELS = {
    '2_cubic': 'Two cubic matrices (numerical)',
    '2_cubic_example_3_5': 'Two cubic matrices (Example 3.5)',
    '2_cubic_generic': 'Two cubic matrices (generic)',
    '3_cubic_generic': 'Three cubic matrices (generic)',
    '3_cubic_example_3_12_a': 'Three cubic matrices (Example 3.12, first case)',
    '3_cubic_example_3_12_b': 'Three cubic matrices (Example 3.12, second case)',
    '3_quadratic_generic': 'Three quadratic matrices (generic)',
    '4_quadratic_generic': 'Four quadratic matrices (generic)',
    '2_quadripotent': 'Two quadripotents',
    '3_quadripotent': 'Three quadripotents',
    '4_quadripotent': 'Four quadripotents',
    '2_tripotent': 'Two tripotents',
    '3_tripotent': 'Three tripotents',
    '4_tripotent': 'Four tripotents',
    '4_involutive': 'Four involutions',
}
# The original runs alternated the order of A1 and A2.
ORDER = ['3_cubic_generic', '3_cubic_example_3_12_b', '4_quadratic_generic',
         '3_cubic_example_3_12_a', '4_quadripotent', '4_tripotent',
         '3_quadripotent', '3_tripotent', '4_involutive', '2_cubic',
         '2_cubic_example_3_5', '2_cubic_generic', '3_quadratic_generic',
         '2_quadripotent', '2_tripotent']


def read(file):
    with file.open(encoding='utf-8-sig', newline='') as f:
        return list(csv.DictReader(f, delimiter='\t'))


def save(path, rows):
    with path.open('x', encoding='utf-8', newline='') as f:
        writer = csv.DictWriter(f, fieldnames=list(rows[0]), delimiter='\t')
        writer.writeheader()
        writer.writerows(rows)


def summarize(raw):
    by_case = defaultdict(list)
    earlier = defaultdict(list)
    for row in raw:
        by_case[row['problem'], row['method']].append(row)
    for row in read(DATA / 'comparison_trials.tsv'):
        earlier[row['problem'], row['method']].append(row)
    assert by_case.keys() == earlier.keys() and len(by_case) == 28
    common = {r['problem']: r for r in read(DATA / 'verification.tsv')}
    large = {r['problem']: r for r in read(DATA / 'archive_verification.tsv')}
    assert set(common) == set(LABELS) - LARGE and set(large) == LARGE
    assert sum(int(v['groups']) for v in common.values()) == 18420
    stats = {}
    for name in LABELS:
        for method in ('A1', 'A2'):
            key = name, method
            if method == 'A1' and name in LARGE:
                continue
            rows = by_case[key]
            assert [int(r['trial']) for r in rows] == list(range(11)), key
            assert all(isclose(float(r['total_s']), float(r['core_s']) + float(r['maps_s']))
                       and float(r['core_s']) > 0 and float(r['maps_s']) >= 0
                       and int(r['peak_after_maps']) >= int(r['peak_after_core']) for r in rows)
            assert len({(r['groups'], r['systems'], r['maps'], r['group_hash']) for r in rows}) == 1
            r0 = rows[0]
            v = (large if name in LARGE else common)[name]
            field = ('A1_member_actions' if method == 'A1' else 'A2_closure_maps') + '_including_identity'
            assert v['status'] == 'PASS' and v['systems'] == r0['systems'] and v['groups'] == r0['groups']
            assert v['maps' if name in LARGE else field] == r0['maps'], key
            old = earlier[key]
            assert len(old) == 3 and all(r['groups'] == r0['groups'] for r in old)
            trials = rows[1:]

            def vals(col):
                return [float(r[col]) for r in trials]

            times = [float(r['core_s']) + float(r['maps_s']) for r in trials]
            jit = [float(r['compile_s']) + float(r['maps_compile_s']) for r in trials]
            stats[key] = dict(
                problem=name, method=method, groups=int(r0['groups']), systems=int(r0['systems']),
                maps=int(r0['maps']), old_s=median(float(r['elapsed_s']) for r in old),
                old_peak_MiB=max(int(r['peak_RSS_bytes']) for r in old)/MIB,
                core_s=median(vals('core_s')), maps_s=median(vals('maps_s')), total_s=median(times),
                min_core_s=min(vals('core_s')), max_core_s=max(vals('core_s')),
                min_total_s=min(times), max_total_s=max(times),
                process_peak_MiB=max(int(r['peak_after_maps']) for r in rows)/MIB,
                core_alloc_MiB=median(vals('core_bytes'))/MIB, maps_alloc_MiB=median(vals('maps_bytes'))/MIB,
                total_alloc_MiB=median(int(r['core_bytes']) + int(r['maps_bytes']) for r in trials)/MIB,
                core_gc_s=median(vals('gc_s')), jit_trials=sum(t > 0 for t in jit),
                max_jit_s=max(jit), digest=r0['group_hash'])
        if name in common:
            assert stats[name, 'A1']['digest'] == stats[name, 'A2']['digest']
    return stats


def table(page, header):
    body = page.split(header, 1)[1].splitlines()[2:]
    rows = []
    for s in body:
        if not s.startswith('|'):
            break
        rows.append([col.strip() for col in s.strip('|').split('|')])
    return rows


def check_value(text, value):
    if value is None:
        assert text == '—'
        return
    digits = len(text.partition('.')[2])
    assert abs(float(text.replace(',', '')) - value) <= 0.5000001 * 10**(-digits), (text, value)


def verify_table2(page):
    stats = summarize(read(DATA / 'trials.tsv'))
    summary = read(DATA / 'summary.tsv')
    assert len(summary) == len(stats) == 28
    for row, expected in zip(summary, stats.values()):
        assert row.keys() == expected.keys()
        for key, value in expected.items():
            assert row[key] == str(value), (row['problem'], key, row[key], value)
    for v in read(DATA / 'archive_verification.tsv'):
        assert v['group_hash'] == stats[v['problem'], 'A2']['digest']
    main = table(page, '| Problem | Groups | A1 (ms)')
    stages = table(page, '| Problem | Algorithm | Computation (ms)')
    assert len(main) == 15 and len(stages) == 28
    faster = smaller = 0
    for (name, label), row in zip(LABELS.items(), main):
        a = stats.get((name, 'A1'))
        b = stats[name, 'A2']
        assert row[:2] == [label, f"{b['groups']:,}"] and len(row) == 7
        if a:
            faster += b['total_s'] < a['total_s']
            smaller += b['process_peak_MiB'] < a['process_peak_MiB']
        values = [a and 1000*a['total_s'], 1000*b['total_s'], a and a['process_peak_MiB'],
                  b['process_peak_MiB'], a and a['total_s']/b['total_s']]
        for text, value in zip(row[2:], values):
            check_value(text, value)
    assert (faster, smaller) == (8, 11)
    for row, ((case, method), r) in zip(stages, stats.items()):
        assert row[:2] == [LABELS[case], method] and len(row) == 5
        for text, value in zip(row[2:], [1000*r['core_s'], 1000*r['maps_s'], r['total_alloc_MiB']]):
            check_value(text, value)
    print('Verified Table 2, the 28 stage summaries and the group counts in both verification records.')


def verify_levels(page):
    rows = read(DATA / 'stopping_levels.tsv')
    display = table(page.split('## Stopping levels')[1], '| Problem |')
    assert len(rows) == len(display) == 16
    labels = dict(LABELS, **{'2_cubic_numerical': LABELS['2_cubic'], '3_idempotent': 'Three idempotents',
                            '5_tripotent': 'Five tripotents', '6_tripotent': 'Six tripotents',
                            '5_quadripotent': 'Five quadripotents'})
    for r, line in zip(rows, display):
        n, k = int(r['N']), int(r['k'])
        assert int(r['systems_omitted']) == sum(comb(n, j) for j in range(k + 1, n + 1))
        evidence = {'level_run': 'Direct run', 'level_counts': 'Level counts',
                    'extremal_count': 'Extremal count'}[r['evidence']]
        assert line == [labels[r['problem']], r['N'], r['k'], r['n_k'], r['largest_feasible_size'], evidence], line
    for field in ('four_tripotents', 'four_quadripotents'):
        bound = sum((40 + 8*int(r['k']))*int(r[field]) for r in read(DATA / 'workload.tsv'))
        assert f'{bound / 2**30:.2f} GiB' in page
    print('Verified the 16 stopping levels, omitted counts and storage bounds.')


def catalogues():
    trip = next(r for r in read(DATA / 'affine_catalogue_benchmarks.tsv')
                if r['inputs'] == '6' and r['spectrum'] == 'tripotent')
    line = next(r for r in (DATA / 'tripotent_isolated.md').read_text(encoding='utf-8').splitlines()
                if r.startswith('| 6 | 344 |'))
    fields = line.strip('| ').split('|')
    a = float(trip['launch_to_exit_seconds'])
    b = float(fields[-2])
    m = max(int(trip['windows_peak_working_set_bytes']), int(fields[-1].replace(',', '')))
    yield f'| Six tripotents | {a:.2f} | {b:.2f} | {a+b:.2f} | {m/2**20:,.1f} |'
    stages = [list(r.values()) for r in read(DATA / 'quadripotent_benchmarks.tsv')]
    stages = [r for r in stages if r[0] == '5' and r[1] in ('affine_catalogue_ranks_0_to_4', 'isolated_catalogue_rank_5')]
    a, b = (float(r[3]) for r in sorted(stages))
    m = max(int(r[4]) for r in stages)
    yield f'| Five quadripotents | {a:.2f} | {b:.2f} | {a+b:.2f} | {m/2**20:,.1f} |'


def repeat(output, julia):
    output = output.resolve()
    output.mkdir(parents=True, exist_ok=False)
    raw = []
    for i, name in enumerate(ORDER):
        for method in (('A2', 'A1') if i % 2 else ('A1', 'A2')):
            if name in LARGE and method == 'A1':
                continue
            dest = output / f'{name}_{method}.tsv'
            subprocess.run([julia, '--startup-file=no', '--history-file=no', '-t', '4,0',
                            str(HERE / 'measure.jl'), name, method, str(dest)], check=True)
            raw.extend(read(dest))
    raw.sort(key=lambda r: (list(LABELS).index(r['problem']), r['method'], int(r['trial'])))
    stats = summarize(raw)
    save(output / 'trials.tsv', raw)
    save(output / 'summary.tsv', list(stats.values()))
    print('New measurements written to', output)


def main():
    if not __debug__:
        raise RuntimeError('Run Python with assertions enabled.')
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--repeat', type=Path, metavar='NEW_DIRECTORY',
                        help='run all 28 measurements and save the results in a new directory')
    parser.add_argument('--julia', default='julia', help='path to Julia 1.12.1')
    args = parser.parse_args()
    if args.repeat:
        repeat(args.repeat, args.julia)
        return
    page = (HERE / 'README.md').read_text(encoding='utf-8')
    verify_table2(page)
    for line in catalogues():
        assert line in page, line
    print('Verified Table 3 against the recorded stage times and memory peaks.')
    verify_levels(page)


if __name__ == '__main__':
    main()
