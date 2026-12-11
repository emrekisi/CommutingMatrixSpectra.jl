# Solve-through-output measurements

The four [measured runs](measured.tsv) use one fresh Julia 1.12.1 process per problem, Windows x64, Intel Core i9-11900KF and four computation threads. Available physical RAM was 34,239,016,960 bytes. The timer starts before row construction and stops after closing the output file. It includes compilation of the solver on its first call. The process high-water working set is reported in bytes. The elapsed interval excludes launching Julia and parsing the included source files. The NS implementation writes the same four Markdown catalogues, byte for byte, as the preceding implementation when both are run with the same inputs. The separate row-basis check compares every system, including its NS status.

Run from the directory containing run.jl, substituting each of the four problem names from measured.tsv.

~~~sh
julia --startup-file=no --history-file=no -t 4,0 run.jl 3_tripotent regenerated.md
~~~

## Estimates for larger runs

[Level workloads](workload.tsv) count all feasible supports, including zero-column systems. The four-tripotent counts are the independent feasible-support census. The four-quadripotent counts weight the number of generators of each size by the orbit size of the corresponding closed set from the archived census. Only the counts enter the estimate. [Pilot measurements and model outputs](estimates.tsv) refer to the present representative-and-intersection implementation.

~~~sh
julia --startup-file=no --history-file=no -t 4,0 forecast.jl 4_tripotent 3 tripotent-prefix.md
julia --startup-file=no --history-file=no -t 4,0 forecast.jl 4_quadripotent 3 quadripotent-prefix.md
~~~

In each pilot a small one-row instance is run before the timer. Processing through level three includes solving, grouping and writing the prefix, with the as-yet untested suffix excluded from NS.

The pilots record the retained member bytes and the size and number of NS intervals. If the pilot took t seconds for f feasible systems and the full workload contains F feasible systems, the time projection is tF/f.

The RAM projection starts with the measured pilot process peak P. Let h denote the pilot member bytes, and k₀ and k₁ the pilot and full mean numbers of rows. The first scenario allows the size of the NS record to stay near its pilot value. Its projected peak, in bytes, is

~~~text
P + F (h/f + 8 (k₁ − k₀)) − h.
~~~

The second scenario allows the NS record to fragment. At level k, at most min(binomial(N,k) − nₖ, nₖ + 1) separate intervals can occur, where nₖ counts feasible systems. Summing these bounds gives H. If the pilot stored r intervals in b bytes, add (H − r)b/r to the first projection. When r is zero the pilot cannot supply a per-interval cost. The formulae are evaluated by [forecast.jl](../forecast.jl) from the measured pilot and the full level counts.

Only H is a combinatorial bound. Both RAM figures are modelled scenarios. Wider integer endpoints, the group index, output of zero-column systems, allocation and garbage collection can change the actual peak. The level-three timing covers direct RREF. Larger intersections and output throughput can change the time per member. The full four-input catalogues were not written in these pilot runs.

## Stopping levels

The [table data](stopping_levels.tsv) give the exact integers for the stopping criterion (Lemma 2.3). The column `systems_omitted` counts the systems at sizes above $k$. Rows marked `level_run` report the last level reached by the current solver. Rows marked `level_counts` apply the same test to the [four-input level counts](workload.tsv) and the [five-tripotent counts](../../backup/results/five_tripotent_feasible.tsv). The two `extremal_count` rows use the largest feasible supports. The columns `largest_feasible_size` and `feasible_at_largest_size` give the largest feasible size and the number of systems of that size.

Run the [verification](stopping_levels.jl) from the repository root with Julia and its standard library.

~~~sh
julia --startup-file=no -t 4 "julia codes/benchmark/stopping_levels.jl"
~~~

For the two ungrouped cases, append the target coefficient $-1$ to the input coefficients. If a vector admits $h$ numbered rows, there are $1+2h$ augmented rows with zero sum for tripotents and $1+3h$ for quadripotents.

For six tripotents, seven weights equal up to sign give 393 zero sums. If two weights are unequal even after a change of sign, conditioning on these two bounds the count by $3^5+2\cdot51=345$. The 64 coefficient sign choices yield 32 distinct supports of size 196.

For five quadripotents, split the six weights into two triples and count the multiplicities of the sums of each triple. The verification enumerates the possible relations among differences of alphabet elements. For every triple the sum of squared multiplicities is at most 268. Equality requires all weight ratios within the triple to be signed cube roots of unity. Cauchy–Schwarz gives the same bound for the number of zero sums of six weights. Since any triple can be chosen to contain the target coefficient, testing the signed cube roots gives every support attaining the bound. There are 810 distinct supports of size 89 and none of size 90.
