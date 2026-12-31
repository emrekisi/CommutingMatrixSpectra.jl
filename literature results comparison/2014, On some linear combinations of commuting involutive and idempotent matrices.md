# On some linear combinations of commuting involutive and idempotent matrices

M. Tošić. *Applied Mathematics and Computation* **233** (2014), 103–108. [Published paper](https://doi.org/10.1016/j.amc.2014.01.110)

[Result](#result-of-the-comparison) · [Additional solutions](#additional-solutions-and-supports) · [Comparison](#comparison) · [Groups](#groups) · [Julia](#julia-implementation)

## Problem

We consider $aI+bU$ and $aA+bB$ for involutions, and $aP+bQ$ and $aI+bP+cQ$ for idempotents. The inputs commute and the coefficients are nonzero. In the first two problems the target for $k$-potency is $`D_k=\{0\}\cup\{t\mid t^{k-1}=1\}`$. The catalogues I, P and G concern idempotency for two involutions, involution for two idempotents and involution with an identity term, respectively. In G the common kernel of the two idempotents gives row 4.

| Catalogue | Inputs in coefficient order | Target |
| --- | --- | --- |
| I | involutive, involutive | idempotent |
| P | idempotent, idempotent | involutive |
| G | identity, idempotent, idempotent | involutive |

## Result of the comparison

When a joint eigenspace is zero, the corresponding row imposes no condition. This gives further families in Theorems 3.3–3.5.

## Additional solutions and supports

**P1 † · Theorem 3.3.** If $P=Q=I$, system 1 gives the two lines $a+b=\pm1$. Parts (a2) and (a3) give only particular points on them.

**G2 † · Theorem 3.4(ii).** For $P=I$ and a nontrivial idempotent $Q$, system 5 gives $a+b=\pm1$ and $c=-2(a+b)$. Only system 5 of this group enters the comparison.

**G4 † · Theorem 3.5(ii).** If $P$ and $Q$ are nonzero and complementary, system 8 requires $a+b=\epsilon$ and $a+c=\delta$. The signs are independent. We obtain the four families $(t,\epsilon-t,\delta-t)$, where $`\epsilon,\delta\in\{-1,1\}`$ and $`t\notin\{0,\epsilon,\delta\}`$.

**Zero inputs †.** The coefficient of a zero input is arbitrary and nonzero. For $aP+bQ$ the remaining input must be $I$ with coefficient $\pm1$. For $aI+bP$ the conditions are $a+b=\pm1$ on the range of $P$ and $a=\pm1$ on its kernel whenever the respective subspaces are nonzero. The same argument applies to $aI+cQ$. For the identity term alone we require $a=\pm1$.

### Examples of omitted solutions

In Theorem 3.3 take $P=Q=I$ and $(a,b)=(3,-2)$. The result is $I$.

In Theorem 3.4 take $P=I_2$, $Q=\mathrm{diag}(1,0)$ and $(a,b,c)=(3,-2,-2)$. Then $aI+bP+cQ=\mathrm{diag}(-1,1)$.

In Theorem 3.5 take $P=\mathrm{diag}(1,0)$, $Q=I-P$ and $(a,b,c)=(2,-1,-3)$. The result is $\mathrm{diag}(1,-1)$. These involutions are obtained with coefficients absent from the respective lists.

## Comparison

| Published result | Page | Group | System | Condition | Solution |
| --- | --- | --- | --- | --- | --- |
| Theorem 2.1 (i) | 104 | K1 | Two signed sums | $v=0$ | Signed sums in K1. |
| Theorem 2.1 (ii) | 104 | K1 | Two signed sums | $u=0$ | Signed sums in K1. |
| Theorem 2.1 (iii) | 104 | K1 | Two signed sums | $uv\ne0$ | Signed sums in K1. |
| Theorem 2.3 (i) | 104 | K1 | Two signed sums | $v=0$ | Signed sums in K1. |
| Theorem 2.3 (ii) | 104 | K1 | Two signed sums | $u=0$ | Signed sums in K1. |
| Theorem 2.3 (iii) | 104 | K1 | Two signed sums | $uv\ne0$ | Signed sums in K1. |
| Corollary 2.2 | 104 | K1 | Two signed sums | $k=2$, identity first. | Signed sums in K1. |
| Corollary 2.4 | 105 | K1 | Two signed sums | $k=3$, four half pairs. | Signed sums in K1. |
| 2.5 (i) / 2.7 (i) | 105 / 106 | K2 | 12 | Even $k$ / necessary for either projector at $k=4$. | Family K2. |
| 2.6 (i) | 105 | I7, I10 | $9_{(2,4)}$, $10_{(3,4)}$, $14_{(2,3,4)}$ | Idempotency, scalar inputs allowed. | $(-1/2,-1/2)$ |
| 2.5 (ii) / 2.7 (ii) | 105 / 106 | K3 | 11 | Even $k$ / necessary for either projector at $k=4$. | Family K3. |
| 2.6 (ii) | 105 | I4, I8 | $5_{(1,2)}$, $6_{(1,3)}$, $11_{(1,2,3)}$ | Idempotency, scalar inputs allowed. | $(1/2,1/2)$ |
| 2.5 (iii) / 2.7 (iii) | 105 / 106 | K4 | 13 | Even $k$ / necessary for either projector at $k=4$. | Family K4. |
| 2.6 (iii) | 105 | I4, I7, I9 | $6_{(1,3)}$, $10_{(3,4)}$, $13_{(1,3,4)}$ | Idempotency, scalar inputs allowed. | $(-1/2,1/2)$ |
| 2.5 (iv) / 2.7 (iv) | 105 / 106 | K5 | 14 | Even $k$ / necessary for either projector at $k=4$. | Family K5. |
| 2.6 (iv) | 105 | I4, I7, I9 | $5_{(1,2)}$, $9_{(2,4)}$, $12_{(1,2,4)}$ | Idempotency, scalar inputs allowed. | $(1/2,-1/2)$ |
| 3.1 / 3.2 (i) | 106–107 | Outside scope | — | Commutativity would give $A=B$. | — |
| 3.1 / 3.2 (ii) | 106–107 | Outside scope | — | Commutativity would give $A=B$. | — |
| 3.3 (a1) | 107 | P3 | $6_{(2,3)}$ | Complementary projections. | $(\pm1,\pm1)$ |
| 3.3 (a2) | 107 | P2, part of P1 | 4, 1 | First input identity. | $\pm(1,-2)$ |
| 3.3 (a3) | 107 | P2, part of P1 | 5, 1 | Second input identity. | $\pm(2,-1)$ |
| 3.3 (b) | 107 | Outside scope | — | A noncommuting pair is required. | — |
| 3.4 (i) | 107 | Invertibility | Rows 1,2,4 | Require $a+b\ne0$ and, if row 1 occurs, $a+b+c\ne0$. | Invertibility test. |
| 3.4 (ii) | 107 | G6 · G2 | 12 · 5 | Row 2 required, row 3 forbidden. † Missing row 4 allows a free parameter. | $(a+b,c)=\pm(1,-2)$ |
| 3.5 (i) | 107–108 | Invertibility | Rows 2,3,4 | Require $a+b$ and $a+c$ nonzero only on occupied rows 2 and 3. | Invertibility test. |
| 3.5 (ii) | 107–108 | G7 · G4 | 14 · 8 | Row 1 forbidden. † Complementary projections give four lines. | $`a+b,a+c\in\{-1,1\}`$ |

## One-row equations

<details>
<summary>Show the rows and their equations</summary>

For K put $u=a+b$ and $v=a-b$. On the four signed rows the possible values are $u,v,-v,-u$. We require membership in $D_k$ on the rows present.

Let $S$ consist of the indices of the joint eigenvalue rows that occur, after the indicated normalization. We write $F(S)$ for the set of all coefficient tuples with nonzero entries satisfying the equations indexed by $S$.

#### I · involutive, involutive → idempotent

Take $`\Gamma=\{1,0\}`$.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1)$ | $a+b\in\Gamma$ |
| 2 | $(1,-1)$ | $a-b\in\Gamma$ |
| 3 | $(-1,1)$ | $-a+b\in\Gamma$ |
| 4 | $(-1,-1)$ | $-a-b\in\Gamma$ |

#### P · idempotent, idempotent → involutive

Take $`\Gamma=\{1,-1\}`$. A common kernel must be trivial since zero is excluded from the target.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1)$ | $a+b\in\Gamma$ |
| 2 | $(1,0)$ | $a\in\Gamma$ |
| 3 | $(0,1)$ | $b\in\Gamma$ |

