# On linear combinations of two tripotent, idempotent, and involutive matrices

M. Sarduvan, H. Özdemir. *Applied Mathematics and Computation* **200** (2008), 401–406. [Published paper](https://doi.org/10.1016/j.amc.2007.11.019)

[Result](#result-of-the-comparison) · [Additional solutions](#additional-solutions-and-supports) · [Comparison](#comparison) · [Groups](#groups) · [Julia](#julia-implementation)

## Problem

We determine all nonzero coefficients $a,b$ for which a linear combination of two commuting matrices is tripotent, idempotent or involutive. The inputs are nonzero as in (1.1) on p. 401. Theorems 2.1–2.4 exclude equality up to sign. Theorem 2.5 allows equal inputs. In catalogue W the requirement that both signed sums be signs leaves no pair with $ab\ne0$.

| Catalogue | Inputs in coefficient order | Target |
| --- | --- | --- |
| T | involutive, involutive | tripotent |
| I | involutive, involutive | idempotent |
| V | tripotent, tripotent | involutive |
| W | involutive, involutive | involutive |
| P | idempotent, idempotent | involutive |

## Result of the comparison

Theorem 2.5(a) allows the two idempotents to coincide. This yields two complete families.

## Additional solutions and supports

**Group P1 † · System 1.** If $P_1=P_2=I$, then $aP_1+bP_2=(a+b)I$. The combination is involutive precisely when $a+b=\pm1$. The alternatives in Theorem 2.5(a) give only some points on these two lines. For instance, $(3,-2)$ also gives $I$.

### Example of an omitted solution

For Theorem 2.5 take $P_1=P_2=I$ and $(a,b)=(3,-2)$. Then $aP_1+bP_2=I$ is involutive, although none of (a1)–(a3) gives this pair.

## Comparison

| Published result | Page | Group | System | Condition | Solution |
| --- | --- | --- | --- | --- | --- |
| Theorem 2.1 | 403 | T2 | $3_{(1,2)}$ | Involutions distinct up to sign. | $(\pm1/2,\pm1/2)$ |
| 2.2 (a1) | 403 | I7, I10 | $9_{(2,4)}$, $10_{(3,4)}$, $14_{(2,3,4)}$ | Both input columns are involutive. | $(-1/2,-1/2)$ |
| 2.2 (a2) | 403 | I4, I8 | $5_{(1,2)}$, $6_{(1,3)}$, $11_{(1,2,3)}$ | Both input columns are involutive. | $(1/2,1/2)$ |
| 2.2 (a3) | 403 | I4, I7, I9 | $6_{(1,3)}$, $10_{(3,4)}$, $13_{(1,3,4)}$ | Both input columns are involutive. | $(-1/2,1/2)$ |
| 2.2 (a4) | 403 | I4, I7, I9 | $5_{(1,2)}$, $9_{(2,4)}$, $12_{(1,2,4)}$ | Both input columns are involutive. | $(1/2,-1/2)$ |
| 2.2 (b) | 403 | Outside scope | — | A noncommuting pair is required. | — |
| 2.3 (a) | 404 | V3 | $9_{(2,4)}$ | The common kernel is trivial. | $\pm(1,1)$ |
| 2.3 (b) | 404 | V3 | $9_{(2,4)}$ | The common kernel is trivial. | $\pm(1,-1)$ |
| 2.3 (c) | 404 | V2 | $10_{(3,4)}$ | The common kernel is trivial. | $\pm(2,1)$ |
| 2.3 (d) | 404 | V2 | $7_{(1,4)}$ | The common kernel is trivial. | $\pm(2,-1)$ |
| 2.3 (e) | 404 | V2 | $8_{(2,3)}$ | The common kernel is trivial. | $\pm(1,2)$ |
| 2.3 (f) | 404 | V2 | $5_{(1,2)}$ | The common kernel is trivial. | $\pm(1,-2)$ |
| 2.4 (a) | 404–405 | Empty | — | Both $a+b$ and $a-b$ must be signs. | $\varnothing$ |
| 2.4 (b) | 405 | Outside scope | — | A noncommuting pair is required. | — |
| 2.5 (a1) | 405 | P3 | $6_{(2,3)}$ | $P_1+P_2=I$ | $(\pm1,\pm1)$ |
| 2.5 (a2) | 405 | P2 · part of P1 | 4 · 1 | $P_1=I$ | $\pm(1,-2)$ |
| 2.5 (a3) | 405 | P2 · part of P1 | 5 · 1 | $P_2=I$ | $\pm(2,-1)$ |
| 2.5 (b) | 405 | Outside scope | — | A noncommuting pair is required. | — |

## One-row equations

<details>
<summary>Show the rows and their equations</summary>

Let $S$ consist of the indices of the joint eigenvalue rows that occur, after the indicated normalization. We write $F(S)$ for the set of all coefficient tuples with nonzero entries satisfying the equations indexed by $S$.

#### T · involutive, involutive → tripotent

Take $`\Gamma=\{1,0,-1\}`$. Opposite rows give the same condition. We retain the row whose first nonzero entry is 1.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1)$ | $a+b\in\Gamma$ |
| 2 | $(1,-1)$ | $a-b\in\Gamma$ |

#### I · involutive, involutive → idempotent

Take $`\Gamma=\{1,0\}`$.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1)$ | $a+b\in\Gamma$ |
| 2 | $(1,-1)$ | $a-b\in\Gamma$ |
| 3 | $(-1,1)$ | $-a+b\in\Gamma$ |
| 4 | $(-1,-1)$ | $-a-b\in\Gamma$ |

