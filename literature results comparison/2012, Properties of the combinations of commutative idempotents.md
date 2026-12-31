# Properties of the combinations of commutative idempotents

C. Deng, D. S. Cvetković-Ilić, Y. Wei. *Linear Algebra and its Applications* **436** (2012), 202–221. [Published paper](https://doi.org/10.1016/j.laa.2011.06.043)

[Result](#result-of-the-comparison) · [Additional solutions](#additional-solutions-and-supports) · [Counterexamples](#counterexamples) · [Comparison](#comparison) · [Groups](#groups) · [Julia](#julia-implementation)

## Problem

For two or three commuting idempotents we determine the nonzero coefficients for which their linear combination is idempotent. We use P for two inputs and G for three. In the operator setting the commuting idempotents give a finite decomposition of the Hilbert space. On each occupied binary row we evaluate the polynomial $w$ in the paper. Idempotency requires $`w\in\{0,1\}`$, whereas invertibility requires $w\ne0$ on every occupied row, including the zero row. The group inverse has value $1/w$ for $w\ne0$ and zero otherwise. For $m$-potency the target consists of the roots of $z^m=z$. We refer to the zero row of the three inputs as row 8.

| Catalogue | Inputs in coefficient order | Target |
| --- | --- | --- |
| P | idempotent, idempotent | idempotent |
| G | idempotent, idempotent, idempotent | idempotent |

## Result of the comparison

For two idempotents, the difference concerns Theorem 2.3. For three idempotents, we compare the alternatives of Theorem 2.4 in the given order of the inputs.

## Additional solutions and supports

**P3 † · System 6.** For disjoint nonzero idempotents, $(1,1)$ gives an idempotent sum. This pair occurs in Theorem 2.2(ii). Theorem 2.3 omits the disjoint case.

**G1–G12 †.** The following table gives one additional ordered triple for each indicated system. For instance, system 45 of G11 imposes rows 2, 3 and 5. The triple $(1/2,-1/2,1/2)$ gives $0,1,0$, respectively. None of the listed alternatives in Theorem 2.4 gives this triple for these inputs.

| Group | System numbers | One additional triple |
| --- | --- | --- |
| G1 | 1 | $(-1/2,-1/2,2)$ |
| G2 | 9, 11 | $(1,1,-1)$ |
| G3 | 10 | $(1,-1/2,-1/2)$ |
| G3 | 12 | $(1,1,-1)$ |
| G4 | 14 | $(-1/2,1/2,3/2)$ |
| G4 | 16 | $(1/2,-1/2,1/2)$ |
| G4 | 20 | $(1,1,-1)$ |
| G5 | 21, 23 | $(1,1,-1)$ |
| G6 | 35 | $(1,1,-1)$ |
| G7 | 34, 41, 55, 60, 74, 75, 77, 80, 94, 109 | $(1,1,-1)$ |
| G8 | 36, 38 | $(1,1,-1)$ |
| G9 | 39 | $(1,1,-1)$ |
| G10 | 44 | $(1,-1,-1)$ |
| G11 | 45 | $(1/2,-1/2,1/2)$ |
| G12 | 54, 57 | $(1,1,-1)$ |

### Examples of omitted solutions

For Theorem 2.3 take $P=\mathrm{diag}(1,0)$, $Q=I-P$ and $a=b=1$. The sum is idempotent and the pair is absent from the printed list.

For Theorem 2.4 take the diagonal inputs whose joint rows are 2, 3 and 5. The triple $(1/2,-1/2,1/2)$ gives the idempotent $\mathrm{diag}(0,1,0)$. None of the ordered alternatives gives this triple.

## Counterexamples

In Theorem 2.4, (5) as printed allows $P_1=P_2=P_3=I$ and $(-1/3,4/3,1/3)$. Here $(1+a)/(2c)=1$ but the sum is $4I/3$.

In (7) take $a=(1+i\sqrt7)/2$, $b=c=1$, $P_1=P_3=\mathrm{diag}(1,0)$ and $P_2=I-P_1$. The first chain is zero and $a(1-a)/2=1$ verifies the last equality. The first diagonal entry of the sum is $1+a$, neither 0 nor 1.

## Comparison

| Published result | Page | Group | System | Condition | Solution |
| --- | --- | --- | --- | --- | --- |
| 2.1 (i) | 206 | Spectral test | — | No occupied row with value zero, including row 8. | — |
| 2.1 (ii) | 206 | Spectral test | — | Group inverse by reciprocation off zero. Group involution means values in $`\{0,\pm1\}`$. | — |
| 2.1 (iii) | 206 | G1–G13 with distinct columns | — | Keep only values 0 and 1. | Delete the zero column. |
| 2.1 (iii) 1° | 206 | G13 | $62_{(4,6,7)}$ | Three distinct columns. | $(1,1,1)$ |
| 2.1 (iii) 2° | 206 | G4, G6, G7, G9, G12 | 20, 34, 35, 39, 41, 54, 55, 57, 60, 74, 75, 77, 80, 94, 109 | Three distinct columns. | $(1,1,-1)$ |
| 2.1 (iii) 3° | 206 | G4, G6, G7, G9, G12 | 14, 29, 32, 37, 43, 46, 47, 53, 59, 66, 67, 73, 79, 89, 104 | Three distinct columns. | $(-1,1,1)$ |
| 2.1 (iii) 4° | 206 | G4, G6, G7, G9, G12 | 16, 30, 31, 40, 42, 48, 50, 52, 61, 68, 70, 72, 81, 91, 106 | Three distinct columns. | $(1,-1,1)$ |
| Corollary 2.1 | 207 | Spectral test | — | Sum ranges and reciprocate on the occupied nonzero blocks. | — |
| 2.2 (i) | 207 | P1, P2 | $1_{(1)}$, $5_{(1,3)}$ | $PQ=P$ or zero input. | $(-1,1)$ |
| 2.2 (ii) | 207 | P3 | $6_{(2,3)}$ | Ordered inputs. | $(1,1)$, disjoint, including zero cases. |
| 2.2 (iii) | 207 | Zero column | 3 | $P=0,\ b=1,\ a\ne\pm1$. | Delete the zero column. |
| 2.2 (iv) | 207 | P1 | $1_{(1)}$ | $P=Q,\ a+b=1$, also both zero. | Apply the stated restriction to $F(S)$. |
| 2.2 (v) | 207 | P1, P2 | $1_{(1)}$, $4_{(1,2)}$ | $Q\le P$, including zero cases. | Apply the stated restriction to $F(S)$. |
| 2.3 (i) | 208 | P1, P2 | $1_{(1)}$, $4_{(1,2)}$ | $PQ=Q$ or zero input. | $(1,-1)$ |
| 2.3 (ii) | 208 | Zero column | 2 | $Q=0,\ a=1,\ b\ne\pm1$. | Delete the zero column. |
| 2.3 (iii) | 208 | P1 | $1_{(1)}$ | $P=Q$, $a+b=1$, also both zero. | Apply the stated restriction to $F(S)$. |
| 2.3 (iv) | 208 | P1, P2 | $1_{(1)}$, $5_{(1,3)}$ | $P\le Q$, including zero cases. | Apply the stated restriction to $F(S)$. |
| 2.4 (1) | 208 | Reduced pair | 5, 7, 27 | $P_1=0$ forced. | Delete the zero column. |
| 2.4 (2) | 208 | Reduced pair | 6, 7, 28 | $P_1=0$ forced. | Delete the zero column. |
| 2.4 (3) | 208 | G1, G3, G4, G5, G9, G12 | 1, 10, 13, 14, 18, 40, 47 | $2a+b=0,\ c=1$ | Apply the stated restriction to $F(S)$. |
| 2.4 (4) | 208 | Empty | — | Impossible for nonzero $a$. | $\varnothing$ |
| 2.4 (5) | 208 | G4, G5, G12 | 14, 20, 21, 46 | The printed test also admits spurious triples. | $2a+b+c=1$. See counterexample. |
| 2.4 (6) | 209 | G4, G5, G10, G12 | 16, 18, 20, 52, 58 | $b=-1,\ c=1$ | Apply the stated restriction to $F(S)$. |
| 2.4 (7) | 209 | G1, G3, G9, G13 | 1, 12, 13, 43, 62 | The printed test also admits spurious triples. | $b=c=1$. See counterexample. |
| 2.4 (8) | 209 | G1, G3, G5 | $1_{(1)}$, $13_{(1,7)}$, $18_{(2,7)}$ | $c=1$ | Apply the stated restriction to $F(S)$. |
| 2.4 (9) | 209 | G1, G2, G4, G5, G6, G11, G12 | 1, 9, 11, 14, 16, 20, 23, 35, 45, 48 | $b+c=1$, denominators nonzero. | Apply the stated restriction to $F(S)$. |
| 2.4 (10) | 209 | G1, G2, G3, G4, G5, G8, G10, G12 | 1, 9–12, 14, 16, 20, 21, 23, 36, 38, 51, 57 | General case, denominators nonzero. | Apply the stated restriction to $F(S)$. |
| 2.4 (11) | 209 | G1, G2, G3, G4, G5, G6, G7, G8, G9, G12 | 1, 8, 10, 11, 13, 16, 18, 23, 30, 31, 33, 38, 40, 42, 48, 50, 52, 61, 68, 70, 72, 81, 91, 106 | Ordered coefficients. | $(1,-1,1)$ |
| 2.4 (12) | 209 | G1, G2, G3, G4, G5, G6, G7, G8, G9, G12 | 1, 8, 9, 12–14, 18, 21, 29, 32, 33, 36, 37, 43, 46, 47, 53, 59, 66, 67, 73, 79, 89, 104 | Ordered coefficients. | $(-1,1,1)$ |
| 2.4 (13) | 209 | G1, G2, G3, G5, G8 | 1, 8, 13, 18, 33 | Ordered coefficients. | $a+b=0,\ c=1$ |
| 2.4 (14) | 209 | G1, G2, G4, G6 | 1, 8, 11, 16, 31 | Ordered coefficients. | $(-1,2,-1)$ |
| 2.4 (15) | 209 | G1, G2, G4, G6 | 1, 8, 9, 14, 29 | Ordered coefficients. | $a+b=1,\ c=-1$ |
| 2.5 (1) | 211–212 | Spectral test | — | Disjoint nonzero spectra on the two axes. | — |
| 2.5 (2) | 211–212 | Spectral test | — | Reciprocals on the axes. | — |
| 2.5 (3) | 211–212 | Spectral test | — | No common kernel for invertibility. | — |
| 2.6 (1) | 213 | Spectral test | — | Drazin inverse on occupied rows. | — |
| 2.6 (2) | 213 | Spectral test | — | The nonzero entries of a common row agree. Check the common kernel. | — |
| 3.1 (i) | 214 | Spectral test | — | Polynomial values nonzero on occupied rows. | — |
| 3.1 (ii) | 214 | Spectral test | — | Take the reciprocal off zero. | — |
| 3.2 (i) | 215 | Spectral test | — | Same test on binary rows of length $n$. | — |
| 3.2 (ii) | 215 | Spectral test | — | Same reciprocal rule. | — |
| 3.3 (1) | 215–216 | Spectral test | — | Group rows by the first eigenvalue. | — |
| 3.3 (2) | 215–216 | Spectral test | — | Test $w^k=w$ on each occupied pair. | — |
| 3.3 (3) | 215–216 | Spectral test | — | Take the reciprocal off zero. Invertibility excludes zero. | — |

In Theorem 2.4 the entries refer to ordered inputs and nonempty intersections with the actual solution sets. Without a zero column, (5) gives spurious triples on systems 1, 9, 11 and 12, and (7) does so on 21 and 59. The operator statements concern their commuting spectral consequences only.

## One-row equations

<details>
<summary>Show the rows and their equations</summary>

Let $S$ consist of the indices of the joint eigenvalue rows that occur, after the indicated normalization. We write $F(S)$ for the set of all coefficient tuples with nonzero entries satisfying the equations indexed by $S$.

#### P · idempotent, idempotent → idempotent

Take $`\Gamma=\{1,0\}`$. The zero row imposes no condition.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1)$ | $a+b\in\Gamma$ |
| 2 | $(1,0)$ | $a\in\Gamma$ |
| 3 | $(0,1)$ | $b\in\Gamma$ |

#### G · idempotent, idempotent, idempotent → idempotent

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

We list all feasible systems with no zero column. The map $\tau$ takes the solution set of the representative onto that of the member.

A dagger † indicates a group with an additional solution, family or support. We identify the affected systems in each group.

### P · idempotent, idempotent → idempotent

#### Group P1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(h-t,t)\mid h\in \Gamma,\ t\ne0,\ h-t\ne0\}.
```

#### Group P2

**Representative** $4_{(1,2)}$

```math
F(\{1,2\})=\{(1,-1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $5_{(1,3)}$ | $(2,1)$ |

#### Group P3 †

**Representative** $6_{(2,3)}$

```math
F(\{2,3\})=\{(1,1)\}.
```

† Theorem 2.2(ii) includes this pair. Theorem 2.3 omits it.

### G · idempotent, idempotent, idempotent → idempotent

#### Group G1 †

† The ordered alternatives of Theorem 2.4 omit the following triple. System 1 admits $(-1/2,-1/2,2)$.

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(a,b,c)\in(\mathbb C^\times)^3\mid a+b+c\in \{1,0\}\}.
```

#### Group G2 †

† The ordered alternatives of Theorem 2.4 omit the following triple. Systems 9 and 11 admit $(1,1,-1)$.

**Representative** $8_{(1,2)}$

```math
F(\{1,2\})=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a+b,c)\in \{(0,1),\ (1,-1)\}\}.
```

| Member | $\tau$ |
| --- | --- |
| $9_{(1,3)}$ | $(1,3,2)$ |
| $11_{(1,5)}$ | $(3,1,2)$ |

#### Group G3 †

† The ordered alternatives of Theorem 2.4 omit the following triples. System 10 admits $(1,-1/2,-1/2)$. System 12 admits $(1,1,-1)$.

**Representative** $10_{(1,4)}$

```math
F(\{1,4\})=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a,b+c)\in \{(1,0),\ (1,-1)\}\}.
```

| Member | $\tau$ |
| --- | --- |
| $12_{(1,6)}$ | $(2,1,3)$ |
| $13_{(1,7)}$ | $(2,3,1)$ |

#### Group G4 †

† The ordered alternatives of Theorem 2.4 omit the following triples. System 14 admits $(-1/2,1/2,3/2)$. System 16 admits $(1/2,-1/2,1/2)$. System 20 admits $(1,1,-1)$.

**Representative** $14_{(2,3)}$

```math
F(\{2,3\})=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a+c,b-c)\in \{(1,0),\ (0,1),\ (1,-1),\ (0,0)\}\}.
```

| Member | $\tau$ |
| --- | --- |
| $16_{(2,5)}$ | $(2,1,3)$ |
| $20_{(3,5)}$ | $(2,3,1)$ |

#### Group G5 †

† The ordered alternatives of Theorem 2.4 omit the following triple. Systems 21 and 23 admit $(1,1,-1)$.

**Representative** $18_{(2,7)}$

```math
F(\{2,7\})=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a+b,c)\in \{(1,1),\ (0,1)\}\}.
```

| Member | $\tau$ |
| --- | --- |
| $21_{(3,6)}$ | $(1,3,2)$ |
| $23_{(4,5)}$ | $(3,1,2)$ |

#### Group G6 †

† The ordered alternatives of Theorem 2.4 omit the following triple. System 35 admits $(1,1,-1)$.

**Representative** $29_{(1,2,3)}$

```math
F(\{1,2,3\})=\{(-1,1,1),\ (2,-1,-1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $31_{(1,2,5)}$ | $(2,1,3)$ |
| $35_{(1,3,5)}$ | $(2,3,1)$ |

#### Group G7 †

† The ordered alternatives of Theorem 2.4 omit the following triple. Systems 34, 41, 55, 60, 74, 75, 77, 80, 94 and 109 admit $(1,1,-1)$.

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

#### Group G8 †

† The ordered alternatives of Theorem 2.4 omit the following triple. Systems 36 and 38 admit $(1,1,-1)$.

**Representative** $33_{(1,2,7)}$

```math
F(\{1,2,7\})=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a+b,c)\in \{(0,1)\}\}.
```

| Member | $\tau$ |
| --- | --- |
| $36_{(1,3,6)}$ | $(1,3,2)$ |
| $38_{(1,4,5)}$ | $(3,1,2)$ |

#### Group G9 †

† The ordered alternatives of Theorem 2.4 omit the following triple. System 39 admits $(1,1,-1)$.

**Representative** $39_{(1,4,6)}$

```math
F(\{1,4,6\})=\{(1,1,-1),\ (1,1,-2)\}.
```

| Member | $\tau$ |
| --- | --- |
| $40_{(1,4,7)}$ | $(1,3,2)$ |
| $43_{(1,6,7)}$ | $(3,1,2)$ |

#### Group G10 †

† The ordered alternatives of Theorem 2.4 omit the following triple. System 44 admits $(1,-1,-1)$.

**Representative** $44_{(2,3,4)}$

```math
F(\{2,3,4\})=\{(1,-1,-1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $51_{(2,5,6)}$ | $(2,1,3)$ |
| $58_{(3,5,7)}$ | $(2,3,1)$ |

#### Group G11 †

† The ordered alternatives of Theorem 2.4 omit the following triple. System 45 admits $(1/2,-1/2,1/2)$.

**Representative** $45_{(2,3,5)}$

```math
F(\{2,3,5\})=\{(1/2,1/2,1/2),\ (1/2,1/2,-1/2),\ (1/2,-1/2,1/2),\ (-1/2,1/2,1/2)\}.
```

#### Group G12 †

† The ordered alternatives of Theorem 2.4 omit the following triple. Systems 54 and 57 admit $(1,1,-1)$.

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

#### Group G13

**Representative** $62_{(4,6,7)}$

```math
F(\{4,6,7\})=\{(1,1,1)\}.
```

## Statistics, ZMC and NS

<details>
<summary>Show the counts, systems with zero columns and systems with no solution</summary>

### Statistics

| Quantity | P | G |
| --- | --- | --- |
| One-row equations | 3 | 7 |
| All systems | 7 | 127 |
| Systems solved by RREF | 6 | 63 |
| Intersections | 1 | 26 |
| Feasible systems | 6 | 78 |
| Groups | 3 | 13 |
| Groups consisting entirely of overdetermined systems | 0 (0.00%) | 0 (0.00%) |
| Groups containing at least one overdetermined system | 0 (0.00%) | 1 (7.69%) |

The counts refer to the complete catalogues over $\mathbb C$ before the restrictions of the paper are imposed. Each percentage refers to the groups in the same column.

### ZMC

The following systems have a zero column. A zero column requires the corresponding input to vanish.

| Catalogue | System | Feasible systems |
| --- | --- | --- |
| P | $2_{(2)}$, $3_{(3)}$ | 2, 3 |
| G | 2–7, 15, 17, 19, 22, 24–28, 49, 56, 63 | 2–7, 15, 17, 19, 22, 24–28 |

A zero input leaves its coefficient free and nonzero. If all inputs vanish, every tuple of nonzero coefficients gives zero.

<details>
<summary>2.4 · supports with a zero column</summary>

Use the same system numbers before deleting inactive columns. The entries give nonempty intersections. If all three inputs vanish, every triple of nonzero coefficients gives zero.

| Item | Systems admitting a valid triple | Systems with a false positive |
| --- | --- | --- |
| 1 | 5,7,27 | No false positive |
| 2 | 6,7,28 | No false positive |
| 3 | 2,3,4,7,22,25 | No false positive |
| 4 | Empty | No false positive |
| 5 | 2,3,4,5,6,17,24,26 | 2 |
| 6 | 2,3,5,7,22,27 | No false positive |
| 7 | 4,6,7,24,25,28 | 3,22 |
| 8 | 2,3,4,7,22,25 | No false positive |
| 9 | 2,3,4,5,15 | No false positive |
| 10 | 2,3,4,5,6,15,17,24,26 | No false positive |
| 11 | 2,4,5,7,15,25,27 | No false positive |
| 12 | 2,3,6,7,17,22,28 | No false positive |
| 13 | 2,7 | No false positive |
| 14 | 2,5 | No false positive |
| 15 | 2,3 | No false positive |

</details>

### NS

The following systems have no admissible solution.

| Catalogue | System |
| --- | --- |
| P | $7_{(1,2,3)}$ |
| G | 49, 56, 63–65, 69, 71, 76, 78, 82–88, 90, 92, 93, 95–103, 105, 107, 108, 110–127 |

</details>

## Julia implementation

[catalogue.jl](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/catalogue.jl)

[Comparison index](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/README.md)
