# Exact coefficient enumeration in Julia

Run from this directory with Julia 1.12.1 or a compatible Julia version. The main solver uses Base Julia and needs no additional packages. Four threads were used for the reported runs.

~~~sh
julia --startup-file=no --history-file=no -t 4,0 run.jl 2_cubic two-cubic.md
julia --startup-file=no --history-file=no -t 4,0 run.jl 2_quadripotent two-quadripotent.md
julia --startup-file=no --history-file=no -t 4,0 run.jl 3_tripotent three-tripotent.md
julia --startup-file=no --history-file=no -t 4,0 run.jl 4_involutive four-involutive.md
julia --startup-file=no --history-file=no -t 4,0 verify.jl
~~~

The three-tripotent download retains the earlier presentation with common signs and compact affine parameters. The generated Markdown gives the same mathematical sets in expanded form. The cubic file contains both the chosen numerical instance and a conditional index for general roots.

Each named problem specifies its input sets, target and common multiplier group. For example, `catalogue("2_quadripotent")` uses the three cube roots of unity. For custom problems, pass the full common group as the third argument. Alphabet order fixes row numbering. Each result group contains a representative RREF, its pivots and reduced right-hand sides, and the row indices and transformation for every member.

~~~julia
include("catalogue.jl")
using .SpectralCatalogue
s = catalogue([[0,1],[0,1]], [0,1], [1])
open("idempotents.md", "w") do io
    writecatalogue(io, s)
end
~~~

The two-argument form for unlabelled spectra remains available for older callers and computes the common multipliers. All manuscript computations use a declared group.

The direct phase computes RREF once per system, including singular square systems. It generates target assignments lazily. At the intersection levels, candidates are generated from the group members already stored for the preceding level. Members with the same row prefix are paired in system-number order. The solver discards a candidate when the number of any remaining immediate subsystem is in NS. The two generating systems are restored to their original coordinates as the intersection consumes them. Feasible zero-column records remain available at every level. A hash selects candidate group matches, and an exact set comparison verifies each transformation. Input rationals are widened to arbitrary precision. Quadripotent computations use an exact pair of checked machine rationals in the Eisenstein field; a machine-rational overflow raises an error.

The result `s.ns` stores no-solution system numbers as disjoint inclusive intervals. Test a number with `number in s.ns`; the compact list is `s.ns.ranges`. During a level, empty solutions and gaps proved infeasible by their subsystems are recorded in numerical order. Early termination records the entire suffix when the stopping criterion proves it infeasible. With `maxlevel`, an untested suffix remains undecided unless that criterion applies. The Markdown catalogue reads the recorded intervals directly.

| File or directory | Purpose |
|---|---|
| [catalogue.jl](catalogue.jl) | Row construction, transformations, representative storage and level traversal. |
| [ns.jl](ns.jl) | No-solution intervals, subsystem numbers and ordered traversal of the stored group members. |
| [affine.jl](affine.jl) and [fields.jl](fields.jl) | RREF, right-hand sides, affine families and exact Eisenstein arithmetic. |
| [output.jl](output.jl) and [run.jl](run.jl) | Formatted groups, explicit system indices and reconstruction commands. |
| [verify.jl](verify.jl) | Independent row-basis checks of every system, every group member and every stored transformation for the four instances. |
| [benchmark](benchmark/README.md) | End-to-end measurements and the workload model for larger catalogues. |
| [coordinate-patterns](coordinate-patterns/README.md) | Enumeration and verification of isolated coordinate values and scaling factors. |
| [verify_cubic_items.py](verify_cubic_items.py) | Symbolic Laurent-polynomial checks for the matched items of the 2022 and 2025 cubic papers. Run with Python 3. |
