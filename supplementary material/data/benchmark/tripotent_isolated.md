# Run measurements for isolated coefficients of tripotent matrices

[Original records and calculation in v1.0.0](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/v1.0.0/backup/docs/tripotent_isolated.md#run-measurements)

One Julia thread, Windows x86-64, Julia 1.12.1. The search and output timers start inside the program, after the crossing forms have been constructed. Start-to-exit includes launching Julia, compilation, I/O and the final statistics. Process peak is the process high-water mark including the Julia runtime and output.

| Inputs | Initial crossing forms | Two-dimensional sections visited | Search (s) | Output and statistics (s) | Start-to-exit (s) | Peak working set (bytes) |
|---:|---:|---:|---:|---:|---:|---:|
| 5 | 98 | 28,962 | 0.659 | 0.175 | 2.696 | 403,820,544 |
| 6 | 344 | 24,649,499 | 75.520 | 3.552 | 80.871 | 1,564,008,448 |
