# Idempotency of linear combinations of an idempotent matrix and a tripotent matrix

J. K. Baksalary, O. M. Baksalary, G. P. H. Styan. *Linear Algebra and its Applications* **354** (2002), 21–34. [Published paper](https://doi.org/10.1016/S0024-3795(02)00343-9)

## Our solution

### Problem

Let $A$ be a nonzero idempotent matrix and $B=B_+-B_-$ a tripotent matrix commuting with $A$. We determine the nonzero coefficients $a,b$ for which $aA+bB$ is idempotent. In Theorem 1 both 1 and $-1$ must occur in the spectrum of $B$. This leaves systems 7, 9, 13, 18 and 22. The reductions on p. 22 also concern $B=\pm B_0$, where $B_0$ is idempotent. Theorem 3 imposes the additional Hermitian difference conditions.

### Statistics

| Quantity | Count |
| --- | --- |
| One-row equations | 5 |
| All systems | 31 |
| Systems solved by RREF | 15 |
| Intersections | 7 |
| Feasible systems | 16 |
| Groups | 9 |
| Groups consisting entirely of overdetermined systems | 0 (0.00%) |
| Groups containing at least one overdetermined system | 2 (22.22%) |

The counts refer to the complete catalogue over $\mathbb C$ before the restrictions of the paper are imposed. Both percentages refer to all groups.

### One-row equations

Let $S$ consist of the indices of the joint eigenvalue rows that occur, after the indicated normalization. We write $F(S)$ for the set of all coefficient tuples with nonzero entries satisfying the equations indexed by $S$.

Take $`\Gamma=\{1,0\}`$. The zero row imposes no condition.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1)$ | $a+b\in\Gamma$ |
| 2 | $(1,0)$ | $a\in\Gamma$ |
| 3 | $(1,-1)$ | $a-b\in\Gamma$ |
| 4 | $(0,1)$ | $b\in\Gamma$ |
| 5 | $(0,-1)$ | $-b\in\Gamma$ |

### ZMC

The following systems have a zero column. A zero column requires the corresponding input to vanish.

| Catalogue | System | Feasible systems |
| --- | --- | --- |
| G | $2_{(2)}$, $4_{(4)}$, $5_{(5)}$, $15_{(4,5)}$ | 2, 4, 5 |

In the introductory reduction, $B=0$ and $A\ne0$ give $a=1$. If $A=0$ and $B=\pm B_0$ for a nonzero idempotent $B_0$, then $b=\pm1$ with the corresponding sign. When both signs of $B$ occur and $A=0$, no solution exists. With both inputs zero every pair is admissible.

### NS

The following systems have no admissible solution.

| Catalogue | System |
| --- | --- |
| G | 15–17, 19–21, 23–31 |

### Groups

In the comparison table G denotes a group of this catalogue. We list all feasible systems with no zero column. An asterisk indicates that every system in the group is overdetermined. The map $\tau$ takes the solution set of the representative onto that of the member.

A dagger † indicates a group with an additional solution, family or support. The affected systems are specified below.

