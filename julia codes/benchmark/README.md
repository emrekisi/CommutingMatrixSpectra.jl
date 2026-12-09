# Solve-through-output measurements

The four [measured runs](measured.tsv) use one fresh Julia 1.12.1 process per problem, Windows x64, Intel Core i9-11900KF and four computation threads. Available physical RAM was 34,239,016,960 bytes. The timer starts before row construction and stops after closing the output file. It includes compilation of the solver on its first call. The process high-water working set is reported in bytes. The elapsed interval excludes launching Julia and parsing the included source files. The three-tripotent verification compares the regenerated member solutions with the separately typeset public catalogue.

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

Let f and F be the pilot and total feasible counts, t the pilot seconds, h the retained member heap in the pilot, R the pilot process peak, q the measured index bytes per active record, J the largest total number of records on two successive full levels, and k₀ and k₁ the pilot and full mean numbers of rows. The time estimate is tF/f. The peak-byte estimate is

~~~text
R + F (h/f + 8 (k₁ − k₀)) + max(16 F, q J).
~~~

The 8-byte term models each additional 64-bit row index. The 16-byte term allows two pointer arrays for sorting. The measured index footprint includes the feasible keys, both dictionaries and their sorted predecessor list. The records remain available for the final report. This is a capacity projection using pilot member sizes and indexing overhead. It has no fitted confidence interval. Growth of the group index and collector, different ratios of rejected joins, and storage throughput at larger depths can change both estimates.
