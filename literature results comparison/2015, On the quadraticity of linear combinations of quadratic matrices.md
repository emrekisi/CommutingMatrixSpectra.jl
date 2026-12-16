# On the quadraticity of linear combinations of quadratic matrices

M. Uç, H. Özdemir, A. Y. Özban. *Linear and Multilinear Algebra* **63** (2015), 1125–1137. [Published paper](https://doi.org/10.1080/03081087.2014.922967)

## Our solution

### Problem

Let $A_1,A_2$ be commuting quadratic matrices, each attaining its two distinct roots. We determine all nonzero coefficients $a,b$ for which $aA_1+bA_2$ satisfies the prescribed quadratic equation. The catalogues P, W, I, V, J and K correspond to Corollaries 2.4–2.9, respectively. The last two corollaries require distinct inputs and thus allow opposite involutions.

| Catalogue | Inputs in coefficient order | Target |
| --- | --- | --- |
| P | idempotent, idempotent | idempotent |
| W | idempotent, idempotent | involutive |
| I | idempotent, involutive | idempotent |
| V | idempotent, involutive | involutive |
| J | involutive, involutive | idempotent |
| K | involutive, involutive | involutive |

### Statistics

The four labelled rows give 15 nonempty subsets before imposing the input conditions. Seven supports attain both roots of each input. For variable roots the ranks, feasibility and group counts depend on the root values. The numerical counts below concern the fixed specializations.

| Quantity | P | W | I | V | J | K |
| --- | --- | --- | --- | --- | --- | --- |
| One-row equations | 3 | 3 | 4 | 4 | 4 | 2 |
| All systems | 7 | 7 | 15 | 15 | 15 | 3 |
| Systems solved by RREF | 6 | 6 | 10 | 10 | 10 | 3 |
| Intersections | 1 | 1 | 2 | 2 | 5 | 0 |
| Feasible systems | 6 | 6 | 9 | 11 | 14 | 2 |
| Groups | 3 | 3 | 7 | 4 | 10 | 1 |
| Groups consisting entirely of overdetermined systems | 0 (0.00%) | 0 (0.00%) | 0 (0.00%) | 0 (0.00%) | 3 (30.00%) | 0 (0.00%) |
| Groups containing at least one overdetermined system | 0 (0.00%) | 0 (0.00%) | 0 (0.00%) | 2 (50.00%) | 3 (30.00%) | 0 (0.00%) |

The counts refer to the complete catalogues over $\mathbb C$ before the restrictions of the paper are imposed. Each percentage refers to the groups in the same column.

### One-row equations

Write $A_i=\beta_i I+(\alpha_i-\beta_i)P_i$, with $P_i^2=P_i$ and $\alpha_i\ne\beta_i$. Put $z=a\beta_1+b\beta_2$, $u=a(\alpha_1-\beta_1)$, $v=b(\alpha_2-\beta_2)$ and $`H=\{\alpha_3,\beta_3\}`$.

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

#### W · idempotent, idempotent → involutive

Take $`\Gamma=\{1,-1\}`$. A common kernel must be trivial since zero is excluded from the target.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1)$ | $a+b\in\Gamma$ |
| 2 | $(1,0)$ | $a\in\Gamma$ |
| 3 | $(0,1)$ | $b\in\Gamma$ |

#### I · idempotent, involutive → idempotent

Take $`\Gamma=\{1,0\}`$.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1)$ | $a+b\in\Gamma$ |
| 2 | $(1,-1)$ | $a-b\in\Gamma$ |
| 3 | $(0,1)$ | $b\in\Gamma$ |
| 4 | $(0,-1)$ | $-b\in\Gamma$ |

#### V · idempotent, involutive → involutive

Take $`\Gamma=\{1,-1\}`$.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1)$ | $a+b\in\Gamma$ |
| 2 | $(1,-1)$ | $a-b\in\Gamma$ |
| 3 | $(0,1)$ | $b\in\Gamma$ |
| 4 | $(0,-1)$ | $-b\in\Gamma$ |

