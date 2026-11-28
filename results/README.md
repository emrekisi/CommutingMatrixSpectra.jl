# Result files

Use the table to find the data behind a manuscript count or to recover a coefficient catalogue. In the support tables, a feasible support has a solution with all coefficients nonzero. Its closure includes every joint eigenvalue pattern forced by that solution set. Several supports can have the same closure.

| Question | Files |
|---|---|
| How many feasible supports, closures and nonzero-input orbits occur in the nine reference problems? | [Main counts](main2_counts.tsv) · [Verification details](main2_verification.tsv) · [Comparison with the 2021 output](comparison_with_2021_outputs/das_comparison.md) |
| How are the five-tripotent closures distributed by generator size? | [Full census](five_tripotent_census.tsv) · [Minimum generators by closure size](five_tripotent_generator_levels.tsv) · [Counting method and related tables](../docs/closed_supports.md) |
| Where are the six-tripotent coefficient families? | [Positive-dimensional affine catalogue parts](affine_catalogue_tripotent_6/) · [Isolated coefficient catalogue parts](tripotent_isolated_m6/) · [Affine catalogue guide](../docs/affine_catalogue.md) · [Isolated catalogue guide](../docs/tripotent_isolated.md) |
| Which magnitudes occur as individual isolated tripotent coefficients? | [Two through six inputs](tripotent_coordinate_values.tsv) · [Seven inputs](tripotent_coordinate_values_m7.tsv) · [Seven-input extremal witness](tripotent_extreme_m7.tsv) · [Cofactor divisibility](tripotent_cofactor_divisors.tsv) |
| Where are the four- and five-quadripotent results? | For four inputs, see the [affine representatives](quadripotent_4.tsv), [closures](quadripotent_4_closures.tsv), [generators](quadripotent_4_generators.tsv). For five inputs, see the [isolated-point counts and checksums by shard](quadripotent_5_points.tsv), [examples](quadripotent_5_examples.tsv). [Catalogue and lookup guide](../docs/quadripotent_catalogues.md) |
| How large were the computations? | [Benchmark tables and commands](../benchmarks/README.md) · [Raw timing records](benchmarks/) · [Resource estimates](resource_limits.tsv) |

The two six-tripotent directories contain consecutive parts of different catalogues. Each manifest supplies the order and SHA-256 values needed for reconstruction. [Affine manifest](affine_catalogue_tripotent_6/manifest.json) · [Isolated coefficient manifest](tripotent_isolated_m6/manifest.json)

## Group listings and theorem files

Each problem directory below contains a numbered listing of closed-system orbits. For four tripotents the listing is split by block count inside a ZIP archive. The associated LaTeX theorem files are collected separately. [Theorem files](theorems/)

| Family | Directories |
|---|---|
| Tripotents and involutions | [Three tripotents](three_tripotent/) · [Four tripotents](four_tripotent/) · [Four involutions](four_involutive/) |
| Quadripotents | [Two inputs](two_quadripotent/) · [Three inputs](three_quadripotent/) |
| Generic quadratic and cubic spectra | [Three quadratic](three_quadratic/) · [Four quadratic](four_quadratic/) · [Two cubic](two_cubic/) · [Three cubic](three_cubic/) |
