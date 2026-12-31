# Tripotency of a linear combination of two involutory matrices and a tripotent matrix that mutually commute

C. Xu, R. Xu. *Linear Algebra and its Applications* **437** (2012), 2091–2109. [Published paper](https://doi.org/10.1016/j.laa.2012.05.035)

[Result](#result-of-the-comparison) · [Additional solutions](#additional-solutions-and-supports) · [Counterexamples](#counterexamples) · [Comparison](#comparison) · [Groups](#groups) · [Julia](#julia-implementation)

## Problem

Let the first two matrices be involutions and the third a nonzero tripotent matrix. We assume pairwise commutativity and determine all nonzero coefficients $a,b,c$ giving a tripotent linear combination. In V the third matrix is involutive. In S it is singular, so that both a zero and a nonzero third entry must occur. The comparison includes [Kişi’s 2015 corrigendum](https://doi.org/10.1016/j.laa.2015.03.009), Tables 1 and 2 on p. 212. We distinguish the real signs in the lists from modulus conditions on complex coefficients.

| Catalogue | Inputs in coefficient order | Target |
| --- | --- | --- |
| V | involutive, involutive, involutive | tripotent |
| S | involutive, involutive, tripotent | tripotent |

## Result of the comparison

We compare the singular tripotent case with Theorem 2.3, including the 2015 corrigendum. Two kinds of additional solutions occur.

## Additional solutions and supports

**S2 and S6 †.** When the first two matrices coincide, their terms cancel for $a+b=0$. When they are opposite, their terms cancel for $a-b=0$. In both cases $c=\pm1$. These families occur in systems 7 and 12 of S2 and system 22 of S6 for equal inputs, and in systems 19 and 21 of S2 and system 41 of S6 for opposite inputs. In S6 these are the only solutions. Parts (n′) and (o′) cover only four of the six branches of systems 7 and 12, respectively. Part (m′) covers only some solutions of systems 19 and 21 and fails on system 41. No listed alternative applies to system 22.

**S11–S14 \* †.** Each system has four or five equations in three unknowns. None of the 18 reduced systems occurs in the alternatives of Theorem 2.3, even after the corrigendum. Opposite rows impose the same condition and count as one equation.

| Group | Four equations | Five equations |
| --- | --- | --- |
| S11 | 42, 44, 51, 56 | — |
| S12 | 43, 55 | — |
| S13 | 45, 47, 52, 54 | — |
| S14 | 46, 48, 50, 53 | 57, 59, 60, 62 |

In Table 1 of Section 3.4, the count refers to reduced systems. Groups S11, S12, S13 and S14 contain 4, 2, 4 and 8 such systems, respectively.

### Example of an omitted solution

On system 42 the rows are 1, 2, 3 and 4. The triple $(1,-1,-1)$ gives $-1,0,1,1$. Neither the printed alternatives nor the additions of the corrigendum cover this reduced system.

## Counterexamples

On system 41 of S take the three diagonal matrices whose joint rows are 4, 5 and 6. The triple $(2,1,-1)$ satisfies (m′) but gives the values $0,1,2$.

If the moduli in (a) are read literally over $\mathbb C$, take system 5 of V and $a=b=i/4$, $c=1/2$. The value on row 1 is $(1+i)/2$, which is outside the target.

## Comparison

| Published result | Page | Group | System | Condition | Solution |
| --- | --- | --- | --- | --- | --- |
| 2.2 (a) | 2093 | V2 | $5_{(1,2)}$, $6_{(1,3)}$, $7_{(1,4)}$ | Three involutions. | Equal pair. Use signed real values. |
| 2.2 (b) | 2094 | V3 | $11_{(1,2,3)}$, $12_{(1,2,4)}$, $13_{(1,3,4)}$ | Three involutions. | Eight triples per system after correction and permutation. |
| 2.2 (c) | 2093–2094 | V3 | $14_{(2,3,4)}$ | Three involutions. | Eight triples after correction and permutation. |
| 2.2 (d) | 2093–2094 | V2 | $8_{(2,3)}$, $9_{(2,4)}$, $10_{(3,4)}$ | Three involutions. | Opposite pair. Use signed real values. |
| 2.2 (e) | 2093–2094 | V1 | $1_{(1)}$ | Three involutions. | Equal inputs. |
| 2.2 (f) | 2093–2094 | V1 | $2_{(2)}$, $3_{(3)}$, $4_{(4)}$ | Three involutions. | One sign reversed. |
| 2.3 (a′) | 2098 | S5 | $13_{(2,4)}$, $15_{(2,6)}$ | The third input is singular and nonzero. | All nine branches for each orientation. |
| 2.3 (b′) | 2098 | S8 | $35_{(2,4,5)}$, $37_{(2,5,6)}$ | The third input is singular and nonzero. | Add the four triples from Table 1. |
| 2.3 (c′) | 2098 | S10 | $36_{(2,4,6)}$ | The third input is singular and nonzero. | Add four triples. Read the half as a real sign. |
| 2.3 (d′) | 2098 | S5 | $10_{(1,5)}$ | The third input is singular and nonzero. | All nine branches. |
| 2.3 (e′) | 2098 | S5 | $17_{(3,5)}$ | The third input is singular and nonzero. | All nine branches. |
| 2.3 (f′) | 2099 | S5, S7 | $10_{(1,5)}$, $29_{(1,4,5)}$, $31_{(1,5,6)}$ | The third input is singular and nonzero. | Add eight triples on 29,31. On 10 this gives a subset. |
| 2.3 (g′) | 2099 | S5, S7 | $17_{(3,5)}$, $38_{(3,4,5)}$, $40_{(3,5,6)}$ | The third input is singular and nonzero. | Add four on 38,40. On 17 this gives a subset. |
| 2.3 (h′) | 2099 | S8 | $24_{(1,2,5)}$ | The third input is singular and nonzero. | Add four triples. |
| 2.3 (i′) | 2099 | S8 | $33_{(2,3,5)}$ | The third input is singular and nonzero. | Add four triples. |
| 2.3 (j′) | 2099 | S5, S7 | 13, 15, 23, 25 | The third input is singular and nonzero. | Add four on 23,25. On 13,15 this gives a subset. |
| 2.3 (k′) | 2099 | S5, S7 | 13, 15, 32, 34 | The third input is singular and nonzero. | Add four on 32,34. On 13,15 this gives a subset. |
| 2.3 (l′) | 2099 | S10 | $27_{(1,3,5)}$ | The third input is singular and nonzero. | Add four triples. Read the half as a real sign. |
| 2.3 (m′) | 2099 | S2, S6 | $19_{(4,5)}$, $21_{(5,6)}$, $41_{(4,5,6)}$ | The third input is singular and nonzero. | Partial on 19,21. Fails on 41. |
| 2.3 (n′) | 2099 | S2 | $7_{(1,2)}$ | The third input is singular and nonzero. | Four of six branches. |
| 2.3 (o′) | 2099 | S2 | $12_{(2,3)}$ | The third input is singular and nonzero. | Four of six branches. |
| No applicable matrix alternative | 2098–2099 | S6, S11–S14 | 22 and all members of S11–S14 | † No listed alternative covers these reduced systems. | All branches of $F(S)$. |

The additions in the table refer to the 2015 corrigendum. In particular, the four further triples on system 35 belong to the corrigendum.

## One-row equations

<details>
<summary>Show the rows and their equations</summary>

Let $S$ consist of the indices of the joint eigenvalue rows that occur, after the indicated normalization. We write $F(S)$ for the set of all coefficient tuples with nonzero entries satisfying the equations indexed by $S$.

#### V · involutive, involutive, involutive → tripotent

Take $`\Gamma=\{1,0,-1\}`$. Opposite rows give the same condition. We retain the row whose first nonzero entry is 1.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1,1)$ | $a+b+c\in\Gamma$ |
| 2 | $(1,1,-1)$ | $a+b-c\in\Gamma$ |
| 3 | $(1,-1,1)$ | $a-b+c\in\Gamma$ |
| 4 | $(1,-1,-1)$ | $a-b-c\in\Gamma$ |

#### S · involutive, involutive, tripotent → tripotent

Take $`\Gamma=\{1,0,-1\}`$. Opposite rows give the same condition. We retain the row whose first nonzero entry is 1.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1,1)$ | $a+b+c\in\Gamma$ |
| 2 | $(1,1,0)$ | $a+b\in\Gamma$ |
| 3 | $(1,1,-1)$ | $a+b-c\in\Gamma$ |
| 4 | $(1,-1,1)$ | $a-b+c\in\Gamma$ |
| 5 | $(1,-1,0)$ | $a-b\in\Gamma$ |
| 6 | $(1,-1,-1)$ | $a-b-c\in\Gamma$ |

</details>

## Groups

We list all feasible systems with no zero column. An asterisk indicates that every system in the group is overdetermined. The map $\tau$ takes the solution set of the representative onto that of the member.

A dagger † indicates a group with an additional solution, family or support. We identify the affected systems in each group.

### V · involutive, involutive, involutive → tripotent

#### Group V1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(a,b,c)\in(\mathbb C^\times)^3\mid a+b+c\in \{1,-1,0\}\}.
```

| Member | $\tau$ |
| --- | --- |
| $2_{(2)}$ | $(-1,-2,3)$ |
| $3_{(3)}$ | $(1,-2,3)$ |
| $4_{(4)}$ | $(-1,2,3)$ |

#### Group V2

**Representative** $5_{(1,2)}$

```math
\begin{aligned}
F(\{1,2\})&=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a+b,c)\in \bigl\{(1/2,1/2),\ (-1/2,-1/2),\ (0,1),\ (0,-1),\\
&\quad (1/2,-1/2),\ (-1/2,1/2)\bigr\}\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| $6_{(1,3)}$ | $(1,3,2)$ |
| $7_{(1,4)}$ | $(3,1,2)$ |
| $8_{(2,3)}$ | $(3,-1,2)$ |
| $9_{(2,4)}$ | $(-1,3,2)$ |
| $10_{(3,4)}$ | $(-1,2,3)$ |

