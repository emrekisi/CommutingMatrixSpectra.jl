# Algorithm 2

The [implementation](../../../julia%20codes/algorithm2.jl) groups systems by their closures. Each candidate row basis is reduced once. If its rows are independent, the solver keeps the nonzero reduced rows R, the row operation matrix E and the pivot indices P. The shared routine in [catalogue.jl](../../../julia%20codes/catalogue.jl) uses E to transform the right-hand sides. The direct matrix interface remains available to Algorithm 1.

## Running a single problem

Run these commands in the directory containing run_a2.jl. Use a new output directory or one that has no A2.tsv. Julia 1.12.1 with four worker threads was used for the measurements.

```text
julia --startup-file=no --history-file=no -t 4,0 run_a2.jl 3_tripotent results_3T
```

The [list of supported cases](../../../julia%20codes/algorithm2.jl) is defined in the constant `CASES`. The [comparison](../README.md) includes both root choices in Example 3.12 and the numerical inputs from Example 3.5. Five tripotents use a [separate implementation](../../counts/five_tripotent.jl).

## Reading A2.tsv

Each row describes an orbit of closures. The least significant bit of closure_rows_hex refers to row 1. The closure_size and orbit columns give the number of rows in the closure and the orbit size. A value of 1 in listed means that every input column has a nonzero entry. The min_k column gives the smallest number of equations in a member system. The members column sums the numbers of member systems in per_k, starting at one equation. Restrict to listed = 1 when counting the groups for nonzero input matrices.

The file contains group data. It does not list all coefficient vectors or individual member systems.
