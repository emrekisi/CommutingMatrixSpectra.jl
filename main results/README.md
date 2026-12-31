# Main Results

This section contains the results for 14 problems concerning linear combinations of commuting diagonalizable matrices. Each problem has a separate file containing the numbered equations, computational statistics and the available solutions.

The first four problems correspond to Theorems 4–7 of [Kişi et al. (2021)](https://doi.org/10.1515/spma-2020-0138).

## How to read the results

Each row of joint eigenvalues gives an equation for the coefficients. The equations corresponding to the given matrices must hold simultaneously. We call such a collection of equations a system.

Different systems may have the same solution set. They may also have solution sets which can be obtained from one another by the transformations described below. We collect these systems in a group and give the solution set of one representative.

For example, in [Example 3.5](Cubicity%20of%20linear%20combinations%20of%202%20cubic%20matrices.md#example-35), the only admissible pair for system $494_{(2,3,4,5,6,7,8)}$ is $(1,1)$. The same pair is the unique solution of 94 other systems. These 95 systems form Group 52.

An asterisk indicates that every system in the group is overdetermined.

<details>
<summary>Notation in the catalogues</summary>

For a set $S$ of row indices, $F(S)$ denotes the set of admissible coefficient vectors. Each coefficient must be nonzero. A sign $\pm$ before a tuple applies to all its entries simultaneously.

When we specify a solution set by $B$ and $P$, the digits of $B$ give the positions of independent rows in the system and those of $P$ give the pivot columns. For example, `13` selects the first and third positions. Each word specifies the right-hand side for the rows in $B$. The corresponding values of the digits are given in the problem file. A list number $L$ refers to a set of such words.

</details>

## Problems and results

Let $N$ denote the number of one-row equations. The numbers of groups refer to feasible systems with no zero column.

| Problem | $N$ | Groups | Available results |
|---|---:|---:|---|
| [Two cubic matrices](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/main%20results/Cubicity%20of%20linear%20combinations%20of%202%20cubic%20matrices.md) | 9 | [45 generic](Cubicity%20of%20linear%20combinations%20of%202%20cubic%20matrices.md#generic-roots)<br>[59 in Example 3.5](Cubicity%20of%20linear%20combinations%20of%202%20cubic%20matrices.md#example-35) | Group representatives and [rank conditions for arbitrary roots](Cubicity%20of%20linear%20combinations%20of%202%20cubic%20matrices.md#arbitrary-roots) |
| [Two quadripotents](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/main%20results/Quadripotency%20of%20linear%20combinations%20of%202%20quadripotent%20matrices.md) | 5 | 4 | Complete catalogue |
| [Three tripotents](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/main%20results/Tripotency%20of%20linear%20combinations%20of%203%20tripotent%20matrices.md) | 13 | 47 | Complete catalogue |
| [Four involutions](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/main%20results/Tripotency%20of%20linear%20combinations%20of%204%20involutive%20matrices.md) | 8 | 14 | Complete catalogue for a tripotent target |
| [Three cubic matrices](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/main%20results/Cubicity%20of%20linear%20combinations%20of%203%20cubic%20matrices.md) | 27 | [3,438 generic](Cubicity%20of%20linear%20combinations%20of%203%20cubic%20matrices.md#generic-roots)<br>[6,011 in Example 3.12(a)](Cubicity%20of%20linear%20combinations%20of%203%20cubic%20matrices.md#example-312a)<br>[5,942 in Example 3.12(b)](Cubicity%20of%20linear%20combinations%20of%203%20cubic%20matrices.md#example-312b) | Group representatives and numerical catalogues |
| [Three quadratic matrices](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/main%20results/Quadraticity%20of%20linear%20combinations%20of%203%20quadratic%20matrices.md) | 8 | 98 | Generic roots |
| [Four quadratic matrices](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/main%20results/Quadraticity%20of%20linear%20combinations%20of%204%20quadratic%20matrices.md) | 16 | 2,612 | Generic roots |
| [Two tripotents](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/main%20results/Tripotency%20of%20linear%20combinations%20of%202%20tripotent%20matrices.md) | 4 | 5 | Complete catalogue |
| [Four tripotents](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/main%20results/Tripotency%20of%20linear%20combinations%20of%204%20tripotent%20matrices.md) | 40 | 3,005 | All group representatives and their solution sets |
| [Five tripotents](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/main%20results/Tripotency%20of%20linear%20combinations%20of%205%20tripotent%20matrices.md) | 121 | 4,972,981 | [Counts by system size](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/counts/five_tripotent.jl) and individual solutions |
| [Six tripotents](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/main%20results/Tripotency%20of%20linear%20combinations%20of%206%20tripotent%20matrices.md) | 364 | — | [Coefficient families](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/v1.0.0/backup/docs/affine_catalogue.md) and [isolated vectors](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/v1.0.0/backup/docs/tripotent_isolated.md) up to symmetry |
| [Three quadripotents](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/main%20results/Quadripotency%20of%20linear%20combinations%20of%203%20quadripotent%20matrices.md) | 21 | 98 | Complete catalogue |
| [Four quadripotents](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/main%20results/Quadripotency%20of%20linear%20combinations%20of%204%20quadripotent%20matrices.md) | 85 | 33,841 | Group tables and [system lookup](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/main%20results/Quadripotency%20of%20linear%20combinations%20of%204%20quadripotent%20matrices.md#find-a-system) |
| [Five quadripotents](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/main%20results/Quadripotency%20of%20linear%20combinations%20of%205%20quadripotent%20matrices.md) | 341 | — | [Coefficient families and isolated vectors up to symmetry](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/v1.0.0/backup/docs/quadripotent_catalogues.md) |

For six tripotents and five quadripotents, we have determined all positive-dimensional affine families and isolated coefficient vectors up to the symmetry described in [Section 3.5](../supplementary%20material/benchmark/README.md#coefficient-catalogues-without-grouping). The grouping of all feasible systems remains incomplete.

## Solving an individual system

The solution set of any specified system can be obtained using the [interactive solver](https://emrekisi.github.io/CommutingMatrixSpectra.jl/) or the [Julia implementation](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/README.md).

For example, consider equations 1, 5 and 13 of the three-tripotent problem. Run the following command from the `julia codes` directory.

~~~bash
julia query.jl 3_tripotent 1 5 13
~~~

The program returns the ten solutions of system $129_{(1,5,13)}$.

For four or five tripotents and for four quadripotents, [`group_queries`](../julia%20codes/query.jl) numbers the groups within the requested collection. For four quadripotents, [`lookup.jl`](../supplementary%20material/data/4_quadripotent/lookup.jl) also gives the global group number.

## Counting feasible systems

The numbers of feasible systems include systems with a zero column. Such systems may occur in intermediate intersections. For nonzero input matrices, only systems with no zero column enter the final groups.

<details>
<summary>Numbers of feasible systems and groups</summary>

| Inputs | All feasible systems | With no zero column | Groups |
|---|---:|---:|---:|
| Two tripotents | 12 | 10 | 5 |
| Three tripotents | 1,899 | 1,866 | 47 |
| Four tripotents | 279,192,024 | 279,184,496 | 3,005 |
| Five tripotents | 18,892,714,736,370,551,799,757 | 18,892,714,736,369,155,858,512 | 4,972,981 |
| Two quadripotents | 15 | 13 | 4 |
| Three quadripotents | 14,779 | 14,737 | 98 |
| Four quadripotents | 7,257,071,937 | 7,257,012,907 | 33,841 |

</details>

## System numbers

Each nonempty subset of the $N$ one-row equations determines a system. The $2^N-1$ systems are numbered first by the number of equations and then in lexicographic order of their row indices.

For example, $129_{(1,5,13)}$ denotes system 129 consisting of equations 1, 5 and 13.

Both the system number and the corresponding row indices can be obtained in Julia.

~~~julia
include("catalogue.jl")
using .SpectralCatalogue

system_number(13, (1, 5, 13))
# 129

equation_ids(13, 129)
# [1, 5, 13]
~~~

<details>
<summary>Formula for the system number</summary>

Let $1\leq i_1<\cdots<i_k\leq N$. Then

```math
\mathrm{ID}_N(i_1,\ldots,i_k)
=
\sum_{h=1}^{k}\binom Nh
-
\sum_{p=1}^{k}\binom{N-i_p}{k-p+1}.
```

For example,

```math
\mathrm{ID}_{13}(1,5,13)=377-220-28=129.
```

</details>

## ZMC and NS

| Set | Description |
|---|---|
| ZMC | Systems whose coefficient matrices have at least one zero column. |
| NS | Systems having no solution with all coefficients nonzero. |

These two sets may intersect. For example, in the three-tripotent problem, system $179_{(2,5,8)}$ belongs to both ZMC and NS.

## Groups and transformations

Each group is represented by its least-numbered system. The solution set of any other member is obtained by applying the corresponding transformation to the solution set of the representative.

For tripotent matrices and involutions, the entries of $\tau$ specify the order of the coefficients. A negative entry changes the sign of the corresponding coefficient. For quadripotent matrices, the factors are powers of $\omega$.

<details>
<summary>Example 1. Two tripotent matrices</summary>

In Group 2, the representative is $5_{(1,2)}$. For the member $10_{(3,4)}$, we have $\tau=(-2,1)$. Thus,

```math
(c_1,c_2)\longmapsto(-c_2,c_1).
```

In particular, the solution $(1,-2)$ of system 5 gives the solution $(2,1)$ of system 10.

</details>

<details>
<summary>Example 2. Three tripotent matrices</summary>

In Group 19, the representative is $127_{(1,5,11)}$. For the member $129_{(1,5,13)}$, the transformation $\tau=(1,3,2)$ gives

```math
(c_1,c_2,c_3)\longmapsto(c_1,c_3,c_2).
```

Hence, the solution $(1,1,-3)$ of system 127 gives the solution $(1,-3,1)$ of system 129.

</details>

<details>
<summary>Example 3. Quadripotent matrices</summary>

For quadripotent matrices, write $\tau=(p,e)$, where $p$ specifies a permutation $\pi$ and $e$ gives the exponents of $\omega=e^{2\pi i/3}$. Thus,

```math
\tau(c)_j=\omega^{e_j}c_{\pi(j)}.
```

For example, $\tau=(312,120)$ gives

```math
(\omega c_3,\omega^2c_1,c_2).
```

</details>

## Related resources

[Interactive Solver](https://emrekisi.github.io/CommutingMatrixSpectra.jl/) · [Julia Implementation](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/README.md) · [Literature Comparison](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/README.md) · [Computational Results](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/benchmark/README.md) · [Stopping levels](../supplementary%20material/benchmark/README.md#stopping-levels) · [Supplementary Material](../supplementary%20material/README.md)
