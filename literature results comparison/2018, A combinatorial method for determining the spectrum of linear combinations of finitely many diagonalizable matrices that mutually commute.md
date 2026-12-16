# A combinatorial method for determining the spectrum of linear combinations of finitely many diagonalizable matrices that mutually commute

E. Kişi, H. Özdemir. *Mathematical Communications* **23** (2018), 61–78. [Published paper](https://hrcak.srce.hr/file/283364)

## Our solution

### Problem

We determine the nonzero coefficients $a,b,c$ for which a linear combination of three pairwise commuting matrices is tripotent. The first input is involutive. The other two are involutions in V, an involution and a nonzero singular tripotent in S, and two nonzero singular tripotents in T. For each singular input both a zero and a nonzero coordinate must occur. Thus V, S and T retain 14, 42 and 131 systems, respectively. P refers to the two-idempotent example on p. 76.

We place the involutions first and permute the coefficients with the matrices. The comparison uses the order of the proof on pp. 72–76. In (b′), (d′), (f′) and (h′) the singular matrix occupies the middle position in that proof. In (i″) we read the negative triple as the opposite of $(1,-1,1)$. Each change of sign of an input also changes the sign of its coefficient.

| Catalogue | Inputs in coefficient order | Target |
| --- | --- | --- |
| V | involutive, involutive, involutive | tripotent |
| S | involutive, involutive, tripotent | tripotent |
| T | involutive, tripotent, tripotent | tripotent |
| P | idempotent, idempotent | idempotent |

### Statistics

| Quantity | V | S | T | P |
| --- | --- | --- | --- | --- |
| One-row equations | 4 | 6 | 9 | 3 |
| All systems | 15 | 63 | 511 | 7 |
| Systems solved by RREF | 14 | 41 | 129 | 6 |
| Intersections | 1 | 19 | 150 | 1 |
| Feasible systems | 14 | 59 | 240 | 6 |
| Groups | 3 | 14 | 34 | 3 |
| Groups consisting entirely of overdetermined systems | 0 (0.00%) | 4 (28.57%) | 12 (35.29%) | 0 (0.00%) |
| Groups containing at least one overdetermined system | 0 (0.00%) | 4 (28.57%) | 12 (35.29%) | 0 (0.00%) |

The counts refer to the complete catalogues over $\mathbb C$ before the restrictions of the paper are imposed. Each percentage refers to the groups in the same column.

### One-row equations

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

#### T · involutive, tripotent, tripotent → tripotent

Take $`\Gamma=\{1,0,-1\}`$. Opposite rows give the same condition. We retain the row whose first nonzero entry is 1.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1,1)$ | $a+b+c\in\Gamma$ |
| 2 | $(1,1,0)$ | $a+b\in\Gamma$ |
| 3 | $(1,1,-1)$ | $a+b-c\in\Gamma$ |
| 4 | $(1,0,1)$ | $a+c\in\Gamma$ |
| 5 | $(1,0,0)$ | $a\in\Gamma$ |
| 6 | $(1,0,-1)$ | $a-c\in\Gamma$ |
| 7 | $(1,-1,1)$ | $a-b+c\in\Gamma$ |
| 8 | $(1,-1,0)$ | $a-b\in\Gamma$ |
| 9 | $(1,-1,-1)$ | $a-b-c\in\Gamma$ |

#### P · idempotent, idempotent → idempotent

Take $`\Gamma=\{1,0\}`$. The zero row imposes no condition.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1)$ | $a+b\in\Gamma$ |
| 2 | $(1,0)$ | $a\in\Gamma$ |
| 3 | $(0,1)$ | $b\in\Gamma$ |

### ZMC

The following systems have a zero column. A zero column requires the corresponding input to vanish.

| Catalogue | System | Feasible systems |
| --- | --- | --- |
| V | None | None |
| S | $2_{(2)}$, $5_{(5)}$, $14_{(2,5)}$ | 2, 5, 14 |
| T | 2, 4–6, 8, 20, 23, 31, 32, 36, 38, 87, 110 | 2, 4–6, 8, 20, 23, 31, 32, 36, 38 |
| P | $2_{(2)}$, $3_{(3)}$ | 2, 3 |

### NS

The following systems have no admissible solution.

<details>
<summary>T · All 271 system numbers</summary>

~~~text
87, 110, 137, 139, 140, 143, 145, 146, 154, 158, 161,
164, 166, 171, 176, 177, 182, 184, 187, 189, 190, 193,
195, 196, 201, 203–205, 207–212, 214–219, 221, 223, 224, 226, 228,
230, 241–243, 247, 249, 257, 259, 260, 263, 265, 266, 269,
271, 273–282, 284–289, 291, 293, 294, 296, 298–302, 304–313, 317, 319,
321–323, 325, 326, 328–337, 339–344, 346–367, 369, 370, 376–378, 380, 382,
384–393, 395–434, 436–463, 465–511
~~~

</details>

| Catalogue | System |
| --- | --- |
| V | $15_{(1,2,3,4)}$ |
| S | $49_{(1,3,4,6)}$, $58_{(1,2,3,4,6)}$, $61_{(1,3,4,5,6)}$, $63_{(1,2,3,4,5,6)}$ |
| P | $7_{(1,2,3)}$ |

### Groups

We list all feasible systems with no zero column. An asterisk indicates that every system in the group is overdetermined. The map $\tau$ takes the solution set of the representative onto that of the member.

A dagger † indicates a group with an additional solution, family or support. The affected systems are specified below. A double dagger ‡ marks a complete solution set requiring more rows than coefficients.

#### V · involutive, involutive, involutive → tripotent

