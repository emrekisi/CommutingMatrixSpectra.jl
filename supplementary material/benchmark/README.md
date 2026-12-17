# Algorithm 1 measurements

Run the commands on this page from the repository root.

The [recorded runs](../data/benchmark/algorithm1_runs.tsv) compare the previous implementation with the earlier 26-line version of Algorithm 1 on the same system. Each entry uses a fresh Julia 1.12.1 process and four computation threads on Windows x64, Intel Core i9-11900KF, with 34,239,016,960 bytes of physical RAM. The timer in [run.jl](../../julia%20codes/run.jl) includes first-call compilation, all solving and grouping, and writing and closing the Markdown file. Startup and source parsing precede the timer. Each version was run once per problem. These individual times include compilation variability. The last column compares the two generated files byte for byte. The separate compact three-tripotent catalogue uses a different display format.

The [direct-stage measurements](../data/benchmark/right_sides.tsv) isolate lines 10–15 after compilation. The control applies the same row reduction and admissibility test to the full target product. The second variant uses representatives and restores all accepted orbits. Both variants compute the full reduced right-hand-side sets, which the script compares for every direct system. The tested count includes the separate homogeneous check wherever required. The retained zero count is a subset of these checks. For each version the time per direct phase is the median of nine trials in alternating order. The repeats column gives the number of direct phases per trial. Compilation, explicit garbage collection before each trial, grouping, intersections and output are excluded.

~~~sh
julia --startup-file=no --history-file=no -t 1 "supplementary material/benchmark/right_sides.jl"
~~~

The [updated level-three pilots](../data/benchmark/algorithm1_estimates.tsv) use the same projection formula as below. The estimates beyond level three are model outputs. The existing manuscript measurements have been retained for comparison.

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

The [table data](../data/benchmark/stopping_levels.tsv) give the exact integers for the stopping criterion (Lemma 2.4). The column `systems_omitted` counts the systems at sizes above $k$. Rows marked `level_run` report the last level reached by the current solver. Rows marked `level_counts` apply the same test to the [four-input level counts](../data/benchmark/workload.tsv) and the [five-tripotent counts](../data/5_tripotent/levels.tsv). The two `extremal_count` rows use the largest feasible supports. The columns `largest_feasible_size` and `feasible_at_largest_size` give the largest feasible size and the number of systems of that size.

Run the [verification](stopping_levels.jl) from the repository root with Julia and its standard library. The script supports the repository and author-review layouts. It reads the five-tripotent counts from `../data/5_tripotent/levels.tsv` and uses `main2_verification.tsv` for the other reference checks. To use a separate reference directory, set `LAA_REFERENCE_DIR` to the directory containing `main2_verification.tsv` and `five_tripotent_feasible.tsv`.

~~~sh
julia --startup-file=no -t 4 "supplementary material/benchmark/stopping_levels.jl"
~~~

For the two ungrouped cases, append the target coefficient $-1$ to the input coefficients. If a vector admits $h$ numbered rows, there are $1+2h$ augmented rows with zero sum for tripotents and $1+3h$ for quadripotents.

For six tripotents, seven weights equal up to sign give 393 zero sums. If two weights are unequal even after a change of sign, conditioning on these two bounds the count by $3^5+2\cdot51=345$. The 64 coefficient sign choices yield 32 distinct supports of size 196.

For five quadripotents, split the six weights into two triples and count the multiplicities of the sums of each triple. The verification enumerates the possible relations among differences of alphabet elements. For every triple the sum of squared multiplicities is at most 268. Equality requires all weight ratios within the triple to be signed cube roots of unity. Cauchy–Schwarz gives the same bound for the number of zero sums of six weights. Since any triple can be chosen to contain the target coefficient, testing the signed cube roots gives every support attaining the bound. There are 810 distinct supports of size 89 and none of size 90.
