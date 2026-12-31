# Generalized quadraticity of linear combination of two generalized quadratic matrices

T. Petik, M. Uç, H. Özdemir. *Linear and Multilinear Algebra* **63** (2015), 2430–2439. [Published paper](https://doi.org/10.1080/03081087.2015.1016886)

[Result](#result-of-the-comparison) · [Additional solutions](#additional-solutions-and-supports) · [Comparison](#comparison) · [Groups](#groups) · [Julia](#julia-implementation)

## Problem

We consider a linear combination $aA_1+bA_2$ of two commuting generalized quadratic matrices, where $ab\ne0$. We work on $`\mathrm{ran}\,P`$, since the inputs vanish on $\ker P$. In Theorem 2.1 the normalized idempotents are nonzero and distinct. In Corollary 2.5 equal and zero idempotents must also be considered. P, I, W and V refer to the fixed spectra of Corollaries 2.2–2.5, respectively.

| Catalogue | Inputs in coefficient order | Target |
| --- | --- | --- |
| P | idempotent, idempotent | idempotent |
| I | involutive, involutive | idempotent |
| W | involutive, involutive | involutive |
| V | idempotent, idempotent | involutive |

## Result of the comparison

The additional cases concern Corollary 2.5. Theorem 2.1 requires the normalized idempotents to be nonzero and distinct.

## Additional solutions and supports

**V1 † · System 1.** When $P_1=P_2=I$, the combination is involutive precisely when $a+b=\pm1$. Corollary 2.5(i2) and (i3) give only particular points on these lines.

**Zero inputs †.** If one idempotent is zero, the other must be $I$ with coefficient $\pm1$. The coefficient of the zero input can be any nonzero number.

### Examples of omitted solutions

In Corollary 2.5 the pair $(3,-2)$ for $(I,I)$ and the pair $(1,3)$ for $(I,0)$ both give $I$. Neither pair is covered for the indicated inputs by (i1)–(i3).

## Comparison

| Published result | Page | Group | System | Condition | Solution |
| --- | --- | --- | --- | --- | --- |
| Theorem 1.1 (i) | 2 | Reduction | — | The quadratic equation on the range of $P$, zero on its kernel. | — |
| 1.1 (ii) | 2 | Reduction | — | Write the two spectral summands with disjoint projections adding to $P$. | — |
| 1.1 (iii) | 2 | Reduction | — | Substitute $Y=P-X$ to get $(\alpha-\beta)X+\beta P$. | — |
| 2.1 (i.a) / 2.7 (i) | 3 / 8–9 | Q2, Q4 | BC, BCD | Disjoint inputs after normalization. | Use the row equations on Q2, Q4. |
| 2.1 (i.b), $i=1$ / 2.7 (ii) | 3 / 8–9 | Q6, Q8 | ABD, AB | $P_2$ strictly contained in $P_1$. | Use the row equations on Q6, Q8. |
| 2.1 (i.b), $i=2$ / 2.7 (ii) | 3 / 8–9 | Q3, Q9 | ACD, AC | Reverse containment. | Use the row equations on Q3, Q9. |
| 2.1 (i.c) / 2.7 (iii) | 3 / 8–9 | Q5 | ABC | Overlap without containment. | Use the row equations on Q5. |
| Theorem 2.1 (ii) | 3 | Outside scope | — | A noncommuting pair is required. | — |
| 2.2 (i1) | 6 | P3 | $6_{(2,3)}$ | The stated input specialization. | $(1,1)$ |
| 2.2 (i2) | 6 | P2 | $4_{(1,2)}$ | The stated input specialization. | $(1,-1)$ |
| 2.2 (i3) | 6 | P2 | $5_{(1,3)}$ | The stated input specialization. | $(-1,1)$ |
| 2.3 (i.a) | 6–7 | I7, I10 | $9_{(2,4)}$, $10_{(3,4)}$, $14_{(2,3,4)}$ | The stated input specialization. | $(-1/2,-1/2)$ |
| 2.3 (i.b) | 6–7 | I4, I8 | $5_{(1,2)}$, $6_{(1,3)}$, $11_{(1,2,3)}$ | The stated input specialization. | $(1/2,1/2)$ |
| 2.3 (i.c) | 6–7 | I4, I7, I9 | $6_{(1,3)}$, $10_{(3,4)}$, $13_{(1,3,4)}$ | The stated input specialization. | $(-1/2,1/2)$ |
| 2.3 (i.d) | 6–7 | I4, I7, I9 | $5_{(1,2)}$, $9_{(2,4)}$, $12_{(1,2,4)}$ | The stated input specialization. | $(1/2,-1/2)$ |
| 2.4 (i) | 7 | Empty | — | Distinct up to sign. | $\varnothing$ |
| 2.5 (i1) | 8 | V3 | $6_{(2,3)}$ | Complementary inputs, also some zero cases. | $(\pm1,\pm1)$ |
| 2.5 (i2) | 8 | V2 · part of V1 | 4 · 1 | First input is the identity. | $\pm(1,-2)$ |
| 2.5 (i3) | 8 | V2 · part of V1 | 5 · 1 | Second input is the identity. | $\pm(2,-1)$ |
| 2.2 (ii) | 6 | Outside scope | — | A noncommuting pair is required. | — |
| 2.3 (ii) | 6–7 | Outside scope | — | A noncommuting pair is required. | — |
| 2.4 (ii) | 7 | Outside scope | — | A noncommuting pair is required. | — |
| 2.5 (ii) | 8 | Outside scope | — | A noncommuting pair is required. | — |
| 2.6 | 8 | Outside scope | — | Noncommuting inputs. | — |

## One-row equations

<details>
<summary>Show the rows and their equations</summary>

Write $A_i=\beta_i I+(\alpha_i-\beta_i)P_i$, with $P_i^2=P_i$ and $\alpha_i\ne\beta_i$. Put $z=a\beta_1+b\beta_2$, $u=a(\alpha_1-\beta_1)$, $v=b(\alpha_2-\beta_2)$ and $`H=\{\lambda,\mu\}`$.

| Label | Row of $(P_1,P_2)$ | Value |
| --- | --- | --- |
| A | $(1,1)$ | $z+u+v$ |
| B | $(1,0)$ | $z+u$ |
| C | $(0,1)$ | $z+v$ |
| D | $(0,0)$ | $z$ |

Every occupied value must belong to $H$.

Let $S$ consist of the indices of the joint eigenvalue rows that occur, after the indicated normalization. We write $F(S)$ for the set of all coefficient tuples with nonzero entries satisfying the equations indexed by $S$.

#### P · idempotent, idempotent → idempotent

Take $`\Gamma=\{1,0\}`$. The zero row imposes no condition.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1)$ | $a+b\in\Gamma$ |
| 2 | $(1,0)$ | $a\in\Gamma$ |
| 3 | $(0,1)$ | $b\in\Gamma$ |

#### I · involutive, involutive → idempotent

Take $`\Gamma=\{1,0\}`$.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1)$ | $a+b\in\Gamma$ |
| 2 | $(1,-1)$ | $a-b\in\Gamma$ |
| 3 | $(-1,1)$ | $-a+b\in\Gamma$ |
| 4 | $(-1,-1)$ | $-a-b\in\Gamma$ |

