# CommutingMatrixSpectra.jl

Julia code and complete outputs for the characterization of the spectrum of linear combinations
X = c₁X₁ + ⋯ + c_mX_m of mutually commuting diagonalizable matrices, including the **overdetermined
systems** (block structures with more than m blocks) that the algorithm of
Kişi, Sarduvan, Özdemir & Kalaycı, *Spec. Matrices* 9 (2021) 305–320, did not treat.

No package dependencies (exact `Rational` arithmetic and a built-in Q(ω) field type); the symbolic
problems (quadratic / cubic matrices with parameters) use AbstractAlgebra.jl for the closed forms.

## Layout

```
src/        engine.jl (modules TripotentLC, Streamed, Pooled, GroupStream), fields.jl (Q(ω)),
            theorems.jl (LaTeX theorem items), groups_writer.jl ("n-th group" listings)
scripts/    drivers used to produce every file in results/
results/    complete outputs, one directory per problem (see below)
test/       regression tests:  julia -t auto test/runtests.jl
benchmarks/ classical multi-RHS RREF vs. intersection (k ≤ m)
```

## Results (one file per problem, "n-th group" format)

Each `groups_*.txt` lists every characteristic (= orbit of closed systems under permutations and unit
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
The [benchmark report](results/benchmarks/bench_classical_vs_intersection.md) compares classical
multiple-right-hand-side RREF with intersection; `results/benchmarks/` also holds timings and
the five-tripotent feasibility run.

## Reproducing the manuscript counts

Run the [native Julia verifier](scripts/verify_main2.jl) from a checkout with Julia 1.10 or newer. It uses Base Julia, the package's exact Eisenstein field and its row symmetries. The output table is [available as TSV](results/main2_counts.tsv).

```sh
julia --project=. scripts/verify_main2.jl
julia --project=. scripts/verify_main2.jl four-quadratic
```

The first command calculates all nine rows, including the four-tripotent count, from affine coefficient conditions. The second also checks the 76 dependent quadratic systems and their 200 affine families. Counts go to standard output and certificate details to standard error. The original streamed enumeration below remains available for listing individual supports.

## Usage

```julia
include("src/CommutingMatrixSpectra.jl"); using .CommutingMatrixSpectra
const CMS = CommutingMatrixSpectra
inp = CMS.problem([CMS.TRIPOTENT, CMS.TRIPOTENT, CMS.TRIPOTENT], CMS.TRIPOTENT)
r = run_characterization(inp)            # start Julia with  -t auto
write_report("three_tripotent.md", r, inp; title = "Three commuting tripotent matrices")
```
See `scripts/` for the group listings (`gen_groups.jl`), the theorem items (`gen_theorems.jl`),
the streamed four-tripotent run (`gen_groups4.jl`), the count of new four-tripotent characteristics
(`count_new_4tripotent.jl`) and the symbolic problems (`symbolic_closed_forms.jl`, `gen_cubic_thm.jl`,
`run_3quadratic.jl`, `run_4quadratic.jl`, `cubic.jl`). Every script loads the sources through
`scripts/common.jl` (paths relative to the repository), so it can be run from any directory:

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
sufficiency test. The finite-grid outputs are provided as numerical examples. Source locators and the detailed
concordance are provided with the manuscript.

Author: Emre Kişi (Sakarya University). License: MIT.
