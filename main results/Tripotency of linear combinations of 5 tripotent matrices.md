# Tripotency of linear combinations of five commuting tripotent matrices

## Problem

Let $A_1,\ldots,A_5\in\mathbb C^{n\times n}$ be nonzero pairwise commuting tripotent matrices. We determine all $(c_1,\ldots,c_5)\in(\mathbb C^\times)^5$ for which $c_1A_1+\cdots+c_5A_5$ is tripotent. For this purpose, we take $`\Lambda_1=\cdots=\Lambda_5=\Gamma=\{1,0,-1\}`$.

## Results

The 18,892,714,736,369,155,858,512 feasible systems with no zero column form 4,972,981 groups. In 4,861,106 of these groups, every system is overdetermined.

The [counts by size](../supplementary%20material/data/5_tripotent/levels.tsv) include systems with a zero column in the `feasible` column. The [counting program](../supplementary%20material/counts/five_tripotent.jl) also gives the number of feasible systems with no zero column.

## Finding the solutions

Take rows 41, 95, 113, 119 and 121. They form the identity matrix of order 5. Thus, each $c_j$ belongs to $\Gamma$ and is nonzero.

Run the following command from the `julia codes` directory.

~~~sh
julia query.jl 5_tripotent 41 95 113 119 121
~~~

The program gives the $2^5=32$ solutions of system 183528342. They form the set $`\{1,-1\}^5`$.

