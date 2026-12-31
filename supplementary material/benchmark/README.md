# Computational results and limitations

## Algorithms 1 and 2

Table 2 in Section 3.5 covers 15 problems. We ran the comparison using Julia 1.12.1 on 64-bit Windows with four computation threads, an Intel Core i9-11900KF and 31.89 GiB of physical memory. For each completed computation we report the median elapsed time and largest peak resident memory of three fresh Julia processes. Each timer covers row construction through closing the output file, including any compilation in this interval. Julia startup and source loading precede the timer. The generic cases use integer substitution and exclude the derivation of symbolic expressions.

[Algorithm 1](../../julia%20codes/algorithm1.jl) lists group members and transformations. [Algorithm 2](algorithm2/README.md) reports counts by system size for each orbit of closures. Algorithm 2 computes the transformations for the distinct closures in each orbit on demand. Calls to `closure_maps` are therefore excluded from its timings. Each measured time includes the cost of writing the corresponding output. For the 13 problems completed by both algorithms, the groups and the counts by system size within each group agreed.

| Problem | Groups | A1 (s) | A2 (s) | A1 (MiB) | A2 (MiB) | A1/A2 |
|---|---:|---:|---:|---:|---:|---:|
| 2_cubic | 47 | 5.90 | 4.91 | 554.9 | 435.0 | 1.20× |
| 2_cubic_example_3_5 | 59 | 5.93 | 4.79 | 560.3 | 425.4 | 1.24× |
| 2_cubic_generic | 45 | 5.86 | 4.56 | 577.8 | 428.4 | 1.28× |
| 3_cubic_generic | 3,438 | 9.50 | 8.88 | 1,149.2 | 725.0 | 1.07× |
| 3_cubic_example_3_12_a | 6,011 | 22.93 | 7.72 | 2,800.0 | 668.1 | 2.97× |
| 3_cubic_example_3_12_b | 5,942 | 30.36 | 8.05 | 4,297.4 | 638.3 | 3.77× |
| 3_quadratic_generic | 98 | 6.06 | 4.97 | 578.6 | 424.1 | 1.22× |
| 4_quadratic_generic | 2,612 | 7.33 | 5.61 | 738.1 | 522.0 | 1.31× |
| 2_quadripotent | 4 | 5.81 | 4.56 | 579.7 | 430.6 | 1.28× |
| 3_quadripotent | 98 | 8.10 | 4.48 | 560.5 | 437.5 | 1.81× |
| 4_quadripotent | 33,841 | 156,665* | 16.73 | ≥899,297† | 1,358.0 | 9,366×* |
| 2_tripotent | 5 | 7.15 | 4.57 | 577.4 | 432.1 | 1.56× |
| 3_tripotent | 47 | 7.24 | 4.59 | 641.1 | 431.5 | 1.58× |
| 4_tripotent | 3,005 | 18,506* | 6.04 | ≥37,069† | 561.1 | 3,066×* |
| 4_involutive | 14 | 7.39 | 4.79 | 661.3 | 425.2 | 1.54× |

Groups exclude systems with zero columns. Ratios use unrounded times. The [84 individual trials](../data/benchmark/comparison_trials.tsv) include output sizes and SHA-256 digests. The numeric case `2_cubic` uses the input sets {1, 2, 4} and {7, 11, 16} with target {8, 13, 20}.

\* marks a projected time or a ratio based on that projection. The complete Algorithm 1 runs for four tripotents and four quadripotents were infeasible on the available machine. The estimates assume sufficient memory and disk space at comparable processor speed.

**†** marks a storage lower bound rounded down to whole MiB. For each feasible system with $k$ equations, the 64-bit implementation requires a 24-byte member record, a 16-byte integer body and $8k$ bytes of row indices. As in Section 2.3, $n_k$ counts [all feasible systems of size $k$](../data/benchmark/workload.tsv), including those with a zero column. The lower bound $\sum_{k=1}^N (40+8k)n_k$ bytes is approximately 36.20 GiB for four tripotents and 878.22 GiB for four quadripotents. These bounds exclude NS and other structures. Only completed runs have measured process peaks in the table.

### Time estimates by level

The [sample timings](../data/benchmark/comparison_model.tsv) give cumulative observed seconds through level four for tripotents and level three for quadripotents. For the latter, we estimated level four from three samples of 1,152 systems. The insertion columns estimate the cost of indexing new groups at level four and at all higher levels combined.

At each level k ≥ 5 we sampled up to 3,500 feasible parents, weighting groups by their sizes at level k − 1. Algorithm 2 supplied the sampling frame and exact counts. We timed Algorithm 1 on up to 3,456 distinct candidates per level, with three trials per sample. The totals were 46,342 and 42,831 sampled intersections. The projection scales the costs of processing, registration and output separately. Repeated batches at levels 10, 12 and 14 calibrate processing from level eight onward. File writes and NS queries were sampled at levels 8, 11 and 14.