#### W · involutive, involutive → involutive

Take $`\Gamma=\{1,-1\}`$. Opposite rows give the same condition. We retain the row whose first nonzero entry is 1.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1)$ | $a+b\in\Gamma$ |
| 2 | $(1,-1)$ | $a-b\in\Gamma$ |

#### V · idempotent, idempotent → involutive

Take $`\Gamma=\{1,-1\}`$. A common kernel must be trivial since zero is excluded from the target.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1)$ | $a+b\in\Gamma$ |
| 2 | $(1,0)$ | $a\in\Gamma$ |
| 3 | $(0,1)$ | $b\in\Gamma$ |

</details>

## Groups

### Variable quadratic roots

For each assignment take two independent original rows $(x,y)$ and $(x^\prime,y^\prime)$ with assigned values $h_1,h_2$. The corresponding pair is

```math
(a,b)=\frac{(h_1y^\prime-h_2y,\ xh_2-x^\prime h_1)}{xy^\prime-x^\prime y}.
```

We retain the pair if $ab\ne0$ and all remaining equations hold. At rank one we take the line $ax+by=h_1$ of a nonzero row, subject to consistency and $ab\ne0$. A zero row requires zero output. At rank zero all pairs with $ab\ne0$ satisfy the row equations if every assigned value is zero. The union over the admissible assignments gives the full solution set. The following labels refer to support types for variable roots.

