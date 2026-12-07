# Benchmarks

## Multiple right-hand sides and intersection

For each subset of up to `k` joint eigenvalue patterns from `m` tripotent inputs, the classical implementation row-reduces all right-hand sides together. The intersection implementation joins the affine solutions of smaller systems. The equality check compares the sets of canonical affine components for each support. Both implementations use exact rational arithmetic.

| Julia run | Inputs | Max. rows | Candidate supports | Solvable supports | Classical time (s) | Intersection time (s) | Classical peak (MiB) | Intersection peak (MiB) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1.12.1, Nov 28 rerun | 3 | 3 | 377 | 371 | 0.0137 | 0.0082 | 343.5 | 414.0 |
| 1.12.1, Nov 28 rerun | 4 | 3 | 10,700 | 10,688 | 0.7002 | 0.6816 | 562.6 | 672.6 |
| 1.13.3, Oct 31 archive | 4 | 4 | 102,090 | 99,700 | 25.6721 | 47.8195 | 3,880 | 7,826 |

All three equality checks recorded zero mismatches. The November 2026 runs used one Julia compute thread on Windows with an Intel Core i9-11900KF. Each method ran in its own process after a warm-up. The time column covers the measured solve. Peak memory covers the entire process, including warm-up and, for intersection, the subsequent operation-count replay. The TSV also reports cumulative allocations in bytes. Each timing is a single observation. [November measurements (TSV)](../results/benchmarks/classical_vs_intersection_julia_1_12.tsv) · [October measurements and preliminary Python comparison](../results/benchmarks/bench_classical_vs_intersection.md)

Run from the repository root. The three modes time the two methods and check their outputs. Replace the final arguments with `4 3` or `4 4` for the larger cases.

```sh
julia --startup-file=no --project=. --threads=1 benchmarks/classical_vs_intersection.jl classical 3 3
julia --startup-file=no --project=. --threads=1 benchmarks/classical_vs_intersection.jl intersection 3 3
julia --startup-file=no --project=. --threads=1 benchmarks/classical_vs_intersection.jl check 3 3
```

The classical timer includes its elimination counter. Intersection is timed before its separate counter replays joins for surviving systems. Candidate joins with empty results are absent from that replay. The reported operation totals therefore use different scopes. The comparison above covers underdetermined and square systems. [Benchmark driver](classical_vs_intersection.jl)

## Larger catalogue computations

The resource supplement gives the fixed-support complexity, measured catalogue stages and proofs of the output-size bounds for labelled supports and closures. [Time and memory requirements](time_and_memory.md)

Different stages produce different mathematical objects. The six-tripotent affine atlas in the table covers ranks 0–5. Its rank-six isolated vectors come from a separate enumeration. For five quadripotents the final stage counts isolated points by partition.

| Problem | Output or stage | Julia threads | Elapsed (s) | Peak process memory (MiB) | Record |
|---|---|---:|---:|---:|---|
| 5 tripotents | Affine catalogue, ranks 0–5 | 1 | 5.106 | 397.3 | [TSV](../results/affine_catalogue_benchmarks.tsv) |
| 5 tripotents | Complete five-row anchor census | 5 | 608.058 | 3,851.8 | [TSV](../results/five_tripotent_benchmarks.tsv) |
| 5 tripotents | Closure classes by minimum generator size | 16 | 1,144.505 | ≥6,775.0 | [Run log](../results/benchmarks/five_tripotent_generator_census.log) |
| 6 tripotents | Positive-dimensional affine catalogue, ranks 0–5 | 1 | 57.747 | 615.5 | [TSV](../results/affine_catalogue_benchmarks.tsv) |
| 6 tripotents | Isolated coefficient catalogue, rank 6 | 1 | 80.871 | 1,491.6 | [Run measurements](../docs/tripotent_isolated.md#run-measurements) |
| 4 quadripotents | Support and closure census | 1 | 32.441 | 541.1 | [TSV](../results/quadripotent_benchmarks.tsv) |
| 4 quadripotents | Minimum generators for the closed supports | 1 | 24.042 | 1,146.4 | [TSV](../results/quadripotent_benchmarks.tsv) |
| 5 quadripotents | Affine catalogue, ranks 0–4 | 1 | 79.680 | 589.7 | [TSV](../results/quadripotent_benchmarks.tsv) |
| 5 quadripotents | Isolated-point census, rank 5 | 2 | 56.057 | 485.7 | [TSV](../results/quadripotent_benchmarks.tsv) |

The 16-thread run found 4,972,981 closure classes with all five inputs nonzero. Its internal timer covers the generator search and support counting. At the last search level the process high-water mark was 6,775.0 MiB. The program takes its last memory sample before the final counting stage. The other elapsed times in this table include Julia process startup. For five quadripotents the rank-five stage also wrote 2,635,233,440 bytes (2.45 GiB) to temporary disk partitions. [Five-tripotent reproduction](../docs/closed_supports.md#minimum-generator-size-for-five-inputs) · [Quadripotent measurements](../docs/quadripotent_catalogues.md#computing-resources)

## Eight characterization runs

The archived driver ran one problem per process with 12 Julia threads. Elapsed time covers `run_characterization` after a small warm-up. Peak RSS is the process high-water mark. The generic quadratic and cubic cases use a seeded rational specialization. [Machine-readable records (JSONL)](../results/benchmarks/bench_all.jsonl) · [Driver and input keys](../scripts/bench_all.jl)

| Input family | Feasible supports | Closed supports | Elapsed (s) | Peak RSS (MiB) |
|---|---:|---:|---:|---:|
| 3 tripotents | 1,899 | 582 | 0.15 | 427.4 |
| 4 involutions | 254 | 254 | 0.13 | 415.2 |
| 2 quadripotents | 15 | 15 | 1.94 | 419.6 |
| 3 quadripotents | 14,779 | 3,367 | 14.60 | 775.2 |
| 2 generic cubics | 45 | 45 | 1.81 | 424.6 |
| 3 generic quadratics | 98 | 98 | 1.86 | 424.8 |
| 4 generic quadratics | 3,572 | 2,612 | 3.12 | 486.8 |
| 3 generic cubics | 3,438 | 3,438 | 12.46 | 589.2 |

```sh
julia --startup-file=no --project=. --threads=12 scripts/bench_all.jl 3tripotent
```

## Resource estimates and partial runs

For six tripotents and five quadripotents, extrapolating the rate from 1,024 sampled assigned systems gives 318.54 years and 22.48 years, respectively, for a direct scan of all full-size assigned matrices. The estimates assume the sampled rate throughout. The catalogue runs above use symmetry and perform different computations. The resource table also gives fixed-support timings and lower bounds for writing explicit lists of supports. [Resource measurements and estimates](../results/resource_limits.tsv) · [Resource driver](../scripts/resource_limits.jl)

The earlier five-tripotent streaming log stops during level four. The separate four-tripotent streaming run completed, and its log records 539.99 s for enumeration and 47.11 s for closure. [Partial five-tripotent log](../results/benchmarks/five_tripotent.log) · [Completed four-tripotent log](../results/four_tripotent/groups4_run.log)
