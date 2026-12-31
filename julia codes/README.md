# Exact coefficient enumeration in Julia

Use Julia 1.12.1 or a compatible version. The solver uses Base Julia. No additional packages are required.

## Running a problem

Run these commands from the directory containing this file.

~~~sh
julia run.jl --list
julia run.jl 2_tripotent
julia query.jl 3_tripotent 1 2 4
julia run.jl 2_cubic_example_3_5 example-3-5.md
~~~

[run.jl](run.jl) lists the 14 main problems with `--list` and prints a catalogue for a named problem. An optional file name saves the catalogue in Markdown. For `2_tripotent`, the link to `catalogue.jl` is relative to the directory containing the output file. If a relative path is unavailable, only the file name is shown. For problems marked `query`, use [query.jl](query.jl) with the row numbers of the system to be solved. The third command uses rows 1, 2 and 4.

[problems.jl](problems.jl) contains the main problems, the data and restrictions for 20 literature comparisons, and the function `custom_problem`. To use your own spectra, edit this function and run `julia run.jl custom`.

## Using the algorithms in Julia

~~~julia
include("catalogue.jl")
using .SpectralCatalogue

a = algorithm1("2_tripotent")
z = algorithm2("2_tripotent")
groups = catalogue_groups(z)
maps = closure_maps(z, groups[1].index)
~~~

[Algorithm 1](algorithm1.jl) determines the coefficient sets. [Algorithm 2](algorithm2.jl) groups systems by their closures. The shared routines and Markdown output are in [catalogue.jl](catalogue.jl).

For a feasible system, a basis of its row space gives a set of compatible right-hand sides. Intersecting the corresponding sets for the remaining rows gives the closures in Steps 6 and 7 of Algorithm 2. Step 8 recovers all closures in the resulting orbits. The proof following Algorithm 2 in Section 2.4 explains why these are precisely the closures of feasible systems.

Each entry of `groups` gives the least-numbered representative, its solution set and the member counts by size. Use its internal `index` with `closure_maps` to obtain one transformation for each distinct closure in the orbit. The [timings in Table 2](../supplementary%20material/benchmark/README.md) exclude this on-demand calculation.

## Supported problems

The names accepted by `algorithm2` are listed in `CASES` in [algorithm2.jl](algorithm2.jl). These are the 15 comparison problems, with three additional names for generic cases. The 14 entries printed by `run.jl --list` identify the main catalogue problems. Several choices of roots can correspond to one catalogue.

The current implementation of Algorithm 2 supports at most four input matrices, 127 reduced rows, 127 right-hand-side orbit representatives per row basis and 32 rows in a closure. The [five-tripotent enumeration](../supplementary%20material/counts/five_tripotent.jl) in Section 3.3 uses a separate program. To solve one specified system, use [query.jl](query.jl) or the [interactive solver](../docs/README.md).
