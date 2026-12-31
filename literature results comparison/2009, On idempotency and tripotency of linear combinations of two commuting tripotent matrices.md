# On idempotency and tripotency of linear combinations of two commuting tripotent matrices

H. Özdemir, M. Sarduvan, A. Y. Özban, N. Güler. *Applied Mathematics and Computation* **207** (2009), 197–201. [Published paper](https://doi.org/10.1016/j.amc.2008.10.017)

[Result](#result-of-the-comparison) · [Comparison](#comparison) · [Groups](#groups) · [Julia](#julia-implementation)

## Problem

Let $T_1,T_2$ be nonzero commuting tripotent matrices with $T_1\ne\pm T_2$. We determine all nonzero coefficients $a,b$ for which $aT_1+bT_2$ is tripotent (G) or idempotent (I). For the corollaries we test the signs on the actual joint eigenvalue pairs before identifying opposite rows.

| Catalogue | Inputs in coefficient order | Target |
| --- | --- | --- |
| G | tripotent, tripotent | tripotent |
| I | tripotent, tripotent | idempotent |

## Result of the comparison

We recover the solutions of Theorems 2.1 and 2.2 and their corollaries. The target is tripotency in G and idempotency in I.

## Comparison

| Published result | Page | Group | System | Condition | Solution |
| --- | --- | --- | --- | --- | --- |
| Theorem 2.1 (a) | 198 | G3 | $6_{(1,3)}$ | $T_1\ne\pm T_2$ | $(\pm1/2,\pm1/2)$ |
| Theorem 2.1 (b) | 198 | G2, G4, G5 | 5, 7, 9, 12 | $T_1\ne\pm T_2$ | $\pm(1,-1)$ |
| Theorem 2.1 (c) | 198 | G2, G4, G5 | 8–10, 14 | $T_1\ne\pm T_2$ | $\pm(1,1)$ |
| Theorem 2.1 (d) | 198 | G2 | $5_{(1,2)}$ | $T_1\ne\pm T_2$ | $\pm(1,-2)$ |
| Theorem 2.1 (e) | 198 | G2 | $8_{(2,3)}$ | $T_1\ne\pm T_2$ | $\pm(1,2)$ |
| Theorem 2.1 (f) | 198 | G2 | $7_{(1,4)}$ | $T_1\ne\pm T_2$ | $\pm(2,-1)$ |
| Theorem 2.1 (g) | 198 | G2 | $10_{(3,4)}$ | $T_1\ne\pm T_2$ | $\pm(2,1)$ |
| Corollary 2.1 (a) | 199 | G3 | $6_{(1,3)}$ | Both signs in each original input. | Restrict $F(S)$ to the stated signs. |
| Corollary 2.1 (b) | 199 | G2, G4, G5 | 5, 7, 9, 12 | Both signs in each original input. | Restrict $F(S)$ to the stated signs. |
| Corollary 2.1 (c) | 199 | G2, G4, G5 | 8–10, 14 | Both signs in each original input. | Restrict $F(S)$ to the stated signs. |
| Corollary 2.1 (d) | 199 | G2 | $5_{(1,2)}$ | Both signs in each original input. Both signs in the output. | Restrict $F(S)$ to the stated signs. |
| Corollary 2.1 (e) | 199 | G2 | $8_{(2,3)}$ | Both signs in each original input. Both signs in the output. | Restrict $F(S)$ to the stated signs. |
| Corollary 2.1 (f) | 199 | G2 | $7_{(1,4)}$ | Both signs in each original input. Both signs in the output. | Restrict $F(S)$ to the stated signs. |
| Corollary 2.1 (g) | 199 | G2 | $10_{(3,4)}$ | Both signs in each original input. Both signs in the output. | Restrict $F(S)$ to the stated signs. |
| Theorem 2.2 (a) | 199 | I5, I14, I15, I16, I17 | 10, 13, 26, 35, 45, 47, 56, 81 | $T_1\ne\pm T_2$ | $(\vert a\vert ,\vert b\vert )=(1/2,1/2)$, real signs |
| Theorem 2.2 (b) | 199 | I4, I6, I8, I9, I10, I11, I13 | 9, 11, 12, 14, 16–19, 21–23, 25, 28–34, 36, 39, 42, 50, 51, 54, 57, 58, 60, 64, 69, 74, 77, 78, 80, 88, 89, 104, 123, 129, 154 | $T_1\ne\pm T_2$ | $(\vert a\vert ,\vert b\vert )=(1,1)$, real signs |
| Theorem 2.2 (c) | 199 | I6, I9, I10, I13 | 14, 19, 21, 25 | $T_1\ne\pm T_2$ | $(\vert a\vert ,\vert b\vert )=(1,2)$, real signs |
| Theorem 2.2 (d) | 199 | I6, I9, I10, I13 | 12, 22, 30, 31 | $T_1\ne\pm T_2$ | $(\vert a\vert ,\vert b\vert )=(2,1)$, real signs |
| Corollary 2.2 (a) | 200 | I15, I16, I17 | 45, 47, 56, 81 | Both signs in each input. | Restrict $F(S)$ to the stated signs. |
| Corollary 2.2 (b) | 200 | I4, I8, I11 | 42, 51, 54, 57, 60, 74, 77, 80, 104, 123, 129, 154 | Both signs in each input. | Restrict $F(S)$ to the stated signs. |
| Corollary 2.2 (c) | 200 | Empty | — | Both signs in each input. | $\varnothing$ |
| Corollary 2.2 (d) | 200 | Empty | — | Both signs in each input. | $\varnothing$ |

## One-row equations

<details>
<summary>Show the rows and their equations</summary>

Let $S$ consist of the indices of the joint eigenvalue rows that occur, after the indicated normalization. We write $F(S)$ for the set of all coefficient tuples with nonzero entries satisfying the equations indexed by $S$.

#### G · tripotent, tripotent → tripotent

Take $`\Gamma=\{1,0,-1\}`$. Opposite rows give the same condition. We retain the row whose first nonzero entry is 1. The zero row imposes no condition.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1)$ | $a+b\in\Gamma$ |
| 2 | $(1,0)$ | $a\in\Gamma$ |
| 3 | $(1,-1)$ | $a-b\in\Gamma$ |
| 4 | $(0,1)$ | $b\in\Gamma$ |

#### I · tripotent, tripotent → idempotent

Take $`\Gamma=\{1,0\}`$. The zero row imposes no condition.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1)$ | $a+b\in\Gamma$ |
| 2 | $(1,0)$ | $a\in\Gamma$ |
| 3 | $(1,-1)$ | $a-b\in\Gamma$ |
| 4 | $(0,1)$ | $b\in\Gamma$ |
| 5 | $(0,-1)$ | $-b\in\Gamma$ |
| 6 | $(-1,1)$ | $-a+b\in\Gamma$ |
| 7 | $(-1,0)$ | $-a\in\Gamma$ |
| 8 | $(-1,-1)$ | $-a-b\in\Gamma$ |

