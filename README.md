# CommutingMatrixSpectra.jl

Julia code for classifying prescribed spectra of linear combinations of commuting diagonalizable matrices. The 2021 paper by Kişi, Sarduvan, Özdemir and Kalaycı (*Special Matrices* 9, 305–320) tabulated candidate systems with up to `m` rows. Its Remark 3 prescribes intersecting square subsystem solutions when additional rows occur. The programs here compute the resulting closed supports, their symmetry orbits and the minimum number of joint eigenvalue patterns defining each entire coefficient set.

The package uses exact `Rational` arithmetic and a built-in Q(ω) field type. The optional symbolic scripts for quadratic and cubic matrices with parameters use AbstractAlgebra.jl.

## Directory guide

| Folder | What it contains |
|---|---|
| [benchmarks/](benchmarks/) | Side-by-side Julia timings, process memory, catalogue measurements and commands for reproducing the comparisons. |
| [docs/](docs/) | Supplementary Appendices A and B, their sources, and guides to the coefficient and support catalogues. |
| [literature/](literature/) | Item-by-item comparisons and solution listings for the 2022 cubic–quadratic and 2025 cubic–cubic papers with a free target spectrum. |
| [results/](results/) | Machine-readable counts, coefficient catalogues, group listings, theorem files and raw benchmark outputs. |
| [scripts/](scripts/) | Enumeration and verification drivers, catalogue restoration tools and checks against published theorems. |
| [src/](src/) | Julia package sources for exact arithmetic, enumeration, closure and symmetry calculations, and report generation. |
| [test/](test/) | Regression tests for the package, including the enumeration, exact field arithmetic and report writers. |

## Extended catalogues

| Inputs and target | Exact catalogue |
|---|---|
| Five and six tripotents | [Augmented affine spaces and fixed-support query](docs/affine_catalogue.md), [all isolated coefficients](docs/tripotent_isolated.md), [closed supports and five-input generating masks](docs/closed_supports.md) |
| Four quadripotents | [Complete support and closure census, all minimum generator sizes and coefficient families](docs/quadripotent_catalogues.md) |
| Five quadripotents | [All positive-dimensional spaces and the partitioned isolated-point census](docs/quadripotent_catalogues.md) |

The [five-tripotent support census](results/five_tripotent_census.tsv) counts 18,892,714,736,370,551,799,757 nonempty feasible supports and 9,087,905,006 nonempty labelled closures. Under signed permutations, the full-column closures have 4,972,981 orbits. In 4,861,106 of these, more than five rows are necessary. For four quadripotents the corresponding counts are 7,257,071,937 feasible supports, 20,068,500 closures, 33,841 full-column orbits and 30,351 orbits requiring more than four rows.

The cofactor calculation in [coefficient_projections.jl](scripts/coefficient_projections.jl) independently recovers the [isolated coordinate magnitudes](results/tripotent_coordinate_values.tsv). From two through six tripotent inputs the extrema are 2, 4, 10, 30 and 114, with reciprocal minima. For seven inputs the [one-coordinate projection](results/tripotent_coordinate_values_m7.tsv) gives 104,729 possible positive magnitudes, from 1/454 to 454. The [benchmark guide](benchmarks/README.md) links each measured stage to its output. The [resource table](results/resource_limits.tsv) records fixed-support timings, sampled scan rates and lower bounds for writing explicit lists.

## Manuscript supplements

- [Supplementary Appendix A (PDF)](docs/coefficient_families.pdf) lists the coefficient families for three tripotents and four involutions.
- [Supplementary Appendix B](docs/literature_comparison.md) gives the published theorem numbers, counterexamples and corrected conditions. The [proofs (PDF)](docs/literature_comparison.pdf) and the [20-paper concordance (Excel)](docs/Literature_Concordance.xlsx) accompany the index.

## Group listings for the nine reference problems

The [results index](results/README.md) also covers the larger catalogues. Each group listing identifies every characteristic (= orbit of closed systems under permutations and unit
scalings X_i → uX_i) as a numbered group: the representative system (set of eigenvalue patterns), its
solution set, and all member systems with their solutions. `thm_*.tex` are the theorem items (block form).

| Directory | Problem | Reduced rows | Feasible supports | Closed supports | All orbits | Nonzero-input orbits | Of these, g > m |
|---|---|---:|---:|---:|---:|---:|---:|
| results/two_cubic | 2 generic cubic | 9 | 45 | 45 | 45 | 45 | 0 |
| results/two_quadripotent | 2 quadripotent | 5 | 15 | 15 | 5 | 4 | 0 |
| results/three_tripotent | 3 tripotent | 13 | 1,899 | 582 | 53 | 47 | 18 |
| results/four_involutive | 4 involutive | 8 | 254 | 254 | 14 | 14 | 5 |
| results/three_quadratic | 3 generic quadratic | 8 | 98 | 98 | 98 | 98 | 6 |
| results/three_cubic | 3 generic cubic | 27 | 3,438 | 3,438 | 3,438 | 3,438 | 162 |
| results/three_quadripotent | 3 quadripotent | 21 | 14,779 | 3,367 | 103 | 98 | 56 |
| results/four_quadratic | 4 generic quadratic | 16 | 3,572 | 2,612 | 2,612 | 2,612 | 376 |
| results/four_tripotent | 4 tripotent | 40 | 279,192,024 | 415,916 | 3,058 | 3,005 | 2,264 |