##### Group V1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(a,b,c)\in(\mathbb C^\times)^3\mid a+b+c\in \{1,-1,0\}\}.
```

| Member | $\tau$ |
| --- | --- |
| $2_{(2)}$ | $(-1,-2,3)$ |
| $3_{(3)}$ | $(1,-2,3)$ |
| $4_{(4)}$ | $(-1,2,3)$ |

##### Group V2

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

##### Group V3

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

#### S · involutive, involutive, tripotent → tripotent

For this comparison we retain systems 7, 10, 12, 13, 15, 17, 19, 21–25, 27, 29, 31–38, 40–48, 50–57, 59, 60, 62.

##### Group S1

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

##### Group S2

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

##### Group S3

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

##### Group S4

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

##### Group S5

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

##### Group S6

**Representative** $22_{(1,2,3)}$

```math
F(\{1,2,3\})=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a+b,c)\in \{(0,1),\ (0,-1)\}\}.
```

| Member | $\tau$ |
| --- | --- |
| $41_{(4,5,6)}$ | $(-1,2,3)$ |

##### Group S7

**Representative** $23_{(1,2,4)}$

```math
\begin{aligned}
F(\{1,2,4\})&=\bigl\{(-1/2,1/2,1),\ (1/2,-1/2,-1),\ (-1,1,1),\ (1,-1,-1),\\
&\quad (-3/2,1/2,2),\ (3/2,-1/2,-2),\ (-2,1,2),\ (2,-1,-2),\\
&\quad (3/2,-1/2,-1),\ (-3/2,1/2,1),\ (1/2,1/2,-1),\ (-1/2,-1/2,1)\bigr\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| $25_{(1,2,6)}$ | $(2,1,3)$ |
| $29_{(1,4,5)}$ | $(1,-2,3)$ |
| $31_{(1,5,6)}$ | $(-2,1,3)$ |
| $32_{(2,3,4)}$ | $(-2,-1,3)$ |
| $34_{(2,3,6)}$ | $(-1,-2,3)$ |
| $38_{(3,4,5)}$ | $(2,-1,3)$ |
| $40_{(3,5,6)}$ | $(-1,2,3)$ |

##### Group S8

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

##### Group S9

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

##### Group S10 †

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

##### Group S11\* † ‡

**Representative** $42_{(1,2,3,4)}$

```math
F(\{1,2,3,4\})=\{(-1/2,1/2,1),\ (-1,1,1),\ (1/2,-1/2,-1),\ (1,-1,-1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $44_{(1,2,3,6)}$ | $(-1,-2,3)$ |
| $51_{(1,4,5,6)}$ | $(1,-2,3)$ |
| $56_{(3,4,5,6)}$ | $(-1,2,3)$ |

##### Group S12\* † ‡

**Representative** $43_{(1,2,3,5)}$

```math
F(\{1,2,3,5\})=\{(1/2,-1/2,1),\ (-1/2,1/2,1),\ (-1/2,1/2,-1),\ (1/2,-1/2,-1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $55_{(2,4,5,6)}$ | $(-1,2,3)$ |

##### Group S13\* † ‡

**Representative** $45_{(1,2,4,5)}$

```math
F(\{1,2,4,5\})=\{(-1/2,1/2,1),\ (1/2,-1/2,-1),\ (1/2,1/2,-1),\ (-1/2,-1/2,1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $47_{(1,2,5,6)}$ | $(2,1,3)$ |
| $52_{(2,3,4,5)}$ | $(2,-1,3)$ |
| $54_{(2,3,5,6)}$ | $(-1,2,3)$ |

##### Group S14\* † ‡

**Representative** $46_{(1,2,4,6)}$

```math
F(\{1,2,4,6\})=\{(1/2,1/2,-1),\ (-1/2,-1/2,1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $48_{(1,3,4,5)}$ | $(1,-2,3)$ |
| $50_{(1,3,5,6)}$ | $(-1,2,3)$ |
| $53_{(2,3,4,6)}$ | $(-1,-2,3)$ |
| $57_{(1,2,3,4,5)}$ | $(1,-2,3)$ |
| $59_{(1,2,3,5,6)}$ | $(-1,2,3)$ |
| $60_{(1,2,4,5,6)}$ | $(1,2,3)$ |
| $62_{(2,3,4,5,6)}$ | $(-1,-2,3)$ |

#### T · involutive, tripotent, tripotent → tripotent

For this comparison we retain systems 13, 19, 21, 26, 34, 37, 39, 41, 47–49, 54, 59, 62, 64–67, 69, 74–76, 80–86, 88–91, 95, 98, 100–103, 105, 111–113, 115, 117, 119–126, 128, 130–132, 136, 138, 141, 142, 144, 147, 151, 156, 157, 159, 167–169, 173, 175, 178–181, 186, 188, 191, 192, 194, 197, 202, 206, 213, 222, 231–237, 239, 244–246, 250–256, 258, 261, 262, 264, 267, 272, 283, 292, 303, 314–316, 320, 324, 327, 338, 371–375, 379, 381, 383, 394, 435, 464.

##### Group T1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(a,b,c)\in(\mathbb C^\times)^3\mid a+b+c\in \{1,-1,0\}\}.
```

| Member | $\tau$ |
| --- | --- |
| $3_{(3)}$ | $(-1,-2,3)$ |
| $7_{(7)}$ | $(1,-2,3)$ |
| $9_{(9)}$ | $(-1,2,3)$ |

The paper’s assumptions exclude this group.

##### Group T2

**Representative** $10_{(1,2)}$

```math
\begin{aligned}
F(\{1,2\})&=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a+b,c)\in \bigl\{(0,1),\ (0,-1),\ (-1,2),\ (1,-2),\\
&\quad (1,-1),\ (-1,1)\bigr\}\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| $12_{(1,4)}$ | $(1,3,2)$ |
| $18_{(2,3)}$ | $(-1,-2,3)$ |
| $27_{(3,6)}$ | $(-1,-3,2)$ |
| $33_{(4,7)}$ | $(1,-3,2)$ |
| $42_{(6,9)}$ | $(-1,3,2)$ |
| $43_{(7,8)}$ | $(1,-2,3)$ |
| $45_{(8,9)}$ | $(-1,2,3)$ |

The paper’s assumptions exclude this group.

##### Group T3

**Representative** $11_{(1,3)}$

```math
\begin{aligned}
F(\{1,3\})&=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a+b,c)\in \bigl\{(1/2,1/2),\ (-1/2,-1/2),\ (0,1),\ (0,-1),\\
&\quad (1/2,-1/2),\ (-1/2,1/2)\bigr\}\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| $15_{(1,7)}$ | $(1,3,2)$ |
| $30_{(3,9)}$ | $(-1,3,2)$ |
| $44_{(7,9)}$ | $(-1,2,3)$ |

The paper’s assumptions exclude this group.

##### Group T4

**Representative** $13_{(1,5)}$

```math
\begin{aligned}
F(\{1,5\})&=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a,b+c)\in \bigl\{(1,0),\ (-1,0),\ (-1,2),\ (1,-2),\\
&\quad (1,-1),\ (-1,1)\bigr\}\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| $26_{(3,5)}$ | $(-1,-2,3)$ |
| $37_{(5,7)}$ | $(1,-2,3)$ |
| $39_{(5,9)}$ | $(-1,2,3)$ |

##### Group T5

**Representative** $14_{(1,6)}$

```math
\begin{aligned}
F(\{1,6\})&=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a-c,b+2c)\in \bigl\{(1,0),\ (-1,0),\ (0,1),\ (0,-1),\\
&\quad (-1,2),\ (1,-2),\ (1,-1),\ (-1,1),\\
&\quad (0,0)\bigr\}\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| $16_{(1,8)}$ | $(1,3,2)$ |
| $22_{(2,7)}$ | $(1,-3,2)$ |
| $24_{(2,9)}$ | $(-1,3,2)$ |
| $25_{(3,4)}$ | $(-1,-2,3)$ |
| $29_{(3,8)}$ | $(-1,-3,2)$ |
| $35_{(4,9)}$ | $(-1,2,3)$ |
| $40_{(6,7)}$ | $(1,-2,3)$ |

The paper’s assumptions exclude this group.

##### Group T6

**Representative** $17_{(1,9)}$

```math
\begin{aligned}
F(\{1,9\})&=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a,b+c)\in \bigl\{(1,0),\ (-1,0),\ (1/2,1/2),\ (-1/2,-1/2),\\
&\quad (1/2,-1/2),\ (-1/2,1/2)\bigr\}\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| $28_{(3,7)}$ | $(1,-2,3)$ |

The paper’s assumptions exclude this group.

##### Group T7 †

**Representative** $19_{(2,4)}$

```math
\begin{aligned}
F(\{2,4\})&=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a+c,b-c)\in \bigl\{(1,0),\ (-1,0),\ (0,1),\ (0,-1),\\
&\quad (-1,2),\ (1,-2),\ (1,-1),\ (-1,1),\\
&\quad (0,0)\bigr\}\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| $21_{(2,6)}$ | $(-1,-2,3)$ |
| $34_{(4,8)}$ | $(1,-2,3)$ |
| $41_{(6,8)}$ | $(-1,2,3)$ |

##### Group T8

**Representative** $46_{(1,2,3)}$

```math
F(\{1,2,3\})=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a+b,c)\in \{(0,1),\ (0,-1)\}\}.
```

| Member | $\tau$ |
| --- | --- |
| $61_{(1,4,7)}$ | $(1,3,2)$ |
| $106_{(3,6,9)}$ | $(-1,3,2)$ |
| $129_{(7,8,9)}$ | $(-1,2,3)$ |

The paper’s assumptions exclude this group.

##### Group T9

**Representative** $47_{(1,2,4)}$

```math
\begin{aligned}
F(\{1,2,4\})&=\bigl\{(-1,1,1),\ (1,-1,-1),\ (-2,2,1),\ (2,-2,-1),\\
&\quad (-2,1,2),\ (2,-1,-2),\ (-3,2,2),\ (3,-2,-2),\\
&\quad (2,-1,-1),\ (-2,1,1)\bigr\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| $76_{(2,3,6)}$ | $(-1,-2,3)$ |
| $117_{(4,7,8)}$ | $(1,-2,3)$ |
| $128_{(6,8,9)}$ | $(-1,2,3)$ |

##### Group T10

**Representative** $48_{(1,2,5)}$

```math
\begin{aligned}
F(\{1,2,5\})&=\bigl\{(1,-1,1),\ (-1,1,-1),\ (-1,1,1),\ (1,-1,-1),\\
&\quad (1,-2,2),\ (-1,2,-2),\ (-1,2,-1),\ (1,-2,1)\bigr\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| $59_{(1,4,5)}$ | $(1,3,2)$ |
| $75_{(2,3,5)}$ | $(-1,-2,3)$ |
| $100_{(3,5,6)}$ | $(-1,-3,2)$ |
| $111_{(4,5,7)}$ | $(1,-3,2)$ |
| $122_{(5,6,9)}$ | $(-1,3,2)$ |
| $123_{(5,7,8)}$ | $(1,-2,3)$ |
| $125_{(5,8,9)}$ | $(-1,2,3)$ |

##### Group T11 †

**Representative** $49_{(1,2,6)}$

```math
\begin{aligned}
F(\{1,2,6\})&=\bigl\{(2,-2,1),\ (-2,2,-1),\ (1,-1,1),\ (-1,1,-1),\\
&\quad (3,-4,2),\ (-3,4,-2),\ (2,-3,2),\ (-2,3,-2),\\
&\quad (1,-2,2),\ (-1,2,-2),\ (-1,2,-1),\ (1,-2,1),\\
&\quad (-2,3,-1),\ (2,-3,1)\bigr\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| $62_{(1,4,8)}$ | $(1,3,2)$ |
| $74_{(2,3,4)}$ | $(-1,-2,3)$ |
| $82_{(2,4,7)}$ | $(1,-3,2)$ |
| $91_{(2,6,9)}$ | $(-1,3,2)$ |
| $105_{(3,6,8)}$ | $(-1,-3,2)$ |
| $119_{(4,8,9)}$ | $(-1,2,3)$ |
| $126_{(6,7,8)}$ | $(1,-2,3)$ |

##### Group T12

**Representative** $50_{(1,2,7)}$

```math
\begin{aligned}
F(\{1,2,7\})&=\bigl\{(-1/2,1/2,1),\ (1/2,-1/2,-1),\ (-1,1,1),\ (1,-1,-1),\\
&\quad (-3/2,1/2,2),\ (3/2,-1/2,-2),\ (-2,1,2),\ (2,-1,-2),\\
&\quad (3/2,-1/2,-1),\ (-3/2,1/2,1),\ (1/2,1/2,-1),\ (-1/2,-1/2,1)\bigr\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| $53_{(1,3,4)}$ | $(1,3,2)$ |
| $55_{(1,3,6)}$ | $(-1,-3,2)$ |
| $71_{(1,7,8)}$ | $(1,-2,3)$ |
| $79_{(2,3,9)}$ | $(-1,-2,3)$ |
| $109_{(3,8,9)}$ | $(-1,2,3)$ |
| $118_{(4,7,9)}$ | $(1,-3,2)$ |
| $127_{(6,7,9)}$ | $(-1,3,2)$ |

The paper’s assumptions exclude this group.

##### Group T13

**Representative** $51_{(1,2,8)}$

```math
\begin{aligned}
F(\{1,2,8\})&=\bigl\{(1/2,-1/2,1),\ (-1/2,1/2,-1),\ (-1/2,1/2,1),\ (1/2,-1/2,-1),\\
&\quad (-1/2,-1/2,2),\ (1/2,1/2,-2),\ (1/2,1/2,-1),\ (-1/2,-1/2,1)\bigr\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| $60_{(1,4,6)}$ | $(1,3,2)$ |
| $78_{(2,3,8)}$ | $(-1,-2,3)$ |
| $92_{(2,7,8)}$ | $(1,-2,3)$ |
| $94_{(2,8,9)}$ | $(-1,2,3)$ |
| $96_{(3,4,6)}$ | $(-1,-3,2)$ |
| $114_{(4,6,7)}$ | $(1,-3,2)$ |
| $116_{(4,6,9)}$ | $(-1,3,2)$ |

The paper’s assumptions exclude this group.

##### Group T14

**Representative** $52_{(1,2,9)}$

```math
\begin{aligned}
F(\{1,2,9\})&=\bigl\{(1,-1,1),\ (-1,1,-1),\ (1/2,-1/2,1),\ (-1/2,1/2,-1),\\
&\quad (1,-2,2),\ (-1,2,-2),\ (1/2,-3/2,2),\ (-1/2,3/2,-2),\\
&\quad (1/2,1/2,-1),\ (-1/2,-1/2,1),\ (-1/2,3/2,-1),\ (1/2,-3/2,1)\bigr\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| $63_{(1,4,9)}$ | $(1,3,2)$ |
| $70_{(1,6,9)}$ | $(-1,3,2)$ |
| $73_{(1,8,9)}$ | $(-1,2,3)$ |
| $77_{(2,3,7)}$ | $(-1,-2,3)$ |
| $97_{(3,4,7)}$ | $(1,-3,2)$ |
| $104_{(3,6,7)}$ | $(-1,-3,2)$ |
| $107_{(3,7,8)}$ | $(1,-2,3)$ |

The paper’s assumptions exclude this group.

##### Group T15

**Representative** $54_{(1,3,5)}$

```math
\begin{aligned}
F(\{1,3,5\})&=\bigl\{(1,-1/2,1/2),\ (-1,1/2,-1/2),\ (-1,3/2,1/2),\ (1,-3/2,-1/2),\\
&\quad (1,-1,1),\ (-1,1,-1),\ (-1,1,1),\ (1,-1,-1),\\
&\quad (1,-1/2,-1/2),\ (-1,1/2,1/2),\ (-1,3/2,-1/2),\ (1,-3/2,1/2)\bigr\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| $65_{(1,5,7)}$ | $(1,3,2)$ |
| $103_{(3,5,9)}$ | $(-1,3,2)$ |
| $124_{(5,7,9)}$ | $(-1,2,3)$ |

##### Group T16

**Representative** $56_{(1,3,7)}$

```math
\begin{aligned}
F(\{1,3,7\})&=\bigl\{(-1/2,1,1/2),\ (1/2,-1,-1/2),\ (-1/2,1/2,1),\ (1/2,-1/2,-1),\\
&\quad (-1,1,1),\ (1,-1,-1),\ (1,-1/2,-1/2),\ (-1,1/2,1/2)\bigr\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| $58_{(1,3,9)}$ | $(-1,-2,3)$ |
| $72_{(1,7,9)}$ | $(1,-2,3)$ |
| $108_{(3,7,9)}$ | $(-1,2,3)$ |

The paper’s assumptions exclude this group.

##### Group T17

**Representative** $57_{(1,3,8)}$

```math
\begin{aligned}
F(\{1,3,8\})&=\bigl\{(3/4,-1/4,1/2),\ (-3/4,1/4,-1/2),\ (1/4,1/4,1/2),\ (-1/4,-1/4,-1/2),\\
&\quad (-1/4,3/4,1/2),\ (1/4,-3/4,-1/2),\ (1/2,-1/2,1),\ (-1/2,1/2,-1),\\
&\quad (-1/2,1/2,1),\ (1/2,-1/2,-1),\ (3/4,-1/4,-1/2),\ (-3/4,1/4,1/2),\\
&\quad (1/4,1/4,-1/2),\ (-1/4,-1/4,1/2),\ (-1/4,3/4,-1/2),\ (1/4,-3/4,1/2)\bigr\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| $68_{(1,6,7)}$ | $(1,3,2)$ |
| $93_{(2,7,9)}$ | $(-1,2,3)$ |
| $99_{(3,4,9)}$ | $(-1,3,2)$ |

The paper’s assumptions exclude this group.

##### Group T18 †

**Representative** $64_{(1,5,6)}$

```math
\begin{aligned}
F(\{1,5,6\})&=\bigl\{(1,-1,1),\ (-1,1,-1),\ (1,-2,2),\ (-1,2,-2),\\
&\quad (-1,4,-2),\ (1,-4,2),\ (-1,3,-1),\ (1,-3,1),\\
&\quad (1,-2,1),\ (-1,2,-1),\ (1,-3,2),\ (-1,3,-2)\bigr\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| $66_{(1,5,8)}$ | $(1,3,2)$ |
| $86_{(2,5,7)}$ | $(1,-3,2)$ |
| $88_{(2,5,9)}$ | $(-1,3,2)$ |
| $95_{(3,4,5)}$ | $(-1,-2,3)$ |
| $102_{(3,5,8)}$ | $(-1,-3,2)$ |
| $113_{(4,5,9)}$ | $(-1,2,3)$ |
| $120_{(5,6,7)}$ | $(1,-2,3)$ |

##### Group T19

**Representative** $67_{(1,5,9)}$

```math
F(\{1,5,9\})=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a,b+c)\in \{(1,0),\ (-1,0)\}\}.
```

| Member | $\tau$ |
| --- | --- |
| $101_{(3,5,7)}$ | $(1,-2,3)$ |

##### Group T20 †

**Representative** $69_{(1,6,8)}$

```math
\begin{aligned}
F(\{1,6,8\})&=\bigl\{(2/3,2/3,-1/3),\ (-2/3,-2/3,1/3),\ (1/3,4/3,-2/3),\ (-1/3,-4/3,2/3),\\
&\quad (2/3,-1/3,2/3),\ (-2/3,1/3,-2/3),\ (1/3,1/3,1/3),\ (-1/3,-1/3,-1/3),\\
&\quad (1/3,-2/3,4/3),\ (-1/3,2/3,-4/3),\ (-1/3,2/3,2/3),\ (1/3,-2/3,-2/3),\\
&\quad (2/3,-1/3,-1/3),\ (-2/3,1/3,1/3),\ (1/3,1/3,-2/3),\ (-1/3,-1/3,2/3),\\
&\quad (1/3,-2/3,1/3),\ (-1/3,2/3,-1/3)\bigr\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| $84_{(2,4,9)}$ | $(-1,2,3)$ |
| $89_{(2,6,7)}$ | $(1,-2,3)$ |
| $98_{(3,4,8)}$ | $(-1,-2,3)$ |

##### Group T21

**Representative** $80_{(2,4,5)}$

```math
\begin{aligned}
F(\{2,4,5\})&=\bigl\{(-1,2,2),\ (1,-2,-2),\ (-1,2,1),\ (1,-2,-1),\\
&\quad (-1,1,2),\ (1,-1,-2),\ (1,-1,-1),\ (-1,1,1)\bigr\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| $85_{(2,5,6)}$ | $(-1,-2,3)$ |
| $112_{(4,5,8)}$ | $(1,-2,3)$ |
| $121_{(5,6,8)}$ | $(-1,2,3)$ |

##### Group T22

**Representative** $81_{(2,4,6)}$

```math
\begin{aligned}
F(\{2,4,6\})&=\bigl\{(1/2,1/2,1/2),\ (-1/2,-1/2,-1/2),\ (1/2,1/2,-1/2),\ (-1/2,-1/2,1/2),\\
&\quad (-1/2,3/2,1/2),\ (1/2,-3/2,-1/2),\ (-1/2,3/2,-1/2),\ (1/2,-3/2,1/2),\\
&\quad (1/2,-1/2,1/2),\ (-1/2,1/2,-1/2),\ (1/2,-1/2,-1/2),\ (-1/2,1/2,1/2)\bigr\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| $83_{(2,4,8)}$ | $(1,3,2)$ |
| $90_{(2,6,8)}$ | $(-1,3,2)$ |
| $115_{(4,6,8)}$ | $(-1,2,3)$ |

##### Group T23\* † ‡

**Representative** $130_{(1,2,3,4)}$

```math
F(\{1,2,3,4\})=\{(-1,1,1),\ (-2,2,1),\ (1,-1,-1),\ (2,-2,-1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $132_{(1,2,3,6)}$ | $(-1,-2,3)$ |
| $138_{(1,2,4,7)}$ | $(1,3,2)$ |
| $173_{(1,4,7,8)}$ | $(1,-3,2)$ |
| $197_{(2,3,6,9)}$ | $(-1,-3,2)$ |
| $239_{(3,6,8,9)}$ | $(-1,3,2)$ |
| $250_{(4,7,8,9)}$ | $(1,-2,3)$ |
| $255_{(6,7,8,9)}$ | $(-1,2,3)$ |

##### Group T24\* ‡

**Representative** $131_{(1,2,3,5)}$

```math
F(\{1,2,3,5\})=\{(1,-1,1),\ (-1,1,1),\ (-1,1,-1),\ (1,-1,-1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $167_{(1,4,5,7)}$ | $(1,3,2)$ |
| $233_{(3,5,6,9)}$ | $(-1,3,2)$ |
| $254_{(5,7,8,9)}$ | $(-1,2,3)$ |

##### Group T25\*

**Representative** $133_{(1,2,3,7)}$

```math
F(\{1,2,3,7\})=\{(-1/2,1/2,1),\ (-1,1,1),\ (1/2,-1/2,-1),\ (1,-1,-1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $135_{(1,2,3,9)}$ | $(-1,-2,3)$ |
| $153_{(1,3,4,7)}$ | $(1,3,2)$ |
| $162_{(1,3,6,9)}$ | $(-1,-3,2)$ |
| $174_{(1,4,7,9)}$ | $(1,-3,2)$ |
| $185_{(1,7,8,9)}$ | $(1,-2,3)$ |
| $238_{(3,6,7,9)}$ | $(-1,3,2)$ |
| $240_{(3,7,8,9)}$ | $(-1,2,3)$ |

The paper’s assumptions exclude this group.

##### Group T26\*

**Representative** $134_{(1,2,3,8)}$

```math
F(\{1,2,3,8\})=\{(1/2,-1/2,1),\ (-1/2,1/2,1),\ (-1/2,1/2,-1),\ (1/2,-1/2,-1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $170_{(1,4,6,7)}$ | $(1,3,2)$ |
| $220_{(2,7,8,9)}$ | $(-1,2,3)$ |
| $227_{(3,4,6,9)}$ | $(-1,3,2)$ |

The paper’s assumptions exclude this group.

##### Group T27\* ‡

**Representative** $136_{(1,2,4,5)}$

```math
F(\{1,2,4,5\})=\{(-1,1,1),\ (1,-1,-1)\}.
```

<details>
<summary>Show 35 members and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| $142_{(1,2,5,7)}$ | $(1,2,3)$ |
| $151_{(1,3,4,5)}$ | $(1,2,3)$ |
| $156_{(1,3,5,6)}$ | $(-1,-2,3)$ |
| $179_{(1,5,7,8)}$ | $(1,-2,3)$ |
| $191_{(2,3,5,6)}$ | $(-1,-2,3)$ |
| $194_{(2,3,5,9)}$ | $(-1,-2,3)$ |
| $236_{(3,5,8,9)}$ | $(-1,2,3)$ |
| $244_{(4,5,7,8)}$ | $(1,-2,3)$ |
| $245_{(4,5,7,9)}$ | $(1,-2,3)$ |
| $252_{(5,6,7,9)}$ | $(-1,2,3)$ |
| $253_{(5,6,8,9)}$ | $(-1,2,3)$ |
| $256_{(1,2,3,4,5)}$ | $(1,2,3)$ |
| $258_{(1,2,3,4,7)}$ | $(1,2,3)$ |
| $261_{(1,2,3,5,6)}$ | $(-1,-2,3)$ |
| $262_{(1,2,3,5,7)}$ | $(1,2,3)$ |
| $264_{(1,2,3,5,9)}$ | $(-1,-2,3)$ |
| $267_{(1,2,3,6,9)}$ | $(-1,-2,3)$ |
| $272_{(1,2,4,5,7)}$ | $(1,2,3)$ |
| $292_{(1,3,4,5,7)}$ | $(1,2,3)$ |
| $303_{(1,3,5,6,9)}$ | $(-1,-2,3)$ |
| $314_{(1,4,5,7,8)}$ | $(1,-2,3)$ |
| $315_{(1,4,5,7,9)}$ | $(1,-2,3)$ |
| $320_{(1,4,7,8,9)}$ | $(1,-2,3)$ |
| $324_{(1,5,7,8,9)}$ | $(1,-2,3)$ |
| $338_{(2,3,5,6,9)}$ | $(-1,-2,3)$ |
| $372_{(3,5,6,7,9)}$ | $(-1,2,3)$ |
| $373_{(3,5,6,8,9)}$ | $(-1,2,3)$ |
| $374_{(3,5,7,8,9)}$ | $(-1,2,3)$ |
| $375_{(3,6,7,8,9)}$ | $(-1,2,3)$ |
| $379_{(4,5,7,8,9)}$ | $(1,-2,3)$ |
| $381_{(5,6,7,8,9)}$ | $(-1,2,3)$ |
| $383_{(1,2,3,4,5,7)}$ | $(1,2,3)$ |
| $394_{(1,2,3,5,6,9)}$ | $(-1,-2,3)$ |
| $435_{(1,4,5,7,8,9)}$ | $(1,-2,3)$ |
| $464_{(3,5,6,7,8,9)}$ | $(-1,2,3)$ |

</details>

##### Group T28\* ‡

**Representative** $141_{(1,2,5,6)}$

```math
\begin{aligned}
F(\{1,2,5,6\})&=\bigl\{(1,-1,1),\ (-1,1,-1),\ (1,-2,2),\ (-1,2,-2),\\
&\quad (-1,2,-1),\ (1,-2,1)\bigr\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| $168_{(1,4,5,8)}$ | $(1,3,2)$ |
| $186_{(2,3,4,5)}$ | $(-1,-2,3)$ |
| $202_{(2,4,5,7)}$ | $(1,-3,2)$ |
| $213_{(2,5,6,9)}$ | $(-1,3,2)$ |
| $232_{(3,5,6,8)}$ | $(-1,-3,2)$ |
| $246_{(4,5,8,9)}$ | $(-1,2,3)$ |
| $251_{(5,6,7,8)}$ | $(1,-2,3)$ |

##### Group T29\* ‡

**Representative** $144_{(1,2,5,9)}$

```math
F(\{1,2,5,9\})=\{(1,-1,1),\ (-1,1,-1),\ (1,-2,2),\ (-1,2,-2)\}.
```

| Member | $\tau$ |
| --- | --- |
| $147_{(1,2,6,9)}$ | $(1,2,3)$ |
| $169_{(1,4,5,9)}$ | $(-1,2,3)$ |
| $175_{(1,4,8,9)}$ | $(-1,2,3)$ |
| $178_{(1,5,6,9)}$ | $(1,2,3)$ |
| $181_{(1,5,8,9)}$ | $(-1,2,3)$ |
| $188_{(2,3,4,7)}$ | $(-1,-2,3)$ |
| $192_{(2,3,5,7)}$ | $(-1,-2,3)$ |
| $222_{(3,4,5,7)}$ | $(-1,-2,3)$ |
| $231_{(3,5,6,7)}$ | $(1,-2,3)$ |
| $234_{(3,5,7,8)}$ | $(1,-2,3)$ |
| $237_{(3,6,7,8)}$ | $(1,-2,3)$ |
| $283_{(1,2,5,6,9)}$ | $(1,2,3)$ |
| $316_{(1,4,5,8,9)}$ | $(-1,2,3)$ |
| $327_{(2,3,4,5,7)}$ | $(-1,-2,3)$ |
| $371_{(3,5,6,7,8)}$ | $(1,-2,3)$ |

##### Group T30\*

**Representative** $148_{(1,2,7,8)}$

```math
F(\{1,2,7,8\})=\{(-1/2,1/2,1),\ (1/2,-1/2,-1),\ (1/2,1/2,-1),\ (-1/2,-1/2,1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $152_{(1,3,4,6)}$ | $(1,3,2)$ |
| $200_{(2,3,8,9)}$ | $(-1,2,3)$ |
| $248_{(4,6,7,9)}$ | $(-1,3,2)$ |

The paper’s assumptions exclude this group.

##### Group T31\*

**Representative** $149_{(1,2,7,9)}$

```math
F(\{1,2,7,9\})=\{(1/2,1/2,-1),\ (-1/2,-1/2,1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $155_{(1,3,4,9)}$ | $(1,3,2)$ |
| $160_{(1,3,6,7)}$ | $(-1,-3,2)$ |
| $163_{(1,3,7,8)}$ | $(1,-2,3)$ |
| $165_{(1,3,8,9)}$ | $(-1,2,3)$ |
| $183_{(1,6,7,9)}$ | $(-1,3,2)$ |
| $199_{(2,3,7,9)}$ | $(-1,-2,3)$ |
| $229_{(3,4,7,9)}$ | $(1,-3,2)$ |
| $268_{(1,2,3,7,8)}$ | $(1,-2,3)$ |
| $270_{(1,2,3,8,9)}$ | $(-1,2,3)$ |
| $290_{(1,2,7,8,9)}$ | $(1,2,3)$ |
| $295_{(1,3,4,6,7)}$ | $(-1,-3,2)$ |
| $297_{(1,3,4,6,9)}$ | $(1,3,2)$ |
| $318_{(1,4,6,7,9)}$ | $(-1,3,2)$ |
| $345_{(2,3,7,8,9)}$ | $(-1,-2,3)$ |
| $368_{(3,4,6,7,9)}$ | $(1,-3,2)$ |

The paper’s assumptions exclude this group.

##### Group T32\*

**Representative** $150_{(1,2,8,9)}$

```math
F(\{1,2,8,9\})=\{(1/2,-1/2,1),\ (-1/2,1/2,-1),\ (1/2,1/2,-1),\ (-1/2,-1/2,1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $172_{(1,4,6,9)}$ | $(1,3,2)$ |
| $198_{(2,3,7,8)}$ | $(1,-2,3)$ |
| $225_{(3,4,6,7)}$ | $(1,-3,2)$ |

The paper’s assumptions exclude this group.

##### Group T33\* † ‡

**Representative** $157_{(1,3,5,7)}$

```math
F(\{1,3,5,7\})=\{(-1,1,1),\ (1,-1,-1),\ (1,-1/2,-1/2),\ (-1,1/2,1/2)\}.
```

| Member | $\tau$ |
| --- | --- |
| $159_{(1,3,5,9)}$ | $(-1,-2,3)$ |
| $180_{(1,5,7,9)}$ | $(1,-2,3)$ |
| $235_{(3,5,7,9)}$ | $(-1,2,3)$ |

##### Group T34\* ‡

**Representative** $206_{(2,4,6,8)}$

```math
\begin{aligned}
F(\{2,4,6,8\})&=\bigl\{(1/2,1/2,1/2),\ (-1/2,-1/2,-1/2),\ (1/2,1/2,-1/2),\ (-1/2,-1/2,1/2),\\
&\quad (1/2,-1/2,1/2),\ (-1/2,1/2,-1/2),\ (1/2,-1/2,-1/2),\ (-1/2,1/2,1/2)\bigr\}.
\end{aligned}
```

#### P · idempotent, idempotent → idempotent

##### Group P1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(h-t,t)\mid h\in \Gamma,\ t\ne0,\ h-t\ne0\}.
```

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

### Additional solutions and supports †

† The following lists identify the branches absent from the indicated alternatives under the order and sign conventions stated above. For example, the four proof systems of T20 have 18 triples each. On system 27 of S10, the rows are 1, 3 and 5. In the proof orientation of (f′) the printed identity admits rows 4, 5 and 6. The comparison concerns the explicit alternatives.

<details>
<summary>† S · branches absent from the indicated alternatives</summary>

| Group | Systems | Missing points or equations |
| --- | --- | --- |
| S10 | 27 | $\pm (3/4,-1/4,1/2), \pm (3/4,-1/4,-1/2), \pm (1/2,-1/2,1), \pm (1/2,-1/2,-1), \pm (1/4,1/4,1/2), \pm (1/4,1/4,-1/2), \pm (1/4,-3/4,1/2), \pm (1/4,-3/4,-1/2)$ † |
| S10 | 36 | $\pm (3/4,1/4,1/2), \pm (3/4,1/4,-1/2), \pm (1/2,1/2,1), \pm (1/2,1/2,-1), \pm (1/4,3/4,1/2), \pm (1/4,3/4,-1/2), \pm (1/4,-1/4,1/2), \pm (1/4,-1/4,-1/2)$ † |
| S11 | 42 | $\pm (1,-1,-1), \pm (1/2,-1/2,-1)$ † |
| S11 | 44 | $\pm (1,-1,1), \pm (1/2,-1/2,1)$ † |
| S11 | 51 | $\pm (1,1,-1), \pm (1/2,1/2,-1)$ † |
| S11 | 56 | $\pm (1,1,1), \pm (1/2,1/2,1)$ † |
| S12 | 43 | $\pm (1/2,-1/2,1), \pm (1/2,-1/2,-1)$ † |
| S12 | 55 | $\pm (1/2,1/2,1), \pm (1/2,1/2,-1)$ † |
| S13 | 45 | $\pm (1/2,1/2,-1), \pm (1/2,-1/2,-1)$ † |
| S13 | 47 | $\pm (1/2,1/2,-1), \pm (1/2,-1/2,1)$ † |
| S13 | 52 | $\pm (1/2,1/2,1), \pm (1/2,-1/2,-1)$ † |
| S13 | 54 | $\pm (1/2,1/2,1), \pm (1/2,-1/2,1)$ † |
| S14 | 48, 57 | $\pm (1/2,-1/2,-1)$ † |
| S14 | 50, 59 | $\pm (1/2,-1/2,1)$ † |
| S14 | 46, 60 | $\pm (1/2,1/2,-1)$ † |
| S14 | 53, 62 | $\pm (1/2,1/2,1)$ † |

</details>

<details>
<summary>† T · branches absent from the indicated alternatives</summary>

| Group | Systems | Missing points or equations |
| --- | --- | --- |
| T7 | 34 | $`(a+c,b+c)\in\{(-1,-2),(-1,-1),(1,1),(1,2)\}`$ † |
| T7 | 19 | $`(a+c,b-c)\in\{(-1,1),(-1,2),(1,-2),(1,-1)\}`$ † |
| T7 | 21 | $`(a-c,b+c)\in\{(-1,1),(-1,2),(1,-2),(1,-1)\}`$ † |
| T7 | 41 | $`(a-c,b-c)\in\{(-1,-2),(-1,-1),(1,1),(1,2)\}`$ † |
| T11 | 82 | $\pm (3,-2,-4), \pm (2,-1,-2), \pm (2,-1,-3), \pm (2,-2,-3)$ † |
| T11 | 91 | $\pm (3,-2,4), \pm (2,-1,3), \pm (2,-1,2), \pm (2,-2,3)$ † |
| T11 | 74 | $\pm (3,-4,-2), \pm (2,-2,-1), \pm (2,-3,-1), \pm (2,-3,-2)$ † |
| T11 | 49 | $\pm (3,-4,2), \pm (2,-2,1), \pm (2,-3,2), \pm (2,-3,1)$ † |
| T11 | 62 | $\pm (3,2,-4), \pm (2,2,-3), \pm (2,1,-2), \pm (2,1,-3)$ † |
| T11 | 105 | $\pm (3,2,4), \pm (2,2,3), \pm (2,1,3), \pm (2,1,2)$ † |
| T11 | 119 | $\pm (3,4,-2), \pm (2,3,-1), \pm (2,3,-2), \pm (2,2,-1)$ † |
| T11 | 126 | $\pm (3,4,2), \pm (2,3,2), \pm (2,3,1), \pm (2,2,1)$ † |
| T18 | 86 | $\pm (1,-1,-3), \pm (1,-2,-3), \pm (1,-2,-4)$ † |
| T18 | 88 | $\pm (1,-1,3), \pm (1,-2,4), \pm (1,-2,3)$ † |
| T18 | 95 | $\pm (1,-3,-1), \pm (1,-3,-2), \pm (1,-4,-2)$ † |
| T18 | 64 | $\pm (1,-3,2), \pm (1,-3,1), \pm (1,-4,2)$ † |
| T18 | 66 | $\pm (1,2,-3), \pm (1,2,-4), \pm (1,1,-3)$ † |
| T18 | 102 | $\pm (1,2,4), \pm (1,2,3), \pm (1,1,3)$ † |
| T18 | 113 | $\pm (1,4,-2), \pm (1,3,-1), \pm (1,3,-2)$ † |
| T18 | 120 | $\pm (1,4,2), \pm (1,3,2), \pm (1,3,1)$ † |
| T20 | 84 | $\pm (2/3,1/3,1/3), \pm (2/3,1/3,-2/3), \pm (2/3,-2/3,1/3), \pm (1/3,2/3,2/3), \pm (1/3,2/3,-1/3), \pm (1/3,2/3,-4/3), \pm (1/3,-1/3,2/3), \pm (1/3,-1/3,-1/3), \pm (1/3,-4/3,2/3)$ † |
| T20 | 89 | $\pm (2/3,1/3,2/3), \pm (2/3,1/3,-1/3), \pm (2/3,-2/3,-1/3), \pm (1/3,2/3,4/3), \pm (1/3,2/3,1/3), \pm (1/3,2/3,-2/3), \pm (1/3,-1/3,1/3), \pm (1/3,-1/3,-2/3), \pm (1/3,-4/3,-2/3)$ † |
| T20 | 69 | $\pm (2/3,2/3,-1/3), \pm (2/3,-1/3,2/3), \pm (2/3,-1/3,-1/3), \pm (1/3,4/3,-2/3), \pm (1/3,1/3,1/3), \pm (1/3,1/3,-2/3), \pm (1/3,-2/3,4/3), \pm (1/3,-2/3,1/3), \pm (1/3,-2/3,-2/3)$ † |
| T20 | 98 | $\pm (2/3,2/3,1/3), \pm (2/3,-1/3,1/3), \pm (2/3,-1/3,-2/3), \pm (1/3,4/3,2/3), \pm (1/3,1/3,2/3), \pm (1/3,1/3,-1/3), \pm (1/3,-2/3,2/3), \pm (1/3,-2/3,-1/3), \pm (1/3,-2/3,-4/3)$ † |
| T23 | 138 | $\pm (2,-1,-2)$ † |
| T23 | 197 | $\pm (2,-1,2)$ † |
| T23 | 130 | $\pm (2,-2,-1)$ † |
| T23 | 132 | $\pm (2,-2,1)$ † |
| T23 | 173 | $\pm (2,1,-2)$ † |
| T23 | 239 | $\pm (2,1,2)$ † |
| T23 | 250 | $\pm (2,2,-1)$ † |
| T23 | 255 | $\pm (2,2,1)$ † |
| T33 | 157 | $\pm (1,-1/2,-1/2)$ † |
| T33 | 159 | $\pm (1,-1/2,1/2)$ † |
| T33 | 180 | $\pm (1,1/2,-1/2)$ † |
| T33 | 235 | $\pm (1,1/2,1/2)$ † |

</details>

## Comparison

| Published result | Page | Group | System | Condition | Solution |
| --- | --- | --- | --- | --- | --- |
| Theorem 1 (a), Table 3 nos. 1,2,3,4 | 69 | V1 | 1–4 | Proof orientation indicated in the problem. | The printed test gives the full set on at least one support in this orientation. |
| Theorem 1 (b), Table 3 nos. 10,11,12,18,19,25 | 69 | V2 | 5–10 | Proof orientation indicated in the problem. | The printed test gives the full set on at least one support in this orientation. |
| Theorem 1 (c), Table 3 nos. 46,47,53,74 | 69 | V3 | 11–14 | Proof orientation indicated in the problem. | The printed test gives the full set on at least one support in this orientation. |
| Theorem 2 (a′), Table 3 nos. 13,15,21,23,26,29,32,33 | 69–70 | S2 | 7, 12, 19, 21 | Proof orientation indicated in the problem. | The printed test gives the full set on at least one support in this orientation. |
| Theorem 2 (b′), Table 3 nos. 14,20,27,31 | 69–70 | S5 | 10, 13, 15, 17 | Proof orientation indicated in the problem. | No full match in this orientation. Some admitted branches fail the row test. |
| Theorem 2 (c′), Table 3 nos. 16,22,28,34 | 69–70 | S5 | 10, 13, 15, 17 | Proof orientation indicated in the problem. | The printed test gives the full set on at least one support in this orientation. |
| Theorem 2 (d′), Table 3 nos. 48,49,50,51,95,96,97,98 | 69–70 | S7 | 25, 31, 32, 38 | Proof orientation indicated in the problem. | The printed test gives the full set on at least one support in this orientation. |
| Theorem 2 (e′), Table 3 nos. 54,61,78,81 | 69–70 | S6 | $22_{(1,2,3)}$, $41_{(4,5,6)}$ | Proof orientation indicated in the problem. | The printed test gives the full set on at least one support in this orientation. |
| Theorem 2 (f′), Table 3 nos. 55,62,77,80 | 69–70 | S10 | $27_{(1,3,5)}$, $36_{(2,4,6)}$ | Proof orientation indicated in the problem. | No full match in this orientation. Some admitted branches fail the row test. |
| Theorem 2 (g′), Table 3 nos. 56,57,59,60,75,76,82,83 | 69–70 | S7 | 23, 29, 34, 40 | Proof orientation indicated in the problem. | The printed test gives the full set on at least one support in this orientation. Read the unindexed $T$ as the third factor. |
| Theorem 2 (h′), Table 3 nos. 64,71,85,92,100,107,110,117 | 69–70 | S8 | 24, 33, 35, 37 | Proof orientation indicated in the problem. | The printed test gives the full set on at least one support in this orientation. |
| Theorem 3 (a′′), Table 3 nos. 17,24,30,35 | 70–72 | T4 | 13, 26, 37, 39 | Proof orientation indicated in the problem. | The printed test gives the full set on at least one support in this orientation. |
| Theorem 3 (b′′), Table 3 nos. 37,38,40,41 | 70–72 | T7 | 19, 21, 34, 41 | Proof orientation indicated in the problem. | No full match in this orientation. Some admitted branches fail the row test. |
| Theorem 3 (c′′), Table 3 nos. 52,99 | 70–72 | T19 | $67_{(1,5,9)}$, $101_{(3,5,7)}$ | Proof orientation indicated in the problem. | The printed test gives the full set on at least one support in this orientation. |
| Theorem 3 (d′′), Table 3 nos. 58,63,79,84 | 70–72 | T15 | 54, 65, 103, 124 | Proof orientation indicated in the problem. | The printed test gives the full set on at least one support in this orientation. |
| Theorem 3 (e′′), Table 3 nos. 65,90,102,114 | 70–72 | T9 | 47, 76, 117, 128 | Proof orientation indicated in the problem. | The printed test gives the full set on at least one support in this orientation. |
| Theorem 3 (f′′), Table 3 nos. 66,68,87,89,101,105,111,115 | 70–72 | T11 | 49, 62, 74, 82, 91, 105, 119, 126 | Proof orientation indicated in the problem. | No full match in this orientation. |
| Theorem 3 (g′′), Table 3 nos. 67,72,91,94,103,109,116,118 | 70–72 | T10 | 48, 59, 75, 100, 111, 122, 123, 125 | Proof orientation indicated in the problem. | The printed test gives the full set on at least one support in this orientation. Some admitted branches fail the row test. |
| Theorem 3 (h′′), Table 3 nos. 69,86,104,112 | 70–72 | T20 | 69, 84, 89, 98 | Proof orientation indicated in the problem. | No full match in this orientation. |
| Theorem 3 (i′′), Table 3 nos. 70,73,88,93,106,108,113,119 | 70–72 | T18 | 64, 66, 86, 88, 95, 102, 113, 120 | Proof orientation indicated in the problem. | No full match in this orientation. |
| Theorem 3 (j′′), Table 3 nos. 120,121,123,126 | 70–72 | T22 | 81, 83, 90, 115 | Proof orientation indicated in the problem. | The printed test gives the full set on at least one support in this orientation. Some admitted branches fail the row test. |
| Theorem 3 (k′′), Table 3 nos. 124,125,127,128 | 70–72 | T21 | 80, 85, 112, 121 | Proof orientation indicated in the problem. | The printed test gives the full set on at least one support in this orientation. Some admitted branches fail the row test. |
| Table 3, remaining 13 systems | 66–67 | Zero input | — | 5–9, 36, 39, 42–45, 122, 129. | — |
| Table 4 | 68 | Sign convention | — | The eight synchronized sign choices occur in opposite pairs. | — |
| Example (13), 1 | 76 | P1 | $1_{(1)}$ | $P=Q$. | Corresponding $F(S)$. |
| Example (13), 2 | 76 | Excluded | 2 | $Q=0$. | — |
| Example (13), 3 | 76 | Excluded | 3 | $P=0$. | — |
| Example (13), 4 | 76 | P2 | $4_{(1,2)}$ | $PQ=Q$. | Corresponding $F(S)$. |
| Example (13), 5 | 76 | P2 | $5_{(1,3)}$ | $PQ=P$. | Corresponding $F(S)$. |
| Example (13), 6 | 76 | P3 | $6_{(2,3)}$ | $PQ=0$. | Corresponding $F(S)$. |

The source numbers in Table 3 refer to the order 1, 9, 7, 3, 4, 6, 2, 8, 5 of the rows of T and to supports of size at most three. The System column uses our numbering.

## Counterexample

Each row specifies diagonal inputs. Read their diagonals down the columns of the indicated rows of the problem. The coefficients meet the alternative under the sign and index conventions above. The last column gives a value outside the target. The group refers to the actual solution of that system.

| Item | Group / system | Rows | Coefficients | Failing row | Value |
| --- | --- | --- | --- | --- | --- |
| 2 (b′) | S5 / 15 | 2,6 | $(2,-1,1)$ | 6 | $2$ |
| 2 (f′) | S6 / 41 | 4,5,6 | $(3/4,-1/4,1/2)$ | 4 | $3/2$ |
| 3 (b′′) | T7 / 34 | 4,8 | $(-1,-3,2)$ | 8 | $2$ |
| 3 (g′′) | T28 / 168 | 1,4,5,8 | $(1,-1,-1)$ | 8 | $2$ |
| 3 (j′′) | T34 / 206 | 2,4,6,8 | $(1/2,-3/2,1/2)$ | 8 | $2$ |
| 3 (k′′) | T27 / 383 | 1,2,3,4,5,7 | $(1,-1,-2)$ | 1 | $-2$ |

## Julia

[catalogue.jl](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/manuscript-rewrite/julia%20codes/catalogue.jl#L230)

[Comparison index](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/manuscript-rewrite/literature%20results%20comparison/README.md)
