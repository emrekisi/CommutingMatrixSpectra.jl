# Quadripotency for four commuting quadripotents

Of the $2^{85}-1$ systems, 7,257,071,937 have admissible solutions, including systems with a zero column. The [counts by size](../../julia%20codes/benchmark/README.md#stopping-levels) give the totals used here. The system numbers follow the [common convention](../README.md#system-numbers).

## One-row equations

For row $r_j$, the equation is $r_j c\in\Gamma$ with $\Gamma=\{\omega,\omega^2,1,0\},\quad\omega=e^{2\pi i/3}$. Every coefficient must be nonzero.

| ID | Row |
|---:|---|
| 1 | $(1,\omega,\omega,\omega)$ |
| 2 | $(1,\omega,\omega,\omega^2)$ |
| 3 | $(1,\omega,\omega,1)$ |
| 4 | $(1,\omega,\omega,0)$ |
| 5 | $(1,\omega,\omega^2,\omega)$ |
| 6 | $(1,\omega,\omega^2,\omega^2)$ |
| 7 | $(1,\omega,\omega^2,1)$ |
| 8 | $(1,\omega,\omega^2,0)$ |
| 9 | $(1,\omega,1,\omega)$ |
| 10 | $(1,\omega,1,\omega^2)$ |
| 11 | $(1,\omega,1,1)$ |
| 12 | $(1,\omega,1,0)$ |
| 13 | $(1,\omega,0,\omega)$ |
| 14 | $(1,\omega,0,\omega^2)$ |
| 15 | $(1,\omega,0,1)$ |
| 16 | $(1,\omega,0,0)$ |
| 17 | $(1,\omega^2,\omega,\omega)$ |
| 18 | $(1,\omega^2,\omega,\omega^2)$ |
| 19 | $(1,\omega^2,\omega,1)$ |
| 20 | $(1,\omega^2,\omega,0)$ |
| 21 | $(1,\omega^2,\omega^2,\omega)$ |
| 22 | $(1,\omega^2,\omega^2,\omega^2)$ |
| 23 | $(1,\omega^2,\omega^2,1)$ |
| 24 | $(1,\omega^2,\omega^2,0)$ |
| 25 | $(1,\omega^2,1,\omega)$ |
| 26 | $(1,\omega^2,1,\omega^2)$ |
| 27 | $(1,\omega^2,1,1)$ |
| 28 | $(1,\omega^2,1,0)$ |
| 29 | $(1,\omega^2,0,\omega)$ |
| 30 | $(1,\omega^2,0,\omega^2)$ |
| 31 | $(1,\omega^2,0,1)$ |
| 32 | $(1,\omega^2,0,0)$ |
| 33 | $(1,1,\omega,\omega)$ |
| 34 | $(1,1,\omega,\omega^2)$ |
| 35 | $(1,1,\omega,1)$ |
| 36 | $(1,1,\omega,0)$ |
| 37 | $(1,1,\omega^2,\omega)$ |
| 38 | $(1,1,\omega^2,\omega^2)$ |
| 39 | $(1,1,\omega^2,1)$ |
| 40 | $(1,1,\omega^2,0)$ |
| 41 | $(1,1,1,\omega)$ |
| 42 | $(1,1,1,\omega^2)$ |
| 43 | $(1,1,1,1)$ |
| 44 | $(1,1,1,0)$ |
| 45 | $(1,1,0,\omega)$ |
| 46 | $(1,1,0,\omega^2)$ |
| 47 | $(1,1,0,1)$ |
| 48 | $(1,1,0,0)$ |
| 49 | $(1,0,\omega,\omega)$ |
| 50 | $(1,0,\omega,\omega^2)$ |
| 51 | $(1,0,\omega,1)$ |
| 52 | $(1,0,\omega,0)$ |
| 53 | $(1,0,\omega^2,\omega)$ |
| 54 | $(1,0,\omega^2,\omega^2)$ |
| 55 | $(1,0,\omega^2,1)$ |
| 56 | $(1,0,\omega^2,0)$ |
| 57 | $(1,0,1,\omega)$ |
| 58 | $(1,0,1,\omega^2)$ |
| 59 | $(1,0,1,1)$ |
| 60 | $(1,0,1,0)$ |
| 61 | $(1,0,0,\omega)$ |
| 62 | $(1,0,0,\omega^2)$ |
| 63 | $(1,0,0,1)$ |
| 64 | $(1,0,0,0)$ |
| 65 | $(0,1,\omega,\omega)$ |
| 66 | $(0,1,\omega,\omega^2)$ |
| 67 | $(0,1,\omega,1)$ |
| 68 | $(0,1,\omega,0)$ |
| 69 | $(0,1,\omega^2,\omega)$ |
| 70 | $(0,1,\omega^2,\omega^2)$ |
| 71 | $(0,1,\omega^2,1)$ |
| 72 | $(0,1,\omega^2,0)$ |
| 73 | $(0,1,1,\omega)$ |
| 74 | $(0,1,1,\omega^2)$ |
| 75 | $(0,1,1,1)$ |
| 76 | $(0,1,1,0)$ |
| 77 | $(0,1,0,\omega)$ |
| 78 | $(0,1,0,\omega^2)$ |
| 79 | $(0,1,0,1)$ |
| 80 | $(0,1,0,0)$ |
| 81 | $(0,0,1,\omega)$ |
| 82 | $(0,0,1,\omega^2)$ |
| 83 | $(0,0,1,1)$ |
| 84 | $(0,0,1,0)$ |
| 85 | $(0,0,0,1)$ |

## Solution of a specified system

Run the [Julia query](../../julia%20codes/query.jl) from the repository root. Pass the row numbers of the desired system after the problem name. Replace the indices in the command with any distinct indices from 1 through 85.

~~~sh
julia --startup-file=no "julia codes/query.jl" 4_quadripotent 1 2 3
~~~

The output starts with the system number and its ordered indices. It gives every coefficient vector or every affine family and all restrictions on its parameters. The empty set means that no coefficient vector satisfies the conditions. The solver uses the rows above in their original coordinate order.

~~~julia
include("julia codes/query.jl")
ids = [1,2,3]
write_solution(stdout, "4_quadripotent", ids)
f = row_solution("4_quadripotent", ids)
~~~

For programmatic use, each column vector `d` in `f.rhs` gives the equation `f.R * c = d` with every coefficient nonzero. The pivot column numbers are `f.pivots`. An empty list of right-hand sides means that the solution set is empty.

## ZMC, NS and groups for specified systems

The number of a system belongs to ZMC if one column of all its rows is zero. It belongs to NS if the returned list of right-hand sides is empty. Pass a collection of systems to obtain both lists and the solutions grouped by the transformations in the paper.

~~~julia
batch = group_queries("4_quadripotent", [[1],[2],[85],[1,2,3]])
batch.zmc, batch.ns
for g in batch.groups
    display(g.full)
    for member in g.members
        a = batch.acts[member.action]
        println((member.num, member.ids, a.perm, a.units))
    end
end
~~~

The first member of each group has the lowest system number in that group within the request. Apply $\tau(c)_j=u_jc_{\pi(j)}$ with the printed permutation and multipliers to its solution. Group numbers refer to this request. The full list of all members is not materialized.