The central model scales the cost of a binary search in a synthetic NS index of 2²² keys by its estimated depth, using cumulative feasible counts as a proxy for index size. It gives 5.14 and 43.52 hours. Varying only the search model gave 5.12–5.25 and 38.11–56.34 hours. The lower estimate uses the measured lookup time for 2²² keys at every level. The upper estimate extrapolates linearly in the search depth from measurements for 2²⁰ and 2²² keys. The ranges describe sensitivity to the lookup model. Memory pressure and sustained disk throughput remain uncertain.

### Coefficient catalogues without grouping

Table 3 reports the time and peak memory needed by the earlier implementation to compute positive-dimensional affine families and isolated coefficient vectors up to symmetry. It did not enumerate all feasible systems for either problem.

| Problem | Affine families (s) | Isolated vectors (s) | Total (s) | Peak (MiB) |
|---|---:|---:|---:|---:|
| Six tripotents | 57.75 | 80.87 | 138.62 | 1,491.6 |
| Five quadripotents | 79.68 | 56.06 | 135.74 | 589.7 |

The two stages ran consecutively in separate processes. Total time includes Julia startup. Peak memory is the larger of the two peaks. For six tripotents, both the [affine stage](../../backup/results/affine_catalogue_benchmarks.tsv) and [isolated stage](../../backup/docs/tripotent_isolated.md) used one thread. For [five quadripotents](../../backup/results/quadripotent_benchmarks.tsv), the stages used one and two threads, respectively, with 2.45 GiB of temporary disk space in the second stage.

### Reproducing the tables

Run these commands from the repository root. The first uses the Python standard library to recompute the numerical summaries and the sensitivity ranges from the stored observations and compare them with this page. It also checks the problem lists and the numbers of systems omitted above the 16 stopping levels. The remaining commands illustrate one fresh run of each algorithm. Use new output paths for each repetition.

~~~sh
python "supplementary material/benchmark/check_comparison.py"
julia --startup-file=no --history-file=no -t 4,0 "julia codes/run.jl" 3_tripotent trial1.md
julia --startup-file=no --history-file=no -t 4,0 "supplementary material/benchmark/algorithm2/run_a2.jl" 3_tripotent trial1
~~~

## Archived Algorithm 1 measurements

The older pilot projections below use a constant time per feasible system. The comparison above uses the separate estimates by level.

The [recorded runs](../data/benchmark/algorithm1_runs.tsv) compare the previous implementation with the earlier 26-line version of Algorithm 1 on the same system. Each entry uses a fresh Julia 1.12.1 process and four computation threads on Windows x64, Intel Core i9-11900KF, with 34,239,016,960 bytes of physical RAM. The timer in [run.jl](../../julia%20codes/run.jl) includes first-call compilation, all solving and grouping, and writing and closing the Markdown file. Startup and source parsing precede the timer. Each version was run once per problem. These individual times include compilation variability. The last column compares the two generated files byte for byte. The separate compact three-tripotent catalogue uses a different display format.

The [direct-stage measurements](../data/benchmark/right_sides.tsv) isolate lines 10–15 after compilation. The control applies the same row reduction and admissibility test to the full target product. The second variant uses representatives and restores all accepted orbits. Both variants compute the full reduced right-hand-side sets, which the script compares for every direct system. The tested count includes the separate homogeneous check wherever required. The retained zero count is a subset of these checks. For each version the time per direct phase is the median of nine trials in alternating order. The repeats column gives the number of direct phases per trial. Compilation, explicit garbage collection before each trial, grouping, intersections and output are excluded.

~~~sh
julia --startup-file=no --history-file=no -t 1 "supplementary material/benchmark/right_sides.jl"
~~~

The [updated level-three pilots](../data/benchmark/algorithm1_estimates.tsv) use the same projection formula as below. The estimates beyond level three are model outputs. The earlier measurements are retained for comparison.

## Earlier solve-through-output measurements

The four [measured runs](../data/benchmark/measured.tsv) use one fresh Julia 1.12.1 process per problem, Windows x64, Intel Core i9-11900KF and four computation threads. Available physical RAM was 34,239,016,960 bytes. The timer starts before row construction and stops after closing the output file. It includes compilation of the solver on its first call. The process high-water working set is reported in bytes. The elapsed interval excludes launching Julia and parsing the included source files. The separate row-basis check compares every system, including its NS status.

From the repository root, substitute each of the four problem names in measured.tsv.

