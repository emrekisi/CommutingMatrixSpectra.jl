# Computational results and limitations

We compare Algorithms 1 and 2 for the 15 problems in Table 2 of Section 3.5. Both algorithms completed 13 problems and gave the same results in each case. Algorithm 2 had a shorter median running time in eight cases and lower peak memory usage in eleven.

For four tripotents and four quadripotents, only Algorithm 2 completed the grouping on the available computer.

[Algorithms 1 and 2](#algorithms-1-and-2) · [Coefficient catalogues](#coefficient-catalogues-without-grouping) · [Stopping levels](#stopping-levels) · [Verification](#verification) · [Earlier measurements](#earlier-measurements)

## Algorithms 1 and 2

**Table 2.** Elapsed time and peak memory usage of Algorithms 1 and 2. The number of groups refers to systems with no zero column.

The times are the medians of ten runs after one warm-up run. We included the time required to determine the transformations and excluded file output. A ratio $T_1/T_2$ greater than 1 means that Algorithm 2 took less time. A dash indicates that Algorithm 1 could not be completed on the available computer.

| Problem | Groups | A1 (ms) | A2 (ms) | A1 (MiB) | A2 (MiB) | $T_1/T_2$ |
|---|---:|---:|---:|---:|---:|---:|
| Two cubic matrices (numerical) | 47 | 3.149 | 1.958 | 480.0 | 478.6 | 1.61 |
| Two cubic matrices (Example 3.5) | 59 | 4.141 | 4.563 | 504.3 | 512.9 | 0.91 |
| Two cubic matrices (generic) | 45 | 2.489 | 4.127 | 481.8 | 513.9 | 0.60 |
| Three cubic matrices (generic) | 3,438 | 3,317 | 3,901 | 1,718.0 | 1,212.1 | 0.85 |
| Three cubic matrices (Example 3.12, first case) | 6,011 | 9,364 | 3,062 | 6,480.5 | 1,152.5 | 3.06 |
| Three cubic matrices (Example 3.12, second case) | 5,942 | 14,744 | 3,400 | 9,566.3 | 1,211.2 | 4.34 |
| Three quadratic matrices (generic) | 98 | 3.057 | 5.256 | 478.0 | 470.4 | 0.58 |
| Four quadratic matrices (generic) | 2,612 | 591.9 | 1,003 | 875.3 | 870.3 | 0.59 |
| Two quadripotents | 4 | 0.490 | 0.360 | 487.2 | 484.7 | 1.36 |
| Three quadripotents | 98 | 285.6 | 3.392 | 537.1 | 483.8 | 84.21 |
| Four quadripotents | 33,841 | — | 17,323 | — | 3,630.6 | — |
| Two tripotents | 5 | 0.683 | 0.398 | 475.4 | 465.2 | 1.72 |
| Three tripotents | 47 | 186.0 | 2.717 | 635.7 | 470.9 | 68.47 |
| Four tripotents | 3,005 | — | 1,274 | — | 805.9 | — |
| Four involutions | 14 | 546.6 | 6.341 | 724.8 | 486.3 | 86.20 |

The numerical example in the first row uses $\Lambda_1=\{1,2,4\}$, $\Lambda_2=\{7,11,16\}$ and $\Gamma=\{8,13,20\}$.

**Two problems with 98 groups.** For three quadratic matrices with algebraically independent roots, each group consists of a single system. For three quadripotents, the 98 groups contain 14,737 systems. The corresponding values of $T_1/T_2$ are 0.58 and 84.21, respectively. Algorithm 2 determines the number of systems of each size in a group without listing all its members.

<details>
<summary>How the times and memory requirements were measured</summary>

We used Julia 1.12.1 with four computation threads on a computer equipped with an Intel Core i9-11900KF processor and 31.89 GiB of physical memory, running 64-bit Windows.

We used a separate Julia process for each problem and each algorithm. After one warm-up run, we repeated the computation ten times in the same process. We performed a full garbage collection before each run and excluded it from the timing.

For each run, we timed two stages. In the first, we constructed the rows and solved and grouped the systems. In the second, we prepared the transformations in memory. We added the two times for each run. The table gives the median of these ten sums. We calculated the ratios before rounding.

[Algorithm 1](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/algorithm1.jl) retrieves the transformation associated with each member. [Algorithm 2](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/algorithm2.jl) determines one transformation for each distinct closure in the corresponding orbit. For the generic quadratic and cubic problems, we used the integer substitution described in Section 2.5. We excluded the derivation of symbolic coefficient expressions.

Peak memory is the largest resident memory of the Julia process, including the warm-up run. The total number of bytes allocated during a run is reported separately.

</details>

<details>
<summary>Times for the two stages and total memory allocated</summary>

The two time columns give the separate medians of the ten measurements. Algorithm 1 selects transformations during group registration. Its second stage retrieves the transformations already selected. Their sum may differ from the median of the ten sums in Table 2. The last column gives the median amount of memory allocated during both stages of a run. Memory can be released and allocated again during the same run.

| Problem | Algorithm | Computation (ms) | Transformations (ms) | Allocated (MiB) |
| --- | --- | ---: | ---: | ---: |
| Two cubic matrices (numerical) | A1 | 3.1424 | 0.0082 | 2.08 |
| Two cubic matrices (numerical) | A2 | 1.9506 | 0.0069 | 4.05 |
| Two cubic matrices (Example 3.5) | A1 | 4.1320 | 0.0093 | 2.46 |
| Two cubic matrices (Example 3.5) | A2 | 4.5355 | 0.0152 | 4.08 |
| Two cubic matrices (generic) | A1 | 2.4825 | 0.0039 | 2.26 |
| Two cubic matrices (generic) | A2 | 4.1151 | 0.0135 | 4.42 |
| Three cubic matrices (generic) | A1 | 3,316.9255 | 0.7038 | 1,345.51 |
| Three cubic matrices (generic) | A2 | 3,900.9856 | 0.4016 | 4,551.45 |
| Three cubic matrices (Example 3.12, first case) | A1 | 9,159.8661 | 3.8566 | 4,473.66 |
| Three cubic matrices (Example 3.12, first case) | A2 | 3,060.6950 | 0.8848 | 2,989.17 |
| Three cubic matrices (Example 3.12, second case) | A1 | 14,663.9273 | 5.3761 | 6,544.01 |
| Three cubic matrices (Example 3.12, second case) | A2 | 3,399.0965 | 1.0180 | 2,852.56 |
| Three quadratic matrices (generic) | A1 | 3.0497 | 0.0039 | 4.78 |
| Three quadratic matrices (generic) | A2 | 5.2424 | 0.0142 | 7.83 |
| Four quadratic matrices (generic) | A1 | 591.8317 | 0.1026 | 533.96 |
| Four quadratic matrices (generic) | A2 | 1,002.2031 | 0.4273 | 1,013.92 |
| Two quadripotents | A1 | 0.4882 | 0.0019 | 0.22 |
| Two quadripotents | A2 | 0.3560 | 0.0034 | 0.12 |
| Three quadripotents | A1 | 285.5788 | 0.0700 | 212.03 |
| Three quadripotents | A2 | 3.1416 | 0.2480 | 3.38 |
| Four quadripotents | A2 | 12,885.8546 | 4,385.5164 | 9,437.40 |
| Two tripotents | A1 | 0.6811 | 0.0020 | 0.40 |
| Two tripotents | A2 | 0.3958 | 0.0027 | 0.18 |
| Three tripotents | A1 | 185.9967 | 0.0266 | 125.66 |
| Three tripotents | A2 | 2.6665 | 0.0508 | 3.68 |
| Four tripotents | A2 | 1,220.2076 | 54.6187 | 757.94 |
| Four involutions | A1 | 546.5947 | 0.0057 | 233.10 |
| Four involutions | A2 | 6.2867 | 0.0545 | 5.78 |

</details>

### Four tripotents and four quadripotents

Algorithm 2 classified 279,184,496 systems with no zero column into 3,005 groups for four tripotents in 1.27 seconds. For four quadripotents, it classified 7,257,012,907 such systems into 33,841 groups in 17.32 seconds.

In our implementation of Algorithm 1, the storage lower bounds for the member records, system numbers and row indices alone are approximately 36.20 GiB for four tripotents and 878.22 GiB for four quadripotents. Both exceed the 31.89 GiB available on our computer.

<details>
<summary>Storage required by Algorithm 1</summary>

For a system of $k$ equations, the 64-bit implementation uses 24 bytes for the member record, 16 bytes for the integer body and $8k$ bytes for the row indices. As in Section 2.3, $n_k$ counts [all feasible systems with $k$ equations](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/data/benchmark/workload.tsv), including those with a zero column. Thus, the storage required in bytes is bounded below by

$$
\sum_{k=1}^{N}(40+8k)n_k.
$$

This bound excludes the storage required for NS and the remaining data structures.

</details>

## Coefficient catalogues without grouping

For six tripotents and five quadripotents, we determined all positive-dimensional affine families and isolated coefficient vectors up to the symmetry described in Section 3.5. The grouping of all feasible systems remains incomplete.

**Table 3.** Time and peak memory usage for the coefficient catalogues. We used an earlier Julia implementation. The two stages ran consecutively in separate processes. Total time includes Julia startup. Peak memory is the larger of the two process peaks.

| Problem | Affine families (s) | Isolated vectors (s) | Total (s) | Peak (MiB) |
|---|---:|---:|---:|---:|
| Six tripotents | 57.75 | 80.87 | 138.62 | 1,491.6 |
| Five quadripotents | 79.68 | 56.06 | 135.74 | 589.7 |

**Six tripotents** · [Affine families](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/v1.0.0/backup/docs/affine_catalogue.md) · [Isolated coefficient vectors](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/v1.0.0/backup/docs/tripotent_isolated.md)

**Five quadripotents** · [Catalogue and instructions for recomputing the representatives](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/v1.0.0/backup/docs/quadripotent_catalogues.md)

<details>
<summary>Symmetry and computational records for Table 3</summary>

We allow permutations of all $m+1$ coordinates of $(c_1,\ldots,c_m,-1)$, including the target coordinate. We may also multiply each coordinate by an element of $U$. We then normalize the last coordinate to $-1$.

For six tripotents, both the [affine stage](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/v1.0.0/backup/results/affine_catalogue_benchmarks.tsv) and the [isolated stage](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/v1.0.0/backup/docs/tripotent_isolated.md) used one thread. For [five quadripotents](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/v1.0.0/backup/results/quadripotent_benchmarks.tsv), the stages used one and two threads, respectively. The second stage used 2.45 GiB of temporary disk space.

</details>

## Stopping levels

Let $N$ be the number of one-row equations and let $n_k$ be the number of feasible systems with $k$ equations. By Lemma 2.4, if $k<N$ and $n_k<k+1$, then no system with more than $k$ equations is feasible.

For three tripotents, $N=13$ and $n_9=4$. Since $4<10$, Algorithm 1 stops at level 9. Thus, we omit

$$
\sum_{j=10}^{13}\binom{13}{j}=378
$$

systems. The [data for all 16 problems](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/data/benchmark/stopping_levels.tsv) give the exact numbers of omitted systems.

<details>
<summary>Stopping levels and largest feasible systems for all 16 problems</summary>

The stopping level $k$ can exceed the largest feasible size. For five quadripotents, there are 810 feasible systems of size 89. The criterion first applies at level 90, where there are no feasible systems.

| Problem | $N$ | $k$ | $n_k$ | Largest feasible size | Basis for the calculation |
| --- | ---: | ---: | ---: | ---: | --- |
| Two cubic matrices (numerical) | 9 | 3 | 2 | 3 | Direct run |
| Two cubic matrices (generic) | 9 | 3 | 0 | 2 | Direct run |
| Three cubic matrices (generic) | 27 | 5 | 0 | 4 | Direct run |
| Three quadratic matrices (generic) | 8 | 5 | 0 | 4 | Direct run |
| Four quadratic matrices (generic) | 16 | 7 | 0 | 6 | Direct run |
| Three idempotents | 7 | 5 | 3 | 5 | Direct run |
| Two quadripotents | 5 | 3 | 0 | 2 | Direct run |
| Three quadripotents | 21 | 10 | 0 | 9 | Direct run |
| Four quadripotents | 85 | 25 | 0 | 24 | Level counts |
| Five quadripotents | 341 | 90 | 0 | 89 | Extremal count |
| Two tripotents | 4 | 3 | 2 | 3 | Direct run |
| Three tripotents | 13 | 9 | 4 | 9 | Direct run |
| Four tripotents | 40 | 25 | 8 | 25 | Level counts |
| Five tripotents | 121 | 70 | 16 | 70 | Level counts |
| Six tripotents | 364 | 196 | 32 | 196 | Extremal count |
| Four involutions | 8 | 8 | 0 | 7 | Direct run |

Twelve cases also occur in Table 2. The label `2_cubic_numerical` in the stopping data denotes `2_cubic` in the timing records. The stopping list includes three idempotents, five and six tripotents and five quadripotents. The timing table includes Example 3.5 and the two cases of Example 3.12.

A direct run gives the last level reached by the solver. For the three cases based on recorded counts, we apply the criterion to the [four-input counts](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/data/benchmark/workload.tsv) and the [five-tripotent counts](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/data/5_tripotent/levels.tsv). For the two remaining cases we use the largest feasible supports.

</details>

<details>
<summary>Largest supports for six tripotents and five quadripotents</summary>

For the two ungrouped cases, append the target coefficient $-1$ to the input coefficients. If a vector admits $h$ numbered rows, there are $1+2h$ augmented rows with zero sum for tripotents and $1+3h$ for quadripotents.

For six tripotents, seven weights equal up to sign give 393 zero sums. If two weights are unequal even after a change of sign, conditioning on these two bounds the count by $3^5+2\cdot51=345$. The 64 coefficient sign choices yield 32 distinct supports of size 196.

For five quadripotents, split the six weights into two triples and count the multiplicities of the sums of each triple. The verification enumerates the possible relations among differences of alphabet elements. For every triple the sum of squared multiplicities is at most 268. Equality requires all weight ratios within the triple to be signed cube roots of unity. Cauchy–Schwarz gives the same bound for the number of zero sums of six weights. Since any triple can be chosen to contain the target coefficient, testing the signed cube roots gives every support attaining the bound. There are 810 distinct supports of size 89 and none of size 90.

</details>

## Verification

**Table 2.** We compared the representatives, solution sets and numbers of systems of each size in all 18,420 groups obtained by both algorithms. The results agreed in every case. For four tripotents and four quadripotents, we checked the results of Algorithm 2 against the corresponding catalogues.

Trial 0 is the warm-up run. For trials 1–10, add `core_s` and `maps_s` within each trial, take the median and multiply by 1,000 to obtain the time in milliseconds. Divide the largest value of `peak_after_maps` over trials 0–10 by $2^{20}$ to obtain the peak memory in MiB. For the allocation column, add `core_bytes` and `maps_bytes` within each of trials 1–10 and divide the median by $2^{20}$.

[Raw measurements](../data/benchmark/trials.tsv) · [Summary](../data/benchmark/summary.tsv) · [Thirteen common problems](../data/benchmark/verification.tsv) · [Four tripotents and four quadripotents](../data/benchmark/archive_verification.tsv)

For an example of the group counts written to `A2.tsv`, see [Running Algorithm 2](algorithm2/README.md).

<details>
<summary>Checking the published results</summary>

Run the following commands from the repository root. The first uses only the Python standard library. It checks Tables 2 and 3, the stage measurements and the stopping levels against the stored records.

~~~sh
python "supplementary material/benchmark/check_comparison.py"
~~~

The following commands recompute the groups and compare the solutions in exact arithmetic. The first compares the two algorithms for the 13 common problems. The second compares Algorithm 2 with the two larger catalogues. Use new output filenames.

~~~sh
julia --startup-file=no --history-file=no -t 4,0 "supplementary material/benchmark/validate.jl" verification.tsv
julia --startup-file=no --history-file=no -t 4,0 "supplementary material/benchmark/archive_check.jl" archive_verification.tsv
~~~

</details>

<details>
<summary>Repeating the measurements for Table 2</summary>

Use Julia 1.12.1 and Python 3. From the repository root, specify an output directory that does not yet exist.

~~~sh
python "supplementary material/benchmark/check_comparison.py" --repeat new_trials
~~~

The command runs [measure.jl](measure.jl) in a separate Julia process for each problem and algorithm. It writes [the individual measurements](../data/benchmark/trials.tsv) and [their summary](../data/benchmark/summary.tsv) to `new_trials/trials.tsv` and `new_trials/summary.tsv` in the same format as the published records. The columns `old_s` and `old_peak_MiB` refer to the earlier measurements. Running times and memory usage depend on the computer.

To repeat only the measurements for three tripotent matrices with Algorithm 2, run

~~~sh
julia --startup-file=no --history-file=no -t 4,0 "supplementary material/benchmark/measure.jl" 3_tripotent A2 three_tripotents.tsv
~~~

</details>

**Table 3.** The two stage times and process peaks are given in the records linked below Table 3.

**Stopping levels.** The following command runs the [verification for all 16 problems](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/benchmark/stopping_levels.jl) from the repository root.

~~~sh
julia --startup-file=no -t 4 "supplementary material/benchmark/stopping_levels.jl"
~~~

<details>
<summary>Reference data for the stopping levels</summary>

The Julia script uses the repository data by default. To use a separate reference directory, set `LAA_REFERENCE_DIR` to the directory containing `main2_verification.tsv` and `five_tripotent_feasible.tsv`.

</details>

## Earlier measurements

The [records in version 1.0.0](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/v1.0.0/supplementary%20material/benchmark/README.md) include first-call compilation, file output, pilot runs and time estimates for Algorithm 1. The earlier timings for Algorithm 2 excluded the computation of the transformations. The ratios in Table 2 use only the new measurements.

[Main Results](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/main%20results/README.md) · [Julia Implementation](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/README.md) · [Repository](https://github.com/emrekisi/CommutingMatrixSpectra.jl)