#### Group V3

**Representative** $11_{(1,2,3)}$

```math
\begin{aligned}
F(\{1,2,3\})&=\bigl\{(-1/2,1,1/2),\ (1/2,-1,-1/2),\ (-1/2,1/2,1),\ (1/2,-1/2,-1),\\
&\quad (-1,1,1),\ (1,-1,-1),\ (1,-1/2,-1/2),\ (-1,1/2,1/2)\bigr\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| $12_{(1,2,4)}$ | $(-1,-2,3)$ |
| $13_{(1,3,4)}$ | $(1,-2,3)$ |
| $14_{(2,3,4)}$ | $(-1,2,3)$ |

### S · involutive, involutive, tripotent → tripotent

For this comparison we retain systems 7, 10, 12, 13, 15, 17, 19, 21–25, 27, 29, 31–38, 40–48, 50–57, 59, 60, 62.

#### Group S1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(a,b,c)\in(\mathbb C^\times)^3\mid a+b+c\in \{1,-1,0\}\}.
```

| Member | $\tau$ |
| --- | --- |
| $3_{(3)}$ | $(-1,-2,3)$ |
| $4_{(4)}$ | $(1,-2,3)$ |
| $6_{(6)}$ | $(-1,2,3)$ |

The paper’s assumptions exclude this group.