[One-row equations](#one-row-equations) · [Groups](#groups) · [Statistics](#statistics) · [ZMC and NS](#zmc-and-ns) · [Julia implementation](#julia-implementation)

## One-row equations

Since $\Gamma=-\Gamma$, opposite rows yield the same condition on the coefficients. The zero row imposes no restriction. Of the 242 nonzero rows, we retain the 121 whose first nonzero entry is 1.

| $j$ | $r_j$ | Equation |
|---:|:---:|:---|
| 1 | $(1,1,1,1,1)$ | $c_1+c_2+c_3+c_4+c_5\in\Gamma$ |
| 2 | $(1,1,1,1,0)$ | $c_1+c_2+c_3+c_4\in\Gamma$ |
| 3 | $(1,1,1,1,-1)$ | $c_1+c_2+c_3+c_4-c_5\in\Gamma$ |
| 4 | $(1,1,1,0,1)$ | $c_1+c_2+c_3+c_5\in\Gamma$ |
| 5 | $(1,1,1,0,0)$ | $c_1+c_2+c_3\in\Gamma$ |
| 6 | $(1,1,1,0,-1)$ | $c_1+c_2+c_3-c_5\in\Gamma$ |
| 7 | $(1,1,1,-1,1)$ | $c_1+c_2+c_3-c_4+c_5\in\Gamma$ |
| 8 | $(1,1,1,-1,0)$ | $c_1+c_2+c_3-c_4\in\Gamma$ |
| 9 | $(1,1,1,-1,-1)$ | $c_1+c_2+c_3-c_4-c_5\in\Gamma$ |
| 10 | $(1,1,0,1,1)$ | $c_1+c_2+c_4+c_5\in\Gamma$ |
| 11 | $(1,1,0,1,0)$ | $c_1+c_2+c_4\in\Gamma$ |
| 12 | $(1,1,0,1,-1)$ | $c_1+c_2+c_4-c_5\in\Gamma$ |
| 13 | $(1,1,0,0,1)$ | $c_1+c_2+c_5\in\Gamma$ |
| 14 | $(1,1,0,0,0)$ | $c_1+c_2\in\Gamma$ |
| 15 | $(1,1,0,0,-1)$ | $c_1+c_2-c_5\in\Gamma$ |
| 16 | $(1,1,0,-1,1)$ | $c_1+c_2-c_4+c_5\in\Gamma$ |
| 17 | $(1,1,0,-1,0)$ | $c_1+c_2-c_4\in\Gamma$ |
| 18 | $(1,1,0,-1,-1)$ | $c_1+c_2-c_4-c_5\in\Gamma$ |
| 19 | $(1,1,-1,1,1)$ | $c_1+c_2-c_3+c_4+c_5\in\Gamma$ |
| 20 | $(1,1,-1,1,0)$ | $c_1+c_2-c_3+c_4\in\Gamma$ |
| 21 | $(1,1,-1,1,-1)$ | $c_1+c_2-c_3+c_4-c_5\in\Gamma$ |
| 22 | $(1,1,-1,0,1)$ | $c_1+c_2-c_3+c_5\in\Gamma$ |
| 23 | $(1,1,-1,0,0)$ | $c_1+c_2-c_3\in\Gamma$ |
| 24 | $(1,1,-1,0,-1)$ | $c_1+c_2-c_3-c_5\in\Gamma$ |
| 25 | $(1,1,-1,-1,1)$ | $c_1+c_2-c_3-c_4+c_5\in\Gamma$ |
| 26 | $(1,1,-1,-1,0)$ | $c_1+c_2-c_3-c_4\in\Gamma$ |
| 27 | $(1,1,-1,-1,-1)$ | $c_1+c_2-c_3-c_4-c_5\in\Gamma$ |
| 28 | $(1,0,1,1,1)$ | $c_1+c_3+c_4+c_5\in\Gamma$ |
| 29 | $(1,0,1,1,0)$ | $c_1+c_3+c_4\in\Gamma$ |
| 30 | $(1,0,1,1,-1)$ | $c_1+c_3+c_4-c_5\in\Gamma$ |
| 31 | $(1,0,1,0,1)$ | $c_1+c_3+c_5\in\Gamma$ |
| 32 | $(1,0,1,0,0)$ | $c_1+c_3\in\Gamma$ |
| 33 | $(1,0,1,0,-1)$ | $c_1+c_3-c_5\in\Gamma$ |
| 34 | $(1,0,1,-1,1)$ | $c_1+c_3-c_4+c_5\in\Gamma$ |
| 35 | $(1,0,1,-1,0)$ | $c_1+c_3-c_4\in\Gamma$ |
| 36 | $(1,0,1,-1,-1)$ | $c_1+c_3-c_4-c_5\in\Gamma$ |
| 37 | $(1,0,0,1,1)$ | $c_1+c_4+c_5\in\Gamma$ |
| 38 | $(1,0,0,1,0)$ | $c_1+c_4\in\Gamma$ |
| 39 | $(1,0,0,1,-1)$ | $c_1+c_4-c_5\in\Gamma$ |
| 40 | $(1,0,0,0,1)$ | $c_1+c_5\in\Gamma$ |
| 41 | $(1,0,0,0,0)$ | $c_1\in\Gamma$ |
| 42 | $(1,0,0,0,-1)$ | $c_1-c_5\in\Gamma$ |
| 43 | $(1,0,0,-1,1)$ | $c_1-c_4+c_5\in\Gamma$ |
| 44 | $(1,0,0,-1,0)$ | $c_1-c_4\in\Gamma$ |
| 45 | $(1,0,0,-1,-1)$ | $c_1-c_4-c_5\in\Gamma$ |
| 46 | $(1,0,-1,1,1)$ | $c_1-c_3+c_4+c_5\in\Gamma$ |
| 47 | $(1,0,-1,1,0)$ | $c_1-c_3+c_4\in\Gamma$ |
| 48 | $(1,0,-1,1,-1)$ | $c_1-c_3+c_4-c_5\in\Gamma$ |
| 49 | $(1,0,-1,0,1)$ | $c_1-c_3+c_5\in\Gamma$ |
| 50 | $(1,0,-1,0,0)$ | $c_1-c_3\in\Gamma$ |
| 51 | $(1,0,-1,0,-1)$ | $c_1-c_3-c_5\in\Gamma$ |
| 52 | $(1,0,-1,-1,1)$ | $c_1-c_3-c_4+c_5\in\Gamma$ |
| 53 | $(1,0,-1,-1,0)$ | $c_1-c_3-c_4\in\Gamma$ |
| 54 | $(1,0,-1,-1,-1)$ | $c_1-c_3-c_4-c_5\in\Gamma$ |
| 55 | $(1,-1,1,1,1)$ | $c_1-c_2+c_3+c_4+c_5\in\Gamma$ |
| 56 | $(1,-1,1,1,0)$ | $c_1-c_2+c_3+c_4\in\Gamma$ |
| 57 | $(1,-1,1,1,-1)$ | $c_1-c_2+c_3+c_4-c_5\in\Gamma$ |
| 58 | $(1,-1,1,0,1)$ | $c_1-c_2+c_3+c_5\in\Gamma$ |
| 59 | $(1,-1,1,0,0)$ | $c_1-c_2+c_3\in\Gamma$ |
| 60 | $(1,-1,1,0,-1)$ | $c_1-c_2+c_3-c_5\in\Gamma$ |
| 61 | $(1,-1,1,-1,1)$ | $c_1-c_2+c_3-c_4+c_5\in\Gamma$ |
| 62 | $(1,-1,1,-1,0)$ | $c_1-c_2+c_3-c_4\in\Gamma$ |
| 63 | $(1,-1,1,-1,-1)$ | $c_1-c_2+c_3-c_4-c_5\in\Gamma$ |
| 64 | $(1,-1,0,1,1)$ | $c_1-c_2+c_4+c_5\in\Gamma$ |
| 65 | $(1,-1,0,1,0)$ | $c_1-c_2+c_4\in\Gamma$ |
| 66 | $(1,-1,0,1,-1)$ | $c_1-c_2+c_4-c_5\in\Gamma$ |
| 67 | $(1,-1,0,0,1)$ | $c_1-c_2+c_5\in\Gamma$ |
| 68 | $(1,-1,0,0,0)$ | $c_1-c_2\in\Gamma$ |
| 69 | $(1,-1,0,0,-1)$ | $c_1-c_2-c_5\in\Gamma$ |
| 70 | $(1,-1,0,-1,1)$ | $c_1-c_2-c_4+c_5\in\Gamma$ |
| 71 | $(1,-1,0,-1,0)$ | $c_1-c_2-c_4\in\Gamma$ |
| 72 | $(1,-1,0,-1,-1)$ | $c_1-c_2-c_4-c_5\in\Gamma$ |
| 73 | $(1,-1,-1,1,1)$ | $c_1-c_2-c_3+c_4+c_5\in\Gamma$ |
| 74 | $(1,-1,-1,1,0)$ | $c_1-c_2-c_3+c_4\in\Gamma$ |
| 75 | $(1,-1,-1,1,-1)$ | $c_1-c_2-c_3+c_4-c_5\in\Gamma$ |
| 76 | $(1,-1,-1,0,1)$ | $c_1-c_2-c_3+c_5\in\Gamma$ |
| 77 | $(1,-1,-1,0,0)$ | $c_1-c_2-c_3\in\Gamma$ |
| 78 | $(1,-1,-1,0,-1)$ | $c_1-c_2-c_3-c_5\in\Gamma$ |
| 79 | $(1,-1,-1,-1,1)$ | $c_1-c_2-c_3-c_4+c_5\in\Gamma$ |
| 80 | $(1,-1,-1,-1,0)$ | $c_1-c_2-c_3-c_4\in\Gamma$ |
| 81 | $(1,-1,-1,-1,-1)$ | $c_1-c_2-c_3-c_4-c_5\in\Gamma$ |
| 82 | $(0,1,1,1,1)$ | $c_2+c_3+c_4+c_5\in\Gamma$ |
| 83 | $(0,1,1,1,0)$ | $c_2+c_3+c_4\in\Gamma$ |
| 84 | $(0,1,1,1,-1)$ | $c_2+c_3+c_4-c_5\in\Gamma$ |
| 85 | $(0,1,1,0,1)$ | $c_2+c_3+c_5\in\Gamma$ |
| 86 | $(0,1,1,0,0)$ | $c_2+c_3\in\Gamma$ |
| 87 | $(0,1,1,0,-1)$ | $c_2+c_3-c_5\in\Gamma$ |
| 88 | $(0,1,1,-1,1)$ | $c_2+c_3-c_4+c_5\in\Gamma$ |
| 89 | $(0,1,1,-1,0)$ | $c_2+c_3-c_4\in\Gamma$ |
| 90 | $(0,1,1,-1,-1)$ | $c_2+c_3-c_4-c_5\in\Gamma$ |
| 91 | $(0,1,0,1,1)$ | $c_2+c_4+c_5\in\Gamma$ |
| 92 | $(0,1,0,1,0)$ | $c_2+c_4\in\Gamma$ |
| 93 | $(0,1,0,1,-1)$ | $c_2+c_4-c_5\in\Gamma$ |
| 94 | $(0,1,0,0,1)$ | $c_2+c_5\in\Gamma$ |
| 95 | $(0,1,0,0,0)$ | $c_2\in\Gamma$ |
| 96 | $(0,1,0,0,-1)$ | $c_2-c_5\in\Gamma$ |
| 97 | $(0,1,0,-1,1)$ | $c_2-c_4+c_5\in\Gamma$ |
| 98 | $(0,1,0,-1,0)$ | $c_2-c_4\in\Gamma$ |
| 99 | $(0,1,0,-1,-1)$ | $c_2-c_4-c_5\in\Gamma$ |
| 100 | $(0,1,-1,1,1)$ | $c_2-c_3+c_4+c_5\in\Gamma$ |
| 101 | $(0,1,-1,1,0)$ | $c_2-c_3+c_4\in\Gamma$ |
| 102 | $(0,1,-1,1,-1)$ | $c_2-c_3+c_4-c_5\in\Gamma$ |
| 103 | $(0,1,-1,0,1)$ | $c_2-c_3+c_5\in\Gamma$ |
| 104 | $(0,1,-1,0,0)$ | $c_2-c_3\in\Gamma$ |
| 105 | $(0,1,-1,0,-1)$ | $c_2-c_3-c_5\in\Gamma$ |
| 106 | $(0,1,-1,-1,1)$ | $c_2-c_3-c_4+c_5\in\Gamma$ |
| 107 | $(0,1,-1,-1,0)$ | $c_2-c_3-c_4\in\Gamma$ |
| 108 | $(0,1,-1,-1,-1)$ | $c_2-c_3-c_4-c_5\in\Gamma$ |
| 109 | $(0,0,1,1,1)$ | $c_3+c_4+c_5\in\Gamma$ |
| 110 | $(0,0,1,1,0)$ | $c_3+c_4\in\Gamma$ |
| 111 | $(0,0,1,1,-1)$ | $c_3+c_4-c_5\in\Gamma$ |
| 112 | $(0,0,1,0,1)$ | $c_3+c_5\in\Gamma$ |
| 113 | $(0,0,1,0,0)$ | $c_3\in\Gamma$ |
| 114 | $(0,0,1,0,-1)$ | $c_3-c_5\in\Gamma$ |
| 115 | $(0,0,1,-1,1)$ | $c_3-c_4+c_5\in\Gamma$ |
| 116 | $(0,0,1,-1,0)$ | $c_3-c_4\in\Gamma$ |
| 117 | $(0,0,1,-1,-1)$ | $c_3-c_4-c_5\in\Gamma$ |
| 118 | $(0,0,0,1,1)$ | $c_4+c_5\in\Gamma$ |
| 119 | $(0,0,0,1,0)$ | $c_4\in\Gamma$ |
| 120 | $(0,0,0,1,-1)$ | $c_4-c_5\in\Gamma$ |
| 121 | $(0,0,0,0,1)$ | $c_5\in\Gamma$ |

Let $S$ be the set of indices $j$ for which $r_j$ or $-r_j$ belongs to the joint support. The required condition holds if and only if the equations indexed by $S$ hold simultaneously. We denote the set of admissible coefficient vectors by $F(S)$.

## Groups

For example, in Group 1, changing the sign of the last coefficient takes the solutions of system 1 to those of system 3.

Of the 4,972,981 groups, 4,861,106 consist entirely of overdetermined systems. A further 7,282 groups contain both overdetermined systems and systems with at most five equations. The largest system in each group has as many equations as there are rows in the closure of its representative.

The Julia query gives the solution set of each specified system. The group numbers returned by `group_queries` refer to the requested collection. The following group is given in full. The problem identifier is `5_tripotent`.

### Group 1

**Representative** $1_{(1)}$

```math
F(\{1\})=\left\{\left(b-(t_2+\cdots+t_5),t_2,\ldots,t_5\right)\mid b\in\Gamma,\ t_j\in\mathbb C^\times\ (2\le j\le 5),\ (t_2+\cdots+t_5)\ne b\right\}.
```

| Member | $\tau$ |
|:---|:---:|
| $3_{(3)}$ | $(1,2,3,4,-5)$ |
| $7_{(7)}$ | $(1,2,3,-4,5)$ |
| $9_{(9)}$ | $(1,2,3,-4,-5)$ |
| $19_{(19)}$ | $(1,2,-3,4,5)$ |
| $21_{(21)}$ | $(1,2,-3,4,-5)$ |
| $25_{(25)}$ | $(1,2,-3,-4,5)$ |
| $27_{(27)}$ | $(1,2,-3,-4,-5)$ |
| $55_{(55)}$ | $(1,-2,3,4,5)$ |
| $57_{(57)}$ | $(1,-2,3,4,-5)$ |
| $61_{(61)}$ | $(1,-2,3,-4,5)$ |
| $63_{(63)}$ | $(1,-2,3,-4,-5)$ |
| $73_{(73)}$ | $(1,-2,-3,4,5)$ |
| $75_{(75)}$ | $(1,-2,-3,4,-5)$ |
| $79_{(79)}$ | $(1,-2,-3,-4,5)$ |
| $81_{(81)}$ | $(1,-2,-3,-4,-5)$ |

## Statistics

<details>
<summary>System counts and group statistics</summary>

| Quantity | Count |
| :--- | ---: |
| One-row equations | 121 |
| All systems | $2^{121}-1$ |
| Systems requiring RREF in Algorithm 1 | 207,583,365 |
| Intersections | At least 18,892,714,736,371,005,277,806 |
| Feasible systems | 18,892,714,736,370,551,799,757 |
| Feasible systems with no zero column | 18,892,714,736,369,155,858,512 |
| Groups | 4,972,981 |
| Groups consisting entirely of overdetermined systems | 4,861,106 (97.75%) |
| Groups containing at least one overdetermined system | 4,868,388 (97.90%) |

Both percentages refer to all groups. The last count includes the preceding one.

The [separate counting program](../supplementary%20material/counts/five_tripotent.jl) produces the [counts by size](../supplementary%20material/data/5_tripotent/levels.tsv). For $j$ tripotents let $f_j$ count all feasible systems, including those with a zero column. Requiring a specified set of $5-j$ columns to vanish leaves the $j$-input problem. By inclusion and exclusion, the count for nonzero inputs in Section 3.3 is $f_5-5f_4+10f_3-10f_2+5f_1$, where $f_1=1$. See the [counts for smaller problems](README.md#counting-feasible-systems).

For systems with fewer than five rows, we solve one system in each orbit under signed permutations. For $k\geq 5$, we fix five rows and count the feasible $k$-row systems containing them. On summing over all choices of the five rows, we count each such system $\binom{k}{5}$ times. For feasible systems with no zero column, we count the orbits of their closures under signed permutations. By Theorem 2.5, each such orbit corresponds to precisely one group.

In Algorithm 1, the number of systems requiring RREF is $\sum_{k=1}^5\binom{121}{k}$. Of the 3,506,800,534 six-row systems requiring an intersection, 2,849,978,670 are feasible and 656,821,864 are infeasible. Adding the number of feasible systems with seven or more rows to 3,506,800,534 gives the lower bound in the table. The exact number of intersections has not been determined.

</details>

## ZMC and NS

<details>
<summary>Systems with a zero column and systems with no admissible solution</summary>

See the [definitions of ZMC and NS](README.md#zmc-and-ns). The two sets may intersect.

### ZMC

The system indexed by $S$ has a zero column if and only if some coordinate vanishes in every row $r_j$ with $j\in S$. Such a system cannot represent nonzero input matrices.

### NS

A system belongs to $\mathrm{NS}$ if and only if $F(S)=\varnothing$. There are $`2\,658\,455\,991\,569\,812\,853\,092\,877\,750\,008\,889\,394`$ such systems. The Julia query returns the empty set for each such system.

</details>

## Julia implementation

[query.jl](../julia%20codes/query.jl)

[Main Results](README.md) · [Julia Implementation](../julia%20codes/README.md) · [Interactive Solver](https://emrekisi.github.io/CommutingMatrixSpectra.jl/)