| Type | Support | Complete test for the assigned values |
| --- | --- | --- |
| Q1 | AD | Excluded by equality. |
| Q2 | BC | Both values in $H$. Use the line test if dependent. |
| Q3 | ACD | $A=D$ and $C$ is the other target. |
| Q4 | BCD | $B=C$ and $D$ is the other target. |
| Q5 | ABC | $B=C$ and $A$ is the other target. |
| Q6 | ABD | $A=D$ and $B$ is the other target. |
| Q7 | ABCD | Impossible for two target values. |
| Q8 | AB | Both values in $H$. |
| Q9 | AC | Both values in $H$. |

We list all feasible systems with no zero column. An asterisk indicates that every system in the group is overdetermined. The map $\tau$ takes the solution set of the representative onto that of the member.

A dagger † indicates a group with an additional solution, family or support. We identify the affected systems in each group.

### P · idempotent, idempotent → idempotent

For this comparison we retain systems 4–6.

#### Group P1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(h-t,t)\mid h\in \Gamma,\ t\ne0,\ h-t\ne0\}.
```

The paper’s assumptions exclude this group.

#### Group P2

**Representative** $4_{(1,2)}$

```math
F(\{1,2\})=\{(1,-1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $5_{(1,3)}$ | $(2,1)$ |

#### Group P3

**Representative** $6_{(2,3)}$

```math
F(\{2,3\})=\{(1,1)\}.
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

**I8–I10 \*.** Systems 11–14 have three equations in two unknowns. Their solutions occur in Corollary 2.3.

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

### V · idempotent, idempotent → involutive

#### Group V1 †

† Corollary 2.5(i2) and (i3) give only particular points on the lines $a+b=\pm1$ for equal inputs.

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(h-t,t)\mid h\in \Gamma,\ t\ne0,\ h-t\ne0\}.
```

#### Group V2

**Representative** $4_{(1,2)}$

```math
F(\{1,2\})=\{(-1,2),\ (1,-2)\}.
```

| Member | $\tau$ |
| --- | --- |
| $5_{(1,3)}$ | $(2,1)$ |

#### Group V3

**Representative** $6_{(2,3)}$

```math
F(\{2,3\})=\{(1,1),\ (1,-1),\ (-1,1),\ (-1,-1)\}.
```

## Statistics, ZMC and NS

<details>
<summary>Show the counts, systems with zero columns and systems with no solution</summary>

### Statistics

The four labelled rows give 15 nonempty subsets before imposing the input conditions. Eight supports satisfy the restrictions on the normalized idempotents in Theorem 2.1. For variable roots the ranks, feasibility and group counts depend on the root values. The numerical counts below concern the fixed specializations.

| Quantity | P | I | W | V |
| --- | --- | --- | --- | --- |
| One-row equations | 3 | 4 | 2 | 3 |
| All systems | 7 | 15 | 3 | 7 |
| Systems solved by RREF | 6 | 10 | 3 | 6 |
| Intersections | 1 | 5 | 0 | 1 |
| Feasible systems | 6 | 14 | 2 | 6 |
| Groups | 3 | 10 | 1 | 3 |
| Groups consisting entirely of overdetermined systems | 0 (0.00%) | 3 (30.00%) | 0 (0.00%) | 0 (0.00%) |
| Groups containing at least one overdetermined system | 0 (0.00%) | 3 (30.00%) | 0 (0.00%) | 0 (0.00%) |

The counts refer to the complete catalogues over $\mathbb C$ before the restrictions of the paper are imposed. Each percentage refers to the groups in the same column.

### ZMC

For variable roots, a column is zero precisely when every occupied entry in it is zero. Where a zero input is allowed, delete that column and leave its coefficient arbitrary and nonzero.

The following systems have a zero column. A zero column requires the corresponding input to vanish.

| Catalogue | System | Feasible systems |
| --- | --- | --- |
| P | $2_{(2)}$, $3_{(3)}$ | 2, 3 |
| I | None | None |
| W | None | None |
| V | $2_{(2)}$, $3_{(3)}$ | 2, 3 |

### NS

In Q the four rows ABCD cannot all occur with only two output values. Other exclusions depend on the prescribed roots.

The following systems have no admissible solution.

| Catalogue | System |
| --- | --- |
| P | $7_{(1,2,3)}$ |
| I | $15_{(1,2,3,4)}$ |
| W | $3_{(1,2)}$ |
| V | $7_{(1,2,3)}$ |

</details>

## Julia implementation

[catalogue.jl](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/catalogue.jl)

[Comparison index](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/README.md)