</details>

## Groups

We list all feasible systems with no zero column. An asterisk indicates that every system in the group is overdetermined. The map $\tau$ takes the solution set of the representative onto that of the member.

### G · tripotent, tripotent → tripotent

For this comparison we retain systems 5–10, 12, 14.

#### Group G1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(h-t,t)\mid h\in \Gamma,\ t\ne0,\ h-t\ne0\}.
```

| Member | $\tau$ |
| --- | --- |
| $3_{(3)}$ | $(-1,2)$ |

The paper’s assumptions exclude this group.

#### Group G2

**Representative** $5_{(1,2)}$

```math
F(\{1,2\})=\{(-1,2),\ (1,-2),\ (1,-1),\ (-1,1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $7_{(1,4)}$ | $(2,1)$ |
| $8_{(2,3)}$ | $(-1,2)$ |
| $10_{(3,4)}$ | $(-2,1)$ |

#### Group G3

**Representative** $6_{(1,3)}$

```math
F(\{1,3\})=\{(1/2,1/2),\ (-1/2,-1/2),\ (1/2,-1/2),\ (-1/2,1/2)\}.
```

#### Group G4

**Representative** $9_{(2,4)}$

```math
F(\{2,4\})=\{(1,1),\ (-1,-1),\ (1,-1),\ (-1,1)\}.
```

#### Group G5\*

**Groups G5, I15, I16 and I17 \*.** Each of the following systems has three equations in two unknowns. In G5 these are systems 12 and 14. In I15, I16 and I17 they are system 45, systems 47 and 56, and system 81, respectively. All the indicated pairs occur in the corresponding published lists.

**Representative** $12_{(1,2,4)}$

```math
F(\{1,2,4\})=\{(1,-1),\ (-1,1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $14_{(2,3,4)}$ | $(-1,2)$ |

### I · tripotent, tripotent → idempotent

For this comparison we retain systems 9–14, 16–19, 21–23, 25, 26, 28–36, 39, 42, 45, 47, 50, 51, 54, 56–58, 60, 64, 69, 74, 77, 78, 80, 81, 88, 89, 104, 123, 129, 154.

#### Group I1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(h-t,t)\mid h\in \Gamma,\ t\ne0,\ h-t\ne0\}.
```

The paper’s assumptions exclude this group.

#### Group I2

**Representative** $3_{(3)}$

```math
F(\{3\})=\{(h+t,t)\mid h\in \Gamma,\ t\ne0,\ h+t\ne0\}.
```

| Member | $\tau$ |
| --- | --- |
| $6_{(6)}$ | $(2,1)$ |

The paper’s assumptions exclude this group.

#### Group I3

**Representative** $8_{(8)}$

```math
F(\{8\})=\{(h-t,t)\mid h\in \{-1,0\},\ t\ne0,\ h-t\ne0\}.
```

The paper’s assumptions exclude this group.

#### Group I4

**Representative** $9_{(1,2)}$

```math
F(\{1,2\})=\{(1,-1)\}.
```

<details>
<summary>Show 15 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| $11_{(1,4)}$ | $(2,1)$ |
| $18_{(2,5)}$ | $(1,2)$ |
| $29_{(4,7)}$ | $(2,1)$ |
| $33_{(5,8)}$ | $(1,2)$ |
| $36_{(7,8)}$ | $(2,1)$ |
| $39_{(1,2,5)}$ | $(1,2)$ |
| $42_{(1,2,8)}$ | $(1,2)$ |
| $50_{(1,4,7)}$ | $(2,1)$ |
| $51_{(1,4,8)}$ | $(2,1)$ |
| $54_{(1,5,8)}$ | $(1,2)$ |
| $57_{(1,7,8)}$ | $(2,1)$ |
| $69_{(2,5,8)}$ | $(1,2)$ |
| $88_{(4,7,8)}$ | $(2,1)$ |
| $104_{(1,2,5,8)}$ | $(1,2)$ |
| $123_{(1,4,7,8)}$ | $(2,1)$ |

</details>

#### Group I5

**Representative** $10_{(1,3)}$

```math
F(\{1,3\})=\{(1/2,1/2),\ (1/2,-1/2)\}.
```

| Member | $\tau$ |
| --- | --- |
| $13_{(1,6)}$ | $(2,1)$ |

#### Group I6

**Representative** $12_{(1,5)}$

```math
F(\{1,5\})=\{(2,-1),\ (1,-1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $14_{(1,7)}$ | $(2,1)$ |

#### Group I7

**Representative** $15_{(1,8)}$

```math
F(\{1,8\})=\{(-t,t)\mid t\in\mathbb C^\times\}.
```

The paper’s assumptions exclude this group.

#### Group I8

**Representative** $16_{(2,3)}$

```math
F(\{2,3\})=\{(1,1)\}.
```

<details>
<summary>Show 7 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| $17_{(2,4)}$ | $(1,2)$ |
| $28_{(4,6)}$ | $(1,2)$ |
| $58_{(2,3,4)}$ | $(1,2)$ |
| $60_{(2,3,6)}$ | $(1,2)$ |
| $64_{(2,4,6)}$ | $(1,2)$ |
| $74_{(3,4,6)}$ | $(1,2)$ |
| $129_{(2,3,4,6)}$ | $(1,2)$ |

</details>

#### Group I9

**Representative** $19_{(2,6)}$

```math
F(\{2,6\})=\{(1,2),\ (1,1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $22_{(3,4)}$ | $(2,1)$ |

#### Group I10

**Representative** $21_{(2,8)}$

```math
F(\{2,8\})=\{(1,-2),\ (1,-1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $30_{(4,8)}$ | $(2,1)$ |

#### Group I11

**Representative** $23_{(3,5)}$

```math
F(\{3,5\})=\{(-1,-1)\}.
```

<details>
<summary>Show 7 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| $32_{(5,7)}$ | $(1,2)$ |
| $34_{(6,7)}$ | $(1,2)$ |
| $77_{(3,5,6)}$ | $(1,2)$ |
| $78_{(3,5,7)}$ | $(1,2)$ |
| $80_{(3,6,7)}$ | $(1,2)$ |
| $89_{(5,6,7)}$ | $(1,2)$ |
| $154_{(3,5,6,7)}$ | $(1,2)$ |

</details>

#### Group I12

**Representative** $24_{(3,6)}$

```math
F(\{3,6\})=\{(t,t)\mid t\in\mathbb C^\times\}.
```

The paper’s assumptions exclude this group.

#### Group I13

**Representative** $25_{(3,7)}$

```math
F(\{3,7\})=\{(-1,-2),\ (-1,-1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $31_{(5,6)}$ | $(2,1)$ |

#### Group I14

**Representative** $26_{(3,8)}$

```math
F(\{3,8\})=\{(1/2,-1/2),\ (-1/2,-1/2)\}.
```

| Member | $\tau$ |
| --- | --- |
| $35_{(6,8)}$ | $(2,1)$ |

#### Group I15\*

\* System 45 has three equations in two unknowns. The solutions occur in the published list.

**Representative** $45_{(1,3,6)}$

```math
F(\{1,3,6\})=\{(1/2,1/2)\}.
```

#### Group I16\*

\* Systems 47 and 56 have three equations in two unknowns. The solutions occur in the published list.

**Representative** $47_{(1,3,8)}$

```math
F(\{1,3,8\})=\{(1/2,-1/2)\}.
```

| Member | $\tau$ |
| --- | --- |
| $56_{(1,6,8)}$ | $(2,1)$ |

#### Group I17\*

\* System 81 has three equations in two unknowns. The solutions occur in the published list.

**Representative** $81_{(3,6,8)}$

```math
F(\{3,6,8\})=\{(-1/2,-1/2)\}.
```

## Statistics, ZMC and NS

<details>
<summary>Show the counts, systems with zero columns and systems with no solution</summary>

### Statistics

| Quantity | G | I |
| --- | --- | --- |
| One-row equations | 4 | 8 |
| All systems | 15 | 255 |
| Systems solved by RREF | 10 | 36 |
| Intersections | 4 | 49 |
| Feasible systems | 12 | 58 |
| Groups | 5 | 17 |
| Groups consisting entirely of overdetermined systems | 1 (20.00%) | 3 (17.65%) |
| Groups containing at least one overdetermined system | 1 (20.00%) | 6 (35.29%) |

The counts refer to the complete catalogues over $\mathbb C$ before the restrictions of the paper are imposed. Each percentage refers to the groups in the same column.

### ZMC

The following systems have a zero column. A zero column requires the corresponding input to vanish.

| Catalogue | System | Feasible systems |
| --- | --- | --- |
| G | $2_{(2)}$, $4_{(4)}$ | 2, 4 |
| I | $2_{(2)}$, $4_{(4)}$, $5_{(5)}$, $7_{(7)}$, $20_{(2,7)}$, $27_{(4,5)}$ | 2, 4, 5, 7 |

### NS

The following systems have no admissible solution.

| Catalogue | System |
| --- | --- |
| G | $11_{(1,2,3)}$, $13_{(1,3,4)}$, $15_{(1,2,3,4)}$ |
| I | 20, 27, 37, 38, 40, 41, 43, 44, 46, 48, 49, 52, 53, 55, 59, 61–63, 65–68, 70–73, 75, 76, 79, 82–87, 90–103, 105–122, 124–128, 130–153, 155–255 |

</details>

## Julia implementation

[catalogue.jl](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/catalogue.jl)

[Comparison index](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/README.md)
