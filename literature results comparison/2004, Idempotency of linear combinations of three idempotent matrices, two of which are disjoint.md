# Idempotency of linear combinations of three idempotent matrices, two of which are disjoint

O. M. Baksalary. *Linear Algebra and its Applications* **388** (2004), 67–78. [Published paper](https://doi.org/10.1016/S0024-3795(02)00545-1)

[Result](#result-of-the-comparison) · [Comparison](#comparison) · [Groups](#groups) · [Julia](#julia-implementation)

## Problem

Let $P_1,P_2,P_3$ be nonzero pairwise commuting idempotent matrices with $P_2P_3=0$. We determine all nonzero coefficients $a,b,c$ for which $aP_1+bP_2+cP_3$ is idempotent. The disjointness condition excludes rows 1 and 5. In Theorem 3 we also impose the stated Hermitian difference conditions.

## Result of the comparison

We recover the commuting cases in Theorems 1–3. Since $P_2P_3=0$, rows 1 and 5 cannot occur. For Theorem 3 we also impose the conditions on the Hermitian differences.

## Comparison

| Published result | Page | Group | System | Condition | Solution |
| --- | --- | --- | --- | --- | --- |
| Theorem 1 (a1) / 3 (i) | 68–69 / 76 | G13 | $62_{(4,6,7)}$ | $P_2P_3=0$ and the Hermitian difference conditions of Theorem 3. | $(1,1,1)$ |
| Theorem 1 (a2) / 3 (ii) | 68–69 / 76 | G5, G7 | $18_{(2,7)}$, $50_{(2,4,7)}$ | $P_2P_3=0$ and the Hermitian difference conditions of Theorem 3. | $(1,-1,1)$ |
| Theorem 1 (a3) / 3 (iii) | 68–69 / 76 | G5, G7 | $21_{(3,6)}$, $55_{(3,4,6)}$ | $P_2P_3=0$ and the Hermitian difference conditions of Theorem 3. | $(1,1,-1)$ |
| Theorem 1 (a4) / 3 (iv) | 68–69 / 76 | G4, G10 | $14_{(2,3)}$, $44_{(2,3,4)}$ | $P_2P_3=0$ and the Hermitian difference conditions of Theorem 3. | $(1,-1,-1)$ |
| Theorem 1 (a5) / 3 (v) | 68–69 / 76 | G4, G5, G7, G12 | 14, 18, 21, 46, 47, 53, 59, 89 | $P_2P_3=0$ and the Hermitian difference conditions of Theorem 3. | $(-1,1,1)$ |
| Theorem 1 (a6) | 68–69 | G4, G5, G12 | $14_{(2,3)}$, $21_{(3,6)}$, $46_{(2,3,6)}$ | $P_2P_3=0$. | $(-1,1,1),(-1,1,2)$ |
| Theorem 1 (a7) | 68–69 | G4, G5, G12 | $14_{(2,3)}$, $18_{(2,7)}$, $47_{(2,3,7)}$ | $P_2P_3=0$. | $(-1,1,1),(-1,2,1)$ |
| Theorem 1 (a8) | 68–69 | G5 | $18_{(2,7)}$ | $P_2P_3=0$. | $a+b=0,1$ and $c=1$ |
| Theorem 1 (a9) | 68–69 | G5 | $21_{(3,6)}$ | $P_2P_3=0$. | $a+c=0,1$ and $b=1$ |
| Theorem 1 (a10) | 68–69 | G4 | $14_{(2,3)}$ | $P_2P_3=0$. | $a+b,a+c$ independently 0 or 1 |
| 1 (b1) | 69 | Outside scope | — | A noncommuting pair is required. | — |
| 1 (b2) | 69 | Outside scope | — | A noncommuting pair is required. | — |
| 1 (b3) | 69 | Outside scope | — | A noncommuting pair is required. | — |
| 1 (c1) | 69 | Outside scope | — | A noncommuting pair is required. | — |
| 1 (c2) | 69 | Outside scope | — | A noncommuting pair is required. | — |
| 1 (c3) | 69 | Outside scope | — | A noncommuting pair is required. | — |
| 1 (d1) | 69 | Outside scope | — | A noncommuting pair is required. | — |
| 1 (d2) | 69 | Outside scope | — | A noncommuting pair is required. | — |
| Theorem 2 | 75 | All retained groups | 14, 18, 21, 44, 46, 47, 50, 53, 55, 59, 62, 89 | $P_1(P_2+P_3)$ is idempotent in either order. | — |
| Theorem 3 (vi) | 76 | G4, G12 | $14_{(2,3)}$, $46_{(2,3,6)}$ | $P_2P_3=0$ and the Hermitian difference conditions of Theorem 3. | $(-1,1,2)$ |
| Theorem 3 (vii) | 76 | G4, G12 | $14_{(2,3)}$, $47_{(2,3,7)}$ | $P_2P_3=0$ and the Hermitian difference conditions of Theorem 3. | $(-1,2,1)$ |
| Theorem 3 (viii) | 76 | G4, G5 | $14_{(2,3)}$, $18_{(2,7)}$, $21_{(3,6)}$ | $C=P_2+P_3$ | Impose the indicated value of $C$ on $F(S)$. |
| Theorem 3 (ix) | 76 | G4, G5 | $14_{(2,3)}$, $21_{(3,6)}$ | $C=P_2$ | Impose the indicated value of $C$ on $F(S)$. |
| Theorem 3 (x) | 76 | G4, G5 | $14_{(2,3)}$, $18_{(2,7)}$ | $C=P_3$ | Impose the indicated value of $C$ on $F(S)$. |
| Theorem 3 (xi) | 76 | G4 | $14_{(2,3)}$ | $C=0$ | Impose the indicated value of $C$ on $F(S)$. |
| Theorem 3 (xii) | 76 | G4, G5, G7, G12 | 14, 18, 21, 46, 47, 50, 53, 55, 59, 89 | $P_2P_3=0$ and the Hermitian difference conditions of Theorem 3. | $a+b+c=1$, (2.5) |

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

For this comparison we retain systems 14, 18, 21, 44, 46, 47, 50, 53, 55, 59, 62, 89.

### Group 1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(a,b,c)\in(\mathbb C^\times)^3\mid a+b+c\in \{1,0\}\}.
```

The paper’s assumptions exclude this group.

### Group 2

**Representative** $8_{(1,2)}$

```math
F(\{1,2\})=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a+b,c)\in \{(0,1),\ (1,-1)\}\}.
```

| Member | $\tau$ |
| --- | --- |
| $9_{(1,3)}$ | $(1,3,2)$ |
| $11_{(1,5)}$ | $(3,1,2)$ |

The paper’s assumptions exclude this group.

### Group 3

**Representative** $10_{(1,4)}$

```math
F(\{1,4\})=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a,b+c)\in \{(1,0),\ (1,-1)\}\}.
```

| Member | $\tau$ |
| --- | --- |
| $12_{(1,6)}$ | $(2,1,3)$ |
| $13_{(1,7)}$ | $(2,3,1)$ |

The paper’s assumptions exclude this group.

### Group 4

**Representative** $14_{(2,3)}$

```math
F(\{2,3\})=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a+c,b-c)\in \{(1,0),\ (0,1),\ (1,-1),\ (0,0)\}\}.
```

| Member | $\tau$ |
| --- | --- |
| $16_{(2,5)}$ | $(2,1,3)$ |
| $20_{(3,5)}$ | $(2,3,1)$ |

Systems retained in this group — 14.

### Group 5

**Representative** $18_{(2,7)}$

```math
F(\{2,7\})=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a+b,c)\in \{(1,1),\ (0,1)\}\}.
```

| Member | $\tau$ |
| --- | --- |
| $21_{(3,6)}$ | $(1,3,2)$ |
| $23_{(4,5)}$ | $(3,1,2)$ |

Systems retained in this group — 18, 21.

### Group 6

**Representative** $29_{(1,2,3)}$

```math
F(\{1,2,3\})=\{(-1,1,1),\ (2,-1,-1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $31_{(1,2,5)}$ | $(2,1,3)$ |
| $35_{(1,3,5)}$ | $(2,3,1)$ |

The paper’s assumptions exclude this group.

### Group 7

In the full catalogue, some members of Group 7 have more than three equations. The group also contains three-equation systems and hence carries no asterisk.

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

Systems retained in this group — 50, 53, 55, 59, 89.

### Group 8

**Representative** $33_{(1,2,7)}$

```math
F(\{1,2,7\})=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a+b,c)\in \{(0,1)\}\}.
```

| Member | $\tau$ |
| --- | --- |
| $36_{(1,3,6)}$ | $(1,3,2)$ |
| $38_{(1,4,5)}$ | $(3,1,2)$ |

The paper’s assumptions exclude this group.

### Group 9

**Representative** $39_{(1,4,6)}$

```math
F(\{1,4,6\})=\{(1,1,-1),\ (1,1,-2)\}.
```

| Member | $\tau$ |
| --- | --- |
| $40_{(1,4,7)}$ | $(1,3,2)$ |
| $43_{(1,6,7)}$ | $(3,1,2)$ |

The paper’s assumptions exclude this group.

### Group 10

**Representative** $44_{(2,3,4)}$

```math
F(\{2,3,4\})=\{(1,-1,-1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $51_{(2,5,6)}$ | $(2,1,3)$ |
| $58_{(3,5,7)}$ | $(2,3,1)$ |

Systems retained in this group — 44.

### Group 11

**Representative** $45_{(2,3,5)}$

```math
F(\{2,3,5\})=\{(1/2,1/2,1/2),\ (1/2,1/2,-1/2),\ (1/2,-1/2,1/2),\ (-1/2,1/2,1/2)\}.
```

The paper’s assumptions exclude this group.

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

Systems retained in this group — 46, 47.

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
