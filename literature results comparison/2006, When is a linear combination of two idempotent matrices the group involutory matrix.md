# When is a linear combination of two idempotent matrices the group involutory matrix?

J. K. Baksalary, O. M. Baksalary. *Linear and Multilinear Algebra* **54** (2006), 429–435. [Published paper](https://doi.org/10.1080/03081080500473028)

[Result](#result-of-the-comparison) · [Comparison](#comparison) · [Groups](#groups) · [Julia](#julia-implementation)

## Problem

Let $P,Q$ be nonzero commuting idempotent matrices. We determine all nonzero coefficients $a,b$ for which $X=aP+bQ$ satisfies $X^3=X$. The case $P=Q$ is included.

## Result of the comparison

The solutions agree with alternatives (a1)–(a9), including the case $P=Q$.

## Comparison

| Published result | Page | Group | System | Condition | Solution |
| --- | --- | --- | --- | --- | --- |
| Theorem (a1) | 430 | G1 · G2 | 1 · 5 | Commuting inputs on the indicated supports. | $(2,-1)$ |
| Theorem (a2) | 430 | G3 | $6_{(2,3)}$ | $PQ=0$ | $(1,1)$ |
| Theorem (a3) | 430 | G1–G4 | 1, 4–7 | Commuting inputs on the indicated supports. | $(1,-1)$ |
| Theorem (a4) | 430 | G1 · G2 | 1 · 4 | Commuting inputs on the indicated supports. | $(1,-2)$ |
| Theorem (a5) | 430 | G1 · G2 | 1 · 4 | Commuting inputs on the indicated supports. | $(-1,2)$ |
| Theorem (a6) | 430 | G1–G4 | 1, 4–7 | Commuting inputs on the indicated supports. | $(-1,1)$ |
| Theorem (a7) | 430 | G3 | $6_{(2,3)}$ | $PQ=0$ | $(-1,-1)$ |
| Theorem (a8) | 430 | G1 · G2 | 1 · 5 | Commuting inputs on the indicated supports. | $(-2,1)$ |
| Theorem (a9) | 430 | G1 | $1_{(1)}$ | $P=Q$ | $a+b=0,1,-1$ |
| Theorem (b1) | 430–431 | Outside scope | — | A noncommuting pair is required. | — |
| Theorem (b2) | 430–431 | Outside scope | — | A noncommuting pair is required. | — |
| Theorem (c1) | 430–431 | Outside scope | — | A noncommuting pair is required. | — |
| Theorem (c2) | 430–431 | Outside scope | — | A noncommuting pair is required. | — |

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

### Group 1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(h-t,t)\mid h\in \Gamma,\ t\ne0,\ h-t\ne0\}.
```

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

System 7 has three equations in two unknowns. The pairs $(1,-1)$ and $(-1,1)$ occur in (a3) and (a6), respectively.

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