#### Group 1 †

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(h-t,t)\mid h\in \Gamma,\ t\ne0,\ h-t\ne0\}.
```

#### Group 2 †

**Representative** $3_{(3)}$

```math
F(\{3\})=\{(h+t,t)\mid h\in \Gamma,\ t\ne0,\ h+t\ne0\}.
```

#### Group 3

**Representative** $6_{(1,2)}$

```math
F(\{1,2\})=\{(1,-1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $12_{(2,5)}$ | $(1,2)$ |
| $18_{(1,2,5)}$ | $(1,2)$ |

#### Group 4

**Representative** $7_{(1,3)}$

```math
F(\{1,3\})=\{(1/2,1/2),\ (1/2,-1/2)\}.
```

#### Group 5

**Representative** $8_{(1,4)}$

```math
F(\{1,4\})=\{(-1,1)\}.
```

#### Group 6

**Representative** $9_{(1,5)}$

```math
F(\{1,5\})=\{(2,-1),\ (1,-1)\}.
```

#### Group 7

**Representative** $10_{(2,3)}$

```math
F(\{2,3\})=\{(1,1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $11_{(2,4)}$ | $(1,2)$ |
| $22_{(2,3,4)}$ | $(1,2)$ |

#### Group 8

**Representative** $13_{(3,4)}$

```math
F(\{3,4\})=\{(2,1),\ (1,1)\}.
```

#### Group 9

**Representative** $14_{(3,5)}$

```math
F(\{3,5\})=\{(-1,-1)\}.
```

### Additional solutions †

† Groups G1 and G2 give the two lines $`a+b\in\{0,1\}`$ for $B=A$ and the two lines $`a-b\in\{0,1\}`$ for $B=-A$. The comparison is with the introductory lists on p. 22 for distinct idempotents. Theorem 1 requires both signs and excludes these cases.

## Comparison

| Published result | Page | Group | System | Condition | Solution |
| --- | --- | --- | --- | --- | --- |
| Theorem 1 (a1) / Theorem 3 (i) | 23 / 30 | G8 · G7 | 13 · 22 | Both signs of $B$ occur. Hermitian differences in Theorem 3. | $(1,1)$ |
| Theorem 1 (a2) / 3 (ii) | 23 / 30 | G8 | $13_{(3,4)}$ | Both signs of $B$ occur. Hermitian differences in Theorem 3. | $(2,1)$ |
| Theorem 1 (a3) / 3 (iii) | 23 / 30 | G6 · G3 | 9 · 18 | Both signs of $B$ occur. Hermitian differences in Theorem 3. | $(1,-1)$ |
| Theorem 1 (a4) / 3 (iv) | 23 / 30 | G6 | $9_{(1,5)}$ | Both signs of $B$ occur. Hermitian differences in Theorem 3. | $(2,-1)$ |
| Theorem 1 (a5) / 3 (v) | 23 / 30 | G4 | $7_{(1,3)}$ | Both signs of $B$ occur. Hermitian differences in Theorem 3. | $(1/2,1/2)$ |
| Theorem 1 (a6) / 3 (vi) | 23 / 30 | G4 | $7_{(1,3)}$ | Both signs of $B$ occur. Hermitian differences in Theorem 3. | $(1/2,-1/2)$ |
| Theorem 1 (b1) | 23–24 | Outside scope | — | A noncommuting pair is required. | — |
| Theorem 1 (b2) | 23–24 | Outside scope | — | A noncommuting pair is required. | — |
| Theorem 1 (c1) | 23–24 | Outside scope | — | A noncommuting pair is required. | — |
| Theorem 1 (c2) | 23–24 | Outside scope | — | A noncommuting pair is required. | — |
| Theorem 1 (d) | 23–24 | Outside scope | — | A noncommuting pair is required. | — |
| Theorem 2 | 28 | G3, G4, G6, G7, G8 | 7, 9, 13, 18, 22 | $AB^2=B^2A$ is idempotent. | — |
| Introduction, positive (i) | 22 | G7 | $11_{(2,4)}$ | $AB_0=0$ | $(1,1)$ |
| Introduction, positive (ii) | 22 | G3 | $6_{(1,2)}$ | $AB_0=B_0$ | $(1,-1)$ |
| Introduction, positive (iii) | 22 | G5 | $8_{(1,4)}$ | $AB_0=A$ | $(-1,1)$ |
| Introduction, positive (iv) | 22 | Outside scope | — | $AB_0\ne B_0A$ | — |
| Introduction, negative (i) | 22 | G3 | $12_{(2,5)}$ | $AB_0=0$ | $(1,-1)$ |
| Introduction, negative (ii) | 22 | G7 | $10_{(2,3)}$ | $AB_0=B_0$ | $(1,1)$ |
| Introduction, negative (iii) | 22 | G9 | $14_{(3,5)}$ | $AB_0=A$ | $(-1,-1)$ |
| Introduction, negative (iv) | 22 | Outside scope | — | $AB_0\ne B_0A$ | — |
| Equal up to sign | 22 | G1 · G2 | 1 · 3 | † $B=\pm A$ | $`a\pm b\in\{0,1\}`$ |

## Counterexample

For the reduction on p. 22 take $A=B=I$ and $(a,b)=(2,-2)$. Then $aA+bB=0$ is idempotent. The pair is absent from the list for distinct idempotents. This example does not satisfy the two-sign hypothesis of Theorem 1.

## Julia

[catalogue.jl](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/manuscript-rewrite/julia%20codes/catalogue.jl#L230)

[Comparison index](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/manuscript-rewrite/literature%20results%20comparison/README.md)
