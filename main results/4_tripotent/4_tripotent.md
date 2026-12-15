# Tripotency for four commuting tripotents

## Statistics

There are $2^{40}-1$ candidate systems. The [counts by size](../../julia%20codes/benchmark/README.md#stopping-levels) include all feasible systems. Algorithm 2 groups only those with no zero column.

| Quantity | Count |
|:---|---:|
| Feasible systems | 279,192,024 |
| Feasible systems with a zero column | 7,528 |
| Feasible systems with no zero column | 279,184,496 |
| Groups | 3,005 |
| Groups consisting entirely of overdetermined systems | 2,264 |

In 2,264 of the 3,005 groups (75.34%), every system has more than four rows. The system numbers follow the [common convention](../README.md#system-numbers).

## One-row equations

For row $r_j$, the equation is $r_j c\in\Gamma$ with $\Gamma=\{1,0,-1\}$. Every coefficient must be nonzero.

| ID | Row |
|---:|---|
| 1 | $(1,1,1,1)$ |
| 2 | $(1,1,1,0)$ |
| 3 | $(1,1,1,-1)$ |
| 4 | $(1,1,0,1)$ |
| 5 | $(1,1,0,0)$ |
| 6 | $(1,1,0,-1)$ |
| 7 | $(1,1,-1,1)$ |
| 8 | $(1,1,-1,0)$ |
| 9 | $(1,1,-1,-1)$ |
| 10 | $(1,0,1,1)$ |
| 11 | $(1,0,1,0)$ |
| 12 | $(1,0,1,-1)$ |
| 13 | $(1,0,0,1)$ |
| 14 | $(1,0,0,0)$ |
| 15 | $(1,0,0,-1)$ |
| 16 | $(1,0,-1,1)$ |
| 17 | $(1,0,-1,0)$ |
| 18 | $(1,0,-1,-1)$ |
| 19 | $(1,-1,1,1)$ |
| 20 | $(1,-1,1,0)$ |
| 21 | $(1,-1,1,-1)$ |
| 22 | $(1,-1,0,1)$ |
| 23 | $(1,-1,0,0)$ |
| 24 | $(1,-1,0,-1)$ |
| 25 | $(1,-1,-1,1)$ |
| 26 | $(1,-1,-1,0)$ |
| 27 | $(1,-1,-1,-1)$ |
| 28 | $(0,1,1,1)$ |
| 29 | $(0,1,1,0)$ |
| 30 | $(0,1,1,-1)$ |
| 31 | $(0,1,0,1)$ |
| 32 | $(0,1,0,0)$ |
| 33 | $(0,1,0,-1)$ |
| 34 | $(0,1,-1,1)$ |
| 35 | $(0,1,-1,0)$ |
| 36 | $(0,1,-1,-1)$ |
| 37 | $(0,0,1,1)$ |
| 38 | $(0,0,1,0)$ |
| 39 | $(0,0,1,-1)$ |
| 40 | $(0,0,0,1)$ |

## Solution of a specified system

Run the [Julia query](../../julia%20codes/query.jl) from the repository root. Pass the row numbers of the desired system after the problem name. Replace the indices in the command with any distinct indices from 1 through 40.

~~~sh
julia --startup-file=no "julia codes/query.jl" 4_tripotent 1 2 3
~~~

The output starts with the system number and its ordered indices. It gives every coefficient vector or every affine family and all restrictions on its parameters. The empty set means that no coefficient vector satisfies the conditions. The solver uses the rows above in their original coordinate order.

~~~julia
include("julia codes/query.jl")
ids = [1,2,3]
write_solution(stdout, "4_tripotent", ids)
f = row_solution("4_tripotent", ids)
~~~

For programmatic use, each column vector `d` in `f.rhs` gives the equation `f.R * c = d` with every coefficient nonzero. The pivot column numbers are `f.pivots`. An empty list of right-hand sides means that the solution set is empty.

## ZMC, NS and groups for specified systems

The number of a system belongs to ZMC if one column of all its rows is zero. It belongs to NS if the returned list of right-hand sides is empty. Pass a collection of systems to obtain both lists and the solutions grouped by the transformations in the paper.

~~~julia
batch = group_queries("4_tripotent", [[1],[2],[40],[1,2,3]])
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
