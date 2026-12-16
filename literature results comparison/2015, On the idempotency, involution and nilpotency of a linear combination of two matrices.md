# On the idempotency, involution and nilpotency of a linear combination of two matrices

C. Xu. *Linear and Multilinear Algebra* **63** (2015), 1664–1677. [Published paper](https://doi.org/10.1080/03081087.2014.966646)

## Our solution

### Problem

We consider nonzero commuting inputs and nonzero coefficients. A square-zero linear combination of simultaneously diagonalizable matrices vanishes. In the first two problems (N and Z) we therefore take the target to be $`\{0\}`$ and then set $(a,b)=(1,c)$. In I and V we determine when $aP+bQ$ is idempotent and involutive, respectively, for a tripotent $P$ and an involution $Q$. The negative eigenspace of $P$ carries the block $-I$. Cancellation requires equality of the signed terms with opposite signs.

| Catalogue | Inputs in coefficient order | Target |
| --- | --- | --- |
| N | idempotent, idempotent | zero |
| Z | idempotent, tripotent | zero |
| I | tripotent, involutive | idempotent |
| V | tripotent, involutive | involutive |

### Statistics

| Quantity | N | Z | I | V |
| --- | --- | --- | --- | --- |
| One-row equations | 3 | 5 | 6 | 3 |
| All systems | 7 | 31 | 63 | 7 |
| Systems solved by RREF | 3 | 15 | 21 | 6 |
| Intersections | 0 | 0 | 17 | 0 |
| Feasible systems | 1 | 2 | 28 | 5 |
| Groups | 1 | 2 | 22 | 2 |
| Groups consisting entirely of overdetermined systems | 0 (0.00%) | 0 (0.00%) | 4 (18.18%) | 0 (0.00%) |
| Groups containing at least one overdetermined system | 0 (0.00%) | 0 (0.00%) | 8 (36.36%) | 0 (0.00%) |

The counts refer to the complete catalogues over $\mathbb C$ before the restrictions of the paper are imposed. Each percentage refers to the groups in the same column.

### One-row equations

Let $S$ consist of the indices of the joint eigenvalue rows that occur, after the indicated normalization. We write $F(S)$ for the set of all coefficient tuples with nonzero entries satisfying the equations indexed by $S$.

#### N · idempotent, idempotent → zero

Take $`\Gamma=\{0\}`$. The zero row imposes no condition.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1)$ | $a+b\in\Gamma$ |
| 2 | $(1,0)$ | $a\in\Gamma$ |
| 3 | $(0,1)$ | $b\in\Gamma$ |

#### Z · idempotent, tripotent → zero

Take $`\Gamma=\{0\}`$. The zero row imposes no condition.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1)$ | $a+b\in\Gamma$ |
| 2 | $(1,0)$ | $a\in\Gamma$ |
| 3 | $(1,-1)$ | $a-b\in\Gamma$ |
| 4 | $(0,1)$ | $b\in\Gamma$ |
| 5 | $(0,-1)$ | $-b\in\Gamma$ |

#### I · tripotent, involutive → idempotent

Take $`\Gamma=\{1,0\}`$.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1)$ | $a+b\in\Gamma$ |
| 2 | $(1,-1)$ | $a-b\in\Gamma$ |
| 3 | $(0,1)$ | $b\in\Gamma$ |
| 4 | $(0,-1)$ | $-b\in\Gamma$ |
| 5 | $(-1,1)$ | $-a+b\in\Gamma$ |
| 6 | $(-1,-1)$ | $-a-b\in\Gamma$ |

#### V · tripotent, involutive → involutive

Take $`\Gamma=\{1,-1\}`$. Opposite rows give the same condition. We retain the row whose first nonzero entry is 1.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1)$ | $a+b\in\Gamma$ |
| 2 | $(1,-1)$ | $a-b\in\Gamma$ |
| 3 | $(0,1)$ | $b\in\Gamma$ |

### ZMC

The following systems have a zero column. A zero column requires the corresponding input to vanish.

| Catalogue | System | Feasible systems |
| --- | --- | --- |
| N | $2_{(2)}$, $3_{(3)}$ | None |
| Z | $2_{(2)}$, $4_{(4)}$, $5_{(5)}$, $15_{(4,5)}$ | None |
| I | $3_{(3)}$, $4_{(4)}$, $16_{(3,4)}$ | 3, 4 |
| V | $3_{(3)}$ | 3 |

### NS