For a closed support `C`, `g(C)` is the fewest rows needed to define its coefficient set. For four generic quadratic inputs, 128 of the 504 closures with more than four rows have a four-row generator. The other 376 require five or six rows. Every displayed direction permits a joint eigenspace of multiplicity zero. For a given matrix tuple, take the closure of the patterns that actually occur.

The [comparison with the 2021 outputs](results/comparison_with_2021_outputs/das_comparison.md)
gives the counts through the 2021 search depth and determines the feasible dependent systems.
The [benchmark comparison](benchmarks/README.md) reports timings for the two methods and the results of their equality checks.

## Reproducing the manuscript counts

Run the [native Julia verifier](scripts/verify_main2.jl) from a checkout with Julia. These commands were tested with Julia 1.12.1. It uses Base Julia, the package's exact Eisenstein field and its row symmetries. The output table is [available as TSV](results/main2_counts.tsv).

```sh
julia --project=. scripts/verify_main2.jl
julia --project=. scripts/verify_main2.jl four-quadratic
julia --startup-file=no --project=. scripts/verify_main2.jl --details results/main2_verification.tsv
julia --startup-file=no --project=. scripts/verification_generic/verify.jl results/generic_verification
```

The first command calculates all nine rows, including the four-tripotent count, from affine coefficient conditions. The second also checks the 76 dependent quadratic systems and their 200 affine families. Counts go to standard output and certificate details to standard error. The detailed TSV includes auxiliary counts, the full minimum-generator distributions and point incidences. The generic verifier counts the labelled minor tests and compares the complete modular and Eisenstein mask sets. The earlier streamed enumeration lists individual supports. Its historical timings do not record enough execution metadata to support a thread-scaling comparison.

## Usage

```julia
include("src/CommutingMatrixSpectra.jl"); using .CommutingMatrixSpectra
const CMS = CommutingMatrixSpectra
inp = CMS.problem([CMS.TRIPOTENT, CMS.TRIPOTENT, CMS.TRIPOTENT], CMS.TRIPOTENT)
r = run_characterization(inp)            # start Julia with  -t auto
write_report("three_tripotent.md", r, inp; title = "Three commuting tripotent matrices")
```
The [script guide](scripts/README.md) lists the entry points for group listings, theorem files, literature checks and catalogue generation. Run these examples from the repository root. The symbolic scripts use their own Julia environment.

```
julia -t 12 scripts/run3.jl
julia --project=scripts/symbolic -e 'using Pkg; Pkg.instantiate()'    # once; AbstractAlgebra for the symbolic scripts
julia --project=scripts/symbolic -t 12 scripts/gen_cubic_thm.jl
julia test/runtests.jl
```

`Result.exhaustive` is `false` when a run was cut by `max_level`; reports written from such a result
carry a PARTIAL warning. The pattern matrices in `results/theorems/*.tex` list, with each row λ, also
its unit multiples (−λ for tripotent/involutive problems; ωλ, ω²λ for quadripotent problems).

`literature/<year - paper title>/`: the free-target variant of the algorithm (unknowns (a1,a2,p3,q3), `scripts/free_target.jl`) applied to the problems of Petik–Özdemir–Gökmen (2022) and Demirkol–Ünlütürk (2025), with item-by-item comparison (`comparison.md` in each folder; method notes in `literature/README.md`).

The support-by-support comparisons with 20 source articles are in
`scripts/literature/`. From the repository root, run the complete verification with Julia:

```sh
julia --startup-file=no --project=. scripts/literature/verify.jl /path/to/results
```

Use a dedicated output directory. Each problem writes its equations, support masks,
or counts in a separate subdirectory. The scripts use exact rational or
cyclotomic arithmetic for finite classifications. For two cubic inputs, the verification includes a pointwise solver for arbitrary
fixed roots and a native Julia polynomial certificate for the item-by-item
sufficiency test. For the 2025 theorem the driver tests both definitions of the auxiliary coefficient and both readings of item (25). For the 2021 theorems it tests consistent sign and index changes and the coefficient pairs on each larger four-involution support. The finite-grid outputs are numerical examples. Source locators and the detailed
concordance are provided with the manuscript.

Author: Emre Kişi (Sakarya University). License: MIT.
