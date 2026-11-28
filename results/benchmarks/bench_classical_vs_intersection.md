# Archived comparison of multiple-RHS RREF and intersection

These measurements cover tripotent systems with at most as many rows as inputs. The classical implementation reduces all right-hand sides in a single augmented matrix for each support. The intersection implementation intersects pairs of affine components from the previous level. Both return canonical sets of reduced row-echelon components. [Benchmark guide and current reproduction commands](../../benchmarks/README.md)

## Julia measurements, 31 October 2026

The original record identifies Julia 1.13.3 on Windows, one compute thread, exact `Rational{Int64}` arithmetic and a separate process for each method. A small run warmed up each method before timing. Entries with a pair of values give classical first and intersection second.

| Inputs | Max. rows | Candidates / solvable | Affine components | Time (ms) | Cumulative allocation (MiB) | Peak process RSS (MiB) | Reported kernel operations |
|---|---:|---:|---:|---:|---:|---:|---:|
| 3 | 3 | 377 / 371 | 3,388 | 14.4 / 8.4 | 16 / 10 | 241 / 315 | 90,244 / 420,676 |
| 4 | 3 | 10,700 / 10,688 | 186,916 | 765.0 / 627.0 | 598 / 534 | 438 / 564 | 3,118,366 / 26,150,919 |
| 4 | 4 | 102,090 / 99,700 | 2,859,416 | 25,672.1 / 47,819.5 | 18,592 / 39,450 | 3,880 / 7,826 | 144,746,556 / 1,809,173,345 |

The system-by-system checks recorded zero mismatches at all three scales. Intersection took less time in the two runs ending with three rows. In the four-input run through four rows, classical RREF took 25.67 s and intersection took 47.82 s.

The classical kernel counts inversions, multiplications and subtractions inside timed elimination. After its timed solve, the intersection driver replays joins that produced a nonempty system. It also estimates single-row normalization work. Dropped joins have no entry in the replay. The operation counts cannot be used as exact relative totals for the two algorithms. Peak RSS is the high-water mark of the full process. [Julia driver](../../benchmarks/classical_vs_intersection.jl)

## Preliminary Python measurements

The earlier implementation used Python 3, `fractions.Fraction` and one thread. The original report gives memory in MB without specifying how it was sampled.

| Inputs | Max. rows | Candidates / solvable | Equal solutions | Classical / intersection time (s) | Reported memory (MB) | Reported scalar operations | RHS columns |
|---|---:|---:|---|---:|---:|---:|---:|
| 3 | 3 | 377 / 371 | Yes | 0.52 / 2.45 | 1.6 / 2.4 | 43,830 / 237,832 | 8,463 |
| 4 | 3 | 10,700 / 10,688 | Yes | 21.7 / 148.1 | 92 / 157 | 1,553,012 / 14,754,530 | 273,900 |
