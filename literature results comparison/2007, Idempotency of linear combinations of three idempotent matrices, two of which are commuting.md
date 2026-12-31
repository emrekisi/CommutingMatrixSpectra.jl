# Idempotency of linear combinations of three idempotent matrices, two of which are commuting

O. M. Baksalary, J. Benítez. *Linear Algebra and its Applications* **424** (2007), 320–337. [Published paper](https://doi.org/10.1016/j.laa.2007.02.016)

[Result](#result-of-the-comparison) · [Comparison](#comparison) · [Groups](#groups) · [Julia](#julia-implementation)

## Problem

Let $P_1,P_2,P_3$ be nonzero pairwise commuting idempotent matrices. We determine all nonzero coefficients $a,b,c$ for which $aP_1+bP_2+cP_3$ is idempotent. For the alternatives indexed by $i,j,k$ in Theorem 1, we permute the coefficients together with the matrices. The 63 feasible systems with no zero column give 97 affine branches, including points.

## Result of the comparison

We recover the alternatives of Theorem 1 by permuting the coefficients together with the corresponding matrices. Theorems 2–5 require noncommuting inputs.

## Comparison

| Published result | Page | Group | System | Condition | Solution |
| --- | --- | --- | --- | --- | --- |
| Theorem 1 (a) | 322–323 | G1, G2, G3, G4, G5, G6, G7, G8, G9, G12 | 1, 8–14, 16, 18, 20, 21, 23, 29–43, 46–48, 50, 52–55, 57, 59–61, 66–68, 70, 72–75, 77, 79–81, 89, 91, 94, 104, 106, 109 | All input permutations in the order $i,j,k$. | $(-1,1,1)$ |
| Theorem 1 (b) | 322–323 | G4, G5, G12 | 14, 16, 18, 20, 21, 23, 46–48, 52, 54, 57 | All input permutations in the order $i,j,k$. | $(-1,2,1)$ |
| Theorem 1 (c) | 322–323 | G4, G11 | 14, 16, 20, 45 | All input permutations in the order $i,j,k$. | $(\pm1/2,1/2,1/2)$ |
| Theorem 1 (d) | 322–323 | G4, G10 | 14, 16, 20, 44, 51, 58 | All input permutations in the order $i,j,k$. | $(1,-1,-1)$ |
| Theorem 1 (e) | 322–323 | G1, G3, G9 | 1, 10, 12, 13, 39, 40, 43 | All input permutations in the order $i,j,k$. | $(1,-2,1)$ |
| Theorem 1 (f) | 322–323 | G1, G2, G4, G6 | 1, 8, 9, 11, 14, 16, 20, 29, 31, 35 | All input permutations in the order $i,j,k$. | $(2,-1,-1)$ |
| Theorem 1 (g) | 322–323 | G1, G3 | 1, 10, 12, 13 | All input permutations in the order $i,j,k$. | $a=1,\ b+c=-1$ |
| Theorem 1 (h) | 322–323 | G1, G2, G3, G5, G8 | 1, 8–13, 18, 21, 23, 33, 36, 38 | All input permutations in the order $i,j,k$. | $a+c=0,\ b=1$ |
| Theorem 1 (i) | 322–323 | G1, G2 | 1, 8, 9, 11 | All input permutations in the order $i,j,k$. | $a+c=1,\ b=-1$ |
| Theorem 1 (j) | 322–323 | G5 | $18_{(2,7)}$, $21_{(3,6)}$, $23_{(4,5)}$ | All input permutations in the order $i,j,k$. | $a=1,\ b+c=1$ |
| Theorem 1 (k) | 322–323 | G4 | $14_{(2,3)}$, $16_{(2,5)}$, $20_{(3,5)}$ | All input permutations in the order $i,j,k$. | $`a+b,a+c\in\{0,1\}`$ |
| Theorem 1 (l) | 322–323 | G13 | $62_{(4,6,7)}$ | Pairwise commutation. | $(1,1,1)$ |
| Theorem 1 (m) | 322–323 | G1 | $1_{(1)}$ | Pairwise commutation. | $`a+b+c\in\{0,1\}`$ |
| Theorem 2 (a) | 328 | Outside scope | — | A noncommuting pair is required. | — |
| Theorem 2 (b) | 328 | Outside scope | — | A noncommuting pair is required. | — |
| Theorem 2 (c) | 328 | Outside scope | — | A noncommuting pair is required. | — |
| Theorem 2 (d) | 328 | Outside scope | — | A noncommuting pair is required. | — |
| Theorem 2 (e) | 328 | Outside scope | — | A noncommuting pair is required. | — |
| Theorem 2 (f) | 328 | Outside scope | — | A noncommuting pair is required. | — |
| Theorem 2 (g) | 328 | Outside scope | — | A noncommuting pair is required. | — |
| Theorem 2 (h) | 328 | Outside scope | — | A noncommuting pair is required. | — |
| Theorem 2 (i) | 328 | Outside scope | — | A noncommuting pair is required. | — |
| Theorem 2 (j) | 328 | Outside scope | — | A noncommuting pair is required. | — |
| Theorem 2 (k) | 328 | Outside scope | — | A noncommuting pair is required. | — |
| Theorem 3 (a) | 332 | Outside scope | — | A noncommuting pair is required. | — |
| Theorem 3 (b) | 332 | Outside scope | — | A noncommuting pair is required. | — |
| Theorem 3 (c) | 332 | Outside scope | — | A noncommuting pair is required. | — |
| Theorem 3 (d) | 332 | Outside scope | — | A noncommuting pair is required. | — |
| Theorem 4 (a) | 335 | Outside scope | — | A noncommuting pair is required. | — |
| Theorem 4 (b) | 335 | Outside scope | — | A noncommuting pair is required. | — |
| Theorem 4 (c) | 335 | Outside scope | — | A noncommuting pair is required. | — |
| Theorem 4 (d) | 335 | Outside scope | — | A noncommuting pair is required. | — |
| Theorem 4 (e) | 335 | Outside scope | — | A noncommuting pair is required. | — |
| Theorem 5 (a) | 336 | Outside scope | — | A noncommuting pair is required. | — |
| Theorem 5 (b) | 336 | Outside scope | — | A noncommuting pair is required. | — |

## One-row equations

<details>
<summary>Show the rows and their equations</summary>

Let $S$ consist of the indices of the joint eigenvalue rows that occur, after the indicated normalization. We write $F(S)$ for the set of all coefficient tuples with nonzero entries satisfying the equations indexed by $S$.

Take $`\Gamma=\{1,0\}`$. The zero row imposes no condition.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1,1)$ | $a+b+c\in\Gamma$ |
| 2 | $(1,1,0)$ | $a+b\in\Gamma$ |
| 3 | $(1,0,1)$ | $a+c\in\Gamma$ |
| 4 | $(1,0,0)$ | $a\in\Gamma$ |
| 5 | $(0,1,1)$ | $b+c\in\Gamma$ |
| 6 | $(0,1,0)$ | $b\in\Gamma$ |
| 7 | $(0,0,1)$ | $c\in\Gamma$ |

</details>

## Groups

In the comparison table G denotes a group of this catalogue. We list all feasible systems with no zero column. The map $\tau$ takes the solution set of the representative onto that of the member.

### Group 1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(a,b,c)\in(\mathbb C^\times)^3\mid a+b+c\in \{1,0\}\}.
```

### Group 2

**Representative** $8_{(1,2)}$

```math
F(\{1,2\})=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a+b,c)\in \{(0,1),\ (1,-1)\}\}.
```

| Member | $\tau$ |
| --- | --- |
| $9_{(1,3)}$ | $(1,3,2)$ |
| $11_{(1,5)}$ | $(3,1,2)$ |

### Group 3

**Representative** $10_{(1,4)}$

```math
F(\{1,4\})=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a,b+c)\in \{(1,0),\ (1,-1)\}\}.
```

| Member | $\tau$ |
| --- | --- |
| $12_{(1,6)}$ | $(2,1,3)$ |
| $13_{(1,7)}$ | $(2,3,1)$ |

### Group 4

**Representative** $14_{(2,3)}$

```math
F(\{2,3\})=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a+c,b-c)\in \{(1,0),\ (0,1),\ (1,-1),\ (0,0)\}\}.
```

| Member | $\tau$ |
| --- | --- |
| $16_{(2,5)}$ | $(2,1,3)$ |
| $20_{(3,5)}$ | $(2,3,1)$ |

### Group 5

**Representative** $18_{(2,7)}$

```math
F(\{2,7\})=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a+b,c)\in \{(1,1),\ (0,1)\}\}.
```

| Member | $\tau$ |
| --- | --- |
| $21_{(3,6)}$ | $(1,3,2)$ |
| $23_{(4,5)}$ | $(3,1,2)$ |

### Group 6

**Representative** $29_{(1,2,3)}$

```math
F(\{1,2,3\})=\{(-1,1,1),\ (2,-1,-1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $31_{(1,2,5)}$ | $(2,1,3)$ |
| $35_{(1,3,5)}$ | $(2,3,1)$ |

### Group 7

Group 7 contains systems with three, four and five equations in three unknowns. Only the last two cases are overdetermined.

**Representative** $30_{(1,2,4)}$

```math
F(\{1,2,4\})=\{(1,-1,1)\}.
```

<details>
<summary>Show 29 members and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| $32_{(1,2,6)}$ | $(2,1,3)$ |
| $34_{(1,3,4)}$ | $(1,3,2)$ |
| $37_{(1,3,7)}$ | $(2,1,3)$ |
| $41_{(1,5,6)}$ | $(1,3,2)$ |
| $42_{(1,5,7)}$ | $(1,2,3)$ |
| $50_{(2,4,7)}$ | $(1,2,3)$ |
| $53_{(2,6,7)}$ | $(2,1,3)$ |
| $55_{(3,4,6)}$ | $(1,3,2)$ |
| $59_{(3,6,7)}$ | $(2,1,3)$ |
| $60_{(4,5,6)}$ | $(1,3,2)$ |
| $61_{(4,5,7)}$ | $(1,2,3)$ |
| $66_{(1,2,3,6)}$ | $(2,1,3)$ |
| $67_{(1,2,3,7)}$ | $(2,1,3)$ |
| $68_{(1,2,4,5)}$ | $(1,2,3)$ |
| $70_{(1,2,4,7)}$ | $(1,2,3)$ |
| $72_{(1,2,5,7)}$ | $(1,2,3)$ |
| $73_{(1,2,6,7)}$ | $(2,1,3)$ |
| $74_{(1,3,4,5)}$ | $(1,3,2)$ |
| $75_{(1,3,4,6)}$ | $(1,3,2)$ |
| $77_{(1,3,5,6)}$ | $(1,3,2)$ |
| $79_{(1,3,6,7)}$ | $(2,1,3)$ |
| $80_{(1,4,5,6)}$ | $(1,3,2)$ |
| $81_{(1,4,5,7)}$ | $(1,2,3)$ |
| $89_{(2,3,6,7)}$ | $(2,1,3)$ |
| $91_{(2,4,5,7)}$ | $(1,2,3)$ |
| $94_{(3,4,5,6)}$ | $(1,3,2)$ |
| $104_{(1,2,3,6,7)}$ | $(2,1,3)$ |
| $106_{(1,2,4,5,7)}$ | $(1,2,3)$ |
| $109_{(1,3,4,5,6)}$ | $(1,3,2)$ |

</details>

### Group 8

**Representative** $33_{(1,2,7)}$

```math
F(\{1,2,7\})=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a+b,c)\in \{(0,1)\}\}.
```

| Member | $\tau$ |
| --- | --- |
| $36_{(1,3,6)}$ | $(1,3,2)$ |
| $38_{(1,4,5)}$ | $(3,1,2)$ |

### Group 9

**Representative** $39_{(1,4,6)}$

```math
F(\{1,4,6\})=\{(1,1,-1),\ (1,1,-2)\}.
```

| Member | $\tau$ |
| --- | --- |
| $40_{(1,4,7)}$ | $(1,3,2)$ |
| $43_{(1,6,7)}$ | $(3,1,2)$ |

### Group 10

**Representative** $44_{(2,3,4)}$

```math
F(\{2,3,4\})=\{(1,-1,-1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $51_{(2,5,6)}$ | $(2,1,3)$ |
| $58_{(3,5,7)}$ | $(2,3,1)$ |

### Group 11

**Representative** $45_{(2,3,5)}$

```math
F(\{2,3,5\})=\{(1/2,1/2,1/2),\ (1/2,1/2,-1/2),\ (1/2,-1/2,1/2),\ (-1/2,1/2,1/2)\}.
```

### Group 12

**Representative** $46_{(2,3,6)}$

```math
F(\{2,3,6\})=\{(-1,1,2),\ (-1,1,1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $47_{(2,3,7)}$ | $(1,3,2)$ |
| $48_{(2,4,5)}$ | $(2,1,3)$ |
| $52_{(2,5,7)}$ | $(3,1,2)$ |
| $54_{(3,4,5)}$ | $(2,3,1)$ |
| $57_{(3,5,6)}$ | $(3,2,1)$ |

### Group 13

**Representative** $62_{(4,6,7)}$

```math
F(\{4,6,7\})=\{(1,1,1)\}.
```

## Statistics, ZMC and NS

<details>
<summary>Show the counts, systems with zero columns and systems with no solution</summary>

### Statistics

| Quantity | Count |
| --- | --- |
| One-row equations | 7 |
| All systems | 127 |
| Systems solved by RREF | 63 |
| Intersections | 26 |
| Feasible systems | 78 |
| Groups | 13 |
| Groups consisting entirely of overdetermined systems | 0 (0.00%) |
| Groups containing at least one overdetermined system | 1 (7.69%) |

The counts refer to the complete catalogue over $\mathbb C$ before the restrictions of the paper are imposed. Both percentages refer to all groups.

### ZMC

The following systems have a zero column. A zero column requires the corresponding input to vanish.

| Catalogue | System | Feasible systems |
| --- | --- | --- |
| G | 2–7, 15, 17, 19, 22, 24–28, 49, 56, 63 | 2–7, 15, 17, 19, 22, 24–28 |

### NS

The following systems have no admissible solution.

| Catalogue | System |
| --- | --- |
| G | 49, 56, 63–65, 69, 71, 76, 78, 82–88, 90, 92, 93, 95–103, 105, 107, 108, 110–127 |

</details>

## Julia implementation

[catalogue.jl](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/catalogue.jl)

[Comparison index](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/README.md)