#### G · identity, idempotent, idempotent → involutive

Take $`\Gamma=\{1,-1\}`$.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1,1)$ | $a+b+c\in\Gamma$ |
| 2 | $(1,1,0)$ | $a+b\in\Gamma$ |
| 3 | $(1,0,1)$ | $a+c\in\Gamma$ |
| 4 | $(1,0,0)$ | $a\in\Gamma$ |

</details>

## Groups

### K · Variable potency

Put $`D_k=\{0\}\cup\{t\mid t^{k-1}=1\}`$. K1 applies to $aI+bU$ for a nonscalar involution $U$ and to $aA+bB$ for odd $k$ and $A\ne\pm B$. For even $k$ and two nonscalar involutions distinct up to sign, K2–K5 use the system numbers of I.

| Group | System and row indices | All solutions |
| --- | --- | --- |
| K1 | Two signed sums | $(a,b)=((u+v)/2,(u-v)/2)$ with $u,v\in D_k,\ u\ne\pm v$. |
| K2 | 12 | $t(1,-1)/2,\ t^{k-1}=1$ |
| K3 | 11 | $t(1,1)/2,\ t^{k-1}=1$ |
| K4 | 13 | $t(-1,1)/2,\ t^{k-1}=1$ |
| K5 | 14 | $t(-1,-1)/2,\ t^{k-1}=1$ |

