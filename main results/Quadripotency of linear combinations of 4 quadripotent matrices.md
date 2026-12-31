# Quadripotency of linear combinations of four commuting quadripotent matrices

## Problem

Let $A_1,\ldots,A_4\in\mathbb C^{n\times n}$ be nonzero pairwise commuting quadripotent matrices. We determine all $(c_1,\ldots,c_4)\in(\mathbb C^\times)^4$ for which $c_1A_1+\cdots+c_4A_4$ is quadripotent. For this purpose, we take $`\Lambda_1=\cdots=\Lambda_4=\Gamma=\{\omega,\omega^2,1,0\}`$, where $\omega=e^{2\pi i/3}$.

## Results

The 7,257,012,907 feasible systems with no zero column form 33,841 groups. The [group tables](#complete-catalogue) give a representative and its solution set for each group.

## Finding the solutions

### Find a system

To find the group containing the system with rows 1, 2, 5, 32 and 60, run the following command from the repository root.

~~~sh
julia "supplementary material/data/4_quadripotent/lookup.jl" rows 1 2 5 32 60
~~~

System $2135528_{(1,2,5,32,60)}$ is the representative of [Group 4029](#group-4029). Its three solutions are $u(-1,-1,-\omega,\omega^2)$, where $u=1,\omega,\omega^2$.

The lookup accepts a system number or a list of row indices. For each feasible system with no zero column, it gives the global group number, representative, closure, transformation and solution set. The system with all 24 rows in its closure belongs to the same group.

The Julia query also gives the solution set of a specified system. The group numbers returned by `group_queries` refer only to the requested collection.

[Complete catalogue](#complete-catalogue) · [One-row equations](#one-row-equations) · [Groups](#groups) · [Statistics](#statistics) · [ZMC and NS](#zmc-and-ns) · [Julia implementation](#julia-implementation)

## One-row equations

Put $`U=\{1,\omega,\omega^2\}`$. Since $u\Gamma=\Gamma$ for every $u\in U$, the rows $r,\omega r,\omega^2r$ yield the same condition on the coefficients. The zero row imposes no restriction. We take the 85 rows whose first nonzero entry is 1 as representatives.

| $j$ | $r_j$ | Equation |
|---:|:---:|:---|
| 1 | $(1,\omega,\omega,\omega)$ | $c_1+\omega c_2+\omega c_3+\omega c_4\in\Gamma$ |
| 2 | $(1,\omega,\omega,\omega^2)$ | $c_1+\omega c_2+\omega c_3+\omega^2c_4\in\Gamma$ |
| 3 | $(1,\omega,\omega,1)$ | $c_1+\omega c_2+\omega c_3+c_4\in\Gamma$ |
| 4 | $(1,\omega,\omega,0)$ | $c_1+\omega c_2+\omega c_3\in\Gamma$ |
| 5 | $(1,\omega,\omega^2,\omega)$ | $c_1+\omega c_2+\omega^2c_3+\omega c_4\in\Gamma$ |
| 6 | $(1,\omega,\omega^2,\omega^2)$ | $c_1+\omega c_2+\omega^2c_3+\omega^2c_4\in\Gamma$ |
| 7 | $(1,\omega,\omega^2,1)$ | $c_1+\omega c_2+\omega^2c_3+c_4\in\Gamma$ |
| 8 | $(1,\omega,\omega^2,0)$ | $c_1+\omega c_2+\omega^2c_3\in\Gamma$ |
| 9 | $(1,\omega,1,\omega)$ | $c_1+\omega c_2+c_3+\omega c_4\in\Gamma$ |
| 10 | $(1,\omega,1,\omega^2)$ | $c_1+\omega c_2+c_3+\omega^2c_4\in\Gamma$ |
| 11 | $(1,\omega,1,1)$ | $c_1+\omega c_2+c_3+c_4\in\Gamma$ |
| 12 | $(1,\omega,1,0)$ | $c_1+\omega c_2+c_3\in\Gamma$ |
| 13 | $(1,\omega,0,\omega)$ | $c_1+\omega c_2+\omega c_4\in\Gamma$ |
| 14 | $(1,\omega,0,\omega^2)$ | $c_1+\omega c_2+\omega^2c_4\in\Gamma$ |
| 15 | $(1,\omega,0,1)$ | $c_1+\omega c_2+c_4\in\Gamma$ |
| 16 | $(1,\omega,0,0)$ | $c_1+\omega c_2\in\Gamma$ |
| 17 | $(1,\omega^2,\omega,\omega)$ | $c_1+\omega^2c_2+\omega c_3+\omega c_4\in\Gamma$ |
| 18 | $(1,\omega^2,\omega,\omega^2)$ | $c_1+\omega^2c_2+\omega c_3+\omega^2c_4\in\Gamma$ |
| 19 | $(1,\omega^2,\omega,1)$ | $c_1+\omega^2c_2+\omega c_3+c_4\in\Gamma$ |
| 20 | $(1,\omega^2,\omega,0)$ | $c_1+\omega^2c_2+\omega c_3\in\Gamma$ |
| 21 | $(1,\omega^2,\omega^2,\omega)$ | $c_1+\omega^2c_2+\omega^2c_3+\omega c_4\in\Gamma$ |
| 22 | $(1,\omega^2,\omega^2,\omega^2)$ | $c_1+\omega^2c_2+\omega^2c_3+\omega^2c_4\in\Gamma$ |
| 23 | $(1,\omega^2,\omega^2,1)$ | $c_1+\omega^2c_2+\omega^2c_3+c_4\in\Gamma$ |
| 24 | $(1,\omega^2,\omega^2,0)$ | $c_1+\omega^2c_2+\omega^2c_3\in\Gamma$ |
| 25 | $(1,\omega^2,1,\omega)$ | $c_1+\omega^2c_2+c_3+\omega c_4\in\Gamma$ |
| 26 | $(1,\omega^2,1,\omega^2)$ | $c_1+\omega^2c_2+c_3+\omega^2c_4\in\Gamma$ |
| 27 | $(1,\omega^2,1,1)$ | $c_1+\omega^2c_2+c_3+c_4\in\Gamma$ |
| 28 | $(1,\omega^2,1,0)$ | $c_1+\omega^2c_2+c_3\in\Gamma$ |
| 29 | $(1,\omega^2,0,\omega)$ | $c_1+\omega^2c_2+\omega c_4\in\Gamma$ |
| 30 | $(1,\omega^2,0,\omega^2)$ | $c_1+\omega^2c_2+\omega^2c_4\in\Gamma$ |
| 31 | $(1,\omega^2,0,1)$ | $c_1+\omega^2c_2+c_4\in\Gamma$ |
| 32 | $(1,\omega^2,0,0)$ | $c_1+\omega^2c_2\in\Gamma$ |
| 33 | $(1,1,\omega,\omega)$ | $c_1+c_2+\omega c_3+\omega c_4\in\Gamma$ |
| 34 | $(1,1,\omega,\omega^2)$ | $c_1+c_2+\omega c_3+\omega^2c_4\in\Gamma$ |
| 35 | $(1,1,\omega,1)$ | $c_1+c_2+\omega c_3+c_4\in\Gamma$ |
| 36 | $(1,1,\omega,0)$ | $c_1+c_2+\omega c_3\in\Gamma$ |
| 37 | $(1,1,\omega^2,\omega)$ | $c_1+c_2+\omega^2c_3+\omega c_4\in\Gamma$ |
| 38 | $(1,1,\omega^2,\omega^2)$ | $c_1+c_2+\omega^2c_3+\omega^2c_4\in\Gamma$ |
| 39 | $(1,1,\omega^2,1)$ | $c_1+c_2+\omega^2c_3+c_4\in\Gamma$ |
| 40 | $(1,1,\omega^2,0)$ | $c_1+c_2+\omega^2c_3\in\Gamma$ |
| 41 | $(1,1,1,\omega)$ | $c_1+c_2+c_3+\omega c_4\in\Gamma$ |
| 42 | $(1,1,1,\omega^2)$ | $c_1+c_2+c_3+\omega^2c_4\in\Gamma$ |
| 43 | $(1,1,1,1)$ | $c_1+c_2+c_3+c_4\in\Gamma$ |
| 44 | $(1,1,1,0)$ | $c_1+c_2+c_3\in\Gamma$ |
| 45 | $(1,1,0,\omega)$ | $c_1+c_2+\omega c_4\in\Gamma$ |
| 46 | $(1,1,0,\omega^2)$ | $c_1+c_2+\omega^2c_4\in\Gamma$ |
| 47 | $(1,1,0,1)$ | $c_1+c_2+c_4\in\Gamma$ |
| 48 | $(1,1,0,0)$ | $c_1+c_2\in\Gamma$ |
| 49 | $(1,0,\omega,\omega)$ | $c_1+\omega c_3+\omega c_4\in\Gamma$ |
| 50 | $(1,0,\omega,\omega^2)$ | $c_1+\omega c_3+\omega^2c_4\in\Gamma$ |
| 51 | $(1,0,\omega,1)$ | $c_1+\omega c_3+c_4\in\Gamma$ |
| 52 | $(1,0,\omega,0)$ | $c_1+\omega c_3\in\Gamma$ |
| 53 | $(1,0,\omega^2,\omega)$ | $c_1+\omega^2c_3+\omega c_4\in\Gamma$ |
| 54 | $(1,0,\omega^2,\omega^2)$ | $c_1+\omega^2c_3+\omega^2c_4\in\Gamma$ |
| 55 | $(1,0,\omega^2,1)$ | $c_1+\omega^2c_3+c_4\in\Gamma$ |
| 56 | $(1,0,\omega^2,0)$ | $c_1+\omega^2c_3\in\Gamma$ |
| 57 | $(1,0,1,\omega)$ | $c_1+c_3+\omega c_4\in\Gamma$ |
| 58 | $(1,0,1,\omega^2)$ | $c_1+c_3+\omega^2c_4\in\Gamma$ |
| 59 | $(1,0,1,1)$ | $c_1+c_3+c_4\in\Gamma$ |
| 60 | $(1,0,1,0)$ | $c_1+c_3\in\Gamma$ |
| 61 | $(1,0,0,\omega)$ | $c_1+\omega c_4\in\Gamma$ |
| 62 | $(1,0,0,\omega^2)$ | $c_1+\omega^2c_4\in\Gamma$ |
| 63 | $(1,0,0,1)$ | $c_1+c_4\in\Gamma$ |
| 64 | $(1,0,0,0)$ | $c_1\in\Gamma$ |
| 65 | $(0,1,\omega,\omega)$ | $c_2+\omega c_3+\omega c_4\in\Gamma$ |
| 66 | $(0,1,\omega,\omega^2)$ | $c_2+\omega c_3+\omega^2c_4\in\Gamma$ |
| 67 | $(0,1,\omega,1)$ | $c_2+\omega c_3+c_4\in\Gamma$ |
| 68 | $(0,1,\omega,0)$ | $c_2+\omega c_3\in\Gamma$ |
| 69 | $(0,1,\omega^2,\omega)$ | $c_2+\omega^2c_3+\omega c_4\in\Gamma$ |
| 70 | $(0,1,\omega^2,\omega^2)$ | $c_2+\omega^2c_3+\omega^2c_4\in\Gamma$ |
| 71 | $(0,1,\omega^2,1)$ | $c_2+\omega^2c_3+c_4\in\Gamma$ |
| 72 | $(0,1,\omega^2,0)$ | $c_2+\omega^2c_3\in\Gamma$ |
| 73 | $(0,1,1,\omega)$ | $c_2+c_3+\omega c_4\in\Gamma$ |
| 74 | $(0,1,1,\omega^2)$ | $c_2+c_3+\omega^2c_4\in\Gamma$ |
| 75 | $(0,1,1,1)$ | $c_2+c_3+c_4\in\Gamma$ |
| 76 | $(0,1,1,0)$ | $c_2+c_3\in\Gamma$ |
| 77 | $(0,1,0,\omega)$ | $c_2+\omega c_4\in\Gamma$ |
| 78 | $(0,1,0,\omega^2)$ | $c_2+\omega^2c_4\in\Gamma$ |
| 79 | $(0,1,0,1)$ | $c_2+c_4\in\Gamma$ |
| 80 | $(0,1,0,0)$ | $c_2\in\Gamma$ |
| 81 | $(0,0,1,\omega)$ | $c_3+\omega c_4\in\Gamma$ |
| 82 | $(0,0,1,\omega^2)$ | $c_3+\omega^2c_4\in\Gamma$ |
| 83 | $(0,0,1,1)$ | $c_3+c_4\in\Gamma$ |
| 84 | $(0,0,1,0)$ | $c_3\in\Gamma$ |
| 85 | $(0,0,0,1)$ | $c_4\in\Gamma$ |

Let $S$ be the set of indices $j$ for which $ur_j$ belongs to the joint support for some $u\in U$. The required condition holds if and only if the equations indexed by $S$ hold simultaneously. We denote the set of admissible coefficient vectors by $F(S)$.

## Groups

For instance, the word `1` in Group 1 gives the right-hand sides $1,\omega,\omega^2$. The word `0` gives the remaining right-hand side.

The 7,257,012,907 feasible systems with no zero column form 33,841 groups. An asterisk marks a range in which every group consists entirely of overdetermined systems.

<details>
<summary>Groups by minimum number of rows</summary>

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

</details>

<details>
<summary>Feasible systems by size</summary>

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

</details>

### Complete catalogue

The nine tab-separated files give one record for each of the 33,841 groups, in increasing order of the smallest system number in the group. Read row lists and right-hand sides as text to retain leading zeros.

| Group numbers | Minimum rows | Data |
|---:|---:|---|
| 1–1900 | 1, 2, 3, 4 | [groups_00001_01900.tsv](../supplementary%20material/data/4_quadripotent/groups/groups_00001_01900.tsv) |
| 1901–3490 | 4 | [groups_01901_03490.tsv](../supplementary%20material/data/4_quadripotent/groups/groups_01901_03490.tsv) |
| 3491–7500\* | 5 | [groups_03491_07500.tsv](../supplementary%20material/data/4_quadripotent/groups/groups_03491_07500.tsv) |
| 7501–11750\* | 5 | [groups_07501_11750.tsv](../supplementary%20material/data/4_quadripotent/groups/groups_07501_11750.tsv) |
| 11751–16000\* | 5 | [groups_11751_16000.tsv](../supplementary%20material/data/4_quadripotent/groups/groups_11751_16000.tsv) |
| 16001–20246\* | 5 | [groups_16001_20246.tsv](../supplementary%20material/data/4_quadripotent/groups/groups_16001_20246.tsv) |
| 20247–25000\* | 6 | [groups_20247_25000.tsv](../supplementary%20material/data/4_quadripotent/groups/groups_20247_25000.tsv) |
| 25001–29500\* | 6 | [groups_25001_29500.tsv](../supplementary%20material/data/4_quadripotent/groups/groups_25001_29500.tsv) |
| 29501–33841\* | 6, 7, 8 | [groups_29501_33841.tsv](../supplementary%20material/data/4_quadripotent/groups/groups_29501_33841.tsv) |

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

### Solution sets

Let $A_H$ be the matrix of the representative. Read the digits of $B$ and $P$ separately, so that `124` selects positions 1, 2 and 4. Let $J$ list the remaining columns in increasing order. Put $`D=\{0,1,\omega,\omega^2\}`$ and $`U=\{1,\omega,\omega^2\}`$, where $\omega=e^{2\pi i/3}$.

Each space-separated word gives a column $b$ in the order of $B$. Its digits `0`, `1`, `2` and `3` denote $0,1,\omega$ and $\omega^2$, respectively. For every listed word and each $u\in U$, take

```math
c_J=t,\qquad c_P=\big((A_H)_{B,P}\big)^{-1}\big(ub-(A_H)_{B,J}t\big).
```

Allow all complex parameters for which **every entry of $c$ is nonzero**. If $J$ is empty the word gives individual vectors. The zero word, when present, has just one distinct multiple. The union of these sets is the full solution set of $H$.

For example, group 1 has representative 1 and words `0 1`. They give the four possible values of $c_1+\omega(c_2+c_3+c_4)$.

### Group 4029\*

**Representative** $2135528_{(1,2,5,32,60)}$

[Group 4029](../supplementary%20material/data/4_quadripotent/groups/groups_03491_07500.tsv) has representative 2135528 with rows 1, 2, 5, 32 and 60. Its only word is `1232`. The solutions of the representative are

```math
u(-1,-1,-\omega,\omega^2),\qquad u\in U.
```

This group contains 1,733,398,596 systems, of which 108 have 24 rows. System 536911137099194819346 consists of all the rows in the closure of the representative and has precisely the same solutions.

## Statistics

<details>
<summary>System counts and group statistics</summary>

| Quantity | Count |
| :--- | ---: |
| One-row equations | 85 |
| All systems | $2^{85}-1$ |
| Systems requiring RREF in Algorithm 1 | 2,127,210 |
| Intersections | 7,288,887,666 |
| Feasible systems | 7,257,071,937 |
| Groups | 33,841 |
| Groups consisting entirely of overdetermined systems | 30,351 (89.69%) |
| Groups containing at least one overdetermined system | 30,397 (89.82%) |

Both percentages refer to all groups. The last count includes the preceding one.

Algorithm 2 gives the groups and the numbers of feasible systems. The operation counts for Algorithm 1 are obtained from the closures. For $k>4$, a system requires an intersection precisely when all its $(k-1)$-row subsystems are feasible.

</details>

## ZMC and NS

<details>
<summary>Systems with a zero column and systems with no admissible solution</summary>

See the [definitions of ZMC and NS](README.md#zmc-and-ns). The two sets may intersect.

### ZMC

The system indexed by $S$ has a zero column if and only if some coordinate vanishes in every row $r_j$ with $j\in S$. Such a system cannot represent nonzero input matrices.

### NS

A system belongs to $\mathrm{NS}$ if and only if $F(S)=\varnothing$. There are $`38\,685\,626\,227\,668\,126\,333\,525\,694`$ such systems. The Julia query returns the empty set for each such system.

</details>

## Julia implementation

[lookup.jl](../supplementary%20material/data/4_quadripotent/lookup.jl) · [query.jl](../julia%20codes/query.jl)

[Main Results](README.md) · [Julia Implementation](../julia%20codes/README.md) · [Interactive Solver](https://emrekisi.github.io/CommutingMatrixSpectra.jl/)