#### V · tripotent, tripotent → involutive

Take $`\Gamma=\{1,-1\}`$. Opposite rows give the same condition. We retain the row whose first nonzero entry is 1. A common kernel must be trivial since zero is excluded from the target.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1)$ | $a+b\in\Gamma$ |
| 2 | $(1,0)$ | $a\in\Gamma$ |
| 3 | $(1,-1)$ | $a-b\in\Gamma$ |
| 4 | $(0,1)$ | $b\in\Gamma$ |

#### W · involutive, involutive → involutive

Take $`\Gamma=\{1,-1\}`$. Opposite rows give the same condition. We retain the row whose first nonzero entry is 1.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1)$ | $a+b\in\Gamma$ |
| 2 | $(1,-1)$ | $a-b\in\Gamma$ |

#### P · idempotent, idempotent → involutive

Take $`\Gamma=\{1,-1\}`$. A common kernel must be trivial since zero is excluded from the target.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1)$ | $a+b\in\Gamma$ |
| 2 | $(1,0)$ | $a\in\Gamma$ |
| 3 | $(0,1)$ | $b\in\Gamma$ |

</details>

## Groups

We list all feasible systems with no zero column. An asterisk indicates that every system in the group is overdetermined. The map $\tau$ takes the solution set of the representative onto that of the member.

A dagger † indicates a group with an additional solution, family or support. We identify the affected systems in each group.

### T · involutive, involutive → tripotent

For this comparison we retain system 3.

#### Group T1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(h-t,t)\mid h\in \Gamma,\ t\ne0,\ h-t\ne0\}.
```

| Member | $\tau$ |
| --- | --- |
| $2_{(2)}$ | $(-1,2)$ |

The paper’s assumptions exclude this group.

#### Group T2

**Representative** $3_{(1,2)}$

```math
F(\{1,2\})=\{(1/2,1/2),\ (-1/2,-1/2),\ (1/2,-1/2),\ (-1/2,1/2)\}.
```

### I · involutive, involutive → idempotent

For this comparison we retain systems 5, 6, 9–14.

#### Group I1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(h-t,t)\mid h\in \Gamma,\ t\ne0,\ h-t\ne0\}.
```

The paper’s assumptions exclude this group.

#### Group I2

**Representative** $2_{(2)}$

```math
F(\{2\})=\{(h+t,t)\mid h\in \Gamma,\ t\ne0,\ h+t\ne0\}.
```

| Member | $\tau$ |
| --- | --- |
| $3_{(3)}$ | $(2,1)$ |

The paper’s assumptions exclude this group.

#### Group I3

**Representative** $4_{(4)}$

```math
F(\{4\})=\{(h-t,t)\mid h\in \{-1,0\},\ t\ne0,\ h-t\ne0\}.
```

The paper’s assumptions exclude this group.

#### Group I4

**Representative** $5_{(1,2)}$

```math
F(\{1,2\})=\{(1/2,1/2),\ (1/2,-1/2)\}.
```

| Member | $\tau$ |
| --- | --- |
| $6_{(1,3)}$ | $(2,1)$ |

#### Group I5

**Representative** $7_{(1,4)}$

```math
F(\{1,4\})=\{(-t,t)\mid t\in\mathbb C^\times\}.
```

The paper’s assumptions exclude this group.

#### Group I6

**Representative** $8_{(2,3)}$

```math
F(\{2,3\})=\{(t,t)\mid t\in\mathbb C^\times\}.
```

The paper’s assumptions exclude this group.

#### Group I7

**Representative** $9_{(2,4)}$

```math
F(\{2,4\})=\{(1/2,-1/2),\ (-1/2,-1/2)\}.
```

| Member | $\tau$ |
| --- | --- |
| $10_{(3,4)}$ | $(2,1)$ |

#### Group I8\*

**Groups I8–I10 \*.** Systems 11–14 have three equations in two unknowns. Theorem 2.2 gives the corresponding pairs.

**Representative** $11_{(1,2,3)}$