#### Group S2 †

† The cancellation families are absent on systems 7 and 12 for equal inputs and on systems 19 and 21 for opposite inputs.

**Representative** $7_{(1,2)}$

```math
\begin{aligned}
F(\{1,2\})&=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a+b,c)\in \bigl\{(0,1),\ (0,-1),\ (-1,2),\ (1,-2),\\
&\quad (1,-1),\ (-1,1)\bigr\}\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| $12_{(2,3)}$ | $(-1,-2,3)$ |
| $19_{(4,5)}$ | $(1,-2,3)$ |
| $21_{(5,6)}$ | $(-1,2,3)$ |

The missing families have $a+b=0$ for equal first inputs or $a-b=0$ for opposite first inputs, with $c=\pm1$.

#### Group S3

**Representative** $8_{(1,3)}$

```math
\begin{aligned}
F(\{1,3\})&=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a+b,c)\in \bigl\{(1/2,1/2),\ (-1/2,-1/2),\ (0,1),\ (0,-1),\\
&\quad (1/2,-1/2),\ (-1/2,1/2)\bigr\}\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| $20_{(4,6)}$ | $(-1,2,3)$ |

The paper’s assumptions exclude this group.

#### Group S4

**Representative** $9_{(1,4)}$

```math
\begin{aligned}
F(\{1,4\})&=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a+c,b)\in \bigl\{(1/2,1/2),\ (-1/2,-1/2),\ (0,1),\ (0,-1),\\
&\quad (1/2,-1/2),\ (-1/2,1/2)\bigr\}\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| $11_{(1,6)}$ | $(2,1,3)$ |
| $16_{(3,4)}$ | $(2,-1,3)$ |
| $18_{(3,6)}$ | $(-1,2,3)$ |

The paper’s assumptions exclude this group.

#### Group S5

**Representative** $10_{(1,5)}$

```math
\begin{aligned}
F(\{1,5\})&=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a+1/2c,b+1/2c)\in \bigl\{(1,0),\ (-1,0),\ (1/2,1/2),\ (-1/2,-1/2),\\
&\quad (0,1),\ (0,-1),\ (1/2,-1/2),\ (-1/2,1/2),\\
&\quad (0,0)\bigr\}\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| $13_{(2,4)}$ | $(1,-2,3)$ |
| $15_{(2,6)}$ | $(-1,2,3)$ |
| $17_{(3,5)}$ | $(-1,-2,3)$ |