We list all feasible systems with no zero column. An asterisk indicates that every system in the group is overdetermined. The map $\tau$ takes the solution set of the representative onto that of the member.

A dagger † indicates a group with an additional solution, family or support. We identify the affected systems in each group.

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

**I8–I10 \*.** Systems 11–14 have three equations in two unknowns. Their solutions occur in Theorem 2.6.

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

### P · idempotent, idempotent → involutive

#### Group P1 †

† For $P=Q=I$, Theorem 3.3 gives only particular points on the lines $a+b=\pm1$.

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

### G · identity, idempotent, idempotent → involutive

For this comparison we retain systems 5, 8, 12, 14.

#### Group G1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(a,b,c)\in(\mathbb C^\times)^3\mid a+b+c\in \{1,-1\}\}.
```

The paper’s assumptions exclude this group.

#### Group G2 †

† Only system 5 enters Theorem 3.4(ii). For $P=I$ and $Q$ nontrivial, the two families satisfy $a+b=\pm1$ and $c=-2(a+b)$.

**Representative** $5_{(1,2)}$

```math
F(\{1,2\})=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a+b,c)\in \{(-1,2),\ (1,-2)\}\}.
```

| Member | $\tau$ |
| --- | --- |
| $6_{(1,3)}$ | $(1,3,2)$ |

Systems retained in this group — 5.

#### Group G3

**Representative** $7_{(1,4)}$

```math
F(\{1,4\})=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a,b+c)\in \{(1,0),\ (-1,2),\ (1,-2),\ (-1,0)\}\}.
```

The paper’s assumptions exclude this group.

#### Group G4 †

† The independent signs of $a+b$ and $a+c$ give four families for complementary nonzero idempotents in Theorem 3.5(ii).

**Representative** $8_{(2,3)}$

```math
F(\{2,3\})=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a+c,b-c)\in \{(1,0),\ (-1,2),\ (1,-2),\ (-1,0)\}\}.
```

#### Group G5

**Representative** $11_{(1,2,3)}$

```math
F(\{1,2,3\})=\{(-3,2,2),\ (3,-2,-2)\}.
```

The paper’s assumptions exclude this group.

#### Group G6

**Representative** $12_{(1,2,4)}$

```math
F(\{1,2,4\})=\{(1,-2,2),\ (-1,2,-2)\}.
```

| Member | $\tau$ |
| --- | --- |
| $13_{(1,3,4)}$ | $(1,3,2)$ |

Systems retained in this group — 12.

#### Group G7

**Representative** $14_{(2,3,4)}$

```math
F(\{2,3,4\})=\{(-1,2,2),\ (1,-2,-2)\}.
```

## Statistics, ZMC and NS

<details>
<summary>Show the counts, systems with zero columns and systems with no solution</summary>

### Statistics

The five K labels describe the signed sums for variable $k$. The numerical counts below concern the three fixed targets.

| Quantity | I | P | G |
| --- | --- | --- | --- |
| One-row equations | 4 | 3 | 4 |
| All systems | 15 | 7 | 15 |
| Systems solved by RREF | 10 | 6 | 14 |
| Intersections | 5 | 1 | 1 |
| Feasible systems | 14 | 6 | 14 |
| Groups | 10 | 3 | 7 |
| Groups consisting entirely of overdetermined systems | 3 (30.00%) | 0 (0.00%) | 0 (0.00%) |
| Groups containing at least one overdetermined system | 3 (30.00%) | 0 (0.00%) | 0 (0.00%) |

The counts refer to the complete catalogues over $\mathbb C$ before the restrictions of the paper are imposed. Each percentage refers to the groups in the same column.

### ZMC

The following systems have a zero column. A zero column requires the corresponding input to vanish.

| Catalogue | System | Feasible systems |
| --- | --- | --- |
| I | None | None |
| P | $2_{(2)}$, $3_{(3)}$ | 2, 3 |
| G | $2_{(2)}$, $3_{(3)}$, $4_{(4)}$, $9_{(2,4)}$, $10_{(3,4)}$ | 2–4, 9, 10 |

### NS

For K we discard a choice with $u=\pm v$, since a coefficient would vanish.

The following systems have no admissible solution.

| Catalogue | System |
| --- | --- |
| I | $15_{(1,2,3,4)}$ |
| P | $7_{(1,2,3)}$ |
| G | $15_{(1,2,3,4)}$ |

</details>

## Julia implementation

[catalogue.jl](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/catalogue.jl)

[Comparison index](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/README.md)