```math
F(\{1,2,3\})=\{(1/2,1/2)\}.
```

#### Group I9\*

\* Systems 12 and 13 have three equations in the two coefficients.

**Representative** $12_{(1,2,4)}$

```math
F(\{1,2,4\})=\{(1/2,-1/2)\}.
```

| Member | $\tau$ |
| --- | --- |
| $13_{(1,3,4)}$ | $(2,1)$ |

#### Group I10\*

\* System 14 has three equations in the two coefficients.

**Representative** $14_{(2,3,4)}$

```math
F(\{2,3,4\})=\{(-1/2,-1/2)\}.
```

### V · tripotent, tripotent → involutive

For this comparison we retain systems 5, 7–10.

#### Group V1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(h-t,t)\mid h\in \Gamma,\ t\ne0,\ h-t\ne0\}.
```

| Member | $\tau$ |
| --- | --- |
| $3_{(3)}$ | $(-1,2)$ |

The paper’s assumptions exclude this group.

#### Group V2

**Representative** $5_{(1,2)}$

```math
F(\{1,2\})=\{(-1,2),\ (1,-2)\}.
```

| Member | $\tau$ |
| --- | --- |
| $7_{(1,4)}$ | $(2,1)$ |
| $8_{(2,3)}$ | $(-1,2)$ |
| $10_{(3,4)}$ | $(-2,1)$ |

#### Group V3

**Representative** $9_{(2,4)}$

```math
F(\{2,4\})=\{(1,1),\ (-1,-1),\ (1,-1),\ (-1,1)\}.
```

### W · involutive, involutive → involutive

The paper’s restrictions exclude all systems in this catalogue.

#### Group W1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(h-t,t)\mid h\in \Gamma,\ t\ne0,\ h-t\ne0\}.
```

| Member | $\tau$ |
| --- | --- |
| $2_{(2)}$ | $(-1,2)$ |

The paper’s assumptions exclude this group.

### P · idempotent, idempotent → involutive

#### Group P1 †

† For $P_1=P_2=I$, Theorem 2.5(a) gives only particular points on the two lines $a+b=\pm1$.

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(h-t,t)\mid h\in \Gamma,\ t\ne0,\ h-t\ne0\}.
```

#### Group P2

**Representative** $4_{(1,2)}$

```math
F(\{1,2\})=\{(-1,2),\ (1,-2)\}.
```

| Member | $\tau$ |
| --- | --- |
| $5_{(1,3)}$ | $(2,1)$ |

#### Group P3

**Representative** $6_{(2,3)}$

```math
F(\{2,3\})=\{(1,1),\ (1,-1),\ (-1,1),\ (-1,-1)\}.
```

## Statistics, ZMC and NS

<details>
<summary>Show the counts, systems with zero columns and systems with no solution</summary>

### Statistics

| Quantity | T | I | V | W | P |
| --- | --- | --- | --- | --- | --- |
| One-row equations | 2 | 4 | 4 | 2 | 3 |
| All systems | 3 | 15 | 15 | 3 | 7 |
| Systems solved by RREF | 3 | 10 | 10 | 3 | 6 |
| Intersections | 0 | 5 | 2 | 0 | 1 |
| Feasible systems | 3 | 14 | 9 | 2 | 6 |
| Groups | 2 | 10 | 3 | 1 | 3 |
| Groups consisting entirely of overdetermined systems | 0 (0.00%) | 3 (30.00%) | 0 (0.00%) | 0 (0.00%) | 0 (0.00%) |
| Groups containing at least one overdetermined system | 0 (0.00%) | 3 (30.00%) | 0 (0.00%) | 0 (0.00%) | 0 (0.00%) |

The counts refer to the complete catalogues over $\mathbb C$ before the restrictions of the paper are imposed. Each percentage refers to the groups in the same column.

### ZMC

The following systems have a zero column. A zero column requires the corresponding input to vanish.

| Catalogue | System | Feasible systems |
| --- | --- | --- |
| T | None | None |
| I | None | None |
| V | $2_{(2)}$, $4_{(4)}$ | 2, 4 |
| W | None | None |
| P | $2_{(2)}$, $3_{(3)}$ | 2, 3 |

### NS

The following systems have no admissible solution.

| Catalogue | System |
| --- | --- |
| T | None |
| I | $15_{(1,2,3,4)}$ |
| V | $6_{(1,3)}$, $11_{(1,2,3)}$, $12_{(1,2,4)}$, $13_{(1,3,4)}$, $14_{(2,3,4)}$, $15_{(1,2,3,4)}$ |
| W | $3_{(1,2)}$ |
| P | $7_{(1,2,3)}$ |

</details>

## Julia implementation

[catalogue.jl](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/catalogue.jl)

[Comparison index](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/README.md)