#### J · involutive, involutive → idempotent

Take $`\Gamma=\{1,0\}`$.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1)$ | $a+b\in\Gamma$ |
| 2 | $(1,-1)$ | $a-b\in\Gamma$ |
| 3 | $(-1,1)$ | $-a+b\in\Gamma$ |
| 4 | $(-1,-1)$ | $-a-b\in\Gamma$ |

#### K · involutive, involutive → involutive

Take $`\Gamma=\{1,-1\}`$. Opposite rows give the same condition. We retain the row whose first nonzero entry is 1.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1)$ | $a+b\in\Gamma$ |
| 2 | $(1,-1)$ | $a-b\in\Gamma$ |

### ZMC

Both inputs attain all their prescribed roots. A zero column is therefore impossible.

The following systems have a zero column. A zero column requires the corresponding input to vanish.

| Catalogue | System | Feasible systems |
| --- | --- | --- |
| P | $2_{(2)}$, $3_{(3)}$ | 2, 3 |
| W | $2_{(2)}$, $3_{(3)}$ | 2, 3 |
| I | $3_{(3)}$, $4_{(4)}$, $10_{(3,4)}$ | 3, 4 |
| V | $3_{(3)}$, $4_{(4)}$, $10_{(3,4)}$ | 3, 4, 10 |
| J | None | None |
| K | None | None |

### NS

In Q the four rows ABCD cannot all occur with only two output values. Other exclusions depend on the prescribed roots.

The following systems have no admissible solution.

| Catalogue | System |
| --- | --- |
| P | $7_{(1,2,3)}$ |
| W | $7_{(1,2,3)}$ |
| I | $10_{(3,4)}$, $11_{(1,2,3)}$, $12_{(1,2,4)}$, $13_{(1,3,4)}$, $14_{(2,3,4)}$, $15_{(1,2,3,4)}$ |
| V | $5_{(1,2)}$, $11_{(1,2,3)}$, $12_{(1,2,4)}$, $15_{(1,2,3,4)}$ |
| J | $15_{(1,2,3,4)}$ |
| K | $3_{(1,2)}$ |

### Groups

#### Variable quadratic roots

For each assignment take two independent original rows $(x,y)$ and $(x^\prime,y^\prime)$ with assigned values $h_1,h_2$. The corresponding pair is

```math
(a,b)=\frac{(h_1y^\prime-h_2y,\ xh_2-x^\prime h_1)}{xy^\prime-x^\prime y}.
```

We retain the pair if $ab\ne0$ and all remaining equations hold. At rank one we take the line $ax+by=h_1$ of a nonzero row, subject to consistency and $ab\ne0$. A zero row requires zero output. At rank zero all pairs with $ab\ne0$ satisfy the row equations if every assigned value is zero. The union over the admissible assignments gives the full solution set. The following labels refer to support types for variable roots.

| Type | Support | Complete test for the assigned values |
| --- | --- | --- |
| Q1 | AD | Both values in $H$. Use the line test if dependent. |
| Q2 | BC | Both values in $H$. Use the line test if dependent. |
| Q3 | ACD | $A=D$ and $C$ is the other target. |
| Q4 | BCD | $B=C$ and $D$ is the other target. |
| Q5 | ABC | $B=C$ and $A$ is the other target. |
| Q6 | ABD | $A=D$ and $B$ is the other target. |
| Q7 | ABCD | Impossible for two target values. |

We list all feasible systems with no zero column. An asterisk indicates that every system in the group is overdetermined. The map $\tau$ takes the solution set of the representative onto that of the member.

A dagger † indicates a group with an additional solution, family or support. The affected systems are specified below.

#### P · idempotent, idempotent → idempotent

For this comparison we retain systems 4–6.