#### Group S6 †

† Only the cancellation families remain on systems 22 and 41. On system 41 the printed condition in (m′) also admits a triple outside the target.

**Representative** $22_{(1,2,3)}$

```math
F(\{1,2,3\})=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a+b,c)\in \{(0,1),\ (0,-1)\}\}.
```

| Member | $\tau$ |
| --- | --- |
| $41_{(4,5,6)}$ | $(-1,2,3)$ |

The missing families have $a+b=0$ for equal first inputs or $a-b=0$ for opposite first inputs, with $c=\pm1$.

#### Group S7

**Representative** $23_{(1,2,4)}$

```math
\begin{aligned}
F(\{1,2,4\})&=\bigl\{(-1/2,1/2,1),\ (1/2,-1/2,-1),\ (-1,1,1),\ (1,-1,-1),\\
&\quad (-3/2,1/2,2),\ (3/2,-1/2,-2),\ (-2,1,2),\ (2,-1,-2),\\
&\quad (3/2,-1/2,-1),\ (-3/2,1/2,1),\ (1/2,1/2,-1),\ (-1/2,-1/2,1)\bigr\}.
\end{aligned}
```

<details>
<summary>Show 7 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| $25_{(1,2,6)}$ | $(2,1,3)$ |
| $29_{(1,4,5)}$ | $(1,-2,3)$ |
| $31_{(1,5,6)}$ | $(-2,1,3)$ |
| $32_{(2,3,4)}$ | $(-2,-1,3)$ |
| $34_{(2,3,6)}$ | $(-1,-2,3)$ |
| $38_{(3,4,5)}$ | $(2,-1,3)$ |
| $40_{(3,5,6)}$ | $(-1,2,3)$ |

</details>

#### Group S8

**Representative** $24_{(1,2,5)}$

