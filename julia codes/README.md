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
~~~

[Algorithm 1](algorithm1.jl) determines the coefficient sets. [Algorithm 2](algorithm2.jl) groups systems by their closures. The shared routines and Markdown output are in [catalogue.jl](catalogue.jl).

The repository also contains the supplementary programs, data tables and measurements in a separate directory.
