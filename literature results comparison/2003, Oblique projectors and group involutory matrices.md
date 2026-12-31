# Oblique projectors and group involutory matrices

C. Coll, N. Thome. *Applied Mathematics and Computation* **140** (2003), 517–522. [Published paper](https://doi.org/10.1016/S0096-3003(02)00249-7)

[Result](#result-of-the-comparison) · [Comparison](#comparison) · [Groups](#groups) · [Julia](#julia-implementation)

## Problem

Let $P,Q$ be nonzero commuting idempotent matrices. We determine all nonzero coefficients $a,b$ for which $X=aP+bQ$ is group involutory, i.e., $X^3=X$. Theorem 1 requires $P\ne Q$.

## Result of the comparison

We recover all the coefficient pairs in Theorem 1(a). Part (b) concerns noncommuting matrices.

## Comparison

| Published result | Page | Group | System | Condition | Solution |
| --- | --- | --- | --- | --- | --- |
| Theorem 1 (a)(I)(i) | 518–519 | G3 | $6_{(2,3)}$ | $PQ=0$ | $(1,1)$ |
| Theorem 1 (a)(I)(ii) | 518–519 | G3 | $6_{(2,3)}$ | $PQ=0$ | $(1,-1)$ |
| Theorem 1 (a)(I)(iii) | 518–519 | G3 | $6_{(2,3)}$ | $PQ=0$ | $(-1,1)$ |
| Theorem 1 (a)(I)(iv) | 518–519 | G3 | $6_{(2,3)}$ | $PQ=0$ | $(-1,-1)$ |
| Theorem 1 (a)(II)(i) | 519 | G2 · G4 | 4, 5 · 7 | $PQ\ne0$ | $(1,-1)$ |
| Theorem 1 (a)(II)(ii) | 519 | G2 · G4 | 4, 5 · 7 | $PQ\ne0$ | $(-1,1)$ |
| Theorem 1 (a)(II)(iii) | 519 | G2 | $4_{(1,2)}$ | $PQ=Q$ | $(-1,2)$ |
| Theorem 1 (a)(II)(iv) | 519 | G2 | $5_{(1,3)}$ | $PQ=P$ | $(2,-1)$ |
| Theorem 1 (a)(II)(v) | 519 | G2 | $4_{(1,2)}$ | $PQ=Q$ | $(1,-2)$ |
| Theorem 1 (a)(II)(vi) | 519 | G2 | $5_{(1,3)}$ | $PQ=P$ | $(-2,1)$ |
| Theorem 1 (b)(I) (i) | 519 | Outside scope | — | A noncommuting pair is required. | — |
| Theorem 1 (b)(I) (ii) | 519 | Outside scope | — | A noncommuting pair is required. | — |

## One-row equations

<details>
<summary>Show the rows and their equations</summary>

Let $S$ consist of the indices of the joint eigenvalue rows that occur, after the indicated normalization. We write $F(S)$ for the set of all coefficient tuples with nonzero entries satisfying the equations indexed by $S$.

Take $`\Gamma=\{1,0,-1\}`$. The zero row imposes no condition.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1)$ | $a+b\in\Gamma$ |
| 2 | $(1,0)$ | $a\in\Gamma$ |
| 3 | $(0,1)$ | $b\in\Gamma$ |

</details>

## Groups

In the comparison table G denotes a group of this catalogue. We list all feasible systems with no zero column. An asterisk indicates that every system in the group is overdetermined. The map $\tau$ takes the solution set of the representative onto that of the member.

For this comparison we retain systems 4–7.

### Group 1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(h-t,t)\mid h\in \Gamma,\ t\ne0,\ h-t\ne0\}.
```

The assumption $P\ne Q$ excludes this group.

### Group 2

**Representative** $4_{(1,2)}$

```math
F(\{1,2\})=\{(-1,2),\ (1,-2),\ (1,-1),\ (-1,1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $5_{(1,3)}$ | $(2,1)$ |

### Group 3

**Representative** $6_{(2,3)}$

```math
F(\{2,3\})=\{(1,1),\ (1,-1),\ (-1,1),\ (-1,-1)\}.
```

### Group 4\*

System 7 has three equations in the two coefficients $a$ and $b$. Its only solutions are $(1,-1)$ and $(-1,1)$. These are precisely the pairs in Theorem 1(a)(II)(i) and (ii), respectively.

**Representative** $7_{(1,2,3)}$

```math
F(\{1,2,3\})=\{(1,-1),\ (-1,1)\}.
```

## Statistics, ZMC and NS

<details>
<summary>Show the counts, systems with zero columns and systems with no solution</summary>

### Statistics

| Quantity | Count |
| --- | --- |
| One-row equations | 3 |
| All systems | 7 |
| Systems solved by RREF | 6 |
| Intersections | 1 |
| Feasible systems | 7 |
| Groups | 4 |
| Groups consisting entirely of overdetermined systems | 1 (25.00%) |
| Groups containing at least one overdetermined system | 1 (25.00%) |

The counts refer to the complete catalogue over $\mathbb C$ before the restrictions of the paper are imposed. Both percentages refer to all groups.

### ZMC

The following systems have a zero column. A zero column requires the corresponding input to vanish.

| Catalogue | System | Feasible systems |
| --- | --- | --- |
| G | $2_{(2)}$, $3_{(3)}$ | 2, 3 |

### NS

Every system has an admissible solution.

</details>

## Julia implementation

[catalogue.jl](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/catalogue.jl)

[Comparison index](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/README.md)