```math
\begin{aligned}
F(\{1,2,5\})&=\bigl\{(1/2,-1/2,1),\ (-1/2,1/2,-1),\ (-1/2,1/2,1),\ (1/2,-1/2,-1),\\
&\quad (-1/2,-1/2,2),\ (1/2,1/2,-2),\ (1/2,1/2,-1),\ (-1/2,-1/2,1)\bigr\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| $33_{(2,3,5)}$ | $(-1,-2,3)$ |
| $35_{(2,4,5)}$ | $(1,-2,3)$ |
| $37_{(2,5,6)}$ | $(-1,2,3)$ |

#### Group S9

**Representative** $26_{(1,3,4)}$

```math
\begin{aligned}
F(\{1,3,4\})&=\bigl\{(-1/2,1,1/2),\ (1/2,-1,-1/2),\ (-1/2,1/2,1),\ (1/2,-1/2,-1),\\
&\quad (-1,1,1),\ (1,-1,-1),\ (1,-1/2,-1/2),\ (-1,1/2,1/2)\bigr\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| $28_{(1,3,6)}$ | $(-1,-2,3)$ |
| $30_{(1,4,6)}$ | $(1,-2,3)$ |
| $39_{(3,4,6)}$ | $(-1,2,3)$ |

The paper’s assumptions exclude this group.

#### Group S10

**Representative** $27_{(1,3,5)}$

```math
\begin{aligned}
F(\{1,3,5\})&=\bigl\{(3/4,-1/4,1/2),\ (-3/4,1/4,-1/2),\ (1/4,1/4,1/2),\ (-1/4,-1/4,-1/2),\\
&\quad (-1/4,3/4,1/2),\ (1/4,-3/4,-1/2),\ (1/2,-1/2,1),\ (-1/2,1/2,-1),\\
&\quad (-1/2,1/2,1),\ (1/2,-1/2,-1),\ (3/4,-1/4,-1/2),\ (-3/4,1/4,1/2),\\
&\quad (1/4,1/4,-1/2),\ (-1/4,-1/4,1/2),\ (-1/4,3/4,-1/2),\ (1/4,-3/4,1/2)\bigr\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| $36_{(2,4,6)}$ | $(-1,2,3)$ |

#### Group S11\* †

\* † Systems 42, 44, 51 and 56 have four equations in three unknowns. Theorem 2.3 and its corrigendum omit these reduced systems.

**Representative** $42_{(1,2,3,4)}$

```math
F(\{1,2,3,4\})=\{(-1/2,1/2,1),\ (-1,1,1),\ (1/2,-1/2,-1),\ (1,-1,-1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $44_{(1,2,3,6)}$ | $(-1,-2,3)$ |
| $51_{(1,4,5,6)}$ | $(1,-2,3)$ |
| $56_{(3,4,5,6)}$ | $(-1,2,3)$ |

#### Group S12\* †

\* † Systems 43 and 55 have four equations in three unknowns. Theorem 2.3 and its corrigendum omit these reduced systems.

**Representative** $43_{(1,2,3,5)}$

```math
F(\{1,2,3,5\})=\{(1/2,-1/2,1),\ (-1/2,1/2,1),\ (-1/2,1/2,-1),\ (1/2,-1/2,-1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $55_{(2,4,5,6)}$ | $(-1,2,3)$ |

#### Group S13\* †

\* † Systems 45, 47, 52 and 54 have four equations in three unknowns. Theorem 2.3 and its corrigendum omit these reduced systems.

**Representative** $45_{(1,2,4,5)}$

```math
F(\{1,2,4,5\})=\{(-1/2,1/2,1),\ (1/2,-1/2,-1),\ (1/2,1/2,-1),\ (-1/2,-1/2,1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $47_{(1,2,5,6)}$ | $(2,1,3)$ |
| $52_{(2,3,4,5)}$ | $(2,-1,3)$ |
| $54_{(2,3,5,6)}$ | $(-1,2,3)$ |

#### Group S14\* †

\* † Systems 46, 48, 50, 53, 57, 59, 60 and 62 have four or five equations in three unknowns. Theorem 2.3 and its corrigendum omit these reduced systems.

**Representative** $46_{(1,2,4,6)}$

```math
F(\{1,2,4,6\})=\{(1/2,1/2,-1),\ (-1/2,-1/2,1)\}.
```

<details>
<summary>Show 7 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| $48_{(1,3,4,5)}$ | $(1,-2,3)$ |
| $50_{(1,3,5,6)}$ | $(-1,2,3)$ |
| $53_{(2,3,4,6)}$ | $(-1,-2,3)$ |
| $57_{(1,2,3,4,5)}$ | $(1,-2,3)$ |
| $59_{(1,2,3,5,6)}$ | $(-1,2,3)$ |
| $60_{(1,2,4,5,6)}$ | $(1,2,3)$ |
| $62_{(2,3,4,5,6)}$ | $(-1,-2,3)$ |

</details>

## Statistics, ZMC and NS

<details>
<summary>Show the counts, systems with zero columns and systems with no solution</summary>

### Statistics

| Quantity | V | S |
| --- | --- | --- |
| One-row equations | 4 | 6 |
| All systems | 15 | 63 |
| Systems solved by RREF | 14 | 41 |
| Intersections | 1 | 19 |
| Feasible systems | 14 | 59 |
| Groups | 3 | 14 |
| Groups consisting entirely of overdetermined systems | 0 (0.00%) | 4 (28.57%) |
| Groups containing at least one overdetermined system | 0 (0.00%) | 4 (28.57%) |

The counts refer to the complete catalogues over $\mathbb C$ before the restrictions of the paper are imposed. Each percentage refers to the groups in the same column.

### ZMC

The following systems have a zero column. A zero column requires the corresponding input to vanish.

| Catalogue | System | Feasible systems |
| --- | --- | --- |
| V | None | None |
| S | $2_{(2)}$, $5_{(5)}$, $14_{(2,5)}$ | 2, 5, 14 |

### NS

The following systems have no admissible solution.

| Catalogue | System |
| --- | --- |
| V | $15_{(1,2,3,4)}$ |
| S | $49_{(1,3,4,6)}$, $58_{(1,2,3,4,6)}$, $61_{(1,3,4,5,6)}$, $63_{(1,2,3,4,5,6)}$ |

</details>

## Julia implementation

[catalogue.jl](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/catalogue.jl)

[Comparison index](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/README.md)