The following systems have no admissible solution.

| Catalogue | System |
| --- | --- |
| N | $2_{(2)}$, $3_{(3)}$, $4_{(1,2)}$, $5_{(1,3)}$, $6_{(2,3)}$, $7_{(1,2,3)}$ |
| Z | 2, 4–31 |
| I | 16, 22, 23, 26, 27, 29, 32, 34, 36, 38–63 |
| V | $4_{(1,2)}$, $7_{(1,2,3)}$ |

### Groups

We list all feasible systems with no zero column. An asterisk indicates that every system in the group is overdetermined. The map $\tau$ takes the solution set of the representative onto that of the member.

A dagger † indicates a group with an additional solution, family or support. The affected systems are specified below.

#### N · idempotent, idempotent → zero

##### Group N1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(-t,t)\mid t\in\mathbb C^\times\}.
```

#### Z · idempotent, tripotent → zero

##### Group Z1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(-t,t)\mid t\in\mathbb C^\times\}.
```

##### Group Z2

**Representative** $3_{(3)}$

```math
F(\{3\})=\{(t,t)\mid t\in\mathbb C^\times\}.
```

#### I · tripotent, involutive → idempotent

##### Group I1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(h-t,t)\mid h\in \Gamma,\ t\ne0,\ h-t\ne0\}.
```

##### Group I2

**Representative** $2_{(2)}$

```math
F(\{2\})=\{(h+t,t)\mid h\in \Gamma,\ t\ne0,\ h+t\ne0\}.
```

##### Group I3

**Representative** $5_{(5)}$

```math
F(\{5\})=\{(h+t,t)\mid h\in \{-1,0\},\ t\ne0,\ h+t\ne0\}.
```

##### Group I4

**Representative** $6_{(6)}$

```math
F(\{6\})=\{(h-t,t)\mid h\in \{-1,0\},\ t\ne0,\ h-t\ne0\}.
```

##### Group I5 †

**Representative** $7_{(1,2)}$

```math
F(\{1,2\})=\{(1/2,1/2),\ (1/2,-1/2)\}.
```

##### Group I6

**Representative** $8_{(1,3)}$

```math
F(\{1,3\})=\{(-1,1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $28_{(1,3,6)}$ | $(1,2)$ |

##### Group I7

**Representative** $9_{(1,4)}$

```math
F(\{1,4\})=\{(2,-1),\ (1,-1)\}.
```

##### Group I8 †

**Representative** $10_{(1,5)}$

```math
F(\{1,5\})=\{(1/2,1/2),\ (-1/2,1/2)\}.
```

##### Group I9

**Representative** $11_{(1,6)}$

```math
F(\{1,6\})=\{(-t,t)\mid t\in\mathbb C^\times\}.
```

##### Group I10

**Representative** $12_{(2,3)}$

```math
F(\{2,3\})=\{(2,1),\ (1,1)\}.
```

##### Group I11

**Representative** $13_{(2,4)}$

```math
F(\{2,4\})=\{(-1,-1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $35_{(2,4,5)}$ | $(1,2)$ |

##### Group I12

**Representative** $14_{(2,5)}$

```math
F(\{2,5\})=\{(t,t)\mid t\in\mathbb C^\times\}.
```

##### Group I13 †

**Representative** $15_{(2,6)}$

```math
F(\{2,6\})=\{(1/2,-1/2),\ (-1/2,-1/2)\}.
```

##### Group I14

**Representative** $17_{(3,5)}$

```math
F(\{3,5\})=\{(1,1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $33_{(2,3,5)}$ | $(1,2)$ |

##### Group I15

**Representative** $18_{(3,6)}$

```math
F(\{3,6\})=\{(-2,1),\ (-1,1)\}.
```

##### Group I16

**Representative** $19_{(4,5)}$

```math
F(\{4,5\})=\{(-2,-1),\ (-1,-1)\}.
```

##### Group I17

**Representative** $20_{(4,6)}$

```math
F(\{4,6\})=\{(1,-1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $30_{(1,4,6)}$ | $(1,2)$ |

##### Group I18 †

**Representative** $21_{(5,6)}$

```math
F(\{5,6\})=\{(-1/2,1/2),\ (-1/2,-1/2)\}.
```

##### Group I19\* †

**Representative** $24_{(1,2,5)}$

```math
F(\{1,2,5\})=\{(1/2,1/2)\}.
```

##### Group I20\* †

**Representative** $25_{(1,2,6)}$

```math
F(\{1,2,6\})=\{(1/2,-1/2)\}.
```

##### Group I21\* †

**Representative** $31_{(1,5,6)}$

```math
F(\{1,5,6\})=\{(-1/2,1/2)\}.
```

##### Group I22\* †

**Representative** $37_{(2,5,6)}$

```math
F(\{2,5,6\})=\{(-1/2,-1/2)\}.
```

#### V · tripotent, involutive → involutive

##### Group V1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(h-t,t)\mid h\in \Gamma,\ t\ne0,\ h-t\ne0\}.
```

| Member | $\tau$ |
| --- | --- |
| $2_{(2)}$ | $(-1,2)$ |

##### Group V2

**Representative** $5_{(1,3)}$

```math
F(\{1,3\})=\{(2,-1),\ (-2,1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $6_{(2,3)}$ | $(-1,2)$ |

### Additional solutions †

† Theorem 2.4 omits the half pairs in I5, I8, I13 and I18–I22 when the tripotent is invertible and $Q\ne\pm P$. These are systems 7, 10, 15, 21, 24, 25, 31 and 37, respectively.

## Comparison

| Published result | Page | Group | System | Condition | Solution |
| --- | --- | --- | --- | --- | --- |
| 2.1 | 1668 | N1 | $1_{(1)}$ | $P=Q$ | $c=-1$ |
| 2.2 | 1669 | Z1 · Z2 | 1 · 3 | $Q=\pm P$ | $c=\mp1$ |
| Remark 2.3 | 1670 | N1, Z1, Z2 | — | The two commuting reductions above. | N1, Z1 and Z2. |
| 2.4 (1) | 1670–1671 | I14, I17 | $17_{(3,5)}$, $20_{(4,6)}$ | Negative part only. | $a=1$ |
| 2.4 (2) | 1670–1671 | I7, I10, I14, I17 | 9, 12, 30, 33 | Positive part and kernel. | $a=1$ |
| 2.4 (3) | 1670–1671 | I6, I11 | $8_{(1,3)}$, $13_{(2,4)}$ | Positive part only. | $a=-1$ |
| 2.4 (4) | 1670–1671 | I6, I11, I15, I16 | 18, 19, 28, 35 | Negative part and kernel. | $a=-1$ |
| 2.4 (5) | 1670–1671 | I15, I16 | $18_{(3,6)}$, $19_{(4,5)}$ | Tripotent and involutive inputs. | $a=-2$ |
| 2.4 (6) | 1670–1671 | I7, I10 | $9_{(1,4)}$, $12_{(2,3)}$ | Tripotent and involutive inputs. | $a=2$ |
| 2.4 (7) | 1670–1671 | I3 | $5_{(5)}$ | Tripotent and involutive inputs. | $b-a=0,1$ |
| 2.4 (8) | 1670–1671 | I4 | $6_{(6)}$ | Tripotent and involutive inputs. | $a+b=0,-1$ |
| 2.4 (9) | 1670–1671 | I1 | $1_{(1)}$ | Tripotent and involutive inputs. | $a+b=0,1$ |
| 2.4 (10) | 1670–1671 | I2 | $2_{(2)}$ | Tripotent and involutive inputs. | $a-b=0,1$ |
| 2.4 (11) | 1670–1671 | I9, I12 | $11_{(1,6)}$, $14_{(2,5)}$ | Negative block of $P$ equal to $-I$. | Exact cancellation. |
| 2.5 (1) | 1673 | V2, part of V1 | 5, 6 and points on 1, 2 | The alignment in the paper. | $b=\pm1,\ a=\pm2$ with the indicated alignment. |
| 2.5 (2) | 1673–1674 | V1 | $1_{(1)}$, $2_{(2)}$ | Use $-I$ on the negative block. | $Q=\pm P$, allowing the corresponding affine lines after correcting the second block sign. |

For Theorem 2.2 we use the signs from the kernel conditions. The subsequent restatement in terms of idempotency interchanges them.

## Counterexample

In Theorem 2.4 take $P=I_2$, $Q=\mathrm{diag}(1,-1)$ and $a=b=1/2$. Then $aP+bQ=\mathrm{diag}(1,0)$ is idempotent. The pair is absent from the list for these inputs.

## Julia

[catalogue.jl](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/manuscript-rewrite/julia%20codes/catalogue.jl#L230)

[Comparison index](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/manuscript-rewrite/literature%20results%20comparison/README.md)