~~~sh
julia --startup-file=no --history-file=no -t 4,0 "julia codes/run.jl" 3_tripotent regenerated.md
~~~

## Estimates for larger runs

[Level workloads](../data/benchmark/workload.tsv) count all feasible supports, including zero-column systems. The four-tripotent counts are the independent feasible-support census. The four-quadripotent counts weight the number of generators of each size by the orbit size of the corresponding closed set from the archived census. Only the counts enter the estimate. [Pilot measurements and model outputs](../data/benchmark/estimates.tsv) refer to the earlier version.

~~~sh
julia --startup-file=no --history-file=no -t 4,0 "supplementary material/benchmark/forecast.jl" 4_tripotent 3 tripotent-prefix.md
julia --startup-file=no --history-file=no -t 4,0 "supplementary material/benchmark/forecast.jl" 4_quadripotent 3 quadripotent-prefix.md
~~~

In each pilot a small one-row instance is run before the timer. Processing through level three includes solving, grouping and writing the prefix, with the as-yet untested suffix excluded from NS.

The pilots record the retained member bytes and the size and number of NS intervals. If the pilot took t seconds for f feasible systems and the full workload contains F feasible systems, the time projection is tF/f.

The RAM projection starts with the measured pilot process peak P. Let h denote the pilot member bytes, and k₀ and k₁ the pilot and full mean numbers of rows. The first scenario allows the size of the NS record to stay near its pilot value. Its projected peak, in bytes, is

~~~text
P + F (h/f + 8 (k₁ − k₀)) − h.
~~~

The second scenario allows the NS record to fragment. At level k, at most min(binomial(N,k) − nₖ, nₖ + 1) separate intervals can occur, where nₖ counts feasible systems. Summing these bounds gives H. If the pilot stored r intervals in b bytes, add (H − r)b/r to the first projection. When r is zero the pilot cannot supply a per-interval cost. The formulae are evaluated by [forecast.jl](forecast.jl) from the measured pilot and the full level counts.

Only H is a combinatorial bound. Both RAM figures are modelled scenarios. Wider integer endpoints, the group index, output of zero-column systems, allocation and garbage collection can change the actual peak. The level-three timing covers direct RREF. Larger intersections and output throughput can change the time per member. The full four-input catalogues were not written in these pilot runs.

## Stopping levels

The 16 problems here and the 15 in Table 2 have 12 cases in common. The label `2_cubic_numerical` here denotes `2_cubic` in the timing table. Only the stopping list includes three idempotents, five and six tripotents and five quadripotents. Only the timing table includes Example 3.5 and both cases of Example 3.12.

The [table data](../data/benchmark/stopping_levels.tsv) give the exact integers for the stopping criterion (Lemma 2.4). The column `systems_omitted` counts the systems at sizes above $k$. Rows marked `level_run` report the last level reached by the current solver. Rows marked `level_counts` apply the same test to the [four-input level counts](../data/benchmark/workload.tsv) and the [five-tripotent counts](../data/5_tripotent/levels.tsv). The two `extremal_count` rows use the largest feasible supports. The columns `largest_feasible_size` and `feasible_at_largest_size` give the largest feasible size and the number of systems of that size.

Run the [verification](stopping_levels.jl) from the repository root with Julia and its standard library. The script supports the repository and author-review layouts. It reads the five-tripotent counts from `../data/5_tripotent/levels.tsv` and uses `main2_verification.tsv` for the other reference checks. To use a separate reference directory, set `LAA_REFERENCE_DIR` to the directory containing `main2_verification.tsv` and `five_tripotent_feasible.tsv`.

~~~sh
julia --startup-file=no -t 4 "supplementary material/benchmark/stopping_levels.jl"
~~~

For the two ungrouped cases, append the target coefficient $-1$ to the input coefficients. If a vector admits $h$ numbered rows, there are $1+2h$ augmented rows with zero sum for tripotents and $1+3h$ for quadripotents.

For six tripotents, seven weights equal up to sign give 393 zero sums. If two weights are unequal even after a change of sign, conditioning on these two bounds the count by $3^5+2\cdot51=345$. The 64 coefficient sign choices yield 32 distinct supports of size 196.

For five quadripotents, split the six weights into two triples and count the multiplicities of the sums of each triple. The verification enumerates the possible relations among differences of alphabet elements. For every triple the sum of squared multiplicities is at most 268. Equality requires all weight ratios within the triple to be signed cube roots of unity. Cauchy–Schwarz gives the same bound for the number of zero sums of six weights. Since any triple can be chosen to contain the target coefficient, testing the signed cube roots gives every support attaining the bound. There are 810 distinct supports of size 89 and none of size 90.
