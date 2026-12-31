# A note on linear combinations of commuting tripotent matrices

J. K. Baksalary, O. M. Baksalary, H. Özdemir. *Linear Algebra and its Applications* **388** (2004), 45–51. [Published paper](https://doi.org/10.1016/j.laa.2004.01.011)

[Result](#result-of-the-comparison) · [Comparison](#comparison) · [Groups](#groups) · [Julia](#julia-implementation)

## Problem

Let $T_1,T_2$ be nonzero commuting tripotent matrices. We determine all nonzero coefficients $a,b$ for which $aT_1+bT_2$ is tripotent. The paper requires $T_1\ne\pm T_2$. We use G for this problem and P for the specialization to distinct idempotents in Corollary 2.

| Catalogue | Inputs in coefficient order | Target |
| --- | --- | --- |
| G | tripotent, tripotent | tripotent |
| P | idempotent, idempotent | tripotent |

## Result of the comparison

We obtain the same coefficient pairs as in the theorem and its two corollaries.

## Comparison

| Published result | Page | Group | System | Condition | Solution |
| --- | --- | --- | --- | --- | --- |
| Theorem (a) | 47 | G2, G4, G5 | 5, 7, 9, 12 | $T_1\ne\pm T_2$ | $\pm(1,-1)$ |
| Theorem (b) | 47 | G2 | $5_{(1,2)}$ | $T_1\ne\pm T_2$ | $\pm(1,-2)$ |
| Theorem (c) | 47 | G2 | $7_{(1,4)}$ | $T_1\ne\pm T_2$ | $\pm(2,-1)$ |
| Theorem (d) | 47 | G2, G4, G5 | 8–10, 14 | $T_1\ne\pm T_2$ | $\pm(1,1)$ |
| Theorem (e) | 47 | G2 | $8_{(2,3)}$ | $T_1\ne\pm T_2$ | $\pm(1,2)$ |
| Theorem (f) | 47 | G2 | $10_{(3,4)}$ | $T_1\ne\pm T_2$ | $\pm(2,1)$ |
| Theorem (g) | 47 | G3 | $6_{(1,3)}$ | $T_1\ne\pm T_2$ | $(\pm1/2,\pm1/2)$ |
| Corollary 1 (a) | 50 | G4 | $9_{(2,4)}$ | $T_1T_2=0$ | $(\pm1,\pm1)$ |
| Corollary 1 (b) | 50 | G2 · G3 | 5,8 · 6 | $T_1T_2=T_2$. On $y\ne0$ one has $x=1$. The three subcases give 5, 8 and 6 in that order. | Corresponding pairs of G2 and G3. |
| Corollary 1 (c) | 50 | G2 · G3 | 7,10 · 6 | Interchange $x,y$ in (b). The three subcases give 7, 10 and 6 in that order. | Corresponding pairs of G2 and G3. |
| Corollary 2 (a) | 50–51 | P2–P4 | 4–7 | Distinct idempotents. | $\pm(1,-1)$ |
| Corollary 2 (b) | 50–51 | P2 | $4_{(1,2)}$ | Distinct idempotents. | $\pm(1,-2)$ |
| Corollary 2 (c) | 50–51 | P2 | $5_{(1,3)}$ | Distinct idempotents. | $\pm(2,-1)$ |
| Corollary 2 (d) | 50–51 | P3 | $6_{(2,3)}$ | Distinct idempotents. | $\pm(1,1)$ |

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

#### P · idempotent, idempotent → tripotent

Take $`\Gamma=\{1,0,-1\}`$. The zero row imposes no condition.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1)$ | $a+b\in\Gamma$ |
| 2 | $(1,0)$ | $a\in\Gamma$ |
| 3 | $(0,1)$ | $b\in\Gamma$ |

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

**Groups G5 and P4 \*.** Each of systems 12 and 14 in G5 has three equations in two unknowns. Their solutions occur in parts (a) and (d) of the theorem, respectively. For distinct idempotents, system 7 in P4 also has three equations in two unknowns. Its solutions occur in Corollary 2(a).

**Representative** $12_{(1,2,4)}$

```math
F(\{1,2,4\})=\{(1,-1),\ (-1,1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $14_{(2,3,4)}$ | $(-1,2)$ |

### P · idempotent, idempotent → tripotent

For this comparison we retain systems 4–7.

#### Group P1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(h-t,t)\mid h\in \Gamma,\ t\ne0,\ h-t\ne0\}.
```

The paper’s assumptions exclude this group.

#### Group P2

**Representative** $4_{(1,2)}$

```math
F(\{1,2\})=\{(-1,2),\ (1,-2),\ (1,-1),\ (-1,1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $5_{(1,3)}$ | $(2,1)$ |

#### Group P3

**Representative** $6_{(2,3)}$

```math
F(\{2,3\})=\{(1,1),\ (1,-1),\ (-1,1),\ (-1,-1)\}.
```

#### Group P4\*

\* System 7 has three equations in two unknowns. Corollary 2(a) gives both pairs.

**Representative** $7_{(1,2,3)}$

```math
F(\{1,2,3\})=\{(1,-1),\ (-1,1)\}.
```

## Statistics, ZMC and NS

<details>
<summary>Show the counts, systems with zero columns and systems with no solution</summary>

### Statistics

| Quantity | G | P |
| --- | --- | --- |
| One-row equations | 4 | 3 |
| All systems | 15 | 7 |
| Systems solved by RREF | 10 | 6 |
| Intersections | 4 | 1 |
| Feasible systems | 12 | 7 |
| Groups | 5 | 4 |
| Groups consisting entirely of overdetermined systems | 1 (20.00%) | 1 (25.00%) |
| Groups containing at least one overdetermined system | 1 (20.00%) | 1 (25.00%) |

The counts refer to the complete catalogues over $\mathbb C$ before the restrictions of the paper are imposed. Each percentage refers to the groups in the same column.

### ZMC

The following systems have a zero column. A zero column requires the corresponding input to vanish.

| Catalogue | System | Feasible systems |
| --- | --- | --- |
| G | $2_{(2)}$, $4_{(4)}$ | 2, 4 |
| P | $2_{(2)}$, $3_{(3)}$ | 2, 3 |

### NS

The following systems have no admissible solution.

| Catalogue | System |
| --- | --- |
| G | $11_{(1,2,3)}$, $13_{(1,3,4)}$, $15_{(1,2,3,4)}$ |
| P | None |

</details>

## Julia implementation

[catalogue.jl](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/catalogue.jl)

[Comparison index](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/README.md)
