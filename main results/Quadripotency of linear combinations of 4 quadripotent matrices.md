# Quadripotency for four commuting quadripotents

[Complete catalogue](#complete-catalogue) · [Find a system](#find-a-system) · [Group counts](#groups-by-minimum-number-of-rows) · [Systems by size](#feasible-systems-by-size) · [Row indices](#one-row-equations) · [Three quadripotents](Quadripotency%20of%20linear%20combinations%20of%203%20quadripotent%20matrices.md) · [Main results](README.md)

Let $A_1,\ldots,A_4$ be nonzero pairwise commuting quadripotent matrices. We determine all $c\in(\mathbb C^\times)^4$ for which $\sum_{i=1}^4c_i A_i$ is quadripotent. The 85 row representatives give $2^{85}-1$ possible systems. The [numbering convention](README.md#system-numbers) orders systems by size and then by their row indices. Algorithm 2 gives the groups and the number of systems of each size in every group. The [counts by size](../julia%20codes/benchmark/workload.tsv) include systems with a zero column.

## Groups by minimum number of rows

Of the **7,257,071,937 feasible systems**, 59,030 have a zero column. For nonzero input matrices the remaining **7,257,012,907 systems form 33,841 groups**. Exactly **30,351 groups (89.69%)** consist entirely of overdetermined systems.

For a group $G$, let $k_{\min}(G)$ be the least number of rows in any of its systems. The group contains only overdetermined systems if and only if $k_{\min}(G)>4$. The row count refers to the system after reduction by the cube roots of unity.

| Minimum rows | Group numbers | Groups | All systems overdetermined |
|---:|---:|---:|:---:|
| 1 | 1 | 1 | No |
| 2 | 2–16 | 15 | No |
| 3 | 17–230 | 214 | No |
| 4 | 231–3490 | 3,260 | No |
| 5 | 3491–20246 | 16,756 | Yes |
| 6 | 20247–32701 | 12,455 | Yes |
| 7 | 32702–33811 | 1,110 | Yes |
| 8 | 33812–33841 | 30 | Yes |
| **Total** | | **33,841** | **30,351 groups** |

## Feasible systems by size

The last column counts each feasible system with no zero column once. Of these, 7,254,944,181 have more than 4 rows. A system of this size can belong to a group that also contains smaller systems.

| Rows | All feasible | With a zero column | With no zero column |
|---:|---:|---:|---:|
| 1 | 85 | 58 | 27 |
| 2 | 3,570 | 780 | 2,790 |
| 3 | 98,710 | 5,200 | 93,510 |
| 4 | 1,988,383 | 15,984 | 1,972,399 |
| 5 | 19,801,206 | 19,332 | 19,781,874 |
| 6 | 98,321,985 | 11,952 | 98,310,033 |
| 7 | 275,308,002 | 4,608 | 275,303,394 |
| 8 | 538,191,945 | 1,008 | 538,190,937 |
| 9 | 832,189,140 | 108 | 832,189,032 |
| 10 | 1,069,805,610 | 0 | 1,069,805,610 |
| 11 | 1,167,954,228 | 0 | 1,167,954,228 |
| 12 | 1,093,340,619 | 0 | 1,093,340,619 |
| 13 | 881,055,819 | 0 | 881,055,819 |
| 14 | 611,321,850 | 0 | 611,321,850 |
| 15 | 364,138,452 | 0 | 364,138,452 |
| 16 | 185,052,681 | 0 | 185,052,681 |
| 17 | 79,452,900 | 0 | 79,452,900 |
| 18 | 28,420,740 | 0 | 28,420,740 |
| 19 | 8,306,550 | 0 | 8,306,550 |
| 20 | 1,929,987 | 0 | 1,929,987 |
| 21 | 342,360 | 0 | 342,360 |
| 22 | 43,470 | 0 | 43,470 |
| 23 | 3,510 | 0 | 3,510 |
| 24 | 135 | 0 | 135 |
| **Total** | **7,257,071,937** | **59,030** | **7,257,012,907** |

No system with more than 24 rows is feasible.

## Complete catalogue

The nine tab-separated files give one record for each of the 33,841 groups, in increasing order of the smallest system number in the group. Read row lists and right-hand sides as text to retain leading zeros.

| Group numbers | Minimum rows | Data |
|---:|---:|---|
| 1–1900 | 1, 2, 3, 4 | [groups_00001_01900.tsv](../julia%20codes/catalogues/4_quadripotent/groups/groups_00001_01900.tsv) |
| 1901–3490 | 4 | [groups_01901_03490.tsv](../julia%20codes/catalogues/4_quadripotent/groups/groups_01901_03490.tsv) |
| 3491–7500 | 5 | [groups_03491_07500.tsv](../julia%20codes/catalogues/4_quadripotent/groups/groups_03491_07500.tsv) |
| 7501–11750 | 5 | [groups_07501_11750.tsv](../julia%20codes/catalogues/4_quadripotent/groups/groups_07501_11750.tsv) |
| 11751–16000 | 5 | [groups_11751_16000.tsv](../julia%20codes/catalogues/4_quadripotent/groups/groups_11751_16000.tsv) |
| 16001–20246 | 5 | [groups_16001_20246.tsv](../julia%20codes/catalogues/4_quadripotent/groups/groups_16001_20246.tsv) |
| 20247–25000 | 6 | [groups_20247_25000.tsv](../julia%20codes/catalogues/4_quadripotent/groups/groups_20247_25000.tsv) |
| 25001–29500 | 6 | [groups_25001_29500.tsv](../julia%20codes/catalogues/4_quadripotent/groups/groups_25001_29500.tsv) |
| 29501–33841 | 6, 7, 8 | [groups_29501_33841.tsv](../julia%20codes/catalogues/4_quadripotent/groups/groups_29501_33841.tsv) |

| Field | Meaning |
|---|---|
| `group` | Global group number |
| `representative`, `rows` | Smallest system number in the group and the ordered row indices of this system $H$ |
| `k_min`, `members` | Minimum system size and number of systems in the group |
| `closure` | Indices of all rows satisfied by every admissible solution of $H$ |
| `orbit` | Number of distinct closures in the group |
| `per_k` | Numbers of systems in the group with 1, 2, … rows, including all closures in its orbit |
| `B`, `P` | Positions of independent rows in `rows` and indices of pivot columns |
| `words` | Right-hand sides for these independent rows, up to a common cube root of unity |

### Coefficient sets

Let $A_H$ be the matrix of the representative. Read the digits of $B$ and $P$ separately, so that `124` selects positions 1, 2 and 4. Let $J$ list the remaining columns in increasing order. Put $D=\{0,1,\omega,\omega^2\}$ and $U=\{1,\omega,\omega^2\}$, where $\omega=e^{2\pi i/3}$.

Each space-separated word gives a column $b$ in the order of $B$. Its digits `0`, `1`, `2` and `3` denote $0,1,\omega$ and $\omega^2$, respectively. For every listed word and each $u\in U$, take

$$
c_J=t,\qquad c_P=\big((A_H)_{B,P}\big)^{-1}\big(ub-(A_H)_{B,J}t\big).
$$

Allow all complex parameters for which **every entry of $c$ is nonzero**. If $J$ is empty the word gives individual vectors. The zero word, when present, has just one distinct multiple. The union of these sets is the full solution set of $H$.

For example, group 1 has representative 1 and words `0 1`. They give the four possible values of $c_1+\omega(c_2+c_3+c_4)$.

### A group with 24-row systems

[Group 4029](../julia%20codes/catalogues/4_quadripotent/groups/groups_03491_07500.tsv) has representative 2135528 with rows 1, 2, 5, 32 and 60. Its only word is `1232`. The solutions of the representative are

$$
u(-1,-1,-\omega,\omega^2),\qquad u\in U.
$$

This group contains 1,733,398,596 systems, of which 108 have 24 rows. System 536911137099194819346 consists of all the rows in the closure of the representative and has precisely the same solutions.

## Find a system

Run [lookup.jl](../julia%20codes/catalogues/4_quadripotent/lookup.jl) from a checkout of the repository with the nine data files and the [Julia solver](../julia%20codes/query.jl) in their original directories. The following calls select a system by number, the corresponding representative by row indices, and the group with all its distinct closures.

~~~sh
julia "julia codes/catalogues/4_quadripotent/lookup.jl" system 536911137099194819346
julia "julia codes/catalogues/4_quadripotent/lookup.jl" rows 1 2 5 32 60
julia "julia codes/catalogues/4_quadripotent/lookup.jl" group 4029 --orbit
~~~

For each feasible system with no zero column, the query reports the group, representative, closure, counts by size, transformation and exact solution set. If the output gives a permutation $\pi$ and exponents $e_j$, the solutions are obtained from those of the representative by

$$
\tau(c)_j=\omega^{e_j}c_{\pi(j)},\qquad j=1,\ldots,4.
$$

The option `--orbit` gives one such transformation for each distinct closure. The query also identifies systems with a zero column (ZMC) and systems with no admissible solution (NS).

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

Run the [Julia query](../julia%20codes/query.jl) from the repository root. Pass the row numbers of the desired system after the problem name. Replace the indices in the command with any distinct indices from 1 through 85.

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

The first member of each group has the lowest system number in that group within the request. Apply $\tau(c)_j=u_jc_{\pi(j)}$ with the printed permutation and multipliers to its solution. The numbers returned by `group_queries` refer to this request. Use [lookup.jl](../julia%20codes/catalogues/4_quadripotent/lookup.jl) for the global group number, the smallest representative in the full catalogue and the corresponding transformation.
