# Tripotency for five commuting tripotents

## Statistics

There are $2^{121}-1$ candidate systems. The [counts by size](../../julia%20codes/benchmark/README.md#stopping-levels) include all feasible systems. Algorithm 2 groups only those with no zero column.

| Quantity | Count |
|:---|---:|
| Feasible systems | 18,892,714,736,370,551,799,757 |
| Feasible systems with a zero column | 1,395,941,245 |
| Feasible systems with no zero column | 18,892,714,736,369,155,858,512 |
| Groups | 4,972,981 |
| Groups consisting entirely of overdetermined systems | 4,861,106 |

In 4,861,106 of the 4,972,981 groups (97.75%), every system has more than five rows. The system numbers follow the [common convention](../README.md#system-numbers).

## One-row equations

For row $r_j$, the equation is $r_j c\in\Gamma$ with $\Gamma=\{1,0,-1\}$. Every coefficient must be nonzero.

| ID | Row |
|---:|---|
| 1 | $(1,1,1,1,1)$ |
| 2 | $(1,1,1,1,0)$ |
| 3 | $(1,1,1,1,-1)$ |
| 4 | $(1,1,1,0,1)$ |
| 5 | $(1,1,1,0,0)$ |
| 6 | $(1,1,1,0,-1)$ |
| 7 | $(1,1,1,-1,1)$ |
| 8 | $(1,1,1,-1,0)$ |
| 9 | $(1,1,1,-1,-1)$ |
| 10 | $(1,1,0,1,1)$ |
| 11 | $(1,1,0,1,0)$ |
| 12 | $(1,1,0,1,-1)$ |
| 13 | $(1,1,0,0,1)$ |
| 14 | $(1,1,0,0,0)$ |
| 15 | $(1,1,0,0,-1)$ |
| 16 | $(1,1,0,-1,1)$ |
| 17 | $(1,1,0,-1,0)$ |
| 18 | $(1,1,0,-1,-1)$ |
| 19 | $(1,1,-1,1,1)$ |
| 20 | $(1,1,-1,1,0)$ |
| 21 | $(1,1,-1,1,-1)$ |
| 22 | $(1,1,-1,0,1)$ |
| 23 | $(1,1,-1,0,0)$ |
| 24 | $(1,1,-1,0,-1)$ |
| 25 | $(1,1,-1,-1,1)$ |
| 26 | $(1,1,-1,-1,0)$ |
| 27 | $(1,1,-1,-1,-1)$ |
| 28 | $(1,0,1,1,1)$ |
| 29 | $(1,0,1,1,0)$ |
| 30 | $(1,0,1,1,-1)$ |
| 31 | $(1,0,1,0,1)$ |
| 32 | $(1,0,1,0,0)$ |
| 33 | $(1,0,1,0,-1)$ |
| 34 | $(1,0,1,-1,1)$ |
| 35 | $(1,0,1,-1,0)$ |
| 36 | $(1,0,1,-1,-1)$ |
| 37 | $(1,0,0,1,1)$ |
| 38 | $(1,0,0,1,0)$ |
| 39 | $(1,0,0,1,-1)$ |
| 40 | $(1,0,0,0,1)$ |
| 41 | $(1,0,0,0,0)$ |
| 42 | $(1,0,0,0,-1)$ |
| 43 | $(1,0,0,-1,1)$ |
| 44 | $(1,0,0,-1,0)$ |
| 45 | $(1,0,0,-1,-1)$ |
| 46 | $(1,0,-1,1,1)$ |
| 47 | $(1,0,-1,1,0)$ |
| 48 | $(1,0,-1,1,-1)$ |
| 49 | $(1,0,-1,0,1)$ |
| 50 | $(1,0,-1,0,0)$ |
| 51 | $(1,0,-1,0,-1)$ |
| 52 | $(1,0,-1,-1,1)$ |
| 53 | $(1,0,-1,-1,0)$ |
| 54 | $(1,0,-1,-1,-1)$ |
| 55 | $(1,-1,1,1,1)$ |
| 56 | $(1,-1,1,1,0)$ |
| 57 | $(1,-1,1,1,-1)$ |
| 58 | $(1,-1,1,0,1)$ |
| 59 | $(1,-1,1,0,0)$ |
| 60 | $(1,-1,1,0,-1)$ |
| 61 | $(1,-1,1,-1,1)$ |
| 62 | $(1,-1,1,-1,0)$ |
| 63 | $(1,-1,1,-1,-1)$ |
| 64 | $(1,-1,0,1,1)$ |
| 65 | $(1,-1,0,1,0)$ |
| 66 | $(1,-1,0,1,-1)$ |
| 67 | $(1,-1,0,0,1)$ |
| 68 | $(1,-1,0,0,0)$ |
| 69 | $(1,-1,0,0,-1)$ |
| 70 | $(1,-1,0,-1,1)$ |
| 71 | $(1,-1,0,-1,0)$ |
| 72 | $(1,-1,0,-1,-1)$ |
| 73 | $(1,-1,-1,1,1)$ |
| 74 | $(1,-1,-1,1,0)$ |
| 75 | $(1,-1,-1,1,-1)$ |
| 76 | $(1,-1,-1,0,1)$ |
| 77 | $(1,-1,-1,0,0)$ |
| 78 | $(1,-1,-1,0,-1)$ |
| 79 | $(1,-1,-1,-1,1)$ |
| 80 | $(1,-1,-1,-1,0)$ |
| 81 | $(1,-1,-1,-1,-1)$ |
| 82 | $(0,1,1,1,1)$ |
| 83 | $(0,1,1,1,0)$ |
| 84 | $(0,1,1,1,-1)$ |
| 85 | $(0,1,1,0,1)$ |
| 86 | $(0,1,1,0,0)$ |
| 87 | $(0,1,1,0,-1)$ |
| 88 | $(0,1,1,-1,1)$ |
| 89 | $(0,1,1,-1,0)$ |
| 90 | $(0,1,1,-1,-1)$ |
| 91 | $(0,1,0,1,1)$ |
| 92 | $(0,1,0,1,0)$ |
| 93 | $(0,1,0,1,-1)$ |
| 94 | $(0,1,0,0,1)$ |
| 95 | $(0,1,0,0,0)$ |
| 96 | $(0,1,0,0,-1)$ |
| 97 | $(0,1,0,-1,1)$ |
| 98 | $(0,1,0,-1,0)$ |
| 99 | $(0,1,0,-1,-1)$ |
| 100 | $(0,1,-1,1,1)$ |
| 101 | $(0,1,-1,1,0)$ |
| 102 | $(0,1,-1,1,-1)$ |
| 103 | $(0,1,-1,0,1)$ |
| 104 | $(0,1,-1,0,0)$ |
| 105 | $(0,1,-1,0,-1)$ |
| 106 | $(0,1,-1,-1,1)$ |
| 107 | $(0,1,-1,-1,0)$ |
| 108 | $(0,1,-1,-1,-1)$ |
| 109 | $(0,0,1,1,1)$ |
| 110 | $(0,0,1,1,0)$ |
| 111 | $(0,0,1,1,-1)$ |
| 112 | $(0,0,1,0,1)$ |
| 113 | $(0,0,1,0,0)$ |
| 114 | $(0,0,1,0,-1)$ |
| 115 | $(0,0,1,-1,1)$ |
| 116 | $(0,0,1,-1,0)$ |
| 117 | $(0,0,1,-1,-1)$ |
| 118 | $(0,0,0,1,1)$ |
| 119 | $(0,0,0,1,0)$ |
| 120 | $(0,0,0,1,-1)$ |
| 121 | $(0,0,0,0,1)$ |

## Solution of a specified system

Run the [Julia query](../../julia%20codes/query.jl) from the repository root. Pass the row numbers of the desired system after the problem name. Replace the indices in the command with any distinct indices from 1 through 121.

~~~sh
julia --startup-file=no "julia codes/query.jl" 5_tripotent 1 2 3
~~~

The output starts with the system number and its ordered indices. It gives every coefficient vector or every affine family and all restrictions on its parameters. The empty set means that no coefficient vector satisfies the conditions. The solver uses the rows above in their original coordinate order.

~~~julia
include("julia codes/query.jl")
ids = [1,2,3]
write_solution(stdout, "5_tripotent", ids)
f = row_solution("5_tripotent", ids)
~~~

For programmatic use, each column vector `d` in `f.rhs` gives the equation `f.R * c = d` with every coefficient nonzero. The pivot column numbers are `f.pivots`. An empty list of right-hand sides means that the solution set is empty.

## ZMC, NS and groups for specified systems

The number of a system belongs to ZMC if one column of all its rows is zero. It belongs to NS if the returned list of right-hand sides is empty. Pass a collection of systems to obtain both lists and the solutions grouped by the transformations in the paper.

~~~julia
batch = group_queries("5_tripotent", [[1],[2],[121],[1,2,3]])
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
