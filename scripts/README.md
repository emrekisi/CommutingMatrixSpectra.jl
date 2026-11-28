# Computation and verification scripts

The Julia package is in [src/](../src/). The programs below build catalogues, verify manuscript counts or reproduce a particular experiment. Run the example commands from the repository root.

| Task | Entry point and output |
|---|---|
| Reproduce the nine manuscript counts | [verify_main2.jl](verify_main2.jl) writes the main table to standard output. [Published counts](../results/main2_counts.tsv) · [Detailed checks](../results/main2_verification.tsv) |
| Compute affine coefficient families or query a prescribed support | [affine_catalogue.jl](affine_catalogue.jl) enumerates by rank. [Commands, fixed-support queries and table formats](../docs/affine_catalogue.md) |
| Reproduce the five-tripotent support and generator census | [five_tripotent_anchors.jl](five_tripotent_anchors.jl) computes the anchor census. For the independent generator search, extract the [reproduction archive](five_tripotent_generator_reproduction.zip) into a separate directory and run its driver there. [Commands and output](../docs/closed_supports.md) |
| Enumerate isolated tripotent coefficients and their coordinate magnitudes | [tripotent_isolated.jl](tripotent_isolated.jl) computes the vectors. [coefficient_projections.jl](coefficient_projections.jl) and [next_coordinate_projection.jl](next_coordinate_projection.jl) compute coordinate projections. [Data and verification](../docs/tripotent_isolated.md) |
| Reproduce the quadripotent catalogues | [quadripotent_catalogue.jl](quadripotent_catalogue.jl), [quadripotent_generators.jl](quadripotent_generators.jl) and [quadripotent_limit.jl](quadripotent_limit.jl) cover enumeration, minimum generators and the five-input isolated-point census. [Commands and lookups](../docs/quadripotent_catalogues.md) |
| Reconstruct the two six-tripotent catalogues | [restore_affine_catalogue.py](restore_affine_catalogue.py) and [restore_tripotent_catalogue.py](restore_tripotent_catalogue.py) verify the published parts and write their reconstructed files. |
| Check the published literature comparisons | [literature/verify.jl](literature/verify.jl) runs the source-specific checks. The two free-target examples also use [free_target.jl](free_target.jl). [Supplementary Appendix B](../docs/literature_comparison.md) · [Paper-by-paper results](../literature/) |
| Run the benchmarks | [bench_all.jl](bench_all.jl) times individual reference problems. [resource_limits.jl](resource_limits.jl) measures fixed supports and samples direct scans. [Results and method-comparison driver](../benchmarks/README.md) |

```sh
julia --startup-file=no --project=. scripts/verify_main2.jl
julia --startup-file=no --project=. scripts/verify_main2.jl four-quadratic
```

The optional [symbolic Julia environment](symbolic/Project.toml) supplies AbstractAlgebra for the closed-form scripts. [verification/](verification/) contains detailed count checks, and [verification_generic/](verification_generic/) checks the generic classifications.