##### Group P1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(h-t,t)\mid h\in \Gamma,\ t\ne0,\ h-t\ne0\}.
```

The paper’s assumptions exclude this group.

##### Group P2

**Representative** $4_{(1,2)}$

```math
F(\{1,2\})=\{(1,-1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $5_{(1,3)}$ | $(2,1)$ |

##### Group P3

**Representative** $6_{(2,3)}$

```math
F(\{2,3\})=\{(1,1)\}.
```

#### W · idempotent, idempotent → involutive

For this comparison we retain systems 6.

##### Group W1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(h-t,t)\mid h\in \Gamma,\ t\ne0,\ h-t\ne0\}.
```

The paper’s assumptions exclude this group.

##### Group W2

**Representative** $4_{(1,2)}$

```math
F(\{1,2\})=\{(-1,2),\ (1,-2)\}.
```

| Member | $\tau$ |
| --- | --- |
| $5_{(1,3)}$ | $(2,1)$ |

The paper’s assumptions exclude this group.

##### Group W3

**Representative** $6_{(2,3)}$

```math
F(\{2,3\})=\{(1,1),\ (1,-1),\ (-1,1),\ (-1,-1)\}.
```

#### I · idempotent, involutive → idempotent

For this comparison we retain systems 7, 8.

##### Group I1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(h-t,t)\mid h\in \Gamma,\ t\ne0,\ h-t\ne0\}.
```

The paper’s assumptions exclude this group.

##### Group I2

**Representative** $2_{(2)}$

```math
F(\{2\})=\{(h+t,t)\mid h\in \Gamma,\ t\ne0,\ h+t\ne0\}.
```

The paper’s assumptions exclude this group.

##### Group I3

**Representative** $5_{(1,2)}$

```math
F(\{1,2\})=\{(1/2,1/2),\ (1/2,-1/2)\}.
```

The paper’s assumptions exclude this group.

##### Group I4

**Representative** $6_{(1,3)}$

```math
F(\{1,3\})=\{(-1,1)\}.
```

The paper’s assumptions exclude this group.

##### Group I5

**Representative** $7_{(1,4)}$

```math
F(\{1,4\})=\{(2,-1),\ (1,-1)\}.
```

##### Group I6

**Representative** $8_{(2,3)}$

```math
F(\{2,3\})=\{(2,1),\ (1,1)\}.
```

##### Group I7

**Representative** $9_{(2,4)}$

```math
F(\{2,4\})=\{(-1,-1)\}.
```

The paper’s assumptions exclude this group.

#### V · idempotent, involutive → involutive

For this comparison we retain systems 7, 8, 13, 14.

##### Group V1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(h-t,t)\mid h\in \Gamma,\ t\ne0,\ h-t\ne0\}.
```

The paper’s assumptions exclude this group.

##### Group V2

**Representative** $2_{(2)}$

```math
F(\{2\})=\{(h+t,t)\mid h\in \Gamma,\ t\ne0,\ h+t\ne0\}.
```

The paper’s assumptions exclude this group.

##### Group V3

**Representative** $6_{(1,3)}$

```math
F(\{1,3\})=\{(2,-1),\ (-2,1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $7_{(1,4)}$ | $(1,2)$ |
| $13_{(1,3,4)}$ | $(1,2)$ |

Systems retained in this group — 7, 13.

##### Group V4

**Representative** $8_{(2,3)}$

```math
F(\{2,3\})=\{(2,1),\ (-2,-1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $9_{(2,4)}$ | $(1,2)$ |
| $14_{(2,3,4)}$ | $(1,2)$ |

Systems retained in this group — 8, 14.

#### J · involutive, involutive → idempotent

For this comparison we retain systems 8, 11–14.

##### Group J1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(h-t,t)\mid h\in \Gamma,\ t\ne0,\ h-t\ne0\}.
```

The paper’s assumptions exclude this group.

##### Group J2

**Representative** $2_{(2)}$

```math
F(\{2\})=\{(h+t,t)\mid h\in \Gamma,\ t\ne0,\ h+t\ne0\}.
```

| Member | $\tau$ |
| --- | --- |
| $3_{(3)}$ | $(2,1)$ |

The paper’s assumptions exclude this group.

##### Group J3

**Representative** $4_{(4)}$

```math
F(\{4\})=\{(h-t,t)\mid h\in \{-1,0\},\ t\ne0,\ h-t\ne0\}.
```

The paper’s assumptions exclude this group.

##### Group J4

**Representative** $5_{(1,2)}$

```math
F(\{1,2\})=\{(1/2,1/2),\ (1/2,-1/2)\}.
```

| Member | $\tau$ |
| --- | --- |
| $6_{(1,3)}$ | $(2,1)$ |

The paper’s assumptions exclude this group.

##### Group J5

**Representative** $7_{(1,4)}$

```math
F(\{1,4\})=\{(-t,t)\mid t\in\mathbb C^\times\}.
```

The paper’s assumptions exclude this group.

##### Group J6 †

**Representative** $8_{(2,3)}$

```math
F(\{2,3\})=\{(t,t)\mid t\in\mathbb C^\times\}.
```

##### Group J7

**Representative** $9_{(2,4)}$

```math
F(\{2,4\})=\{(1/2,-1/2),\ (-1/2,-1/2)\}.
```

| Member | $\tau$ |
| --- | --- |
| $10_{(3,4)}$ | $(2,1)$ |

The paper’s assumptions exclude this group.

##### Group J8\*

**Representative** $11_{(1,2,3)}$

```math
F(\{1,2,3\})=\{(1/2,1/2)\}.
```

##### Group J9\*

**Representative** $12_{(1,2,4)}$

```math
F(\{1,2,4\})=\{(1/2,-1/2)\}.
```

| Member | $\tau$ |
| --- | --- |
| $13_{(1,3,4)}$ | $(2,1)$ |

##### Group J10\*

**Representative** $14_{(2,3,4)}$

```math
F(\{2,3,4\})=\{(-1/2,-1/2)\}.
```

#### K · involutive, involutive → involutive

For this comparison we retain systems 2.

##### Group K1 †

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(h-t,t)\mid h\in \Gamma,\ t\ne0,\ h-t\ne0\}.
```

| Member | $\tau$ |
| --- | --- |
| $2_{(2)}$ | $(-1,2)$ |

Systems retained in this group — 2. † System 2 gives the two lines $a-b=\pm1$ for opposite involutions.

### Additional solutions †

† In J6 and K1 take $B=-A$ with both signs in the spectrum of $A$. Corollary 2.8 omits the line $a-b=0$. Corollary 2.9 omits the lines $a-b=\pm1$. If opposite inputs are also excluded, the three-block cases of Corollary 2.8 are exhaustive and Corollary 2.9 has no commuting solution.

## Comparison

| Published result | Page | Group | System | Condition | Solution |
| --- | --- | --- | --- | --- | --- |
| Theorem 2.2 | 5 | Outside scope | — | Noncommuting inputs. | — |
| 2.3 (1) | 5–6 | Q1 | AD | Independent. | Use the row equations on Q1. |
| 2.3 (1) | 5–6 | Q1 | AD | Dependent. Pivot on a nonzero row. | Use the row equations on Q1. |
| 2.3 (2) | 5–6 | Q2 | BC | Independent. | Use the row equations on Q2. |
| 2.3 (2) | 5–6 | Q2 | BC | Dependent. Pivot on a nonzero row. | Use the row equations on Q2. |
| 2.3 (3) | 5–6 | Q3 | ACD | Three blocks. | Use the row equations on Q3. |
| 2.3 (4) | 5–6 | Q4 | BCD | Three blocks. | Use the row equations on Q4. |
| 2.3 (5) | 5–6 | Q5 | ABC | Three blocks. | Use the row equations on Q5. |
| 2.3 (6) | 5–6 | Q6 | ABD | Three blocks. | Use the row equations on Q6. |
| 2.4 (1) (a) | 9 | P3 | $6_{(2,3)}$ | Complementary | Corresponding subset of $F(S)$. |
| 2.4 (1) (b) | 9 | P2 | $5_{(1,3)}$ | Contained | Corresponding subset of $F(S)$. |
| 2.4 (1) (c) | 9 | P3 | $6_{(2,3)}$ | Disjoint with kernel | Corresponding subset of $F(S)$. |
| 2.4 (1) (d) | 9 | P2 | $4_{(1,2)}$ | Containing | Corresponding subset of $F(S)$. |
| 2.4 (2) | 9 | Outside scope | — | A noncommuting pair is required. | — |
| 2.5 (1) | 9 | W3 | $6_{(2,3)}$ | All displayed signs for this system. | Corresponding subset of $F(S)$. |
| 2.5 (2) | 9 | Outside scope | — | A noncommuting pair is required. | — |
| 2.6 (1) (a) | 9–10 | I5 | $7_{(1,4)}$ | The stated input specialization. | $(2,-1)$ |
| 2.6 (1) (b) | 9–10 | I5 | $7_{(1,4)}$ | The stated input specialization. | $(1,-1)$ |
| 2.6 (1) (c) | 9–10 | I6 | $8_{(2,3)}$ | The stated input specialization. | $(2,1)$ |
| 2.6 (1) (d) | 9–10 | I6 | $8_{(2,3)}$ | The stated input specialization. | $(1,1)$ |
| 2.6 (2) | 9–10 | Outside scope | — | A noncommuting pair is required. | — |
| 2.7 (1) (a) | 10 | V3 | $7_{(1,4)}$ | All displayed signs for this system. | Corresponding subset of $F(S)$. |
| 2.7 (1) (b) | 10 | V4 | $8_{(2,3)}$ | All displayed signs for this system. | Corresponding subset of $F(S)$. |
| 2.7 (1) (c) | 10 | V3 | $13_{(1,3,4)}$ | All displayed signs for this system. | Corresponding subset of $F(S)$. |
| 2.7 (1) (d) | 10 | V4 | $14_{(2,3,4)}$ | All displayed signs for this system. | Corresponding subset of $F(S)$. |
| 2.7 (2) | 10 | Outside scope | — | A noncommuting pair is required. | — |
| 2.8 (1) (a) | 10 | J9 | $13_{(1,3,4)}$ | All displayed signs for this system. | Corresponding subset of $F(S)$. |
| 2.8 (1) (b) | 10 | J10 | $14_{(2,3,4)}$ | All displayed signs for this system. | Corresponding subset of $F(S)$. |
| 2.8 (1) (c) | 10 | J8 | $11_{(1,2,3)}$ | All displayed signs for this system. | Corresponding subset of $F(S)$. |
| 2.8 (1) (d) | 10 | J9 | $12_{(1,2,4)}$ | All displayed signs for this system. | Corresponding subset of $F(S)$. |
| 2.8 (2) | 10 | Outside scope | — | A noncommuting pair is required. | — |
| 2.9 (1) | 11 | K1 | $2_{(2)}$ | The paper states impossibility. Opposite inputs give this system. | † $a-b=\pm1$ |
| 2.9 (2) | 11 | Outside scope | — | A noncommuting pair is required. | — |

## Counterexample

Let $A=\mathrm{diag}(1,-1)$ and $B=-A$. These are distinct involutions. The coefficients $(1,1)$ give the zero idempotent, and $(2,1)$ give the involution $A$. The two pairs are absent from the respective alternatives in Corollaries 2.8 and 2.9.

## Julia

[catalogue.jl](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/manuscript-rewrite/julia%20codes/catalogue.jl#L230)

[Comparison index](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/manuscript-rewrite/literature%20results%20comparison/README.md)
