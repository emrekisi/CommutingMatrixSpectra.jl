# On the spectrum of linear combinations of finitely many diagonalizable matrices that mutually commute

E. Kişi, M. Sarduvan, H. Özdemir, N. Kalaycı. *Special Matrices* **9** (2021), 305–320. [Published paper](https://doi.org/10.1515/spma-2020-0138)

[Result](#result-of-the-comparison) · [Additional solutions](#additional-solutions-and-supports) · [Counterexamples](#counterexamples) · [Comparison](#comparison) · [Groups](#groups) · [Julia](#julia-implementation)

## Problem

We consider commuting nonzero inputs and nonzero coefficients. C refers to two cubic matrices with three distinct prescribed roots in each list. D, T and V refer to two quadripotent matrices, three tripotent matrices and four involutions, respectively. Each sign change or permutation acts on the corresponding coefficient as well.

For T and V we record a group when an entire solution branch occurs in the stated orientation. The allowed rows are those satisfying the printed identity before sign changes and permutations. The additional inequalities must also hold. In (e8) the sign changes and permutations of the tuple leave the unbarred matrix equation fixed. Additional branches refer to the explicit alternatives before taking the intersections in Remark 3.

| Catalogue | Inputs in coefficient order | Target |
| --- | --- | --- |
| D | quadripotent, quadripotent | quadripotent |
| T | tripotent, tripotent, tripotent | tripotent |
| V | involutive, involutive, involutive, involutive | tripotent |

## Result of the comparison

We distinguish the corrections to Theorems 4 and 5 from the solution branches absent from the explicit alternatives of Theorems 6 and 7. In comparing the alternatives we keep the indicated order and signs. We then apply Remark 3 to systems with additional equations.

### Corrections to formulas and conditions

**Theorem 4 · C4–C9.** On a single row $(x,y)$ we have $ax+by=h_1$. For $x\ne0$, division by $x$ gives $a+(y/x)b=h_1/x$. The divisor is the first entry of the row under consideration.

**Theorem 4 · Two rows.** For nonzero determinant, the two row equations determine the pair uniquely. The correction table specifies the affected positions for $a$ in C12, C14, C25 and C26, and for $b$ in C17, C28 and C29. In C22 the levels of the second input are 2 and 1, in this order.

The indicated entries require the following corrections for nonzero determinant. Positions refer to the printed coefficient lists.

| Type | Position in the list | Assignments in row order | Correct by the row formula |
| --- | --- | --- | --- |
| C12 | 1,2 | $\alpha \beta$, $\alpha \gamma$ | $a$ |
| C14 | 8 | $\gamma \beta$ | $a$ |
| C17 | 2,3,6,7,8,9 | $\alpha \beta$, $\alpha \gamma$, $\beta \gamma$, $\gamma \alpha$, $\gamma \beta$, $\gamma \gamma$ | $b$ |
| C25 | 5 | $\beta \beta$ | $a$ |
| C26 | 5 | $\beta \beta$ | $a$ |
| C28 | 1 | $\alpha \alpha$ | $b$ |
| C29 | 1 | $\alpha \alpha$ | $b$ |
| C22 | 1–9 | All ordered pairs | The second input must use levels 2 and 1. |

**Theorem 5 · D1.** For systems 1 and 2, interchanging the inputs replaces a slope $r$ by $1/r$. The condition for equal inputs in system 3 is unchanged.

**Theorem 5 · D2.** In system 6 the listed coefficient pairs agree with the row equations. In the matrix condition printed as (a7), the coefficient of $Q_j$ should be $(-5+i\sqrt{3})/9$. The factor $i$ is missing in the printed expression.

**Examples for Theorem 5.**

In Theorem 5 take $Q_2=I$ and $Q_1=\omega Q_2$. The pair $(-\omega^2,1)$ gives zero. It satisfies $\omega a+b\in\Gamma$ but fails the printed slope condition.

For the item printed as (a7) take $Q_j=I_2$, $Q_k=\mathrm{diag}(\omega,\omega^2)$ and $a=b=-1$. The result is quadripotent, whereas the printed polynomial fails on both nonreal slopes. Its coefficient of $Q_j$ is $(-5+\sqrt3)/9$ in place of $(-5+i\sqrt3)/9$.

### Groups with more equations than unknowns

**T30–T47 \* ‡.** Every system in these 18 groups has more than three equations. No system with at most three equations gives the same complete solution set, up to the permitted transformations.

**V10–V14 \* ‡.** The 92 systems in these five groups have five, six or seven equations in four unknowns. Each individual quadruple already occurs, up to the permitted transformations, in a four-row system of V7. The complete sets require more than four rows.

## Additional solutions and supports

### Systems with additional solutions

For each group, the table identifies the systems for which at least one solution branch is absent from the explicit alternatives of Theorem 6 (T) or Theorem 7 (V). The detailed tables give the missing points and equations.

| Group | Members marked † | System numbers |
| --- | --- | --- |
| T4 | 3 of 12 | 46, 59, 74 |
| T5 | 8 of 12 | All except 20, 30, 32, 41 |
| T6 | 8 of 12 | All except 52, 54, 67, 69 |
| T37 | 24 of 24 | All 24 systems |
| T44 | 4 of 4 | All 4 systems |
| V5 | 8 of 8 | All 8 systems |
| V8 | 22 of 24 | All except 95, 96 |
| V10 | 47 of 48 | All except 170 |
| V11 | 2 of 8 | 169, 176 |
| V12 | 15 of 16 | All except 246 |
| V13 | 6 of 12 | 221, 222, 226, 227, 229, 232 |
| V14 | 6 of 8 | All except 253, 254 |

**T4 †.** Of the twelve systems in this group, only 46, 59 and 74 have additional branches. For instance, in system 46, the two additional families satisfy $(a+b,c)=(-2,-1)$ or $(a+b,c)=(2,1)$.

**T44 \* † ‡.** Each of the four systems in this group has four equations in three unknowns (\*). The explicit alternatives of Theorem 6 omit the 14 triples of system 551 (†). No system with at most three equations gives this complete set (‡).

Following Remark 3, we intersect the solution sets of systems 131 and 135. Each contains 18 triples. Their intersection consists of the 14 triples of system 551.

$$
F(\{1,6,8,12\})=F(\{1,6,8\})\cap F(\{1,6,12\}).
$$

**V11 \* † ‡.** All eight systems have five equations in four unknowns and require more than four equations for their complete solution sets. The dagger concerns only systems 169 and 176.

<details>
<summary>† T · branches absent from the indicated alternatives</summary>

| Group | Systems | Missing points or equations |
| --- | --- | --- |
| T4 | 46 | $`(a+b,c)\in\{(-2,-1),(2,1)\}`$ † |
| T4 | 74 | $`(a+c,b)\in\{(-2,-1),(2,1)\}`$ † |
| T4 | 59 | $`(a,b+c)\in\{(-1,-2),(1,2)\}`$ † |
| T5 | 73 | $`(a+2c,b+c)\in\{(-2,-1),(-1,-1),(1,1),(2,1)\}`$ † |
| T5 | 24 | $`(a+2c,b-c)\in\{(-2,1),(-1,1),(1,-1),(2,-1)\}`$ † |
| T5 | 51 | $`(a+c,b+2c)\in\{(-1,-2),(-1,-1),(1,1),(1,2)\}`$ † |
| T5 | 37 | $`(a+c,b-2c)\in\{(-1,1),(-1,2),(1,-2),(1,-1)\}`$ † |
| T5 | 43 | $`(a-2c,b+c)\in\{(-2,1),(-1,1),(1,-1),(2,-1)\}`$ † |
| T5 | 84 | $`(a-2c,b-c)\in\{(-2,-1),(-1,-1),(1,1),(2,1)\}`$ † |
| T5 | 18 | $`(a-c,b+2c)\in\{(-1,1),(-1,2),(1,-2),(1,-1)\}`$ † |
| T5 | 64 | $`(a-c,b-2c)\in\{(-1,-2),(-1,-1),(1,1),(1,2)\}`$ † |
| T6 | 50 | $`(a+c,b+c)\in\{(-1,-2),(1,2)\}`$ † |
| T6 | 78 | $`(a+c,b+c)\in\{(-2,-1),(2,1)\}`$ † |
| T6 | 27 | $`(a+c,b-c)\in\{(-1,2),(1,-2)\}`$ † |
| T6 | 35 | $`(a+c,b-c)\in\{(-2,1),(2,-1)\}`$ † |
| T6 | 29 | $`(a-c,b+c)\in\{(-1,2),(1,-2)\}`$ † |
| T6 | 33 | $`(a-c,b+c)\in\{(-2,1),(2,-1)\}`$ † |
| T6 | 65 | $`(a-c,b-c)\in\{(-1,-2),(1,2)\}`$ † |
| T6 | 80 | $`(a-c,b-c)\in\{(-2,-1),(2,1)\}`$ † |
| T37 | 690 | $\pm (1,-2,-3)$ † |
| T37 | 697 | $\pm (1,-2,3)$ † |
| T37 | 769 | $\pm (1,-3,-2)$ † |
| T37 | 517 | $\pm (1,-3,2)$ † |
| T37 | 528 | $\pm (1,2,-3)$ † |
| T37 | 815 | $\pm (1,2,3)$ † |
| T37 | 901 | $\pm (1,3,-2)$ † |
| T37 | 971 | $\pm (1,3,2)$ † |
| T37 | 661 | $\pm (2,-1,-3)$ † |
| T37 | 719 | $\pm (2,-1,3)$ † |
| T37 | 606 | $\pm (2,-3,-1)$ † |
| T37 | 411 | $\pm (2,-3,1)$ † |
| T37 | 501 | $\pm (2,1,-3)$ † |
| T37 | 835 | $\pm (2,1,3)$ † |
| T37 | 950 | $\pm (2,3,-1)$ † |
| T37 | 1027 | $\pm (2,3,1)$ † |
| T37 | 511 | $\pm (3,-1,-2)$ † |
| T37 | 842 | $\pm (3,-1,2)$ † |
| T37 | 432 | $\pm (3,-2,-1)$ † |
| T37 | 639 | $\pm (3,-2,1)$ † |
| T37 | 941 | $\pm (3,1,-2)$ † |
| T37 | 1051 | $\pm (3,1,2)$ † |
| T37 | 1064 | $\pm (3,2,-1)$ † |
| T37 | 1083 | $\pm (3,2,1)$ † |
| T44 | 671 | $\pm (2/3,1/3,1/3), \pm (2/3,1/3,-2/3), \pm (2/3,-2/3,1/3), \pm (1/3,2/3,2/3), \pm (1/3,2/3,-1/3), \pm (1/3,-1/3,2/3), \pm (1/3,-1/3,-1/3)$ † |
| T44 | 709 | $\pm (2/3,1/3,2/3), \pm (2/3,1/3,-1/3), \pm (2/3,-2/3,-1/3), \pm (1/3,2/3,1/3), \pm (1/3,2/3,-2/3), \pm (1/3,-1/3,1/3), \pm (1/3,-1/3,-2/3)$ † |
| T44 | 551 | $\pm (2/3,2/3,-1/3), \pm (2/3,-1/3,2/3), \pm (2/3,-1/3,-1/3), \pm (1/3,1/3,1/3), \pm (1/3,1/3,-2/3), \pm (1/3,-2/3,1/3), \pm (1/3,-2/3,-2/3)$ † |
| T44 | 785 | $\pm (2/3,2/3,1/3), \pm (2/3,-1/3,1/3), \pm (2/3,-1/3,-2/3), \pm (1/3,1/3,2/3), \pm (1/3,1/3,-1/3), \pm (1/3,-2/3,2/3), \pm (1/3,-2/3,-1/3)$ † |

</details>

<details>
<summary>† V · branches absent from the indicated alternatives</summary>

| Group | Systems | Missing points or equations |
| --- | --- | --- |
| V5 | 79 | $`(a+d,b+d,c+d)\in\{(-1,-1,-1),(-1,-1/2,-1/2),(-1/2,-1,-1/2),(-1/2,-1/2,-1),(1/2,1/2,1),(1/2,1,1/2),(1,1/2,1/2),(1,1,1)\}`$ † |
| V5 | 55 | $`(a+d,b+d,c-d)\in\{(-1,-1,1),(-1,-1/2,1/2),(-1/2,-1,1/2),(-1/2,-1/2,1),(1/2,1/2,-1),(1/2,1,-1/2),(1,1/2,-1/2),(1,1,-1)\}`$ † |
| V5 | 50 | $`(a+d,b-d,c+d)\in\{(-1,1/2,-1/2),(-1,1,-1),(-1/2,1/2,-1),(-1/2,1,-1/2),(1/2,-1,1/2),(1/2,-1/2,1),(1,-1,1),(1,-1/2,1/2)\}`$ † |
| V5 | 59 | $`(a+d,b-d,c-d)\in\{(-1,1/2,1/2),(-1,1,1),(-1/2,1/2,1),(-1/2,1,1/2),(1/2,-1,-1/2),(1/2,-1/2,-1),(1,-1,-1),(1,-1/2,-1/2)\}`$ † |
| V5 | 49 | $`(a-d,b+d,c+d)\in\{(-1,1/2,1/2),(-1,1,1),(-1/2,1/2,1),(-1/2,1,1/2),(1/2,-1,-1/2),(1/2,-1/2,-1),(1,-1,-1),(1,-1/2,-1/2)\}`$ † |
| V5 | 62 | $`(a-d,b+d,c-d)\in\{(-1,1/2,-1/2),(-1,1,-1),(-1/2,1/2,-1),(-1/2,1,-1/2),(1/2,-1,1/2),(1/2,-1/2,1),(1,-1,1),(1,-1/2,1/2)\}`$ † |
| V5 | 69 | $`(a-d,b-d,c+d)\in\{(-1,-1,1),(-1,-1/2,1/2),(-1/2,-1,1/2),(-1/2,-1/2,1),(1/2,1/2,-1),(1/2,1,-1/2),(1,1/2,-1/2),(1,1,-1)\}`$ † |
| V5 | 86 | $`(a-d,b-d,c-d)\in\{(-1,-1,-1),(-1,-1/2,-1/2),(-1/2,-1,-1/2),(-1/2,-1/2,-1),(1/2,1/2,1),(1/2,1,1/2),(1,1/2,1/2),(1,1,1)\}`$ † |
| V8 | 98 | $\pm (1,-1/2,-1,1/2), \pm (1,-1,-1/2,-1/2), \pm (1/2,1/2,-1/2,1/2), \pm (1/2,1/2,-1,1), \pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1/2,-1/2,1/2), \pm (1/2,-1/2,-1/2,-1/2), \pm (1/2,-1,1/2,-1)$ † |
| V8 | 101 | $\pm (1,-1/2,-1/2,1), \pm (1,-1,1/2,1/2), \pm (1/2,1/2,-1/2,1/2), \pm (1/2,1/2,-1,1), \pm (1/2,-1/2,1/2,1/2), \pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1/2,-1/2,1/2), \pm (1/2,-1,1,-1/2)$ † |
| V8 | 111 | $\pm (1,-1/2,1,-1/2), \pm (1,-1,1/2,1/2), \pm (1/2,1/2,1,-1), \pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1/2,-1/2,1/2), \pm (1/2,-1,-1/2,1)$ † |
| V8 | 130 | $\pm (1,-1/2,1,1/2), \pm (1,-1,1/2,-1/2), \pm (1/2,1/2,1,1), \pm (1/2,-1/2,1/2,1/2), \pm (1/2,-1/2,-1/2,-1/2), \pm (1/2,-1,-1/2,-1)$ † |
| V8 | 108 | $\pm (1,-1/2,1/2,-1), \pm (1,-1,-1/2,-1/2), \pm (1/2,1/2,1,-1), \pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1/2,-1/2,1/2), \pm (1/2,-1,-1,1/2)$ † |
| V8 | 129 | $\pm (1,-1/2,1/2,1), \pm (1,-1,-1/2,1/2), \pm (1/2,1/2,1,1), \pm (1/2,-1/2,1/2,1/2), \pm (1/2,-1/2,-1/2,-1/2), \pm (1/2,-1,-1,-1/2)$ † |
| V8 | 125 | $\pm (1,1,-1/2,-1/2), \pm (1,1/2,-1,1/2), \pm (1/2,1,1/2,-1), \pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,-1/2,1/2), \pm (1/2,-1/2,-1,1)$ † |
| V8 | 126 | $\pm (1,1,-1/2,-1/2), \pm (1,1/2,1/2,-1), \pm (1/2,1,-1,1/2), \pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,1,-1), \pm (1/2,-1/2,1/2,-1/2)$ † |
| V8 | 144 | $\pm (1,1,-1/2,1/2), \pm (1,1/2,-1,-1/2), \pm (1/2,1,1/2,1), \pm (1/2,1/2,-1/2,1/2), \pm (1/2,-1/2,-1/2,-1/2), \pm (1/2,-1/2,-1,-1)$ † |
| V8 | 147 | $\pm (1,1,-1/2,1/2), \pm (1,1/2,1/2,1), \pm (1/2,1,-1,-1/2), \pm (1/2,1/2,-1/2,1/2), \pm (1/2,-1/2,1,1), \pm (1/2,-1/2,1/2,1/2)$ † |
| V8 | 154 | $\pm (1,1,1/2,-1/2), \pm (1,1/2,-1/2,-1), \pm (1/2,1,1,1/2), \pm (1/2,-1/2,-1,-1)$ † |
| V8 | 157 | $\pm (1,1,1/2,-1/2), \pm (1,1/2,1,1/2), \pm (1/2,1,-1/2,-1), \pm (1/2,-1/2,1,1)$ † |
| V8 | 159 | $\pm (1,1,1/2,1/2), \pm (1,1/2,-1/2,1), \pm (1/2,1,1,-1/2), \pm (1/2,-1/2,-1,1)$ † |
| V8 | 160 | $\pm (1,1,1/2,1/2), \pm (1,1/2,1,-1/2), \pm (1/2,1,-1/2,1), \pm (1/2,-1/2,1,-1)$ † |
| V8 | 103 | $\pm (1,1/2,-1,-1/2), \pm (1,-1/2,-1/2,-1), \pm (1/2,1,-1,1/2), \pm (1/2,1/2,-1/2,1/2), \pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1/2,-1/2,-1/2), \pm (1/2,-1,1/2,-1)$ † |
| V8 | 106 | $\pm (1,1/2,-1,1/2), \pm (1,-1/2,-1/2,1), \pm (1/2,1,-1,-1/2), \pm (1/2,1/2,-1/2,1/2), \pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,1/2,1/2), \pm (1/2,-1/2,-1/2,1/2), \pm (1/2,-1,1/2,1)$ † |
| V8 | 112 | $\pm (1,1/2,-1/2,-1), \pm (1,-1/2,-1,-1/2), \pm (1/2,1,1/2,-1), \pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,-1/2,1/2), \pm (1/2,-1,-1,1/2)$ † |
| V8 | 138 | $\pm (1,1/2,-1/2,1), \pm (1,-1/2,-1,1/2), \pm (1/2,1,1/2,1), \pm (1/2,1/2,-1/2,1/2), \pm (1/2,-1/2,-1/2,-1/2), \pm (1/2,-1,-1,-1/2)$ † |
| V8 | 149 | $\pm (1,1/2,1,-1/2), \pm (1,-1/2,1/2,-1), \pm (1/2,1,1,1/2), \pm (1/2,-1,-1/2,-1)$ † |
| V8 | 152 | $\pm (1,1/2,1,1/2), \pm (1,-1/2,1/2,1), \pm (1/2,1,1,-1/2), \pm (1/2,-1,-1/2,1)$ † |
| V8 | 117 | $\pm (1,1/2,1/2,-1), \pm (1,-1/2,1,-1/2), \pm (1/2,1,-1/2,-1), \pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1,1,1/2)$ † |
| V8 | 143 | $\pm (1,1/2,1/2,1), \pm (1,-1/2,1,1/2), \pm (1/2,1,-1/2,1), \pm (1/2,1/2,-1/2,1/2), \pm (1/2,-1/2,1/2,1/2), \pm (1/2,-1,1,-1/2)$ † |
| V10 | 163 | $\pm (1,-1,-1/2,-1/2), \pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1/2,-1/2,1/2), \pm (1/2,-1/2,-1/2,-1/2)$ † |
| V10 | 164 | $\pm (1,-1,-1/2,1/2), \pm (1/2,-1/2,1/2,1/2), \pm (1/2,-1/2,-1/2,1/2), \pm (1/2,-1/2,-1/2,-1/2)$ † |
| V10 | 165 | $\pm (1,-1,1/2,-1/2), \pm (1/2,-1/2,1/2,1/2), \pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1/2,-1/2,-1/2)$ † |
| V10 | 166 | $\pm (1,-1,1/2,1/2), \pm (1/2,-1/2,1/2,1/2), \pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1/2,-1/2,1/2)$ † |
| V10 | 167 | $\pm (1,-1/2,-1,-1/2), \pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,-1/2,1/2), \pm (1/2,-1/2,-1/2,-1/2)$ † |
| V10 | 173 | $\pm (1,-1/2,-1,1/2), \pm (1/2,1/2,-1/2,1/2), \pm (1/2,-1/2,-1/2,1/2), \pm (1/2,-1/2,-1/2,-1/2)$ † |
| V10 | 168 | $\pm (1,-1/2,-1/2,-1), \pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1/2,-1/2,-1/2)$ † |
| V10 | 177 | $\pm (1,-1/2,-1/2,1), \pm (1/2,1/2,-1/2,1/2), \pm (1/2,-1/2,1/2,1/2), \pm (1/2,-1/2,-1/2,1/2)$ † |
| V10 | 188 | $\pm (1,-1/2,1,-1/2), \pm (1/2,-1/2,1/2,-1/2)$ † |
| V10 | 203 | $\pm (1,-1/2,1,1/2), \pm (1/2,-1/2,1/2,1/2)$ † |
| V10 | 184 | $\pm (1,-1/2,1/2,-1), \pm (1/2,-1/2,1/2,-1/2)$ † |
| V10 | 202 | $\pm (1,-1/2,1/2,1), \pm (1/2,-1/2,1/2,1/2)$ † |
| V10 | 197 | $\pm (1,1,-1/2,-1/2), \pm (1/2,1/2,-1/2,-1/2)$ † |
| V10 | 212 | $\pm (1,1,-1/2,1/2), \pm (1/2,1/2,-1/2,1/2)$ † |
| V10 | 217 | $\pm (1,1,1/2,-1/2)$ † |
| V10 | 218 | $\pm (1,1,1/2,1/2)$ † |
| V10 | 179 | $\pm (1,1/2,-1,-1/2), \pm (1/2,1/2,-1/2,1/2), \pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,-1/2,-1/2)$ † |
| V10 | 180 | $\pm (1,1/2,-1,1/2), \pm (1/2,1/2,-1/2,1/2), \pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,-1/2,1/2)$ † |
| V10 | 189 | $\pm (1,1/2,-1/2,-1), \pm (1/2,1/2,-1/2,-1/2)$ † |
| V10 | 209 | $\pm (1,1/2,-1/2,1), \pm (1/2,1/2,-1/2,1/2)$ † |
| V10 | 215 | $\pm (1,1/2,1,-1/2)$ † |
| V10 | 216 | $\pm (1,1/2,1,1/2)$ † |
| V10 | 191 | $\pm (1,1/2,1/2,-1), \pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,1/2,-1/2)$ † |
| V10 | 211 | $\pm (1,1/2,1/2,1), \pm (1/2,1/2,-1/2,1/2), \pm (1/2,-1/2,1/2,1/2)$ † |
| V10 | 198 | $\pm (1/2,-1/2,-1/2,-1/2), \pm (1/2,-1,-1,-1/2)$ † |
| V10 | 199 | $\pm (1/2,-1/2,-1/2,-1/2), \pm (1/2,-1,-1/2,-1)$ † |
| V10 | 204 | $\pm (1/2,-1/2,-1/2,-1/2), \pm (1/2,-1/2,-1,-1)$ † |
| V10 | 183 | $\pm (1/2,-1/2,-1/2,1/2), \pm (1/2,-1,-1,1/2)$ † |
| V10 | 187 | $\pm (1/2,-1/2,-1/2,1/2), \pm (1/2,-1,-1/2,1)$ † |
| V10 | 194 | $\pm (1/2,-1/2,-1/2,1/2), \pm (1/2,-1/2,-1,1)$ † |
| V10 | 195 | $\pm (1/2,-1/2,1,-1), \pm (1/2,-1/2,1/2,-1/2)$ † |
| V10 | 207 | $\pm (1/2,-1/2,1,1), \pm (1/2,-1/2,1/2,1/2)$ † |
| V10 | 182 | $\pm (1/2,1,-1,-1/2), \pm (1/2,1/2,-1/2,1/2), \pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,1/2,1/2)$ † |
| V10 | 181 | $\pm (1/2,1,-1,1/2), \pm (1/2,1/2,-1/2,1/2), \pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,1/2,-1/2)$ † |
| V10 | 192 | $\pm (1/2,1,-1/2,-1), \pm (1/2,1/2,-1/2,-1/2)$ † |
| V10 | 210 | $\pm (1/2,1,-1/2,1), \pm (1/2,1/2,-1/2,1/2)$ † |
| V10 | 214 | $\pm (1/2,1,1,-1/2)$ † |
| V10 | 213 | $\pm (1/2,1,1,1/2)$ † |
| V10 | 190 | $\pm (1/2,1,1/2,-1), \pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,-1/2,1/2)$ † |
| V10 | 208 | $\pm (1/2,1,1/2,1), \pm (1/2,1/2,-1/2,1/2), \pm (1/2,-1/2,-1/2,-1/2)$ † |
| V10 | 171 | $\pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,1/2,1/2), \pm (1/2,-1/2,-1/2,1/2), \pm (1/2,-1,1/2,1)$ † |
| V10 | 172 | $\pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,1/2,1/2), \pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1,1,1/2)$ † |
| V10 | 174 | $\pm (1/2,1/2,-1/2,1/2), \pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1/2,-1/2,-1/2), \pm (1/2,-1,1/2,-1)$ † |
| V10 | 178 | $\pm (1/2,1/2,-1/2,1/2), \pm (1/2,-1/2,1/2,1/2), \pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1,1,-1/2)$ † |
| V10 | 175 | $\pm (1/2,1/2,-1/2,1/2), \pm (1/2,1/2,-1,1), \pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1/2,-1/2,1/2)$ † |
| V10 | 185 | $\pm (1/2,1/2,1,-1), \pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1/2,-1/2,1/2)$ † |
| V10 | 201 | $\pm (1/2,1/2,1,1), \pm (1/2,-1/2,1/2,1/2), \pm (1/2,-1/2,-1/2,-1/2)$ † |
| V11 | 169 | $\pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1/2,-1/2,1/2)$ † |
| V11 | 176 | $\pm (1/2,1/2,-1/2,1/2), \pm (1/2,-1/2,1/2,1/2), \pm (1/2,-1/2,-1/2,-1/2)$ † |
| V12 | 240 | $\pm (1/2,-1/2,-1/2,-1/2)$ † |
| V12 | 235 | $\pm (1/2,-1/2,-1/2,1/2)$ † |
| V12 | 219 | $\pm (1/2,-1/2,-1/2,1/2), \pm (1/2,-1/2,-1/2,-1/2)$ † |
| V12 | 236 | $\pm (1/2,-1/2,1/2,-1/2)$ † |
| V12 | 220 | $\pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1/2,-1/2,-1/2)$ † |
| V12 | 243 | $\pm (1/2,-1/2,1/2,1/2)$ † |
| V12 | 223 | $\pm (1/2,-1/2,1/2,1/2), \pm (1/2,-1/2,-1/2,1/2)$ † |
| V12 | 224 | $\pm (1/2,-1/2,1/2,1/2), \pm (1/2,-1/2,1/2,-1/2)$ † |
| V12 | 238 | $\pm (1/2,1/2,-1/2,-1/2)$ † |
| V12 | 225 | $\pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,-1/2,-1/2)$ † |
| V12 | 228 | $\pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,1/2,1/2)$ † |
| V12 | 245 | $\pm (1/2,1/2,-1/2,1/2)$ † |
| V12 | 230 | $\pm (1/2,1/2,-1/2,1/2), \pm (1/2,-1/2,-1/2,1/2)$ † |
| V12 | 231 | $\pm (1/2,1/2,-1/2,1/2), \pm (1/2,-1/2,1/2,-1/2)$ † |
| V12 | 233 | $\pm (1/2,1/2,-1/2,1/2), \pm (1/2,1/2,-1/2,-1/2)$ † |
| V13 | 221 | $\pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1/2,-1/2,1/2)$ † |
| V13 | 222 | $\pm (1/2,-1/2,1/2,1/2), \pm (1/2,-1/2,-1/2,-1/2)$ † |
| V13 | 226 | $\pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,-1/2,1/2)$ † |
| V13 | 227 | $\pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,1/2,-1/2)$ † |
| V13 | 229 | $\pm (1/2,1/2,-1/2,1/2), \pm (1/2,-1/2,-1/2,-1/2)$ † |
| V13 | 232 | $\pm (1/2,1/2,-1/2,1/2), \pm (1/2,-1/2,1/2,1/2)$ † |
| V14 | 247 | $\pm (1/2,-1/2,-1/2,-1/2)$ † |
| V14 | 248 | $\pm (1/2,-1/2,-1/2,1/2)$ † |
| V14 | 249 | $\pm (1/2,-1/2,1/2,-1/2)$ † |
| V14 | 250 | $\pm (1/2,-1/2,1/2,1/2)$ † |
| V14 | 251 | $\pm (1/2,1/2,-1/2,-1/2)$ † |
| V14 | 252 | $\pm (1/2,1/2,-1/2,1/2)$ † |

</details>

## Counterexamples

**Theorems 6 and 7.**

Each row specifies diagonal inputs. Read their diagonals down the columns of the indicated rows of the problem. The coefficients meet the alternative under the sign and index conventions above. The last column gives a value outside the target. The group refers to the actual solution of that system.

| Item | Group / system | Rows | Coefficients | Failing row | Value |
| --- | --- | --- | --- | --- | --- |
| d2 | T8 / 387 | 1,2,3,13 | $(-1/2,1,1/2)$ | 2 | $1/2$ |
| d3 | T8 / 387 | 1,2,3,13 | $(2,-1,-1)$ | 3 | $2$ |
| d5 | T5 / 51 | 4,9 | $(2,1,-1)$ | 9 | $2$ |
| d6 | T8 / 387 | 1,2,3,13 | $(1,1,-1)$ | 2 | $2$ |
| d7 | T26 / 280 | 4,8,10 | $(-1,-3,2)$ | 8 | $2$ |
| d8 | T8 / 387 | 1,2,3,13 | $(2,-1,1)$ | 1 | $2$ |
| d9 | T26 / 280 | 4,8,10 | $(-1,-3,2)$ | 8 | $2$ |
| d11 | T34 / 7153 | 1,2,3,4,5,7,11,12,13 | $(1,-1/2,-1/2)$ | 2 | $1/2$ |
| d12 | T39 / 2483 | 1,2,3,8,9,13 | $(3/4,-1/4,1/2)$ | 2 | $1/2$ |
| d13 | T30 / 2415 | 1,2,3,4,12,13 | $(3/2,-1,-1/2)$ | 2 | $1/2$ |
| d14 | T34 / 7256 | 1,2,3,5,6,9,10,11,13 | $(1,-1/2,1/2)$ | 2 | $1/2$ |
| d18 | T30 / 2595 | 1,2,5,6,9,10 | $(1,-1,-1)$ | 6 | $2$ |
| d19 | T8 / 387 | 1,2,3,13 | $(2,-1,-1)$ | 3 | $2$ |
| d22 | T39 / 2483 | 1,2,3,8,9,13 | $(3/2,1/2,-1)$ | 2 | $2$ |
| d23 | T34 / 7571 | 1,4,5,7,8,9,10,11,13 | $(1,1,-2)$ | 7 | $-2$ |
| d24 | T46 / 3458 | 2,4,6,8,10,12 | $(1/2,1/2,-3/2)$ | 6 | $2$ |
| d25 | T39 / 3350 | 2,3,7,8,9,13 | $(1/2,1/2,-1)$ | 3 | $2$ |
| d26 | T30 / 3183 | 2,3,4,5,7,12 | $(1,-1,-2)$ | 3 | $2$ |
| d27 | T47 / 674 | 2,4,10,12 | $(1/2,1/2,-3/2)$ | 12 | $2$ |
| d28 | T26 / 280 | 4,8,10 | $(-1,-3,2)$ | 8 | $2$ |
| d29 | T45 / 2583 | 1,2,4,11,12,13 | $(2,-1,-2)$ | 13 | $-2$ |
| d30 | T45 / 650 | 2,4,5,13 | $(1,-1,1)$ | 4 | $2$ |
| d31 | T34 / 7798 | 3,5,6,7,8,9,11,12,13 | $(1,1,-1)$ | 3 | $3$ |
| e4 | V6 / 93 | 1,2,3,4 | $(2,-1,-1/2,-1/2)$ | 4 | $2$ |
| e5 | V5 / 79 | 3,5,8 | $(2,1/2,1/2,-1)$ | 8 | $2$ |
| e8 | V10 / 170 | 1,2,3,6,7 | $(1,1,1/2,1/2)$ | 1 | $3$ |
| e9 | V14 / 253 | 1,3,4,5,6,7,8 | $(3/4,1/4,1/4,-1/4)$ | 3 | $1/2$ |

## Comparison

| Published result | Page | Group | System | Condition | Solution |
| --- | --- | --- | --- | --- | --- |
| Theorem 4 (a1) | 311 | C1 | Edge 11 | Prescribed cubic target. | Single row. |
| Theorem 4 (a2) | 311 | C2 | Edge 12 | Prescribed cubic target. | Single row. |
| Theorem 4 (a3) | 311 | C3 | Edge 13 | Prescribed cubic target. | Single row. |
| Theorem 4 (a4) | 311 | C4 | Edge 21 | Prescribed cubic target. | The right side must be divided by the actual first entry, not $\alpha_1$. |
| Theorem 4 (a5) | 311 | C5 | Edge 22 | Prescribed cubic target. | The right side must be divided by the actual first entry, not $\alpha_1$. |
| Theorem 4 (a6) | 311 | C6 | Edge 23 | Prescribed cubic target. | The right side must be divided by the actual first entry, not $\alpha_1$. |
| Theorem 4 (a7) | 311 | C7 | Edge 31 | Prescribed cubic target. | The right side must be divided by the actual first entry, not $\alpha_1$. |
| Theorem 4 (a8) | 311 | C8 | Edge 32 | Prescribed cubic target. | The right side must be divided by the actual first entry, not $\alpha_1$. |
| Theorem 4 (a9) | 311 | C9 | Edge 33 | Prescribed cubic target. | The right side must be divided by the actual first entry, not $\alpha_1$. |
| Theorem 4 (a10) | 311 | C10 | Edges 11 and 12 | Prescribed cubic target. | Both components agree for every assignment with nonzero determinant. |
| Theorem 4 (a11) | 311 | C11 | Edges 11 and 13 | Prescribed cubic target. | Both components agree for every assignment with nonzero determinant. |
| Theorem 4 (a12) | 311 | C12 | Edges 11 and 21 | Prescribed cubic target. | The a component differs in positions 1,2. |
| Theorem 4 (a13) | 311 | C13 | Edges 11 and 22 | Prescribed cubic target. | Both components agree for every assignment with nonzero determinant. |
| Theorem 4 (a14) | 311 | C14 | Edges 11 and 23 | Prescribed cubic target. | The a component differs in positions 8. |
| Theorem 4 (a15) | 311 | C15 | Edges 11 and 31 | Prescribed cubic target. | Both components agree for every assignment with nonzero determinant. |
| Theorem 4 (a16) | 311 | C16 | Edges 11 and 32 | Prescribed cubic target. | Both components agree for every assignment with nonzero determinant. |
| Theorem 4 (a17) | 311 | C17 | Edges 11 and 33 | Prescribed cubic target. | The b component differs in positions 2,3,6,7,8,9. |
| Theorem 4 (a18) | 311 | C18 | Edges 12 and 13 | Prescribed cubic target. | Both components agree for every assignment with nonzero determinant. |
| Theorem 4 (a19) | 312 | C19 | Edges 12 and 21 | Prescribed cubic target. | Both components agree for every assignment with nonzero determinant. |
| Theorem 4 (a20) | 312 | C20 | Edges 12 and 22 | Prescribed cubic target. | Both components agree for every assignment with nonzero determinant. |
| Theorem 4 (a21) | 312 | C21 | Edges 12 and 23 | Prescribed cubic target. | Both components agree for every assignment with nonzero determinant. |
| Theorem 4 (a22) | 312 | C22 | Edges 12 and 31 | Prescribed cubic target. | The coefficients use 12 and 31. The displayed blocks instead duplicate 12 and 33 of (a24). |
| Theorem 4 (a23) | 312 | C23 | Edges 12 and 32 | Prescribed cubic target. | Both components agree for every assignment with nonzero determinant. |
| Theorem 4 (a24) | 312 | C24 | Edges 12 and 33 | Prescribed cubic target. | Both components agree for every assignment with nonzero determinant. |
| Theorem 4 (a25) | 312 | C25 | Edges 13 and 21 | Prescribed cubic target. | The a component differs in positions 5. |
| Theorem 4 (a26) | 312 | C26 | Edges 13 and 22 | Prescribed cubic target. | The a component differs in positions 5. |
| Theorem 4 (a27) | 312 | C27 | Edges 13 and 23 | Prescribed cubic target. | Both components agree for every assignment with nonzero determinant. |
| Theorem 4 (a28) | 312 | C28 | Edges 13 and 31 | Prescribed cubic target. | The b component differs in positions 1. |
| Theorem 4 (a29) | 312 | C29 | Edges 13 and 32 | Prescribed cubic target. | The b component differs in positions 1. |
| Theorem 4 (a30) | 312 | C30 | Edges 13 and 33 | Prescribed cubic target. | Both components agree for every assignment with nonzero determinant. |
| Theorem 4 (a31) | 312 | C31 | Edges 21 and 22 | Prescribed cubic target. | Both components agree for every assignment with nonzero determinant. |
| Theorem 4 (a32) | 313 | C32 | Edges 21 and 23 | Prescribed cubic target. | Both components agree for every assignment with nonzero determinant. |
| Theorem 4 (a33) | 313 | C33 | Edges 21 and 31 | Prescribed cubic target. | Both components agree for every assignment with nonzero determinant. |
| Theorem 4 (a34) | 313 | C34 | Edges 21 and 32 | Prescribed cubic target. | Both components agree for every assignment with nonzero determinant. |
| Theorem 4 (a35) | 313 | C35 | Edges 21 and 33 | Prescribed cubic target. | Both components agree for every assignment with nonzero determinant. |
| Theorem 4 (a36) | 313 | C36 | Edges 22 and 23 | Prescribed cubic target. | Both components agree for every assignment with nonzero determinant. |
| Theorem 4 (a37) | 313 | C37 | Edges 22 and 31 | Prescribed cubic target. | Both components agree for every assignment with nonzero determinant. |
| Theorem 4 (a38) | 313 | C38 | Edges 22 and 32 | Prescribed cubic target. | Both components agree for every assignment with nonzero determinant. |
| Theorem 4 (a39) | 313 | C39 | Edges 22 and 33 | Prescribed cubic target. | Both components agree for every assignment with nonzero determinant. |
| Theorem 4 (a40) | 313 | C40 | Edges 23 and 31 | Prescribed cubic target. | Both components agree for every assignment with nonzero determinant. |
| Theorem 4 (a41) | 313 | C41 | Edges 23 and 32 | Prescribed cubic target. | Both components agree for every assignment with nonzero determinant. |
| Theorem 4 (a42) | 313 | C42 | Edges 23 and 33 | Prescribed cubic target. | Both components agree for every assignment with nonzero determinant. |
| Theorem 4 (a43) | 313 | C43 | Edges 31 and 32 | Prescribed cubic target. | Both components agree for every assignment with nonzero determinant. |
| Theorem 4 (a44) | 313 | C44 | Edges 31 and 33 | Prescribed cubic target. | Both components agree for every assignment with nonzero determinant. |
| Theorem 4 (a45) | 314 | C45 | Edges 32 and 33 | Prescribed cubic target. | Both components agree for every assignment with nonzero determinant. |
| Theorem 5 (b1) | 314–315 | D1 | $3_{(3)}$ | Equal inputs. | The pairs of D1 on the indicated support. |
| Theorem 5 (b2) | 314–315 | D1 | $2_{(2)}$ | Inverse slope needed. | The pairs of D1 on the indicated support. |
| Theorem 5 (b3) | 314–315 | D1 | $1_{(1)}$ | Inverse slope needed. | The pairs of D1 on the indicated support. |
| Theorem 5 (b4) | 314–315 | D2 | 7, 10 | Two slopes. | The pairs of D2 on the indicated support. |
| Theorem 5 (b5) | 314–315 | D3 | 13, 14 | Axis and slope 1. | The pairs of D3 on the indicated support. |
| Theorem 5 (b6) | 314–315 | D1 | $3_{(3)}$ | Repeats (b1). | The pairs of D1 on the indicated support. |
| Theorem 5 (b7) | 314–315 | D2 | $6_{(1,2)}$ | Labelled (a7). The list gives this system. The polynomial lacks a factor $i$. | The pairs of D2 on the indicated support. |
| Theorem 5 (b8) | 314–315 | D3 | 8, 12 | One axis and a nonreal slope. | The pairs of D3 on the indicated support. |
| Theorem 5 (b9) | 314–315 | D1 | $2_{(2)}$ | Repeats (b2). | The pairs of D1 on the indicated support. |
| Theorem 5 (b10) | 314–315 | D3 | 9, 11 | One axis and the other nonreal slope. | The pairs of D3 on the indicated support. |
| Theorem 5 (b11) | 314–315 | D1 | $1_{(1)}$ | Repeats (b3). | The pairs of D1 on the indicated support. |
| Theorem 5 (b12) | 314–315 | D4 | $15_{(4,5)}$ | Two axes. | The pairs of D4 on the indicated support. |
| Theorem 6 (d1) | 316 | T1 | 1 | Allowed rows 1. | Whole set on some support in T1. |
| Theorem 6 (d2) | 316 | T2, T3, T4, T7, T8, T14 | 14, 15, 25, 26, 36, 46, 92, 102, 112, 167, 387 | Allowed rows 1,2,3,13. | Whole set on some support in T3. Fails on some support. |
| Theorem 6 (d3) | 316 | T2, T3, T4, T7, T8, T14 | 14, 15, 25, 26, 36, 46, 92, 102, 112, 167, 387 | Allowed rows 1,2,3,13. | Whole set on some support in T2. Fails on some support. |
| Theorem 6 (d4) | 316 | T5 | 20 | Allowed rows 1,8. | Whole set on some support in T5. |
| Theorem 6 (d5) | 316 | T5 | 51 | Allowed rows 4,9. | Partial coverage. Fails on some support. |
| Theorem 6 (d6) | 316 | T2, T3, T4, T7, T8, T14 | 14, 15, 25, 26, 36, 46, 92, 102, 112, 167, 387 | Allowed rows 1,2,3,13. | Whole set on some support in T4. Fails on some support. |
| Theorem 6 (d7) | 316 | T6, T26 | 50, 52, 78, 280 | Allowed rows 4,8,10. | Partial coverage. Fails on some support. |
| Theorem 6 (d8) | 316 | T2, T3, T4, T7, T8, T14 | 14, 15, 25, 26, 36, 46, 92, 102, 112, 167, 387 | Allowed rows 1,2,3,13. | Whole set on some support in T7. Fails on some support. |
| Theorem 6 (d9) | 316 | T6, T26 | 50, 52, 78, 280 | Allowed rows 4,8,10. | Whole set on some support in T6. Fails on some support. |
| Theorem 6 (d10) | 316 | T2, T3, T4, T7, T8, T14 | 14, 15, 25, 26, 36, 46, 92, 102, 112, 167, 387 | Allowed rows 1,2,3,13. | Whole set on some support in T8. |
| Theorem 6 (d11) | 316 | T9, T10, T11, T12, T15, T16, T18, T19, T20, T22, T25, T27, T29, T30, T31, T32, T34, T35, T36, T37, T40, T42, T43, T45 | 93, 94, 96, 100, 101, 103, 104, 106, 110, 111, 113, 120, 121, 123, 127–129, 141, 142, 155–159, 161, 165, 166, 168, 170, 174, 176, 178, 183, 184, 195–197, 210–213, 215, 219–221, 227, 229, 240, 242, 255–257, 259, 263, 264, 277, 278, 291–293, 304, 306, 319–321, 355–357, 378, 379, 381, 385, 386, 388, 390, 394–396, 398, 402–404, 415–417, 430–433, 435, 439–441, 443, 447–449, 460–462, 475–477, 479, 483–485, 497, 498, 511–513, 524–526, 539–541, 575–577, 597, 598, 600, 604–606, 608, 612–614, 625–627, 640–642, 644, 648–650, 661–663, 676–678, 689–691, 704–706, 740–742, 762, 764, 768–770, 781–783, 796–798, 809, 811, 824–826, 860–862, 882, 893–895, 908–910, 944–946, 966, 1000–1002, 1022, 1077, 1093, 1095, 1099–1101, 1103, 1107–1109, 1120–1122, 1135–1137, 1139, 1143–1145, 1156–1158, 1171–1173, 1184–1186, 1199–1201, 1235–1237, 1257, 1259, 1263–1265, 1276–1278, 1291–1293, 1304–1306, 1319–1321, 1355–1357, 1377, 1388–1390, 1403–1405, 1439–1441, 1461, 1495–1497, 1517, 1572, 1589, 1593–1595, 1606–1608, 1621–1623, 1634–1636, 1649–1651, 1685–1687, 1707, 1718–1720, 1733–1735, 1769–1771, 1791, 1825–1827, 1847, 1902, 1928–1930, 1943–1945, 1979–1981, 2001, 2035–2037, 2057, 2112, 2161–2163, 2183, 2238, 2308, 2381, 2385–2387, 2398–2400, 2413–2415, 2426–2428, 2441–2443, 2477–2479, 2499, 2510–2512, 2525–2527, 2561–2563, 2583, 2617–2619, 2639, 2694, 2720–2722, 2735–2737, 2771–2773, 2793, 2827–2829, 2849, 2904, 2953–2955, 2975, 3030, 3100, 3182–3184, 3197–3199, 3233–3235, 3255, 3289–3291, 3311, 3366, 3415–3417, 3437, 3492, 3562, 3667–3669, 3689, 3744, 3814, 3940, 4106–4108, 4121–4123, 4157–4159, 4179, 4213–4215, 4235, 4290, 4339–4341, 4361, 4416, 4486, 4591–4593, 4613, 4668, 4738, 4864, 5053–5055, 5075, 5130, 5200, 5326, 5536, 5845–5847, 5867, 5922, 5992, 6118, 6328, 6658, 7153 | Allowed rows 1,2,3,4,5,7,11,12,13. | Whole set on some support in T16. Fails on some support. |
| Theorem 6 (d12) | 316 | T12, T13, T15, T16, T17, T20, T28, T32, T33, T38, T39, T40, T41 | 97, 98, 107, 108, 143, 147, 151, 162, 163, 198, 202, 206, 243, 247, 251, 382, 383, 418, 422, 426, 463, 467, 471, 581, 628, 632, 636, 746, 866, 1123, 1127, 1131, 1241, 1361, 1691, 2483 | Allowed rows 1,2,3,8,9,13. | Whole set on some support in T17. Fails on some support. |
| Theorem 6 (d13) | 316 | T9, T10, T11, T12, T18, T22, T25, T30, T35, T37 | 93, 101, 103, 111, 120, 121, 157, 158, 166, 176, 212, 220, 221, 257, 293, 378, 386, 395, 396, 432, 440, 441, 477, 513, 605, 606, 642, 678, 798, 1100, 1101, 1137, 1173, 1293, 1623, 2415 | Allowed rows 1,2,3,4,12,13. | Whole set on some support in T12. Fails on some support. |
| Theorem 6 (d14) | 316 | T9, T10, T11, T12, T15, T16, T18, T19, T20, T22, T25, T27, T29, T30, T31, T32, T34, T35, T36, T37, T40, T42, T43, T45 | 94, 95, 98–100, 104, 105, 108–110, 122, 127, 129, 132–134, 136, 149, 151, 152, 154, 156, 159, 160, 163–165, 177, 180, 181, 184, 187, 189, 191, 203, 204, 206, 207, 209, 211, 222, 225–227, 229, 233, 236, 248, 251, 252, 254, 256, 296–298, 313, 315, 316, 318, 320, 333, 336, 337, 339, 341, 368, 370, 372, 379, 380, 383–385, 397, 400–402, 404, 407–409, 411, 423, 424, 426, 427, 429, 431, 442, 445–447, 449, 452–454, 456, 468, 469, 471, 472, 474, 476, 516–518, 520, 533, 535, 536, 538, 540, 553, 554, 556, 557, 559, 561, 588, 590, 592, 595, 607, 610–612, 614, 617–619, 621, 633, 634, 636, 637, 639, 641, 681–683, 685, 697, 698, 700, 701, 703, 705, 718, 719, 721, 722, 724, 726, 753, 755, 757, 760, 801–803, 805, 817, 818, 820, 821, 823, 825, 838, 841, 842, 844, 846, 873, 875, 877, 880, 978, 979, 981, 982, 984, 986, 1013, 1015, 1017, 1020, 1048, 1050, 1052, 1055, 1089, 1102, 1105–1107, 1109, 1112–1114, 1116, 1128, 1129, 1131, 1132, 1134, 1136, 1176–1178, 1180, 1192, 1193, 1195, 1196, 1198, 1200, 1213, 1214, 1216, 1217, 1219, 1221, 1248, 1250, 1252, 1255, 1296–1298, 1300, 1312, 1313, 1315, 1316, 1318, 1320, 1333, 1334, 1336, 1337, 1339, 1341, 1368, 1370, 1372, 1375, 1473, 1474, 1476, 1477, 1479, 1481, 1508, 1510, 1512, 1515, 1543, 1545, 1547, 1550, 1584, 1626–1628, 1630, 1642, 1643, 1645, 1646, 1648, 1650, 1663, 1664, 1666, 1667, 1669, 1671, 1698, 1700, 1702, 1705, 1803, 1804, 1806, 1807, 1809, 1811, 1838, 1840, 1842, 1845, 1873, 1875, 1877, 1880, 1914, 2013, 2014, 2016, 2017, 2019, 2021, 2048, 2050, 2052, 2055, 2083, 2085, 2087, 2090, 2124, 2279, 2281, 2283, 2286, 2320, 2355, 2418–2420, 2422, 2434, 2435, 2437, 2438, 2440, 2442, 2455, 2456, 2458, 2459, 2461, 2463, 2490, 2492, 2494, 2497, 2595, 2596, 2598, 2599, 2601, 2603, 2630, 2632, 2634, 2637, 2665, 2667, 2669, 2672, 2706, 2805, 2806, 2808, 2809, 2811, 2813, 2840, 2842, 2844, 2847, 2875, 2877, 2879, 2882, 2916, 3071, 3073, 3075, 3078, 3112, 3147, 3267, 3268, 3270, 3271, 3273, 3275, 3302, 3304, 3306, 3309, 3337, 3339, 3341, 3344, 3378, 3533, 3535, 3537, 3540, 3574, 3609, 3785, 3787, 3789, 3792, 3826, 3861, 4043, 4191, 4192, 4194, 4195, 4197, 4199, 4226, 4228, 4230, 4233, 4261, 4263, 4265, 4268, 4302, 4457, 4459, 4461, 4464, 4498, 4533, 4709, 4711, 4713, 4716, 4750, 4785, 4967, 5171, 5173, 5175, 5178, 5212, 5247, 5429, 5639, 5963, 5965, 5967, 5970, 6004, 6039, 6221, 6431, 6761, 7256 | Allowed rows 1,2,3,5,6,9,10,11,13. | Whole set on some support in T15. Fails on some support. |
| Theorem 6 (d15) | 316 | T13 | 97 | Allowed rows 1,2,8. | Whole set on some support in T13. |
| Theorem 6 (d16) | 316 | T9, T11 | 93, 101, 120, 395 | Allowed rows 1,2,4,12. | Whole set on some support in T9. Read $X_i$ as $T_i$. |
| Theorem 6 (d17) | 316 | T11 | 95 | Allowed rows 1,2,6. | Whole set on some support in T11. |
| Theorem 6 (d18) | 316 | T9, T10, T11, T12, T18, T22, T25, T30, T35, T37 | 94, 95, 98, 99, 122, 132, 133, 177, 180, 181, 187, 203, 296, 297, 333, 397, 400, 401, 407, 408, 423, 516, 517, 553, 681, 682, 697, 718, 978, 1176, 1177, 1192, 1213, 1473, 1803, 2595 | Allowed rows 1,2,5,6,9,10. | Whole set on some support in T10. Fails on some support. |
| Theorem 6 (d19) | 316 | T2, T3, T4, T7, T8, T14 | 14, 15, 25, 26, 36, 46, 92, 102, 112, 167, 387 | Allowed rows 1,2,3,13. | Whole set on some support in T14. Fails on some support. |
| Theorem 6 (d20) | 317 | T21 | 131 | Allowed rows 1,6,8. | Whole set on some support in T21. |
| Theorem 6 (d21) | 317 | T18 | 124 | Allowed rows 1,5,8. | Whole set on some support in T18. |
| Theorem 6 (d22) | 317 | T12, T13, T15, T16, T17, T20, T28, T32, T33, T38, T39, T40, T41 | 97, 98, 107, 108, 143, 147, 151, 162, 163, 198, 202, 206, 243, 247, 251, 382, 383, 418, 422, 426, 463, 467, 471, 581, 628, 632, 636, 746, 866, 1123, 1127, 1131, 1241, 1361, 1691, 2483 | Allowed rows 1,2,3,8,9,13. | Whole set on some support in T20. Fails on some support. |
| Theorem 6 (d23) | 317 | T9, T10, T11, T12, T15, T16, T18, T19, T20, T22, T25, T27, T29, T30, T31, T32, T34, T35, T36, T37, T40, T42, T43, T45 | 113, 116–118, 121, 123, 124, 127, 129, 137–139, 142–145, 147, 149, 151, 152, 154, 156, 259–263, 273–275, 278, 279, 281, 283–285, 287, 288, 290, 292, 301–304, 306–308, 311, 313, 315, 316, 318, 320, 344, 345, 348, 349, 352, 354, 356, 358, 359, 362, 364, 366, 368, 370, 372, 479–483, 485, 493–495, 498–501, 503–505, 507, 508, 510, 512, 521–524, 526–529, 531, 533, 535, 536, 538, 540, 563–565, 567–569, 571, 572, 574, 576, 578, 579, 581, 582, 584, 586, 588, 590, 592, 595, 890–893, 895–898, 900–902, 904, 905, 907, 909, 932–934, 936–938, 940, 941, 943, 945, 947, 948, 950, 951, 953, 955, 957, 959, 961, 964, 988–990, 992–994, 996, 997, 999, 1001, 1003, 1004, 1006, 1007, 1009, 1011, 1013, 1015, 1017, 1020, 1058, 1059, 1062, 1064, 1066, 1068, 1070, 1072, 1075, 1078, 1080, 1082, 1085, 1089, 1385–1388, 1390–1393, 1395–1397, 1399, 1400, 1402, 1404, 1427–1429, 1431–1433, 1435, 1436, 1438, 1440, 1442, 1443, 1445, 1446, 1448, 1450, 1452, 1454, 1456, 1459, 1483–1485, 1487–1489, 1491, 1492, 1494, 1496, 1498, 1499, 1501, 1502, 1504, 1506, 1508, 1510, 1512, 1515, 1553, 1554, 1556, 1557, 1559, 1561, 1563, 1565, 1567, 1570, 1573, 1575, 1577, 1580, 1584, 2149–2151, 2153–2155, 2157, 2158, 2160, 2162, 2164, 2165, 2167, 2168, 2170, 2172, 2174, 2176, 2178, 2181, 2219, 2220, 2222, 2223, 2225, 2227, 2229, 2231, 2233, 2236, 2239, 2241, 2243, 2246, 2250, 2289, 2290, 2292, 2293, 2295, 2297, 2299, 2301, 2303, 2306, 2309, 2311, 2313, 2316, 2320, 2359, 2361, 2363, 2366, 2370, 2375, 2941–2943, 2945–2947, 2949, 2950, 2952, 2954, 2956, 2957, 2959, 2960, 2962, 2964, 2966, 2968, 2970, 2973, 3011, 3012, 3014, 3015, 3017, 3019, 3021, 3023, 3025, 3028, 3031, 3033, 3035, 3038, 3042, 3081, 3082, 3084, 3085, 3087, 3089, 3091, 3093, 3095, 3098, 3101, 3103, 3105, 3108, 3112, 3151, 3153, 3155, 3158, 3162, 3167, 3921, 3922, 3924, 3925, 3927, 3929, 3931, 3933, 3935, 3938, 3941, 3943, 3945, 3948, 3952, 3991, 3993, 3995, 3998, 4002, 4007, 4047, 4049, 4051, 4054, 4058, 4063, 4090, 4845, 4846, 4848, 4849, 4851, 4853, 4855, 4857, 4859, 4862, 4865, 4867, 4869, 4872, 4876, 4915, 4917, 4919, 4922, 4926, 4931, 4971, 4973, 4975, 4978, 4982, 4987, 5014, 5727, 5729, 5731, 5734, 5738, 5743, 5770, 5798, 6519, 6521, 6523, 6526, 6530, 6535, 6562, 6590, 7076, 7571 | Allowed rows 1,4,5,7,8,9,10,11,13. | Whole set on some support in T19. Fails on some support. |
| Theorem 6 (d24) | 317 | T23, T24, T46, T47 | 169, 171, 173, 186, 190, 199, 201, 208, 267, 269, 271, 282, 289, 329, 338, 363, 652, 654, 656, 665, 667, 674, 714, 716, 723, 748, 918, 920, 927, 952, 1043, 1743, 1745, 1752, 1777, 1868, 2204, 3458 | Allowed rows 2,4,6,8,10,12. | Whole set on some support in T23. Fails on some support. |
| Theorem 6 (d25) | 317 | T12, T13, T15, T16, T17, T20, T28, T32, T33, T38, T39, T40, T41 | 161–163, 192, 193, 197, 198, 202, 206, 237, 238, 242, 243, 247, 251, 622, 623, 627, 628, 632, 636, 728, 732, 736, 746, 848, 852, 856, 866, 1673, 1677, 1681, 1691, 1886, 2096, 3350 | Allowed rows 2,3,7,8,9,13. | Whole set on some support in T28. Fails on some support. |
| Theorem 6 (d26) | 317 | T9, T10, T11, T12, T18, T22, T25, T30, T35, T37 | 158, 159, 161, 166, 168, 170, 178, 183, 196, 213, 215, 220, 259, 264, 277, 598, 600, 605, 608, 613, 626, 644, 649, 662, 690, 764, 769, 782, 894, 1589, 1594, 1607, 1635, 1719, 1929, 3183 | Allowed rows 2,3,4,5,7,12. | Whole set on some support in T22. Fails on some support. |
| Theorem 6 (d27) | 317 | T23, T24, T47 | 173, 208, 289, 674 | Allowed rows 2,4,10,12. | Whole set on some support in T24. Fails on some support. |
| Theorem 6 (d28) | 317 | T6, T26 | 50, 52, 78, 280 | Allowed rows 4,8,10. | Partial coverage. Fails on some support. |
| Theorem 6 (d29) | 317 | T9, T10, T11, T18, T19, T22, T25, T27, T35, T36, T37, T42, T45 | 93, 100, 101, 120, 121, 155–157, 174, 176, 210–212, 291–293, 394–396, 430–432, 511–513, 597, 676–678, 762, 966, 1171–1173, 1257, 1461, 1791, 2583 | Allowed rows 1,2,4,11,12,13. | Whole set on some support in T25. Fails on some support. |
| Theorem 6 (d30) | 317 | T22, T25, T27, T45 | 168, 176, 184, 650 | Allowed rows 2,4,5,13. | Whole set on some support in T27. Fails on some support. |
| Theorem 6 (d31) | 317 | T9, T10, T11, T12, T15, T16, T18, T19, T20, T22, T25, T27, T29, T30, T31, T32, T34, T35, T36, T37, T40, T42, T43, T45 | 222, 224, 225, 227, 229–231, 235–238, 240, 242, 243, 245–247, 250, 251, 255–257, 294–296, 298, 299, 301, 302, 304, 306, 307, 310, 311, 313–315, 319–323, 325–328, 330, 332, 335, 336, 340–342, 345, 346, 349, 350, 355–357, 359, 360, 365–367, 371–373, 799–801, 803–807, 809, 811, 812, 814–816, 818–820, 824–828, 830–833, 835–837, 840, 841, 845–848, 850–852, 854–856, 860–862, 864–866, 870–872, 876–878, 882, 967, 968, 970–973, 975–977, 979–981, 985–988, 990–992, 994–996, 1000–1002, 1004–1006, 1010–1012, 1016–1018, 1022, 1023, 1025–1027, 1029–1031, 1035–1037, 1039–1041, 1045–1047, 1051–1053, 1057, 1059, 1060, 1065–1067, 1071–1073, 1077, 1081–1083, 1087, 1091, 2002, 2003, 2005–2008, 2010–2012, 2014–2016, 2020–2023, 2025–2027, 2029–2031, 2035–2037, 2039–2041, 2045–2047, 2051–2053, 2057, 2058, 2060–2062, 2064–2066, 2070–2072, 2074–2076, 2080–2082, 2086–2088, 2092, 2094–2096, 2100–2102, 2106–2108, 2112, 2116–2118, 2122, 2126, 2254, 2256–2258, 2260–2262, 2266–2268, 2270–2272, 2276–2278, 2282–2284, 2288, 2290–2292, 2296–2298, 2302–2304, 2308, 2312–2314, 2318, 2322, 2325–2327, 2331–2333, 2337–2339, 2343, 2347–2349, 2353, 2357, 2362–2364, 2368, 2372, 2377, 3760, 3762–3764, 3766–3768, 3772–3774, 3776–3778, 3782–3784, 3788–3790, 3794, 3796–3798, 3802–3804, 3808–3810, 3814, 3818–3820, 3824, 3828, 3831–3833, 3837–3839, 3843–3845, 3849, 3853–3855, 3859, 3863, 3868–3870, 3874, 3878, 3883, 4013–4015, 4019–4021, 4025–4027, 4031, 4035–4037, 4041, 4045, 4050–4052, 4056, 4060, 4065, 4071–4073, 4077, 4081, 4086, 4092, 5609–5611, 5615–5617, 5621–5623, 5627, 5631–5633, 5637, 5641, 5646–5648, 5652, 5656, 5661, 5667–5669, 5673, 5677, 5682, 5688, 5779–5781, 5785, 5789, 5794, 5800, 5807, 7021–7023, 7027, 7031, 7036, 7042, 7049, 7093, 7798 | Allowed rows 3,5,6,7,8,9,11,12,13. | Whole set on some support in T29. Fails on some support. |
| Theorem 7 (e1) | 318 | V1 | 1 | Allowed rows 1. | Whole set on some support in V1. |
| Theorem 7 (e2) | 318 | V2 | 15 | Allowed rows 1,8. | Whole set on some support in V2. |
| Theorem 7 (e3) | 318 | V3 | 11 | Allowed rows 1,4. | Whole set on some support in V3. |
| Theorem 7 (e4) | 318 | V4, V6 | 37, 38, 43, 58, 93 | Allowed rows 1,2,3,4. | Whole set on some support in V4. Fails on some support. |
| Theorem 7 (e5) | 318 | V5 | 79 | Allowed rows 3,5,8. | Partial coverage. Fails on some support. |
| Theorem 7 (e6) | 318 | V4, V6 | 37, 38, 43, 58, 93 | Allowed rows 1,2,3,4. | Whole set on some support in V6. |
| Theorem 7 (e7) | 318 | V7 | 94 | Allowed rows 1,2,3,5. | Whole set on some support in V7. |
| Theorem 7 (e8) | 318 | V7, V8, V10 | 95, 96, 105, 115, 170 | Allowed rows 1,2,3,6,7. | Partial coverage. Fails on some support. The identity has fixed indices. |
| Theorem 7 (e9) | 318 | V7, V8, V9, V10, V11, V12, V13, V14 | 108–112, 114, 115, 117–119, 121–127, 149–152, 154–161, 183–197, 213–218, 234–239, 246, 253 | Allowed rows 1,3,4,5,6,7,8. | Whole set on some support in V9. Fails on some support. |
| Remark 1 | 309 | All | — | Opposite rows can be identified for a sign-invariant target. | — |
| Remark 2 | 309 | All | — | Rank is tested on the original rows. | — |
| Remark 3 | 310 | T30–T47 and V10–V14 | — | Intersect the smaller solution sets. | Intersections of the smaller sets. |
| Table 3 (1)–(7) | 319 | Problem list | — | Counts systems only up to the number of inputs. | — |

For C10–C45 the comparison of the fractions assumes a nonzero determinant. At determinant zero the original row equations apply. For D the system numbers refer to the ordered coefficient lists. For T and V a match on one support need not extend to all supports satisfying the same identity.

## One-row equations

<details>
<summary>Show the rows and their equations</summary>

For C let $x_i,y_j$ be the roots in the order used by the authors. Write $ij$ for the joint row $(x_i,y_j)$ and put $`H=\{\alpha,\beta,\gamma\}`$. Only occupied rows impose equations.

| Edge | Joint row | Equation |
| --- | --- | --- |
| 11 | $(x_1,y_1)$ | $a x_1+b y_1\in H$ |
| 12 | $(x_1,y_2)$ | $a x_1+b y_2\in H$ |
| 13 | $(x_1,y_3)$ | $a x_1+b y_3\in H$ |
| 21 | $(x_2,y_1)$ | $a x_2+b y_1\in H$ |
| 22 | $(x_2,y_2)$ | $a x_2+b y_2\in H$ |
| 23 | $(x_2,y_3)$ | $a x_2+b y_3\in H$ |
| 31 | $(x_3,y_1)$ | $a x_3+b y_1\in H$ |
| 32 | $(x_3,y_2)$ | $a x_3+b y_2\in H$ |
| 33 | $(x_3,y_3)$ | $a x_3+b y_3\in H$ |

Let $S$ consist of the indices of the joint eigenvalue rows that occur, after the indicated normalization. We write $F(S)$ for the set of all coefficient tuples with nonzero entries satisfying the equations indexed by $S$.

#### D · quadripotent, quadripotent → quadripotent

Take $`\Gamma=\{\omega,\omega^2,1,0\}`$. Put $`U=\{1,\omega,\omega^2\}`$, where $\omega=e^{2\pi i/3}$. Multiply each nonzero row by an element of $U$ so that its first nonzero entry is 1. The zero row imposes no condition.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,\omega)$ | $a+\omega b\in\Gamma$ |
| 2 | $(1,\omega^2)$ | $a+\omega^2b\in\Gamma$ |
| 3 | $(1,1)$ | $a+b\in\Gamma$ |
| 4 | $(1,0)$ | $a\in\Gamma$ |
| 5 | $(0,1)$ | $b\in\Gamma$ |

#### T · tripotent, tripotent, tripotent → tripotent

Take $`\Gamma=\{1,0,-1\}`$. Opposite rows give the same condition. We retain the row whose first nonzero entry is 1. The zero row imposes no condition.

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
| 10 | $(0,1,1)$ | $b+c\in\Gamma$ |
| 11 | $(0,1,0)$ | $b\in\Gamma$ |
| 12 | $(0,1,-1)$ | $b-c\in\Gamma$ |
| 13 | $(0,0,1)$ | $c\in\Gamma$ |

#### V · involutive, involutive, involutive, involutive → tripotent

Take $`\Gamma=\{1,0,-1\}`$. Opposite rows give the same condition. We retain the row whose first nonzero entry is 1.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1,1,1)$ | $a+b+c+d\in\Gamma$ |
| 2 | $(1,1,1,-1)$ | $a+b+c-d\in\Gamma$ |
| 3 | $(1,1,-1,1)$ | $a+b-c+d\in\Gamma$ |
| 4 | $(1,1,-1,-1)$ | $a+b-c-d\in\Gamma$ |
| 5 | $(1,-1,1,1)$ | $a-b+c+d\in\Gamma$ |
| 6 | $(1,-1,1,-1)$ | $a-b+c-d\in\Gamma$ |
| 7 | $(1,-1,-1,1)$ | $a-b-c+d\in\Gamma$ |
| 8 | $(1,-1,-1,-1)$ | $a-b-c-d\in\Gamma$ |

</details>

## Groups

### C · Two cubic inputs

For each assignment take two independent original rows $(x,y)$ and $(x^\prime,y^\prime)$ with assigned values $h_1,h_2$. The corresponding pair is

```math
(a,b)=\frac{(h_1y^\prime-h_2y,\ xh_2-x^\prime h_1)}{xy^\prime-x^\prime y}.
```

We retain the pair if $ab\ne0$ and all remaining equations hold. At rank one we take the line $ax+by=h_1$ of a nonzero row, subject to consistency and $ab\ne0$. A zero row requires zero output. At rank zero all pairs with $ab\ne0$ satisfy the row equations if every assigned value is zero. The union over the admissible assignments gives the full solution set. The following labels refer to support types for variable roots.

Number the nine cells in row order. C1–C9 denote the singletons and C10–C45 the pairs in lexicographic order. For C4–C9 the equation is $ax+by=h_1$. Division by a nonzero $x$ gives $h_1/x$ on the right. For three or more rows we impose all remaining equations as in Remark 3. For instance, $X_1=X_2=\mathrm{diag}(1,2,3)$ and $`H=\{1,2,3\}`$ give the line $a+b=1$.

We list all feasible systems with no zero column. An asterisk indicates that every system in the group is overdetermined. The map $\tau$ takes the solution set of the representative onto that of the member.

A dagger † indicates a group with an additional solution, family or support. We identify the affected systems in each group. A double dagger ‡ marks a complete solution set requiring more rows than coefficients.

### D · quadripotent, quadripotent → quadripotent

#### Group D1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(h-\omega t,t)\mid h\in\Gamma,\ t\ne0,\ h\ne\omega t\}.
```

| Member | $\tau$ |
| --- | --- |
| $2_{(2)}$ | $(\omega a,b)$ |
| $3_{(3)}$ | $(\omega^2 a,b)$ |

**Correction.** Systems 1 and 2 require the inverse slope when the inputs are interchanged.

#### Group D2

**Representative** $6_{(1,2)}$

```math
F(\{1,2\})=\left\{\left(\frac{\omega^2 u-\omega v}{\omega^2-\omega},\frac{v-u}{\omega^2-\omega}\right)\ \middle|\ u,v\in\Gamma,\ u\ne v,\ \omega^2 u\ne\omega v\right\}.
```

| Member | $\tau$ |
| --- | --- |
| $7_{(1,3)}$ | $(\omega^2 a,b)$ |
| $10_{(2,3)}$ | $(\omega a,b)$ |

**Correction.** The coefficient list for system 6 agrees with the row equations. The printed matrix condition fails on this support.

#### Group D3

**Representative** $8_{(1,4)}$

```math
F(\{1,4\})=\{(u,(v-u)/\omega)\mid u\in U,\ v\in\Gamma,\ u\ne v\}.
```

| Member | $\tau$ |
| --- | --- |
| $9_{(1,5)}$ | $(\omega^2 b,a)$ |
| $11_{(2,4)}$ | $(\omega a,b)$ |
| $12_{(2,5)}$ | $(2,1)$ |
| $13_{(3,4)}$ | $(\omega^2 a,b)$ |
| $14_{(3,5)}$ | $(\omega b,a)$ |

#### Group D4

**Representative** $15_{(4,5)}$

```math
F(\{4,5\})=U\times U.
```

### T · tripotent, tripotent, tripotent → tripotent

#### Group T1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(a,b,c)\in(\mathbb C^\times)^3\mid a+b+c\in \{1,-1,0\}\}.
```

| Member | $\tau$ |
| --- | --- |
| 3<sub>(3)</sub> | (−1,−2,3) |
| 7<sub>(7)</sub> | (1,−2,3) |
| 9<sub>(9)</sub> | (−1,2,3) |

#### Group T2

**Representative** $14_{(1,2)}$

```math
\begin{aligned}
F(\{1,2\})&=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a+b,c)\in \bigl\{(0,1),\ (0,-1),\ (-1,2),\ (1,-2),\\
&\quad (1,-1),\ (-1,1)\bigr\}\}.
\end{aligned}
```

<details>
<summary>Show 11 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 16<sub>(1,4)</sub> | (1,3,2) |
| 22<sub>(1,10)</sub> | (3,1,2) |
| 26<sub>(2,3)</sub> | (−1,−2,3) |
| 39<sub>(3,6)</sub> | (−1,−3,2) |
| 45<sub>(3,12)</sub> | (−3,−1,2) |
| 49<sub>(4,7)</sub> | (1,−3,2) |
| 66<sub>(6,9)</sub> | (−1,3,2) |
| 71<sub>(7,8)</sub> | (1,−2,3) |
| 75<sub>(7,12)</sub> | (3,−1,2) |
| 77<sub>(8,9)</sub> | (−1,2,3) |
| 82<sub>(9,10)</sub> | (−3,1,2) |

</details>

#### Group T3

**Representative** $15_{(1,3)}$

```math
\begin{aligned}
F(\{1,3\})&=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a+b,c)\in \bigl\{(1/2,1/2),\ (-1/2,-1/2),\ (0,1),\ (0,-1),\\
&\quad (1/2,-1/2),\ (-1/2,1/2)\bigr\}\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| 19<sub>(1,7)</sub> | (1,3,2) |
| 21<sub>(1,9)</sub> | (3,1,2) |
| 40<sub>(3,7)</sub> | (3,−1,2) |
| 42<sub>(3,9)</sub> | (−1,3,2) |
| 72<sub>(7,9)</sub> | (−1,2,3) |

#### Group T4 †

† The explicit alternatives of Theorem 6 omit branches for systems 46, 59 and 74.

**Representative** $17_{(1,5)}$

```math
\begin{aligned}
F(\{1,5\})&=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a,b+c)\in \bigl\{(1,0),\ (-1,0),\ (-1,2),\ (1,-2),\\
&\quad (1,-1),\ (-1,1)\bigr\}\}.
\end{aligned}
```

<details>
<summary>Show 11 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 23<sub>(1,11)</sub> | (2,1,3) |
| 25<sub>(1,13)</sub> | (2,3,1) |
| 38<sub>(3,5)</sub> | (−1,−2,3) |
| 44<sub>(3,11)</sub> | (−2,−1,3) |
| 46<sub>(3,13)</sub> | (−2,−3,1) |
| 57<sub>(5,7)</sub> | (1,−2,3) |
| 59<sub>(5,9)</sub> | (−1,2,3) |
| 74<sub>(7,11)</sub> | (2,−1,3) |
| 76<sub>(7,13)</sub> | (2,−3,1) |
| 83<sub>(9,11)</sub> | (−2,1,3) |
| 85<sub>(9,13)</sub> | (−2,3,1) |

</details>

#### Group T5 †

† The explicit alternatives of Theorem 6 omit branches for all members except systems 20, 30, 32 and 41.

**Representative** $18_{(1,6)}$

```math
\begin{aligned}
F(\{1,6\})&=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a-c,b+2c)\in \bigl\{(1,0),\ (-1,0),\ (0,1),\ (0,-1),\\
&\quad (-1,2),\ (1,-2),\ (1,-1),\ (-1,1),\\
&\quad (0,0)\bigr\}\}.
\end{aligned}
```

<details>
<summary>Show 11 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 20<sub>(1,8)</sub> | (1,3,2) |
| 24<sub>(1,12)</sub> | (2,1,3) |
| 30<sub>(2,7)</sub> | (1,−3,2) |
| 32<sub>(2,9)</sub> | (−1,3,2) |
| 37<sub>(3,4)</sub> | (−1,−2,3) |
| 41<sub>(3,8)</sub> | (−1,−3,2) |
| 43<sub>(3,10)</sub> | (−2,−1,3) |
| 51<sub>(4,9)</sub> | (−1,2,3) |
| 64<sub>(6,7)</sub> | (1,−2,3) |
| 73<sub>(7,10)</sub> | (2,−1,3) |
| 84<sub>(9,12)</sub> | (−2,1,3) |

</details>

#### Group T6 †

† The explicit alternatives of Theorem 6 omit branches for all members except systems 52, 54, 67 and 69.

**Representative** $27_{(2,4)}$

```math
\begin{aligned}
F(\{2,4\})&=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a+c,b-c)\in \bigl\{(1,0),\ (-1,0),\ (0,1),\ (0,-1),\\
&\quad (-1,2),\ (1,-2),\ (1,-1),\ (-1,1),\\
&\quad (0,0)\bigr\}\}.
\end{aligned}
```

<details>
<summary>Show 11 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 29<sub>(2,6)</sub> | (−1,−2,3) |
| 33<sub>(2,10)</sub> | (2,1,3) |
| 35<sub>(2,12)</sub> | (−2,−1,3) |
| 50<sub>(4,8)</sub> | (1,−2,3) |
| 52<sub>(4,10)</sub> | (2,3,1) |
| 54<sub>(4,12)</sub> | (2,−3,1) |
| 65<sub>(6,8)</sub> | (−1,2,3) |
| 67<sub>(6,10)</sub> | (−2,3,1) |
| 69<sub>(6,12)</sub> | (−2,−3,1) |
| 78<sub>(8,10)</sub> | (−2,1,3) |
| 80<sub>(8,12)</sub> | (2,−1,3) |

</details>

#### Group T7

**Representative** $36_{(2,13)}$

```math
\begin{aligned}
F(\{2,13\})&=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a+b,c)\in \bigl\{(1,1),\ (-1,-1),\ (1,-1),\ (-1,1),\\
&\quad (0,1),\ (0,-1)\bigr\}\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| 53<sub>(4,11)</sub> | (1,3,2) |
| 60<sub>(5,10)</sub> | (3,1,2) |
| 62<sub>(5,12)</sub> | (3,−1,2) |
| 68<sub>(6,11)</sub> | (−1,3,2) |
| 81<sub>(8,13)</sub> | (−1,2,3) |

#### Group T8

**Representative** $92_{(1,2,3)}$

```math
F(\{1,2,3\})=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a+b,c)\in \{(0,1),\ (0,-1)\}\}.
```

<details>
<summary>Show 17 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 112<sub>(1,3,13)</sub> | (1,2,3) |
| 115<sub>(1,4,7)</sub> | (1,3,2) |
| 125<sub>(1,5,9)</sub> | (3,1,2) |
| 140<sub>(1,7,11)</sub> | (1,3,2) |
| 148<sub>(1,9,10)</sub> | (3,1,2) |
| 223<sub>(3,5,7)</sub> | (3,−1,2) |
| 232<sub>(3,6,9)</sub> | (−1,3,2) |
| 241<sub>(3,7,12)</sub> | (3,−1,2) |
| 249<sub>(3,9,11)</sub> | (−1,3,2) |
| 343<sub>(7,8,9)</sub> | (−1,2,3) |
| 351<sub>(7,9,13)</sub> | (−1,2,3) |
| 387<sub>(1,2,3,13)</sub> | (1,2,3) |
| 496<sub>(1,4,7,11)</sub> | (1,3,2) |
| 532<sub>(1,5,9,10)</sub> | (3,1,2) |
| 810<sub>(3,5,7,12)</sub> | (3,−1,2) |
| 839<sub>(3,6,9,11)</sub> | (−1,3,2) |
| 1061<sub>(7,8,9,13)</sub> | (−1,2,3) |

</details>

#### Group T9

**Representative** $93_{(1,2,4)}$

```math
\begin{aligned}
F(\{1,2,4\})&=\bigl\{(-1,1,1),\ (1,-1,-1),\ (-2,2,1),\ (2,-2,-1),\\
&\quad (-2,1,2),\ (2,-1,-2),\ (-3,2,2),\ (3,-2,-2),\\
&\quad (2,-1,-1),\ (-2,1,1)\bigr\}.
\end{aligned}
```

<details>
<summary>Show 23 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 99<sub>(1,2,10)</sub> | (2,1,3) |
| 118<sub>(1,4,10)</sub> | (2,3,1) |
| 160<sub>(2,3,6)</sub> | (−1,−2,3) |
| 166<sub>(2,3,12)</sub> | (−2,−1,3) |
| 235<sub>(3,6,12)</sub> | (−2,−3,1) |
| 273<sub>(4,7,8)</sub> | (1,−2,3) |
| 277<sub>(4,7,12)</sub> | (2,−3,1) |
| 328<sub>(6,8,9)</sub> | (−1,2,3) |
| 333<sub>(6,9,10)</sub> | (−2,3,1) |
| 346<sub>(7,8,12)</sub> | (2,−1,3) |
| 358<sub>(8,9,10)</sub> | (−2,1,3) |
| 395<sub>(1,2,4,12)</sub> | (1,2,3) |
| 408<sub>(1,2,6,10)</sub> | (2,1,3) |
| 500<sub>(1,4,8,10)</sub> | (2,3,1) |
| 605<sub>(2,3,4,12)</sub> | (−2,−1,3) |
| 618<sub>(2,3,6,10)</sub> | (−1,−2,3) |
| 662<sub>(2,4,7,12)</sub> | (2,−3,1) |
| 718<sub>(2,6,9,10)</sub> | (−2,3,1) |
| 836<sub>(3,6,8,12)</sub> | (−2,−3,1) |
| 933<sub>(4,7,8,10)</sub> | (1,−2,3) |
| 947<sub>(4,8,9,10)</sub> | (−2,1,3) |
| 1026<sub>(6,7,8,12)</sub> | (2,−1,3) |
| 1040<sub>(6,8,9,12)</sub> | (−1,2,3) |

</details>

#### Group T10

**Representative** $94_{(1,2,5)}$

```math
\begin{aligned}
F(\{1,2,5\})&=\bigl\{(1,-1,1),\ (-1,1,-1),\ (-1,1,1),\ (1,-1,-1),\\
&\quad (1,-2,2),\ (-1,2,-2),\ (-1,2,-1),\ (1,-2,1)\bigr\}.
\end{aligned}
```

<details>
<summary>Show 23 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 100<sub>(1,2,11)</sub> | (2,1,3) |
| 113<sub>(1,4,5)</sub> | (1,3,2) |
| 121<sub>(1,4,13)</sub> | (2,3,1) |
| 152<sub>(1,10,11)</sub> | (3,1,2) |
| 154<sub>(1,10,13)</sub> | (3,2,1) |
| 159<sub>(2,3,5)</sub> | (−1,−2,3) |
| 165<sub>(2,3,11)</sub> | (−2,−1,3) |
| 222<sub>(3,5,6)</sub> | (−1,−3,2) |
| 236<sub>(3,6,13)</sub> | (−2,−3,1) |
| 255<sub>(3,11,12)</sub> | (−3,−1,2) |
| 257<sub>(3,12,13)</sub> | (−3,−2,1) |
| 259<sub>(4,5,7)</sub> | (1,−3,2) |
| 278<sub>(4,7,13)</sub> | (2,−3,1) |
| 296<sub>(5,6,9)</sub> | (−1,3,2) |
| 301<sub>(5,7,8)</sub> | (1,−2,3) |
| 307<sub>(5,8,9)</sub> | (−1,2,3) |
| 336<sub>(6,9,13)</sub> | (−2,3,1) |
| 345<sub>(7,8,11)</sub> | (2,−1,3) |
| 355<sub>(7,11,12)</sub> | (3,−1,2) |
| 357<sub>(7,12,13)</sub> | (3,−2,1) |
| 359<sub>(8,9,11)</sub> | (−2,1,3) |
| 368<sub>(9,10,11)</sub> | (−3,1,2) |
| 370<sub>(9,10,13)</sub> | (−3,2,1) |

</details>

#### Group T11

**Representative** $95_{(1,2,6)}$

```math
\begin{aligned}
F(\{1,2,6\})&=\bigl\{(2,-2,1),\ (-2,2,-1),\ (1,-1,1),\ (-1,1,-1),\\
&\quad (3,-4,2),\ (-3,4,-2),\ (2,-3,2),\ (-2,3,-2),\\
&\quad (1,-2,2),\ (-1,2,-2),\ (-1,2,-1),\ (1,-2,1),\\
&\quad (-2,3,-1),\ (2,-3,1)\bigr\}.
\end{aligned}
```

<details>
<summary>Show 23 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 101<sub>(1,2,12)</sub> | (2,1,3) |
| 116<sub>(1,4,8)</sub> | (1,3,2) |
| 120<sub>(1,4,12)</sub> | (2,3,1) |
| 133<sub>(1,6,10)</sub> | (3,2,1) |
| 144<sub>(1,8,10)</sub> | (3,1,2) |
| 158<sub>(2,3,4)</sub> | (−1,−2,3) |
| 164<sub>(2,3,10)</sub> | (−2,−1,3) |
| 170<sub>(2,4,7)</sub> | (1,−3,2) |
| 187<sub>(2,6,9)</sub> | (−1,3,2) |
| 196<sub>(2,7,12)</sub> | (3,−1,2) |
| 203<sub>(2,9,10)</sub> | (−3,1,2) |
| 220<sub>(3,4,12)</sub> | (−3,−2,1) |
| 231<sub>(3,6,8)</sub> | (−1,−3,2) |
| 233<sub>(3,6,10)</sub> | (−2,−3,1) |
| 246<sub>(3,8,12)</sub> | (−3,−1,2) |
| 275<sub>(4,7,10)</sub> | (2,−3,1) |
| 279<sub>(4,8,9)</sub> | (−1,2,3) |
| 284<sub>(4,9,10)</sub> | (−3,2,1) |
| 322<sub>(6,7,8)</sub> | (1,−2,3) |
| 326<sub>(6,7,12)</sub> | (3,−2,1) |
| 335<sub>(6,9,12)</sub> | (−2,3,1) |
| 344<sub>(7,8,10)</sub> | (2,−1,3) |
| 360<sub>(8,9,12)</sub> | (−2,1,3) |

</details>

#### Group T12

**Representative** $96_{(1,2,7)}$

```math
\begin{aligned}
F(\{1,2,7\})&=\bigl\{(-1/2,1/2,1),\ (1/2,-1/2,-1),\ (-1,1,1),\ (1,-1,-1),\\
&\quad (-3/2,1/2,2),\ (3/2,-1/2,-2),\ (-2,1,2),\ (2,-1,-2),\\
&\quad (3/2,-1/2,-1),\ (-3/2,1/2,1),\ (1/2,1/2,-1),\ (-1/2,-1/2,1)\bigr\}.
\end{aligned}
```

<details>
<summary>Show 23 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 98<sub>(1,2,9)</sub> | (2,1,3) |
| 103<sub>(1,3,4)</sub> | (1,3,2) |
| 105<sub>(1,3,6)</sub> | (−1,−3,2) |
| 109<sub>(1,3,10)</sub> | (3,1,2) |
| 111<sub>(1,3,12)</sub> | (−3,−1,2) |
| 117<sub>(1,4,9)</sub> | (2,3,1) |
| 132<sub>(1,6,9)</sub> | (−2,3,1) |
| 137<sub>(1,7,8)</sub> | (1,−2,3) |
| 139<sub>(1,7,10)</sub> | (3,2,1) |
| 141<sub>(1,7,12)</sub> | (3,−2,1) |
| 143<sub>(1,8,9)</sub> | (−2,1,3) |
| 161<sub>(2,3,7)</sub> | (−2,−1,3) |
| 163<sub>(2,3,9)</sub> | (−1,−2,3) |
| 215<sub>(3,4,7)</sub> | (2,−3,1) |
| 230<sub>(3,6,7)</sub> | (−2,−3,1) |
| 237<sub>(3,7,8)</sub> | (2,−1,3) |
| 243<sub>(3,8,9)</sub> | (−1,2,3) |
| 248<sub>(3,9,10)</sub> | (−3,2,1) |
| 250<sub>(3,9,12)</sub> | (−3,−2,1) |
| 274<sub>(4,7,9)</sub> | (1,−3,2) |
| 323<sub>(6,7,9)</sub> | (−1,3,2) |
| 348<sub>(7,9,10)</sub> | (−3,1,2) |
| 350<sub>(7,9,12)</sub> | (3,−1,2) |

</details>

#### Group T13

**Representative** $97_{(1,2,8)}$

```math
\begin{aligned}
F(\{1,2,8\})&=\bigl\{(1/2,-1/2,1),\ (-1/2,1/2,-1),\ (-1/2,1/2,1),\ (1/2,-1/2,-1),\\
&\quad (-1/2,-1/2,2),\ (1/2,1/2,-2),\ (1/2,1/2,-1),\ (-1/2,-1/2,1)\bigr\}.
\end{aligned}
```

<details>
<summary>Show 11 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 114<sub>(1,4,6)</sub> | (1,3,2) |
| 153<sub>(1,10,12)</sub> | (3,1,2) |
| 162<sub>(2,3,8)</sub> | (−1,−2,3) |
| 192<sub>(2,7,8)</sub> | (1,−2,3) |
| 198<sub>(2,8,9)</sub> | (−1,2,3) |
| 214<sub>(3,4,6)</sub> | (−1,−3,2) |
| 253<sub>(3,10,12)</sub> | (−3,−1,2) |
| 266<sub>(4,6,7)</sub> | (1,−3,2) |
| 268<sub>(4,6,9)</sub> | (−1,3,2) |
| 353<sub>(7,10,12)</sub> | (3,−1,2) |
| 369<sub>(9,10,12)</sub> | (−3,1,2) |

</details>

#### Group T14

**Representative** $102_{(1,2,13)}$

```math
F(\{1,2,13\})=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a+b,c)\in \{(0,1),\ (0,-1),\ (1,-1),\ (-1,1)\}\}.
```

<details>
<summary>Show 11 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 119<sub>(1,4,11)</sub> | (1,3,2) |
| 126<sub>(1,5,10)</sub> | (3,1,2) |
| 167<sub>(2,3,13)</sub> | (−1,−2,3) |
| 228<sub>(3,5,12)</sub> | (−3,−1,2) |
| 234<sub>(3,6,11)</sub> | (−1,−3,2) |
| 276<sub>(4,7,11)</sub> | (1,−3,2) |
| 305<sub>(5,7,12)</sub> | (3,−1,2) |
| 312<sub>(5,9,10)</sub> | (−3,1,2) |
| 334<sub>(6,9,11)</sub> | (−1,3,2) |
| 347<sub>(7,8,13)</sub> | (1,−2,3) |
| 361<sub>(8,9,13)</sub> | (−1,2,3) |

</details>

#### Group T15

**Representative** $104_{(1,3,5)}$

```math
\begin{aligned}
F(\{1,3,5\})&=\bigl\{(1,-1/2,1/2),\ (-1,1/2,-1/2),\ (-1,3/2,1/2),\ (1,-3/2,-1/2),\\
&\quad (1,-1,1),\ (-1,1,-1),\ (-1,1,1),\ (1,-1,-1),\\
&\quad (1,-1/2,-1/2),\ (-1,1/2,1/2),\ (-1,3/2,-1/2),\ (1,-3/2,1/2)\bigr\}.
\end{aligned}
```

<details>
<summary>Show 11 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 110<sub>(1,3,11)</sub> | (2,1,3) |
| 123<sub>(1,5,7)</sub> | (1,3,2) |
| 142<sub>(1,7,13)</sub> | (2,3,1) |
| 149<sub>(1,9,11)</sub> | (3,1,2) |
| 151<sub>(1,9,13)</sub> | (3,2,1) |
| 225<sub>(3,5,9)</sub> | (−1,3,2) |
| 240<sub>(3,7,11)</sub> | (3,−1,2) |
| 242<sub>(3,7,13)</sub> | (3,−2,1) |
| 251<sub>(3,9,13)</sub> | (−2,3,1) |
| 302<sub>(5,7,9)</sub> | (−1,2,3) |
| 349<sub>(7,9,11)</sub> | (−2,1,3) |

</details>

#### Group T16

**Representative** $106_{(1,3,7)}$

```math
\begin{aligned}
F(\{1,3,7\})&=\bigl\{(-1/2,1,1/2),\ (1/2,-1,-1/2),\ (-1/2,1/2,1),\ (1/2,-1/2,-1),\\
&\quad (-1,1,1),\ (1,-1,-1),\ (1,-1/2,-1/2),\ (-1,1/2,1/2)\bigr\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| 108<sub>(1,3,9)</sub> | (−1,−2,3) |
| 138<sub>(1,7,9)</sub> | (1,−2,3) |
| 238<sub>(3,7,9)</sub> | (−1,2,3) |

#### Group T17

**Representative** $107_{(1,3,8)}$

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
| 130<sub>(1,6,7)</sub> | (1,3,2) |
| 150<sub>(1,9,12)</sub> | (3,1,2) |
| 193<sub>(2,7,9)</sub> | (−1,2,3) |
| 217<sub>(3,4,9)</sub> | (−1,3,2) |
| 239<sub>(3,7,10)</sub> | (3,−1,2) |

#### Group T18

**Representative** $122_{(1,5,6)}$

```math
\begin{aligned}
F(\{1,5,6\})&=\bigl\{(1,-1,1),\ (-1,1,-1),\ (1,-2,2),\ (-1,2,-2),\\
&\quad (-1,4,-2),\ (1,-4,2),\ (-1,3,-1),\ (1,-3,1),\\
&\quad (1,-2,1),\ (-1,2,-1),\ (1,-3,2),\ (-1,3,-2)\bigr\}.
\end{aligned}
```

<details>
<summary>Show 23 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 124<sub>(1,5,8)</sub> | (1,3,2) |
| 136<sub>(1,6,13)</sub> | (3,2,1) |
| 145<sub>(1,8,11)</sub> | (3,1,2) |
| 155<sub>(1,11,12)</sub> | (2,1,3) |
| 157<sub>(1,12,13)</sub> | (2,3,1) |
| 178<sub>(2,5,7)</sub> | (1,−3,2) |
| 180<sub>(2,5,9)</sub> | (−1,3,2) |
| 195<sub>(2,7,11)</sub> | (3,−1,2) |
| 204<sub>(2,9,11)</sub> | (−3,1,2) |
| 213<sub>(3,4,5)</sub> | (−1,−2,3) |
| 221<sub>(3,4,13)</sub> | (−3,−2,1) |
| 224<sub>(3,5,8)</sub> | (−1,−3,2) |
| 245<sub>(3,8,11)</sub> | (−3,−1,2) |
| 252<sub>(3,10,11)</sub> | (−2,−1,3) |
| 254<sub>(3,10,13)</sub> | (−2,−3,1) |
| 261<sub>(4,5,9)</sub> | (−1,2,3) |
| 287<sub>(4,9,13)</sub> | (−3,2,1) |
| 294<sub>(5,6,7)</sub> | (1,−2,3) |
| 327<sub>(6,7,13)</sub> | (3,−2,1) |
| 352<sub>(7,10,11)</sub> | (2,−1,3) |
| 354<sub>(7,10,13)</sub> | (2,−3,1) |
| 371<sub>(9,11,12)</sub> | (−2,1,3) |
| 373<sub>(9,12,13)</sub> | (−2,3,1) |

</details>

#### Group T19

**Representative** $127_{(1,5,11)}$

```math
\begin{aligned}
F(\{1,5,11\})&=\bigl\{(1,1,-1),\ (-1,-1,1),\ (1,-1,1),\ (-1,1,-1),\\
&\quad (-1,1,1),\ (1,-1,-1),\ (-1,-1,3),\ (1,1,-3),\\
&\quad (1,1,-2),\ (-1,-1,2)\bigr\}.
\end{aligned}
```

<details>
<summary>Show 11 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 129<sub>(1,5,13)</sub> | (1,3,2) |
| 156<sub>(1,11,13)</sub> | (3,1,2) |
| 227<sub>(3,5,11)</sub> | (−1,−2,3) |
| 229<sub>(3,5,13)</sub> | (−1,−3,2) |
| 256<sub>(3,11,13)</sub> | (−3,−1,2) |
| 304<sub>(5,7,11)</sub> | (1,−2,3) |
| 306<sub>(5,7,13)</sub> | (1,−3,2) |
| 313<sub>(5,9,11)</sub> | (−1,2,3) |
| 315<sub>(5,9,13)</sub> | (−1,3,2) |
| 356<sub>(7,11,13)</sub> | (3,−1,2) |
| 372<sub>(9,11,13)</sub> | (−3,1,2) |

</details>

#### Group T20

**Representative** $128_{(1,5,12)}$

```math
\begin{aligned}
F(\{1,5,12\})&=\bigl\{(1,1/2,-1/2),\ (-1,-1/2,1/2),\ (1,-1/2,1/2),\ (-1,1/2,-1/2),\\
&\quad (-1,3/2,1/2),\ (1,-3/2,-1/2),\ (-1,1,1),\ (1,-1,-1),\\
&\quad (-1,1/2,3/2),\ (1,-1/2,-3/2),\ (1,-1/2,-1/2),\ (-1,1/2,1/2)\bigr\}.
\end{aligned}
```

<details>
<summary>Show 11 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 134<sub>(1,6,11)</sub> | (2,1,3) |
| 147<sub>(1,8,13)</sub> | (2,3,1) |
| 197<sub>(2,7,13)</sub> | (2,−3,1) |
| 206<sub>(2,9,13)</sub> | (−2,3,1) |
| 219<sub>(3,4,11)</sub> | (−2,−1,3) |
| 226<sub>(3,5,10)</sub> | (−1,−2,3) |
| 247<sub>(3,8,13)</sub> | (−2,−3,1) |
| 285<sub>(4,9,11)</sub> | (−2,1,3) |
| 303<sub>(5,7,10)</sub> | (1,−2,3) |
| 314<sub>(5,9,12)</sub> | (−1,2,3) |
| 325<sub>(6,7,11)</sub> | (2,−1,3) |

</details>

#### Group T21

**Representative** $131_{(1,6,8)}$

```math
\begin{aligned}
F(\{1,6,8\})&=\bigl\{(2/3,2/3,-1/3),\ (-2/3,-2/3,1/3),\ (1/3,4/3,-2/3),\ (-1/3,-4/3,2/3),\\
&\quad (2/3,-1/3,2/3),\ (-2/3,1/3,-2/3),\ (1/3,1/3,1/3),\ (-1/3,-1/3,-1/3),\\
&\quad (1/3,-2/3,4/3),\ (-1/3,2/3,-4/3),\ (-1/3,2/3,2/3),\ (1/3,-2/3,-2/3),\\
&\quad (2/3,-1/3,-1/3),\ (-2/3,1/3,1/3),\ (1/3,1/3,-2/3),\ (-1/3,-1/3,2/3),\\
&\quad (1/3,-2/3,1/3),\ (-1/3,2/3,-1/3)\bigr\}.
\end{aligned}
```

<details>
<summary>Show 11 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 135<sub>(1,6,12)</sub> | (2,3,1) |
| 146<sub>(1,8,12)</sub> | (2,1,3) |
| 172<sub>(2,4,9)</sub> | (−1,2,3) |
| 185<sub>(2,6,7)</sub> | (1,−2,3) |
| 194<sub>(2,7,10)</sub> | (2,−1,3) |
| 205<sub>(2,9,12)</sub> | (−2,1,3) |
| 216<sub>(3,4,8)</sub> | (−1,−2,3) |
| 218<sub>(3,4,10)</sub> | (−2,−3,1) |
| 244<sub>(3,8,10)</sub> | (−2,−1,3) |
| 286<sub>(4,9,12)</sub> | (−2,3,1) |
| 324<sub>(6,7,10)</sub> | (2,−3,1) |

</details>

#### Group T22

**Representative** $168_{(2,4,5)}$

```math
\begin{aligned}
F(\{2,4,5\})&=\bigl\{(-1,2,2),\ (1,-2,-2),\ (-1,2,1),\ (1,-2,-1),\\
&\quad (-1,1,2),\ (1,-1,-2),\ (1,-1,-1),\ (-1,1,1)\bigr\}.
\end{aligned}
```

<details>
<summary>Show 23 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 177<sub>(2,5,6)</sub> | (−1,−2,3) |
| 207<sub>(2,10,11)</sub> | (2,1,3) |
| 210<sub>(2,11,12)</sub> | (−2,−1,3) |
| 260<sub>(4,5,8)</sub> | (1,−2,3) |
| 290<sub>(4,10,13)</sub> | (2,3,1) |
| 293<sub>(4,12,13)</sub> | (2,−3,1) |
| 295<sub>(5,6,8)</sub> | (−1,2,3) |
| 339<sub>(6,10,13)</sub> | (−2,3,1) |
| 342<sub>(6,12,13)</sub> | (−2,−3,1) |
| 362<sub>(8,10,11)</sub> | (−2,1,3) |
| 365<sub>(8,11,12)</sub> | (2,−1,3) |
| 649<sub>(2,4,5,12)</sub> | (1,2,3) |
| 676<sub>(2,4,11,12)</sub> | (−2,−1,3) |
| 678<sub>(2,4,12,13)</sub> | (2,−3,1) |
| 682<sub>(2,5,6,10)</sub> | (−1,−2,3) |
| 722<sub>(2,6,10,11)</sub> | (2,1,3) |
| 724<sub>(2,6,10,13)</sub> | (−2,3,1) |
| 897<sub>(4,5,8,10)</sub> | (1,−2,3) |
| 951<sub>(4,8,10,11)</sub> | (−2,1,3) |
| 953<sub>(4,8,10,13)</sub> | (2,3,1) |
| 976<sub>(5,6,8,12)</sub> | (−1,2,3) |
| 1045<sub>(6,8,11,12)</sub> | (2,−1,3) |
| 1047<sub>(6,8,12,13)</sub> | (−2,−3,1) |

</details>

#### Group T23

**Representative** $169_{(2,4,6)}$

```math
\begin{aligned}
F(\{2,4,6\})&=\bigl\{(1/2,1/2,1/2),\ (-1/2,-1/2,-1/2),\ (1/2,1/2,-1/2),\ (-1/2,-1/2,1/2),\\
&\quad (-1/2,3/2,1/2),\ (1/2,-3/2,-1/2),\ (-1/2,3/2,-1/2),\ (1/2,-3/2,1/2),\\
&\quad (1/2,-1/2,1/2),\ (-1/2,1/2,-1/2),\ (1/2,-1/2,-1/2),\ (-1/2,1/2,1/2)\bigr\}.
\end{aligned}
```

<details>
<summary>Show 11 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 171<sub>(2,4,8)</sub> | (1,3,2) |
| 186<sub>(2,6,8)</sub> | (−1,3,2) |
| 199<sub>(2,8,10)</sub> | (3,1,2) |
| 201<sub>(2,8,12)</sub> | (3,−1,2) |
| 208<sub>(2,10,12)</sub> | (2,1,3) |
| 267<sub>(4,6,8)</sub> | (−1,2,3) |
| 269<sub>(4,6,10)</sub> | (3,2,1) |
| 271<sub>(4,6,12)</sub> | (3,−2,1) |
| 289<sub>(4,10,12)</sub> | (2,3,1) |
| 338<sub>(6,10,12)</sub> | (−2,3,1) |
| 363<sub>(8,10,12)</sub> | (−2,1,3) |

</details>

#### Group T24

**Representative** $173_{(2,4,10)}$

```math
\begin{aligned}
F(\{2,4,10\})&=\bigl\{(1/2,1/2,1/2),\ (-1/2,-1/2,-1/2),\ (3/2,-1/2,-1/2),\ (-3/2,1/2,1/2),\\
&\quad (1/2,1/2,-1/2),\ (-1/2,-1/2,1/2),\ (-1/2,3/2,-1/2),\ (1/2,-3/2,1/2),\\
&\quad (1/2,1/2,-3/2),\ (-1/2,-1/2,3/2),\ (1/2,-1/2,1/2),\ (-1/2,1/2,-1/2),\\
&\quad (-1/2,1/2,1/2),\ (1/2,-1/2,-1/2)\bigr\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| 190<sub>(2,6,12)</sub> | (−1,−2,3) |
| 282<sub>(4,8,12)</sub> | (1,−2,3) |
| 329<sub>(6,8,10)</sub> | (−1,2,3) |

#### Group T25

**Representative** $174_{(2,4,11)}$

```math
\begin{aligned}
F(\{2,4,11\})&=\bigl\{(2,-1,-1),\ (-2,1,1),\ (2,-1,-2),\ (-2,1,2),\\
&\quad (2,-1,-3),\ (-2,1,3),\ (-1,1,2),\ (1,-1,-2),\\
&\quad (-1,1,1),\ (1,-1,-1)\bigr\}.
\end{aligned}
```

<details>
<summary>Show 23 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 176<sub>(2,4,13)</sub> | (1,3,2) |
| 181<sub>(2,5,10)</sub> | (2,1,3) |
| 183<sub>(2,5,12)</sub> | (−2,−1,3) |
| 189<sub>(2,6,11)</sub> | (−1,−2,3) |
| 191<sub>(2,6,13)</sub> | (−1,−3,2) |
| 209<sub>(2,10,13)</sub> | (3,1,2) |
| 212<sub>(2,12,13)</sub> | (−3,−1,2) |
| 262<sub>(4,5,10)</sub> | (2,3,1) |
| 264<sub>(4,5,12)</sub> | (2,−3,1) |
| 281<sub>(4,8,11)</sub> | (1,−2,3) |
| 283<sub>(4,8,13)</sub> | (1,−3,2) |
| 288<sub>(4,10,11)</sub> | (3,2,1) |
| 291<sub>(4,11,12)</sub> | (3,−2,1) |
| 297<sub>(5,6,10)</sub> | (−2,3,1) |
| 299<sub>(5,6,12)</sub> | (−2,−3,1) |
| 308<sub>(5,8,10)</sub> | (−2,1,3) |
| 310<sub>(5,8,12)</sub> | (2,−1,3) |
| 330<sub>(6,8,11)</sub> | (−1,2,3) |
| 332<sub>(6,8,13)</sub> | (−1,3,2) |
| 337<sub>(6,10,11)</sub> | (−3,2,1) |
| 340<sub>(6,11,12)</sub> | (−3,−2,1) |
| 364<sub>(8,10,13)</sub> | (−3,1,2) |
| 367<sub>(8,12,13)</sub> | (3,−1,2) |

</details>

#### Group T26

**Representative** $175_{(2,4,12)}$

```math
\begin{aligned}
F(\{2,4,12\})&=\{(a,b,c)\in(\mathbb C^\times)^3\mid (a+c,b-c)\in \bigl\{(1,0),\ (-1,0),\ (0,1),\ (0,-1),\\
&\quad (1,-1),\ (-1,1),\ (0,0)\bigr\}\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| 188<sub>(2,6,10)</sub> | (−1,−2,3) |
| 280<sub>(4,8,10)</sub> | (1,−2,3) |
| 331<sub>(6,8,12)</sub> | (−1,2,3) |

#### Group T27

**Representative** $184_{(2,5,13)}$

```math
\begin{aligned}
F(\{2,5,13\})&=\bigl\{(-1,2,1),\ (1,-2,-1),\ (-1,2,-1),\ (1,-2,1),\\
&\quad (1,-1,1),\ (-1,1,-1),\ (1,-1,-1),\ (-1,1,1)\bigr\}.
\end{aligned}
```

<details>
<summary>Show 11 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 211<sub>(2,11,13)</sub> | (2,1,3) |
| 263<sub>(4,5,11)</sub> | (1,3,2) |
| 292<sub>(4,11,13)</sub> | (2,3,1) |
| 298<sub>(5,6,11)</sub> | (−1,3,2) |
| 311<sub>(5,8,13)</sub> | (−1,2,3) |
| 316<sub>(5,10,11)</sub> | (3,1,2) |
| 318<sub>(5,10,13)</sub> | (3,2,1) |
| 319<sub>(5,11,12)</sub> | (3,−1,2) |
| 321<sub>(5,12,13)</sub> | (3,−2,1) |
| 341<sub>(6,11,13)</sub> | (−2,3,1) |
| 366<sub>(8,11,13)</sub> | (−2,1,3) |

</details>

#### Group T28

**Representative** $202_{(2,8,13)}$

```math
\begin{aligned}
F(\{2,8,13\})&=\bigl\{(1/2,1/2,1),\ (-1/2,-1/2,-1),\ (1/2,1/2,-1),\ (-1/2,-1/2,1),\\
&\quad (1/2,-1/2,1),\ (-1/2,1/2,-1),\ (1/2,-1/2,-1),\ (-1/2,1/2,1)\bigr\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| 270<sub>(4,6,11)</sub> | (1,3,2) |
| 317<sub>(5,10,12)</sub> | (3,1,2) |

#### Group T29

**Representative** $320_{(5,11,13)}$

```math
\begin{aligned}
F(\{5,11,13\})&=\bigl\{(1,1,1),\ (-1,-1,-1),\ (1,1,-1),\ (-1,-1,1),\\
&\quad (1,-1,1),\ (-1,1,-1),\ (1,-1,-1),\ (-1,1,1)\bigr\}.
\end{aligned}
```

#### Group T30\* ‡

\* The systems have four to six equations in three unknowns. ‡ The complete solution set requires more than three equations, even up to the permitted transformations.

**Representative** $378_{(1,2,3,4)}$

```math
F(\{1,2,3,4\})=\{(-1,1,1),\ (-2,2,1),\ (1,-1,-1),\ (2,-2,-1)\}.
```

<details>
<summary>Show 119 members and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 380<sub>(1,2,3,6)</sub> | (−1,−2,3) |
| 384<sub>(1,2,3,10)</sub> | (−1,−2,3) |
| 386<sub>(1,2,3,12)</sub> | (1,2,3) |
| 390<sub>(1,2,4,7)</sub> | (1,3,2) |
| 400<sub>(1,2,5,9)</sub> | (3,1,2) |
| 407<sub>(1,2,6,9)</sub> | (3,1,2) |
| 415<sub>(1,2,7,11)</sub> | (1,3,2) |
| 416<sub>(1,2,7,12)</sub> | (1,3,2) |
| 423<sub>(1,2,9,10)</sub> | (3,1,2) |
| 440<sub>(1,3,4,12)</sub> | (1,2,3) |
| 441<sub>(1,3,4,13)</sub> | (1,2,3) |
| 453<sub>(1,3,6,10)</sub> | (−1,−2,3) |
| 456<sub>(1,3,6,13)</sub> | (−1,−2,3) |
| 474<sub>(1,3,10,13)</sub> | (−1,−2,3) |
| 477<sub>(1,3,12,13)</sub> | (1,2,3) |
| 481<sub>(1,4,5,9)</sub> | (−3,1,2) |
| 493<sub>(1,4,7,8)</sub> | (1,−3,2) |
| 495<sub>(1,4,7,10)</sub> | (1,−3,2) |
| 497<sub>(1,4,7,12)</sub> | (1,3,2) |
| 499<sub>(1,4,8,9)</sub> | (−3,1,2) |
| 504<sub>(1,4,9,10)</sub> | (−3,1,2) |
| 516<sub>(1,5,6,9)</sub> | (3,1,2) |
| 527<sub>(1,5,8,9)</sub> | (−3,1,2) |
| 553<sub>(1,6,9,10)</sub> | (3,1,2) |
| 564<sub>(1,7,8,10)</sub> | (1,−3,2) |
| 565<sub>(1,7,8,11)</sub> | (1,−3,2) |
| 572<sub>(1,7,10,11)</sub> | (1,−3,2) |
| 575<sub>(1,7,11,12)</sub> | (1,3,2) |
| 578<sub>(1,8,9,10)</sub> | (−3,1,2) |
| 600<sub>(2,3,4,7)</sub> | (−3,−1,2) |
| 608<sub>(2,3,5,7)</sub> | (−3,−1,2) |
| 617<sub>(2,3,6,9)</sub> | (−1,−3,2) |
| 626<sub>(2,3,7,12)</sub> | (−3,−1,2) |
| 633<sub>(2,3,9,10)</sub> | (−1,−3,2) |
| 634<sub>(2,3,9,11)</sub> | (−1,−3,2) |
| 764<sub>(3,4,5,7)</sub> | (−3,−1,2) |
| 782<sub>(3,4,7,12)</sub> | (−3,−1,2) |
| 799<sub>(3,5,6,7)</sub> | (3,−1,2) |
| 806<sub>(3,5,7,8)</sub> | (3,−1,2) |
| 827<sub>(3,6,7,8)</sub> | (3,−1,2) |
| 831<sub>(3,6,7,12)</sub> | (3,−1,2) |
| 833<sub>(3,6,8,9)</sub> | (−1,3,2) |
| 838<sub>(3,6,9,10)</sub> | (−1,−3,2) |
| 840<sub>(3,6,9,12)</sub> | (−1,3,2) |
| 851<sub>(3,7,8,12)</sub> | (3,−1,2) |
| 864<sub>(3,8,9,11)</sub> | (−1,3,2) |
| 865<sub>(3,8,9,12)</sub> | (−1,3,2) |
| 873<sub>(3,9,10,11)</sub> | (−1,−3,2) |
| 876<sub>(3,9,11,12)</sub> | (−1,3,2) |
| 932<sub>(4,7,8,9)</sub> | (1,−2,3) |
| 937<sub>(4,7,9,10)</sub> | (1,−2,3) |
| 940<sub>(4,7,9,13)</sub> | (1,−2,3) |
| 1023<sub>(6,7,8,9)</sub> | (−1,2,3) |
| 1030<sub>(6,7,9,12)</sub> | (−1,2,3) |
| 1031<sub>(6,7,9,13)</sub> | (−1,2,3) |
| 1058<sub>(7,8,9,10)</sub> | (1,−2,3) |
| 1060<sub>(7,8,9,12)</sub> | (−1,2,3) |
| 1070<sub>(7,9,10,13)</sub> | (1,−2,3) |
| 1073<sub>(7,9,12,13)</sub> | (−1,2,3) |
| 1100<sub>(1,2,3,4,12)</sub> | (1,2,3) |
| 1101<sub>(1,2,3,4,13)</sub> | (1,2,3) |
| 1113<sub>(1,2,3,6,10)</sub> | (−1,−2,3) |
| 1116<sub>(1,2,3,6,13)</sub> | (−1,−2,3) |
| 1134<sub>(1,2,3,10,13)</sub> | (−1,−2,3) |
| 1137<sub>(1,2,3,12,13)</sub> | (1,2,3) |
| 1156<sub>(1,2,4,7,11)</sub> | (1,3,2) |
| 1157<sub>(1,2,4,7,12)</sub> | (1,3,2) |
| 1176<sub>(1,2,5,6,9)</sub> | (3,1,2) |
| 1192<sub>(1,2,5,9,10)</sub> | (3,1,2) |
| 1213<sub>(1,2,6,9,10)</sub> | (3,1,2) |
| 1235<sub>(1,2,7,11,12)</sub> | (1,3,2) |
| 1293<sub>(1,3,4,12,13)</sub> | (1,2,3) |
| 1339<sub>(1,3,6,10,13)</sub> | (−1,−2,3) |
| 1391<sub>(1,4,5,8,9)</sub> | (−3,1,2) |
| 1396<sub>(1,4,5,9,10)</sub> | (−3,1,2) |
| 1428<sub>(1,4,7,8,10)</sub> | (1,−3,2) |
| 1429<sub>(1,4,7,8,11)</sub> | (1,−3,2) |
| 1436<sub>(1,4,7,10,11)</sub> | (1,−3,2) |
| 1439<sub>(1,4,7,11,12)</sub> | (1,3,2) |
| 1442<sub>(1,4,8,9,10)</sub> | (−3,1,2) |
| 1473<sub>(1,5,6,9,10)</sub> | (3,1,2) |
| 1498<sub>(1,5,8,9,10)</sub> | (−3,1,2) |
| 1557<sub>(1,7,8,10,11)</sub> | (1,−3,2) |
| 1589<sub>(2,3,4,5,7)</sub> | (−3,−1,2) |
| 1607<sub>(2,3,4,7,12)</sub> | (−3,−1,2) |
| 1635<sub>(2,3,5,7,12)</sub> | (−3,−1,2) |
| 1663<sub>(2,3,6,9,10)</sub> | (−1,−3,2) |
| 1664<sub>(2,3,6,9,11)</sub> | (−1,−3,2) |
| 1698<sub>(2,3,9,10,11)</sub> | (−1,−3,2) |
| 1929<sub>(3,4,5,7,12)</sub> | (−3,−1,2) |
| 2002<sub>(3,5,6,7,8)</sub> | (3,−1,2) |
| 2006<sub>(3,5,6,7,12)</sub> | (3,−1,2) |
| 2026<sub>(3,5,7,8,12)</sub> | (3,−1,2) |
| 2061<sub>(3,6,7,8,12)</sub> | (3,−1,2) |
| 2074<sub>(3,6,8,9,11)</sub> | (−1,3,2) |
| 2075<sub>(3,6,8,9,12)</sub> | (−1,3,2) |
| 2083<sub>(3,6,9,10,11)</sub> | (−1,−3,2) |
| 2086<sub>(3,6,9,11,12)</sub> | (−1,3,2) |
| 2116<sub>(3,8,9,11,12)</sub> | (−1,3,2) |
| 2219<sub>(4,7,8,9,10)</sub> | (1,−2,3) |
| 2222<sub>(4,7,8,9,13)</sub> | (1,−2,3) |
| 2231<sub>(4,7,9,10,13)</sub> | (1,−2,3) |
| 2326<sub>(6,7,8,9,12)</sub> | (−1,2,3) |
| 2327<sub>(6,7,8,9,13)</sub> | (−1,2,3) |
| 2339<sub>(6,7,9,12,13)</sub> | (−1,2,3) |
| 2361<sub>(7,8,9,10,13)</sub> | (1,−2,3) |
| 2364<sub>(7,8,9,12,13)</sub> | (−1,2,3) |
| 2415<sub>(1,2,3,4,12,13)</sub> | (1,2,3) |
| 2461<sub>(1,2,3,6,10,13)</sub> | (−1,−2,3) |
| 2561<sub>(1,2,4,7,11,12)</sub> | (1,3,2) |
| 2595<sub>(1,2,5,6,9,10)</sub> | (3,1,2) |
| 2956<sub>(1,4,5,8,9,10)</sub> | (−3,1,2) |
| 3015<sub>(1,4,7,8,10,11)</sub> | (1,−3,2) |
| 3183<sub>(2,3,4,5,7,12)</sub> | (−3,−1,2) |
| 3337<sub>(2,3,6,9,10,11)</sub> | (−1,−3,2) |
| 3763<sub>(3,5,6,7,8,12)</sub> | (3,−1,2) |
| 3853<sub>(3,6,8,9,11,12)</sub> | (−1,3,2) |
| 3993<sub>(4,7,8,9,10,13)</sub> | (1,−2,3) |
| 4073<sub>(6,7,8,9,12,13)</sub> | (−1,2,3) |

</details>

#### Group T31\* ‡

\* The systems have four to six equations in three unknowns. ‡ The complete solution set requires more than three equations, even up to the permitted transformations.

**Representative** $379_{(1,2,3,5)}$

```math
F(\{1,2,3,5\})=\{(1,-1,1),\ (-1,1,1),\ (-1,1,-1),\ (1,-1,-1)\}.
```

<details>
<summary>Show 89 members and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 385<sub>(1,2,3,11)</sub> | (1,2,3) |
| 402<sub>(1,2,5,11)</sub> | (1,2,3) |
| 447<sub>(1,3,5,11)</sub> | (1,2,3) |
| 449<sub>(1,3,5,13)</sub> | (1,2,3) |
| 476<sub>(1,3,11,13)</sub> | (1,2,3) |
| 479<sub>(1,4,5,7)</sub> | (1,3,2) |
| 485<sub>(1,4,5,13)</sub> | (1,3,2) |
| 498<sub>(1,4,7,13)</sub> | (1,3,2) |
| 524<sub>(1,5,7,11)</sub> | (1,3,2) |
| 526<sub>(1,5,7,13)</sub> | (1,3,2) |
| 533<sub>(1,5,9,11)</sub> | (3,1,2) |
| 535<sub>(1,5,9,13)</sub> | (3,1,2) |
| 576<sub>(1,7,11,13)</sub> | (1,3,2) |
| 588<sub>(1,9,10,11)</sub> | (3,1,2) |
| 590<sub>(1,9,10,13)</sub> | (3,1,2) |
| 592<sub>(1,9,11,13)</sub> | (3,1,2) |
| 595<sub>(1,10,11,13)</sub> | (3,1,2) |
| 612<sub>(2,3,5,11)</sub> | (1,2,3) |
| 705<sub>(2,5,11,13)</sub> | (1,2,3) |
| 801<sub>(3,5,6,9)</sub> | (−1,3,2) |
| 805<sub>(3,5,6,13)</sub> | (−1,3,2) |
| 809<sub>(3,5,7,11)</sub> | (3,−1,2) |
| 811<sub>(3,5,7,13)</sub> | (3,−1,2) |
| 818<sub>(3,5,9,11)</sub> | (−1,3,2) |
| 820<sub>(3,5,9,13)</sub> | (−1,3,2) |
| 841<sub>(3,6,9,13)</sub> | (−1,3,2) |
| 860<sub>(3,7,11,12)</sub> | (3,−1,2) |
| 861<sub>(3,7,11,13)</sub> | (3,−1,2) |
| 862<sub>(3,7,12,13)</sub> | (3,−1,2) |
| 877<sub>(3,9,11,13)</sub> | (−1,3,2) |
| 882<sub>(3,11,12,13)</sub> | (3,−1,2) |
| 895<sub>(4,5,7,13)</sub> | (1,3,2) |
| 909<sub>(4,5,11,13)</sub> | (1,3,2) |
| 981<sub>(5,6,9,13)</sub> | (−1,3,2) |
| 986<sub>(5,6,11,13)</sub> | (−1,3,2) |
| 988<sub>(5,7,8,9)</sub> | (−1,2,3) |
| 990<sub>(5,7,8,11)</sub> | (−1,2,3) |
| 994<sub>(5,7,9,11)</sub> | (−1,2,3) |
| 996<sub>(5,7,9,13)</sub> | (−1,2,3) |
| 1004<sub>(5,8,9,11)</sub> | (−1,2,3) |
| 1011<sub>(5,8,11,13)</sub> | (−1,2,3) |
| 1020<sub>(5,10,11,13)</sub> | (3,1,2) |
| 1022<sub>(5,11,12,13)</sub> | (3,−1,2) |
| 1059<sub>(7,8,9,11)</sub> | (−1,2,3) |
| 1072<sub>(7,9,11,13)</sub> | (−1,2,3) |
| 1077<sub>(7,11,12,13)</sub> | (3,−1,2) |
| 1089<sub>(9,10,11,13)</sub> | (3,1,2) |
| 1107<sub>(1,2,3,5,11)</sub> | (1,2,3) |
| 1109<sub>(1,2,3,5,13)</sub> | (1,2,3) |
| 1136<sub>(1,2,3,11,13)</sub> | (1,2,3) |
| 1200<sub>(1,2,5,11,13)</sub> | (1,2,3) |
| 1320<sub>(1,3,5,11,13)</sub> | (1,2,3) |
| 1388<sub>(1,4,5,7,11)</sub> | (1,3,2) |
| 1390<sub>(1,4,5,7,13)</sub> | (1,3,2) |
| 1404<sub>(1,4,5,11,13)</sub> | (1,3,2) |
| 1440<sub>(1,4,7,11,13)</sub> | (1,3,2) |
| 1496<sub>(1,5,7,11,13)</sub> | (1,3,2) |
| 1508<sub>(1,5,9,10,11)</sub> | (3,1,2) |
| 1510<sub>(1,5,9,10,13)</sub> | (3,1,2) |
| 1512<sub>(1,5,9,11,13)</sub> | (3,1,2) |
| 1515<sub>(1,5,10,11,13)</sub> | (3,1,2) |
| 1584<sub>(1,9,10,11,13)</sub> | (3,1,2) |
| 1650<sub>(2,3,5,11,13)</sub> | (1,2,3) |
| 2014<sub>(3,5,6,9,11)</sub> | (−1,3,2) |
| 2016<sub>(3,5,6,9,13)</sub> | (−1,3,2) |
| 2021<sub>(3,5,6,11,13)</sub> | (−1,3,2) |
| 2035<sub>(3,5,7,11,12)</sub> | (3,−1,2) |
| 2036<sub>(3,5,7,11,13)</sub> | (3,−1,2) |
| 2037<sub>(3,5,7,12,13)</sub> | (3,−1,2) |
| 2052<sub>(3,5,9,11,13)</sub> | (−1,3,2) |
| 2057<sub>(3,5,11,12,13)</sub> | (3,−1,2) |
| 2087<sub>(3,6,9,11,13)</sub> | (−1,3,2) |
| 2112<sub>(3,7,11,12,13)</sub> | (3,−1,2) |
| 2162<sub>(4,5,7,11,13)</sub> | (1,3,2) |
| 2283<sub>(5,6,9,11,13)</sub> | (−1,3,2) |
| 2290<sub>(5,7,8,9,11)</sub> | (−1,2,3) |
| 2292<sub>(5,7,8,9,13)</sub> | (−1,2,3) |
| 2297<sub>(5,7,8,11,13)</sub> | (−1,2,3) |
| 2303<sub>(5,7,9,11,13)</sub> | (−1,2,3) |
| 2308<sub>(5,7,11,12,13)</sub> | (3,−1,2) |
| 2313<sub>(5,8,9,11,13)</sub> | (−1,2,3) |
| 2320<sub>(5,9,10,11,13)</sub> | (3,1,2) |
| 2363<sub>(7,8,9,11,13)</sub> | (−1,2,3) |
| 2442<sub>(1,2,3,5,11,13)</sub> | (1,2,3) |
| 2954<sub>(1,4,5,7,11,13)</sub> | (1,3,2) |
| 3112<sub>(1,5,9,10,11,13)</sub> | (3,1,2) |
| 3789<sub>(3,5,6,9,11,13)</sub> | (−1,3,2) |
| 3814<sub>(3,5,7,11,12,13)</sub> | (3,−1,2) |
| 4051<sub>(5,7,8,9,11,13)</sub> | (−1,2,3) |

</details>

#### Group T32\* ‡

\* The systems have four to five equations in three unknowns. ‡ The complete solution set requires more than three equations, even up to the permitted transformations.

**Representative** $381_{(1,2,3,7)}$

```math
F(\{1,2,3,7\})=\{(-1/2,1/2,1),\ (-1,1,1),\ (1/2,-1/2,-1),\ (1,-1,-1)\}.
```

<details>
<summary>Show 35 members and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 383<sub>(1,2,3,9)</sub> | (−1,−2,3) |
| 435<sub>(1,3,4,7)</sub> | (1,3,2) |
| 443<sub>(1,3,5,7)</sub> | (−3,−1,2) |
| 445<sub>(1,3,5,9)</sub> | (3,1,2) |
| 452<sub>(1,3,6,9)</sub> | (−1,−3,2) |
| 460<sub>(1,3,7,11)</sub> | (1,3,2) |
| 461<sub>(1,3,7,12)</sub> | (−3,−1,2) |
| 462<sub>(1,3,7,13)</sub> | (1,2,3) |
| 468<sub>(1,3,9,10)</sub> | (3,1,2) |
| 469<sub>(1,3,9,11)</sub> | (−1,−3,2) |
| 471<sub>(1,3,9,13)</sub> | (−1,−2,3) |
| 494<sub>(1,4,7,9)</sub> | (1,−3,2) |
| 522<sub>(1,5,7,9)</sub> | (−3,1,2) |
| 563<sub>(1,7,8,9)</sub> | (1,−2,3) |
| 568<sub>(1,7,9,10)</sub> | (−3,1,2) |
| 569<sub>(1,7,9,11)</sub> | (1,−3,2) |
| 571<sub>(1,7,9,13)</sub> | (1,−2,3) |
| 807<sub>(3,5,7,9)</sub> | (3,−1,2) |
| 828<sub>(3,6,7,9)</sub> | (−1,3,2) |
| 848<sub>(3,7,8,9)</sub> | (−1,2,3) |
| 854<sub>(3,7,9,11)</sub> | (−1,3,2) |
| 855<sub>(3,7,9,12)</sub> | (3,−1,2) |
| 856<sub>(3,7,9,13)</sub> | (−1,2,3) |
| 1122<sub>(1,2,3,7,13)</sub> | (1,2,3) |
| 1131<sub>(1,2,3,9,13)</sub> | (−1,−2,3) |
| 1276<sub>(1,3,4,7,11)</sub> | (1,3,2) |
| 1305<sub>(1,3,5,7,12)</sub> | (−3,−1,2) |
| 1312<sub>(1,3,5,9,10)</sub> | (3,1,2) |
| 1334<sub>(1,3,6,9,11)</sub> | (−1,−3,2) |
| 1433<sub>(1,4,7,9,11)</sub> | (1,−3,2) |
| 1488<sub>(1,5,7,9,10)</sub> | (−3,1,2) |
| 1556<sub>(1,7,8,9,13)</sub> | (1,−2,3) |
| 2030<sub>(3,5,7,9,12)</sub> | (3,−1,2) |
| 2064<sub>(3,6,7,9,11)</sub> | (−1,3,2) |
| 2096<sub>(3,7,8,9,13)</sub> | (−1,2,3) |

</details>

#### Group T33\* ‡

\* The systems have four to five equations in three unknowns. ‡ The complete solution set requires more than three equations, even up to the permitted transformations.

**Representative** $382_{(1,2,3,8)}$

```math
F(\{1,2,3,8\})=\{(1/2,-1/2,1),\ (-1/2,1/2,1),\ (-1/2,1/2,-1),\ (1/2,-1/2,-1)\}.
```

<details>
<summary>Show 17 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 467<sub>(1,3,8,13)</sub> | (1,2,3) |
| 486<sub>(1,4,6,7)</sub> | (1,3,2) |
| 534<sub>(1,5,9,12)</sub> | (3,1,2) |
| 545<sub>(1,6,7,11)</sub> | (1,3,2) |
| 589<sub>(1,9,10,12)</sub> | (3,1,2) |
| 728<sub>(2,7,8,9)</sub> | (−1,2,3) |
| 736<sub>(2,7,9,13)</sub> | (−1,2,3) |
| 773<sub>(3,4,6,9)</sub> | (−1,3,2) |
| 790<sub>(3,4,9,11)</sub> | (−1,3,2) |
| 808<sub>(3,5,7,10)</sub> | (3,−1,2) |
| 858<sub>(3,7,10,12)</sub> | (3,−1,2) |
| 1127<sub>(1,2,3,8,13)</sub> | (1,2,3) |
| 1409<sub>(1,4,6,7,11)</sub> | (1,3,2) |
| 1509<sub>(1,5,9,10,12)</sub> | (3,1,2) |
| 1886<sub>(2,7,8,9,13)</sub> | (−1,2,3) |
| 1958<sub>(3,4,6,9,11)</sub> | (−1,3,2) |
| 2033<sub>(3,5,7,10,12)</sub> | (3,−1,2) |

</details>

#### Group T34\* ‡

\* The systems have four to nine equations in three unknowns. ‡ The complete solution set requires more than three equations, even up to the permitted transformations.

**Representative** $388_{(1,2,4,5)}$

```math
F(\{1,2,4,5\})=\{(-1,1,1),\ (1,-1,-1)\}.
```

<details>
<summary>Show 867 members and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 398<sub>(1,2,5,7)</sub> | (1,2,3) |
| 403<sub>(1,2,5,12)</sub> | (1,2,3) |
| 409<sub>(1,2,6,11)</sub> | (−1,−2,3) |
| 424<sub>(1,2,9,11)</sub> | (−1,−2,3) |
| 427<sub>(1,2,10,11)</sub> | (−1,−2,3) |
| 433<sub>(1,3,4,5)</sub> | (1,2,3) |
| 442<sub>(1,3,5,6)</sub> | (−1,−2,3) |
| 472<sub>(1,3,10,11)</sub> | (−1,−2,3) |
| 475<sub>(1,3,11,12)</sub> | (1,2,3) |
| 484<sub>(1,4,5,12)</sub> | (1,2,3) |
| 503<sub>(1,4,8,13)</sub> | (1,−2,3) |
| 507<sub>(1,4,9,13)</sub> | (1,−2,3) |
| 510<sub>(1,4,10,13)</sub> | (1,−2,3) |
| 518<sub>(1,5,6,11)</sub> | (−1,−2,3) |
| 521<sub>(1,5,7,8)</sub> | (1,−2,3) |
| 531<sub>(1,5,8,13)</sub> | (1,−2,3) |
| 539<sub>(1,5,11,12)</sub> | (1,2,3) |
| 541<sub>(1,5,12,13)</sub> | (1,2,3) |
| 556<sub>(1,6,9,13)</sub> | (−1,−2,3) |
| 557<sub>(1,6,10,11)</sub> | (−1,−2,3) |
| 561<sub>(1,6,11,13)</sub> | (−1,−2,3) |
| 574<sub>(1,7,10,13)</sub> | (1,−2,3) |
| 577<sub>(1,7,12,13)</sub> | (1,2,3) |
| 579<sub>(1,8,9,11)</sub> | (1,−2,3) |
| 584<sub>(1,8,10,13)</sub> | (1,−2,3) |
| 586<sub>(1,8,11,13)</sub> | (1,−2,3) |
| 604<sub>(2,3,4,11)</sub> | (1,2,3) |
| 607<sub>(2,3,5,6)</sub> | (−1,−2,3) |
| 610<sub>(2,3,5,9)</sub> | (−1,−2,3) |
| 611<sub>(2,3,5,10)</sub> | (−1,−2,3) |
| 625<sub>(2,3,7,11)</sub> | (1,2,3) |
| 640<sub>(2,3,11,12)</sub> | (1,2,3) |
| 663<sub>(2,4,7,13)</sub> | (1,2,3) |
| 691<sub>(2,5,7,13)</sub> | (1,2,3) |
| 700<sub>(2,5,9,13)</sub> | (−1,−2,3) |
| 721<sub>(2,6,9,13)</sub> | (−1,−2,3) |
| 741<sub>(2,7,11,13)</sub> | (1,2,3) |
| 742<sub>(2,7,12,13)</sub> | (1,2,3) |
| 755<sub>(2,9,10,13)</sub> | (−1,−2,3) |
| 757<sub>(2,9,11,13)</sub> | (−1,−2,3) |
| 768<sub>(3,4,5,11)</sub> | (1,2,3) |
| 783<sub>(3,4,7,13)</sub> | (1,2,3) |
| 796<sub>(3,4,11,12)</sub> | (1,2,3) |
| 797<sub>(3,4,11,13)</sub> | (1,2,3) |
| 802<sub>(3,5,6,10)</sub> | (−1,−2,3) |
| 812<sub>(3,5,8,9)</sub> | (−1,2,3) |
| 816<sub>(3,5,8,13)</sub> | (−1,2,3) |
| 821<sub>(3,5,10,11)</sub> | (−1,−2,3) |
| 823<sub>(3,5,10,13)</sub> | (−1,−2,3) |
| 832<sub>(3,6,7,13)</sub> | (−1,2,3) |
| 837<sub>(3,6,8,13)</sub> | (−1,2,3) |
| 847<sub>(3,6,12,13)</sub> | (−1,2,3) |
| 850<sub>(3,7,8,11)</sub> | (−1,2,3) |
| 871<sub>(3,8,11,13)</sub> | (−1,2,3) |
| 872<sub>(3,8,12,13)</sub> | (−1,2,3) |
| 875<sub>(3,9,10,13)</sub> | (−1,−2,3) |
| 878<sub>(3,9,12,13)</sub> | (−1,2,3) |
| 890<sub>(4,5,7,8)</sub> | (1,−2,3) |
| 891<sub>(4,5,7,9)</sub> | (1,−2,3) |
| 892<sub>(4,5,7,10)</sub> | (1,−2,3) |
| 902<sub>(4,5,9,11)</sub> | (1,−2,3) |
| 946<sub>(4,7,12,13)</sub> | (1,2,3) |
| 948<sub>(4,8,9,11)</sub> | (1,−2,3) |
| 957<sub>(4,9,10,11)</sub> | (1,−2,3) |
| 961<sub>(4,9,11,13)</sub> | (1,−2,3) |
| 968<sub>(5,6,7,9)</sub> | (−1,2,3) |
| 970<sub>(5,6,7,11)</sub> | (−1,2,3) |
| 973<sub>(5,6,8,9)</sub> | (−1,2,3) |
| 980<sub>(5,6,9,12)</sub> | (−1,2,3) |
| 989<sub>(5,7,8,10)</sub> | (1,−2,3) |
| 997<sub>(5,7,10,11)</sub> | (1,−2,3) |
| 999<sub>(5,7,10,13)</sub> | (1,−2,3) |
| 1005<sub>(5,8,9,12)</sub> | (−1,2,3) |
| 1016<sub>(5,9,11,12)</sub> | (−1,2,3) |
| 1018<sub>(5,9,12,13)</sub> | (−1,2,3) |
| 1025<sub>(6,7,8,11)</sub> | (−1,2,3) |
| 1035<sub>(6,7,11,12)</sub> | (−1,2,3) |
| 1036<sub>(6,7,11,13)</sub> | (−1,2,3) |
| 1050<sub>(6,9,10,13)</sub> | (−1,−2,3) |
| 1065<sub>(7,8,11,12)</sub> | (−1,2,3) |
| 1068<sub>(7,9,10,11)</sub> | (1,−2,3) |
| 1071<sub>(7,9,11,12)</sub> | (−1,2,3) |
| 1078<sub>(8,9,10,11)</sub> | (1,−2,3) |
| 1093<sub>(1,2,3,4,5)</sub> | (1,2,3) |
| 1095<sub>(1,2,3,4,7)</sub> | (1,2,3) |
| 1099<sub>(1,2,3,4,11)</sub> | (1,2,3) |
| 1102<sub>(1,2,3,5,6)</sub> | (−1,−2,3) |
| 1103<sub>(1,2,3,5,7)</sub> | (1,2,3) |
| 1105<sub>(1,2,3,5,9)</sub> | (−1,−2,3) |
| 1106<sub>(1,2,3,5,10)</sub> | (−1,−2,3) |
| 1108<sub>(1,2,3,5,12)</sub> | (1,2,3) |
| 1112<sub>(1,2,3,6,9)</sub> | (−1,−2,3) |
| 1114<sub>(1,2,3,6,11)</sub> | (−1,−2,3) |
| 1120<sub>(1,2,3,7,11)</sub> | (1,2,3) |
| 1121<sub>(1,2,3,7,12)</sub> | (1,2,3) |
| 1128<sub>(1,2,3,9,10)</sub> | (−1,−2,3) |
| 1129<sub>(1,2,3,9,11)</sub> | (−1,−2,3) |
| 1132<sub>(1,2,3,10,11)</sub> | (−1,−2,3) |
| 1135<sub>(1,2,3,11,12)</sub> | (1,2,3) |
| 1139<sub>(1,2,4,5,7)</sub> | (1,2,3) |
| 1143<sub>(1,2,4,5,11)</sub> | (1,2,3) |
| 1144<sub>(1,2,4,5,12)</sub> | (1,2,3) |
| 1145<sub>(1,2,4,5,13)</sub> | (1,2,3) |
| 1158<sub>(1,2,4,7,13)</sub> | (1,2,3) |
| 1178<sub>(1,2,5,6,11)</sub> | (−1,−2,3) |
| 1184<sub>(1,2,5,7,11)</sub> | (1,2,3) |
| 1185<sub>(1,2,5,7,12)</sub> | (1,2,3) |
| 1186<sub>(1,2,5,7,13)</sub> | (1,2,3) |
| 1193<sub>(1,2,5,9,11)</sub> | (−1,−2,3) |
| 1195<sub>(1,2,5,9,13)</sub> | (−1,−2,3) |
| 1196<sub>(1,2,5,10,11)</sub> | (−1,−2,3) |
| 1199<sub>(1,2,5,11,12)</sub> | (1,2,3) |
| 1201<sub>(1,2,5,12,13)</sub> | (1,2,3) |
| 1214<sub>(1,2,6,9,11)</sub> | (−1,−2,3) |
| 1216<sub>(1,2,6,9,13)</sub> | (−1,−2,3) |
| 1217<sub>(1,2,6,10,11)</sub> | (−1,−2,3) |
| 1221<sub>(1,2,6,11,13)</sub> | (−1,−2,3) |
| 1236<sub>(1,2,7,11,13)</sub> | (1,2,3) |
| 1237<sub>(1,2,7,12,13)</sub> | (1,2,3) |
| 1248<sub>(1,2,9,10,11)</sub> | (−1,−2,3) |
| 1250<sub>(1,2,9,10,13)</sub> | (−1,−2,3) |
| 1252<sub>(1,2,9,11,13)</sub> | (−1,−2,3) |
| 1255<sub>(1,2,10,11,13)</sub> | (−1,−2,3) |
| 1259<sub>(1,3,4,5,7)</sub> | (1,2,3) |
| 1263<sub>(1,3,4,5,11)</sub> | (1,2,3) |
| 1264<sub>(1,3,4,5,12)</sub> | (1,2,3) |
| 1265<sub>(1,3,4,5,13)</sub> | (1,2,3) |
| 1277<sub>(1,3,4,7,12)</sub> | (1,2,3) |
| 1278<sub>(1,3,4,7,13)</sub> | (1,2,3) |
| 1291<sub>(1,3,4,11,12)</sub> | (1,2,3) |
| 1292<sub>(1,3,4,11,13)</sub> | (1,2,3) |
| 1296<sub>(1,3,5,6,9)</sub> | (−1,−2,3) |
| 1297<sub>(1,3,5,6,10)</sub> | (−1,−2,3) |
| 1298<sub>(1,3,5,6,11)</sub> | (−1,−2,3) |
| 1300<sub>(1,3,5,6,13)</sub> | (−1,−2,3) |
| 1304<sub>(1,3,5,7,11)</sub> | (1,2,3) |
| 1306<sub>(1,3,5,7,13)</sub> | (1,2,3) |
| 1313<sub>(1,3,5,9,11)</sub> | (−1,−2,3) |
| 1315<sub>(1,3,5,9,13)</sub> | (−1,−2,3) |
| 1316<sub>(1,3,5,10,11)</sub> | (−1,−2,3) |
| 1318<sub>(1,3,5,10,13)</sub> | (−1,−2,3) |
| 1319<sub>(1,3,5,11,12)</sub> | (1,2,3) |
| 1321<sub>(1,3,5,12,13)</sub> | (1,2,3) |
| 1333<sub>(1,3,6,9,10)</sub> | (−1,−2,3) |
| 1336<sub>(1,3,6,9,13)</sub> | (−1,−2,3) |
| 1337<sub>(1,3,6,10,11)</sub> | (−1,−2,3) |
| 1341<sub>(1,3,6,11,13)</sub> | (−1,−2,3) |
| 1355<sub>(1,3,7,11,12)</sub> | (1,2,3) |
| 1356<sub>(1,3,7,11,13)</sub> | (1,2,3) |
| 1357<sub>(1,3,7,12,13)</sub> | (1,2,3) |
| 1368<sub>(1,3,9,10,11)</sub> | (−1,−2,3) |
| 1370<sub>(1,3,9,10,13)</sub> | (−1,−2,3) |
| 1372<sub>(1,3,9,11,13)</sub> | (−1,−2,3) |
| 1375<sub>(1,3,10,11,13)</sub> | (−1,−2,3) |
| 1377<sub>(1,3,11,12,13)</sub> | (1,2,3) |
| 1385<sub>(1,4,5,7,8)</sub> | (1,−2,3) |
| 1386<sub>(1,4,5,7,9)</sub> | (1,−2,3) |
| 1387<sub>(1,4,5,7,10)</sub> | (1,−2,3) |
| 1389<sub>(1,4,5,7,12)</sub> | (1,2,3) |
| 1395<sub>(1,4,5,8,13)</sub> | (1,−2,3) |
| 1397<sub>(1,4,5,9,11)</sub> | (1,−2,3) |
| 1399<sub>(1,4,5,9,13)</sub> | (1,−2,3) |
| 1402<sub>(1,4,5,10,13)</sub> | (1,−2,3) |
| 1403<sub>(1,4,5,11,12)</sub> | (1,2,3) |
| 1405<sub>(1,4,5,12,13)</sub> | (1,2,3) |
| 1427<sub>(1,4,7,8,9)</sub> | (1,−2,3) |
| 1431<sub>(1,4,7,8,13)</sub> | (1,−2,3) |
| 1432<sub>(1,4,7,9,10)</sub> | (1,−2,3) |
| 1435<sub>(1,4,7,9,13)</sub> | (1,−2,3) |
| 1438<sub>(1,4,7,10,13)</sub> | (1,−2,3) |
| 1441<sub>(1,4,7,12,13)</sub> | (1,2,3) |
| 1443<sub>(1,4,8,9,11)</sub> | (1,−2,3) |
| 1445<sub>(1,4,8,9,13)</sub> | (1,−2,3) |
| 1448<sub>(1,4,8,10,13)</sub> | (1,−2,3) |
| 1450<sub>(1,4,8,11,13)</sub> | (1,−2,3) |
| 1452<sub>(1,4,9,10,11)</sub> | (1,−2,3) |
| 1454<sub>(1,4,9,10,13)</sub> | (1,−2,3) |
| 1456<sub>(1,4,9,11,13)</sub> | (1,−2,3) |
| 1459<sub>(1,4,10,11,13)</sub> | (1,−2,3) |
| 1474<sub>(1,5,6,9,11)</sub> | (−1,−2,3) |
| 1476<sub>(1,5,6,9,13)</sub> | (−1,−2,3) |
| 1477<sub>(1,5,6,10,11)</sub> | (−1,−2,3) |
| 1481<sub>(1,5,6,11,13)</sub> | (−1,−2,3) |
| 1483<sub>(1,5,7,8,9)</sub> | (1,−2,3) |
| 1484<sub>(1,5,7,8,10)</sub> | (1,−2,3) |
| 1485<sub>(1,5,7,8,11)</sub> | (1,−2,3) |
| 1487<sub>(1,5,7,8,13)</sub> | (1,−2,3) |
| 1489<sub>(1,5,7,9,11)</sub> | (1,−2,3) |
| 1491<sub>(1,5,7,9,13)</sub> | (1,−2,3) |
| 1492<sub>(1,5,7,10,11)</sub> | (1,−2,3) |
| 1494<sub>(1,5,7,10,13)</sub> | (1,−2,3) |
| 1495<sub>(1,5,7,11,12)</sub> | (1,2,3) |
| 1497<sub>(1,5,7,12,13)</sub> | (1,2,3) |
| 1499<sub>(1,5,8,9,11)</sub> | (1,−2,3) |
| 1501<sub>(1,5,8,9,13)</sub> | (1,−2,3) |
| 1504<sub>(1,5,8,10,13)</sub> | (1,−2,3) |
| 1506<sub>(1,5,8,11,13)</sub> | (1,−2,3) |
| 1517<sub>(1,5,11,12,13)</sub> | (1,2,3) |
| 1543<sub>(1,6,9,10,11)</sub> | (−1,−2,3) |
| 1545<sub>(1,6,9,10,13)</sub> | (−1,−2,3) |
| 1547<sub>(1,6,9,11,13)</sub> | (−1,−2,3) |
| 1550<sub>(1,6,10,11,13)</sub> | (−1,−2,3) |
| 1553<sub>(1,7,8,9,10)</sub> | (1,−2,3) |
| 1554<sub>(1,7,8,9,11)</sub> | (1,−2,3) |
| 1559<sub>(1,7,8,10,13)</sub> | (1,−2,3) |
| 1561<sub>(1,7,8,11,13)</sub> | (1,−2,3) |
| 1563<sub>(1,7,9,10,11)</sub> | (1,−2,3) |
| 1565<sub>(1,7,9,10,13)</sub> | (1,−2,3) |
| 1567<sub>(1,7,9,11,13)</sub> | (1,−2,3) |
| 1570<sub>(1,7,10,11,13)</sub> | (1,−2,3) |
| 1572<sub>(1,7,11,12,13)</sub> | (1,2,3) |
| 1573<sub>(1,8,9,10,11)</sub> | (1,−2,3) |
| 1575<sub>(1,8,9,10,13)</sub> | (1,−2,3) |
| 1577<sub>(1,8,9,11,13)</sub> | (1,−2,3) |
| 1580<sub>(1,8,10,11,13)</sub> | (1,−2,3) |
| 1593<sub>(2,3,4,5,11)</sub> | (1,2,3) |
| 1606<sub>(2,3,4,7,11)</sub> | (1,2,3) |
| 1608<sub>(2,3,4,7,13)</sub> | (1,2,3) |
| 1621<sub>(2,3,4,11,12)</sub> | (1,2,3) |
| 1622<sub>(2,3,4,11,13)</sub> | (1,2,3) |
| 1626<sub>(2,3,5,6,9)</sub> | (−1,−2,3) |
| 1627<sub>(2,3,5,6,10)</sub> | (−1,−2,3) |
| 1628<sub>(2,3,5,6,11)</sub> | (−1,−2,3) |
| 1630<sub>(2,3,5,6,13)</sub> | (−1,−2,3) |
| 1634<sub>(2,3,5,7,11)</sub> | (1,2,3) |
| 1636<sub>(2,3,5,7,13)</sub> | (1,2,3) |
| 1642<sub>(2,3,5,9,10)</sub> | (−1,−2,3) |
| 1643<sub>(2,3,5,9,11)</sub> | (−1,−2,3) |
| 1645<sub>(2,3,5,9,13)</sub> | (−1,−2,3) |
| 1646<sub>(2,3,5,10,11)</sub> | (−1,−2,3) |
| 1648<sub>(2,3,5,10,13)</sub> | (−1,−2,3) |
| 1649<sub>(2,3,5,11,12)</sub> | (1,2,3) |
| 1666<sub>(2,3,6,9,13)</sub> | (−1,−2,3) |
| 1685<sub>(2,3,7,11,12)</sub> | (1,2,3) |
| 1686<sub>(2,3,7,11,13)</sub> | (1,2,3) |
| 1687<sub>(2,3,7,12,13)</sub> | (1,2,3) |
| 1700<sub>(2,3,9,10,13)</sub> | (−1,−2,3) |
| 1702<sub>(2,3,9,11,13)</sub> | (−1,−2,3) |
| 1707<sub>(2,3,11,12,13)</sub> | (1,2,3) |
| 1720<sub>(2,4,5,7,13)</sub> | (1,2,3) |
| 1734<sub>(2,4,5,11,13)</sub> | (1,2,3) |
| 1770<sub>(2,4,7,11,13)</sub> | (1,2,3) |
| 1771<sub>(2,4,7,12,13)</sub> | (1,2,3) |
| 1806<sub>(2,5,6,9,13)</sub> | (−1,−2,3) |
| 1811<sub>(2,5,6,11,13)</sub> | (−1,−2,3) |
| 1826<sub>(2,5,7,11,13)</sub> | (1,2,3) |
| 1827<sub>(2,5,7,12,13)</sub> | (1,2,3) |
| 1840<sub>(2,5,9,10,13)</sub> | (−1,−2,3) |
| 1842<sub>(2,5,9,11,13)</sub> | (−1,−2,3) |
| 1845<sub>(2,5,10,11,13)</sub> | (−1,−2,3) |
| 1847<sub>(2,5,11,12,13)</sub> | (1,2,3) |
| 1875<sub>(2,6,9,10,13)</sub> | (−1,−2,3) |
| 1877<sub>(2,6,9,11,13)</sub> | (−1,−2,3) |
| 1902<sub>(2,7,11,12,13)</sub> | (1,2,3) |
| 1914<sub>(2,9,10,11,13)</sub> | (−1,−2,3) |
| 1928<sub>(3,4,5,7,11)</sub> | (1,2,3) |
| 1930<sub>(3,4,5,7,13)</sub> | (1,2,3) |
| 1943<sub>(3,4,5,11,12)</sub> | (1,2,3) |
| 1944<sub>(3,4,5,11,13)</sub> | (1,2,3) |
| 1979<sub>(3,4,7,11,12)</sub> | (1,2,3) |
| 1980<sub>(3,4,7,11,13)</sub> | (1,2,3) |
| 1981<sub>(3,4,7,12,13)</sub> | (1,2,3) |
| 2001<sub>(3,4,11,12,13)</sub> | (1,2,3) |
| 2003<sub>(3,5,6,7,9)</sub> | (−1,2,3) |
| 2005<sub>(3,5,6,7,11)</sub> | (−1,2,3) |
| 2007<sub>(3,5,6,7,13)</sub> | (−1,2,3) |
| 2008<sub>(3,5,6,8,9)</sub> | (−1,2,3) |
| 2012<sub>(3,5,6,8,13)</sub> | (−1,2,3) |
| 2013<sub>(3,5,6,9,10)</sub> | (−1,−2,3) |
| 2015<sub>(3,5,6,9,12)</sub> | (−1,2,3) |
| 2017<sub>(3,5,6,10,11)</sub> | (−1,−2,3) |
| 2019<sub>(3,5,6,10,13)</sub> | (−1,−2,3) |
| 2022<sub>(3,5,6,12,13)</sub> | (−1,2,3) |
| 2023<sub>(3,5,7,8,9)</sub> | (−1,2,3) |
| 2025<sub>(3,5,7,8,11)</sub> | (−1,2,3) |
| 2027<sub>(3,5,7,8,13)</sub> | (−1,2,3) |
| 2029<sub>(3,5,7,9,11)</sub> | (−1,2,3) |
| 2031<sub>(3,5,7,9,13)</sub> | (−1,2,3) |
| 2039<sub>(3,5,8,9,11)</sub> | (−1,2,3) |
| 2040<sub>(3,5,8,9,12)</sub> | (−1,2,3) |
| 2041<sub>(3,5,8,9,13)</sub> | (−1,2,3) |
| 2046<sub>(3,5,8,11,13)</sub> | (−1,2,3) |
| 2047<sub>(3,5,8,12,13)</sub> | (−1,2,3) |
| 2048<sub>(3,5,9,10,11)</sub> | (−1,−2,3) |
| 2050<sub>(3,5,9,10,13)</sub> | (−1,−2,3) |
| 2051<sub>(3,5,9,11,12)</sub> | (−1,2,3) |
| 2053<sub>(3,5,9,12,13)</sub> | (−1,2,3) |
| 2055<sub>(3,5,10,11,13)</sub> | (−1,−2,3) |
| 2058<sub>(3,6,7,8,9)</sub> | (−1,2,3) |
| 2060<sub>(3,6,7,8,11)</sub> | (−1,2,3) |
| 2062<sub>(3,6,7,8,13)</sub> | (−1,2,3) |
| 2065<sub>(3,6,7,9,12)</sub> | (−1,2,3) |
| 2066<sub>(3,6,7,9,13)</sub> | (−1,2,3) |
| 2070<sub>(3,6,7,11,12)</sub> | (−1,2,3) |
| 2071<sub>(3,6,7,11,13)</sub> | (−1,2,3) |
| 2072<sub>(3,6,7,12,13)</sub> | (−1,2,3) |
| 2076<sub>(3,6,8,9,13)</sub> | (−1,2,3) |
| 2081<sub>(3,6,8,11,13)</sub> | (−1,2,3) |
| 2082<sub>(3,6,8,12,13)</sub> | (−1,2,3) |
| 2085<sub>(3,6,9,10,13)</sub> | (−1,−2,3) |
| 2088<sub>(3,6,9,12,13)</sub> | (−1,2,3) |
| 2092<sub>(3,6,11,12,13)</sub> | (−1,2,3) |
| 2094<sub>(3,7,8,9,11)</sub> | (−1,2,3) |
| 2095<sub>(3,7,8,9,12)</sub> | (−1,2,3) |
| 2100<sub>(3,7,8,11,12)</sub> | (−1,2,3) |
| 2101<sub>(3,7,8,11,13)</sub> | (−1,2,3) |
| 2102<sub>(3,7,8,12,13)</sub> | (−1,2,3) |
| 2106<sub>(3,7,9,11,12)</sub> | (−1,2,3) |
| 2107<sub>(3,7,9,11,13)</sub> | (−1,2,3) |
| 2108<sub>(3,7,9,12,13)</sub> | (−1,2,3) |
| 2117<sub>(3,8,9,11,13)</sub> | (−1,2,3) |
| 2118<sub>(3,8,9,12,13)</sub> | (−1,2,3) |
| 2122<sub>(3,8,11,12,13)</sub> | (−1,2,3) |
| 2124<sub>(3,9,10,11,13)</sub> | (−1,−2,3) |
| 2126<sub>(3,9,11,12,13)</sub> | (−1,2,3) |
| 2149<sub>(4,5,7,8,9)</sub> | (1,−2,3) |
| 2150<sub>(4,5,7,8,10)</sub> | (1,−2,3) |
| 2151<sub>(4,5,7,8,11)</sub> | (1,−2,3) |
| 2153<sub>(4,5,7,8,13)</sub> | (1,−2,3) |
| 2154<sub>(4,5,7,9,10)</sub> | (1,−2,3) |
| 2155<sub>(4,5,7,9,11)</sub> | (1,−2,3) |
| 2157<sub>(4,5,7,9,13)</sub> | (1,−2,3) |
| 2158<sub>(4,5,7,10,11)</sub> | (1,−2,3) |
| 2160<sub>(4,5,7,10,13)</sub> | (1,−2,3) |
| 2163<sub>(4,5,7,12,13)</sub> | (1,2,3) |
| 2165<sub>(4,5,8,9,11)</sub> | (1,−2,3) |
| 2172<sub>(4,5,8,11,13)</sub> | (1,−2,3) |
| 2174<sub>(4,5,9,10,11)</sub> | (1,−2,3) |
| 2178<sub>(4,5,9,11,13)</sub> | (1,−2,3) |
| 2181<sub>(4,5,10,11,13)</sub> | (1,−2,3) |
| 2183<sub>(4,5,11,12,13)</sub> | (1,2,3) |
| 2220<sub>(4,7,8,9,11)</sub> | (1,−2,3) |
| 2229<sub>(4,7,9,10,11)</sub> | (1,−2,3) |
| 2233<sub>(4,7,9,11,13)</sub> | (1,−2,3) |
| 2238<sub>(4,7,11,12,13)</sub> | (1,2,3) |
| 2239<sub>(4,8,9,10,11)</sub> | (1,−2,3) |
| 2243<sub>(4,8,9,11,13)</sub> | (1,−2,3) |
| 2250<sub>(4,9,10,11,13)</sub> | (1,−2,3) |
| 2254<sub>(5,6,7,8,9)</sub> | (−1,2,3) |
| 2256<sub>(5,6,7,8,11)</sub> | (−1,2,3) |
| 2260<sub>(5,6,7,9,11)</sub> | (−1,2,3) |
| 2261<sub>(5,6,7,9,12)</sub> | (−1,2,3) |
| 2262<sub>(5,6,7,9,13)</sub> | (−1,2,3) |
| 2266<sub>(5,6,7,11,12)</sub> | (−1,2,3) |
| 2267<sub>(5,6,7,11,13)</sub> | (−1,2,3) |
| 2270<sub>(5,6,8,9,11)</sub> | (−1,2,3) |
| 2271<sub>(5,6,8,9,12)</sub> | (−1,2,3) |
| 2272<sub>(5,6,8,9,13)</sub> | (−1,2,3) |
| 2277<sub>(5,6,8,11,13)</sub> | (−1,2,3) |
| 2281<sub>(5,6,9,10,13)</sub> | (−1,−2,3) |
| 2282<sub>(5,6,9,11,12)</sub> | (−1,2,3) |
| 2284<sub>(5,6,9,12,13)</sub> | (−1,2,3) |
| 2286<sub>(5,6,10,11,13)</sub> | (−1,−2,3) |
| 2288<sub>(5,6,11,12,13)</sub> | (−1,2,3) |
| 2289<sub>(5,7,8,9,10)</sub> | (1,−2,3) |
| 2291<sub>(5,7,8,9,12)</sub> | (−1,2,3) |
| 2293<sub>(5,7,8,10,11)</sub> | (1,−2,3) |
| 2295<sub>(5,7,8,10,13)</sub> | (1,−2,3) |
| 2296<sub>(5,7,8,11,12)</sub> | (−1,2,3) |
| 2299<sub>(5,7,9,10,11)</sub> | (1,−2,3) |
| 2301<sub>(5,7,9,10,13)</sub> | (1,−2,3) |
| 2302<sub>(5,7,9,11,12)</sub> | (−1,2,3) |
| 2304<sub>(5,7,9,12,13)</sub> | (−1,2,3) |
| 2306<sub>(5,7,10,11,13)</sub> | (1,−2,3) |
| 2309<sub>(5,8,9,10,11)</sub> | (1,−2,3) |
| 2312<sub>(5,8,9,11,12)</sub> | (−1,2,3) |
| 2314<sub>(5,8,9,12,13)</sub> | (−1,2,3) |
| 2316<sub>(5,8,10,11,13)</sub> | (1,−2,3) |
| 2318<sub>(5,8,11,12,13)</sub> | (−1,2,3) |
| 2322<sub>(5,9,11,12,13)</sub> | (−1,2,3) |
| 2325<sub>(6,7,8,9,11)</sub> | (−1,2,3) |
| 2331<sub>(6,7,8,11,12)</sub> | (−1,2,3) |
| 2332<sub>(6,7,8,11,13)</sub> | (−1,2,3) |
| 2337<sub>(6,7,9,11,12)</sub> | (−1,2,3) |
| 2338<sub>(6,7,9,11,13)</sub> | (−1,2,3) |
| 2343<sub>(6,7,11,12,13)</sub> | (−1,2,3) |
| 2355<sub>(6,9,10,11,13)</sub> | (−1,−2,3) |
| 2359<sub>(7,8,9,10,11)</sub> | (1,−2,3) |
| 2362<sub>(7,8,9,11,12)</sub> | (−1,2,3) |
| 2368<sub>(7,8,11,12,13)</sub> | (−1,2,3) |
| 2370<sub>(7,9,10,11,13)</sub> | (1,−2,3) |
| 2372<sub>(7,9,11,12,13)</sub> | (−1,2,3) |
| 2375<sub>(8,9,10,11,13)</sub> | (1,−2,3) |
| 2381<sub>(1,2,3,4,5,7)</sub> | (1,2,3) |
| 2385<sub>(1,2,3,4,5,11)</sub> | (1,2,3) |
| 2386<sub>(1,2,3,4,5,12)</sub> | (1,2,3) |
| 2387<sub>(1,2,3,4,5,13)</sub> | (1,2,3) |
| 2398<sub>(1,2,3,4,7,11)</sub> | (1,2,3) |
| 2399<sub>(1,2,3,4,7,12)</sub> | (1,2,3) |
| 2400<sub>(1,2,3,4,7,13)</sub> | (1,2,3) |
| 2413<sub>(1,2,3,4,11,12)</sub> | (1,2,3) |
| 2414<sub>(1,2,3,4,11,13)</sub> | (1,2,3) |
| 2418<sub>(1,2,3,5,6,9)</sub> | (−1,−2,3) |
| 2419<sub>(1,2,3,5,6,10)</sub> | (−1,−2,3) |
| 2420<sub>(1,2,3,5,6,11)</sub> | (−1,−2,3) |
| 2422<sub>(1,2,3,5,6,13)</sub> | (−1,−2,3) |
| 2426<sub>(1,2,3,5,7,11)</sub> | (1,2,3) |
| 2427<sub>(1,2,3,5,7,12)</sub> | (1,2,3) |
| 2428<sub>(1,2,3,5,7,13)</sub> | (1,2,3) |
| 2434<sub>(1,2,3,5,9,10)</sub> | (−1,−2,3) |
| 2435<sub>(1,2,3,5,9,11)</sub> | (−1,−2,3) |
| 2437<sub>(1,2,3,5,9,13)</sub> | (−1,−2,3) |
| 2438<sub>(1,2,3,5,10,11)</sub> | (−1,−2,3) |
| 2440<sub>(1,2,3,5,10,13)</sub> | (−1,−2,3) |
| 2441<sub>(1,2,3,5,11,12)</sub> | (1,2,3) |
| 2443<sub>(1,2,3,5,12,13)</sub> | (1,2,3) |
| 2455<sub>(1,2,3,6,9,10)</sub> | (−1,−2,3) |
| 2456<sub>(1,2,3,6,9,11)</sub> | (−1,−2,3) |
| 2458<sub>(1,2,3,6,9,13)</sub> | (−1,−2,3) |
| 2459<sub>(1,2,3,6,10,11)</sub> | (−1,−2,3) |
| 2463<sub>(1,2,3,6,11,13)</sub> | (−1,−2,3) |
| 2477<sub>(1,2,3,7,11,12)</sub> | (1,2,3) |
| 2478<sub>(1,2,3,7,11,13)</sub> | (1,2,3) |
| 2479<sub>(1,2,3,7,12,13)</sub> | (1,2,3) |
| 2490<sub>(1,2,3,9,10,11)</sub> | (−1,−2,3) |
| 2492<sub>(1,2,3,9,10,13)</sub> | (−1,−2,3) |
| 2494<sub>(1,2,3,9,11,13)</sub> | (−1,−2,3) |
| 2497<sub>(1,2,3,10,11,13)</sub> | (−1,−2,3) |
| 2499<sub>(1,2,3,11,12,13)</sub> | (1,2,3) |
| 2510<sub>(1,2,4,5,7,11)</sub> | (1,2,3) |
| 2511<sub>(1,2,4,5,7,12)</sub> | (1,2,3) |
| 2512<sub>(1,2,4,5,7,13)</sub> | (1,2,3) |
| 2525<sub>(1,2,4,5,11,12)</sub> | (1,2,3) |
| 2526<sub>(1,2,4,5,11,13)</sub> | (1,2,3) |
| 2527<sub>(1,2,4,5,12,13)</sub> | (1,2,3) |
| 2562<sub>(1,2,4,7,11,13)</sub> | (1,2,3) |
| 2563<sub>(1,2,4,7,12,13)</sub> | (1,2,3) |
| 2596<sub>(1,2,5,6,9,11)</sub> | (−1,−2,3) |
| 2598<sub>(1,2,5,6,9,13)</sub> | (−1,−2,3) |
| 2599<sub>(1,2,5,6,10,11)</sub> | (−1,−2,3) |
| 2603<sub>(1,2,5,6,11,13)</sub> | (−1,−2,3) |
| 2617<sub>(1,2,5,7,11,12)</sub> | (1,2,3) |
| 2618<sub>(1,2,5,7,11,13)</sub> | (1,2,3) |
| 2619<sub>(1,2,5,7,12,13)</sub> | (1,2,3) |
| 2630<sub>(1,2,5,9,10,11)</sub> | (−1,−2,3) |
| 2632<sub>(1,2,5,9,10,13)</sub> | (−1,−2,3) |
| 2634<sub>(1,2,5,9,11,13)</sub> | (−1,−2,3) |
| 2637<sub>(1,2,5,10,11,13)</sub> | (−1,−2,3) |
| 2639<sub>(1,2,5,11,12,13)</sub> | (1,2,3) |
| 2665<sub>(1,2,6,9,10,11)</sub> | (−1,−2,3) |
| 2667<sub>(1,2,6,9,10,13)</sub> | (−1,−2,3) |
| 2669<sub>(1,2,6,9,11,13)</sub> | (−1,−2,3) |
| 2672<sub>(1,2,6,10,11,13)</sub> | (−1,−2,3) |
| 2694<sub>(1,2,7,11,12,13)</sub> | (1,2,3) |
| 2706<sub>(1,2,9,10,11,13)</sub> | (−1,−2,3) |
| 2720<sub>(1,3,4,5,7,11)</sub> | (1,2,3) |
| 2721<sub>(1,3,4,5,7,12)</sub> | (1,2,3) |
| 2722<sub>(1,3,4,5,7,13)</sub> | (1,2,3) |
| 2735<sub>(1,3,4,5,11,12)</sub> | (1,2,3) |
| 2736<sub>(1,3,4,5,11,13)</sub> | (1,2,3) |
| 2737<sub>(1,3,4,5,12,13)</sub> | (1,2,3) |
| 2771<sub>(1,3,4,7,11,12)</sub> | (1,2,3) |
| 2772<sub>(1,3,4,7,11,13)</sub> | (1,2,3) |
| 2773<sub>(1,3,4,7,12,13)</sub> | (1,2,3) |
| 2793<sub>(1,3,4,11,12,13)</sub> | (1,2,3) |
| 2805<sub>(1,3,5,6,9,10)</sub> | (−1,−2,3) |
| 2806<sub>(1,3,5,6,9,11)</sub> | (−1,−2,3) |
| 2808<sub>(1,3,5,6,9,13)</sub> | (−1,−2,3) |
| 2809<sub>(1,3,5,6,10,11)</sub> | (−1,−2,3) |
| 2811<sub>(1,3,5,6,10,13)</sub> | (−1,−2,3) |
| 2813<sub>(1,3,5,6,11,13)</sub> | (−1,−2,3) |
| 2827<sub>(1,3,5,7,11,12)</sub> | (1,2,3) |
| 2828<sub>(1,3,5,7,11,13)</sub> | (1,2,3) |
| 2829<sub>(1,3,5,7,12,13)</sub> | (1,2,3) |
| 2840<sub>(1,3,5,9,10,11)</sub> | (−1,−2,3) |
| 2842<sub>(1,3,5,9,10,13)</sub> | (−1,−2,3) |
| 2844<sub>(1,3,5,9,11,13)</sub> | (−1,−2,3) |
| 2847<sub>(1,3,5,10,11,13)</sub> | (−1,−2,3) |
| 2849<sub>(1,3,5,11,12,13)</sub> | (1,2,3) |
| 2875<sub>(1,3,6,9,10,11)</sub> | (−1,−2,3) |
| 2877<sub>(1,3,6,9,10,13)</sub> | (−1,−2,3) |
| 2879<sub>(1,3,6,9,11,13)</sub> | (−1,−2,3) |
| 2882<sub>(1,3,6,10,11,13)</sub> | (−1,−2,3) |
| 2904<sub>(1,3,7,11,12,13)</sub> | (1,2,3) |
| 2916<sub>(1,3,9,10,11,13)</sub> | (−1,−2,3) |
| 2941<sub>(1,4,5,7,8,9)</sub> | (1,−2,3) |
| 2942<sub>(1,4,5,7,8,10)</sub> | (1,−2,3) |
| 2943<sub>(1,4,5,7,8,11)</sub> | (1,−2,3) |
| 2945<sub>(1,4,5,7,8,13)</sub> | (1,−2,3) |
| 2946<sub>(1,4,5,7,9,10)</sub> | (1,−2,3) |
| 2947<sub>(1,4,5,7,9,11)</sub> | (1,−2,3) |
| 2949<sub>(1,4,5,7,9,13)</sub> | (1,−2,3) |
| 2950<sub>(1,4,5,7,10,11)</sub> | (1,−2,3) |
| 2952<sub>(1,4,5,7,10,13)</sub> | (1,−2,3) |
| 2953<sub>(1,4,5,7,11,12)</sub> | (1,2,3) |
| 2955<sub>(1,4,5,7,12,13)</sub> | (1,2,3) |
| 2957<sub>(1,4,5,8,9,11)</sub> | (1,−2,3) |
| 2959<sub>(1,4,5,8,9,13)</sub> | (1,−2,3) |
| 2962<sub>(1,4,5,8,10,13)</sub> | (1,−2,3) |
| 2964<sub>(1,4,5,8,11,13)</sub> | (1,−2,3) |
| 2966<sub>(1,4,5,9,10,11)</sub> | (1,−2,3) |
| 2968<sub>(1,4,5,9,10,13)</sub> | (1,−2,3) |
| 2970<sub>(1,4,5,9,11,13)</sub> | (1,−2,3) |
| 2973<sub>(1,4,5,10,11,13)</sub> | (1,−2,3) |
| 2975<sub>(1,4,5,11,12,13)</sub> | (1,2,3) |
| 3011<sub>(1,4,7,8,9,10)</sub> | (1,−2,3) |
| 3012<sub>(1,4,7,8,9,11)</sub> | (1,−2,3) |
| 3014<sub>(1,4,7,8,9,13)</sub> | (1,−2,3) |
| 3017<sub>(1,4,7,8,10,13)</sub> | (1,−2,3) |
| 3019<sub>(1,4,7,8,11,13)</sub> | (1,−2,3) |
| 3021<sub>(1,4,7,9,10,11)</sub> | (1,−2,3) |
| 3023<sub>(1,4,7,9,10,13)</sub> | (1,−2,3) |
| 3025<sub>(1,4,7,9,11,13)</sub> | (1,−2,3) |
| 3028<sub>(1,4,7,10,11,13)</sub> | (1,−2,3) |
| 3030<sub>(1,4,7,11,12,13)</sub> | (1,2,3) |
| 3031<sub>(1,4,8,9,10,11)</sub> | (1,−2,3) |
| 3033<sub>(1,4,8,9,10,13)</sub> | (1,−2,3) |
| 3035<sub>(1,4,8,9,11,13)</sub> | (1,−2,3) |
| 3038<sub>(1,4,8,10,11,13)</sub> | (1,−2,3) |
| 3042<sub>(1,4,9,10,11,13)</sub> | (1,−2,3) |
| 3071<sub>(1,5,6,9,10,11)</sub> | (−1,−2,3) |
| 3073<sub>(1,5,6,9,10,13)</sub> | (−1,−2,3) |
| 3075<sub>(1,5,6,9,11,13)</sub> | (−1,−2,3) |
| 3078<sub>(1,5,6,10,11,13)</sub> | (−1,−2,3) |
| 3081<sub>(1,5,7,8,9,10)</sub> | (1,−2,3) |
| 3082<sub>(1,5,7,8,9,11)</sub> | (1,−2,3) |
| 3084<sub>(1,5,7,8,9,13)</sub> | (1,−2,3) |
| 3085<sub>(1,5,7,8,10,11)</sub> | (1,−2,3) |
| 3087<sub>(1,5,7,8,10,13)</sub> | (1,−2,3) |
| 3089<sub>(1,5,7,8,11,13)</sub> | (1,−2,3) |
| 3091<sub>(1,5,7,9,10,11)</sub> | (1,−2,3) |
| 3093<sub>(1,5,7,9,10,13)</sub> | (1,−2,3) |
| 3095<sub>(1,5,7,9,11,13)</sub> | (1,−2,3) |
| 3098<sub>(1,5,7,10,11,13)</sub> | (1,−2,3) |
| 3100<sub>(1,5,7,11,12,13)</sub> | (1,2,3) |
| 3101<sub>(1,5,8,9,10,11)</sub> | (1,−2,3) |
| 3103<sub>(1,5,8,9,10,13)</sub> | (1,−2,3) |
| 3105<sub>(1,5,8,9,11,13)</sub> | (1,−2,3) |
| 3108<sub>(1,5,8,10,11,13)</sub> | (1,−2,3) |
| 3147<sub>(1,6,9,10,11,13)</sub> | (−1,−2,3) |
| 3151<sub>(1,7,8,9,10,11)</sub> | (1,−2,3) |
| 3153<sub>(1,7,8,9,10,13)</sub> | (1,−2,3) |
| 3155<sub>(1,7,8,9,11,13)</sub> | (1,−2,3) |
| 3158<sub>(1,7,8,10,11,13)</sub> | (1,−2,3) |
| 3162<sub>(1,7,9,10,11,13)</sub> | (1,−2,3) |
| 3167<sub>(1,8,9,10,11,13)</sub> | (1,−2,3) |
| 3182<sub>(2,3,4,5,7,11)</sub> | (1,2,3) |
| 3184<sub>(2,3,4,5,7,13)</sub> | (1,2,3) |
| 3197<sub>(2,3,4,5,11,12)</sub> | (1,2,3) |
| 3198<sub>(2,3,4,5,11,13)</sub> | (1,2,3) |
| 3233<sub>(2,3,4,7,11,12)</sub> | (1,2,3) |
| 3234<sub>(2,3,4,7,11,13)</sub> | (1,2,3) |
| 3235<sub>(2,3,4,7,12,13)</sub> | (1,2,3) |
| 3255<sub>(2,3,4,11,12,13)</sub> | (1,2,3) |
| 3267<sub>(2,3,5,6,9,10)</sub> | (−1,−2,3) |
| 3268<sub>(2,3,5,6,9,11)</sub> | (−1,−2,3) |
| 3270<sub>(2,3,5,6,9,13)</sub> | (−1,−2,3) |
| 3271<sub>(2,3,5,6,10,11)</sub> | (−1,−2,3) |
| 3273<sub>(2,3,5,6,10,13)</sub> | (−1,−2,3) |
| 3275<sub>(2,3,5,6,11,13)</sub> | (−1,−2,3) |
| 3289<sub>(2,3,5,7,11,12)</sub> | (1,2,3) |
| 3290<sub>(2,3,5,7,11,13)</sub> | (1,2,3) |
| 3291<sub>(2,3,5,7,12,13)</sub> | (1,2,3) |
| 3302<sub>(2,3,5,9,10,11)</sub> | (−1,−2,3) |
| 3304<sub>(2,3,5,9,10,13)</sub> | (−1,−2,3) |
| 3306<sub>(2,3,5,9,11,13)</sub> | (−1,−2,3) |
| 3309<sub>(2,3,5,10,11,13)</sub> | (−1,−2,3) |
| 3311<sub>(2,3,5,11,12,13)</sub> | (1,2,3) |
| 3339<sub>(2,3,6,9,10,13)</sub> | (−1,−2,3) |
| 3341<sub>(2,3,6,9,11,13)</sub> | (−1,−2,3) |
| 3366<sub>(2,3,7,11,12,13)</sub> | (1,2,3) |
| 3378<sub>(2,3,9,10,11,13)</sub> | (−1,−2,3) |
| 3416<sub>(2,4,5,7,11,13)</sub> | (1,2,3) |
| 3417<sub>(2,4,5,7,12,13)</sub> | (1,2,3) |
| 3437<sub>(2,4,5,11,12,13)</sub> | (1,2,3) |
| 3492<sub>(2,4,7,11,12,13)</sub> | (1,2,3) |
| 3535<sub>(2,5,6,9,10,13)</sub> | (−1,−2,3) |
| 3537<sub>(2,5,6,9,11,13)</sub> | (−1,−2,3) |
| 3540<sub>(2,5,6,10,11,13)</sub> | (−1,−2,3) |
| 3562<sub>(2,5,7,11,12,13)</sub> | (1,2,3) |
| 3574<sub>(2,5,9,10,11,13)</sub> | (−1,−2,3) |
| 3609<sub>(2,6,9,10,11,13)</sub> | (−1,−2,3) |
| 3667<sub>(3,4,5,7,11,12)</sub> | (1,2,3) |
| 3668<sub>(3,4,5,7,11,13)</sub> | (1,2,3) |
| 3669<sub>(3,4,5,7,12,13)</sub> | (1,2,3) |
| 3689<sub>(3,4,5,11,12,13)</sub> | (1,2,3) |
| 3744<sub>(3,4,7,11,12,13)</sub> | (1,2,3) |
| 3760<sub>(3,5,6,7,8,9)</sub> | (−1,2,3) |
| 3762<sub>(3,5,6,7,8,11)</sub> | (−1,2,3) |
| 3764<sub>(3,5,6,7,8,13)</sub> | (−1,2,3) |
| 3766<sub>(3,5,6,7,9,11)</sub> | (−1,2,3) |
| 3767<sub>(3,5,6,7,9,12)</sub> | (−1,2,3) |
| 3768<sub>(3,5,6,7,9,13)</sub> | (−1,2,3) |
| 3772<sub>(3,5,6,7,11,12)</sub> | (−1,2,3) |
| 3773<sub>(3,5,6,7,11,13)</sub> | (−1,2,3) |
| 3774<sub>(3,5,6,7,12,13)</sub> | (−1,2,3) |
| 3776<sub>(3,5,6,8,9,11)</sub> | (−1,2,3) |
| 3777<sub>(3,5,6,8,9,12)</sub> | (−1,2,3) |
| 3778<sub>(3,5,6,8,9,13)</sub> | (−1,2,3) |
| 3783<sub>(3,5,6,8,11,13)</sub> | (−1,2,3) |
| 3784<sub>(3,5,6,8,12,13)</sub> | (−1,2,3) |
| 3785<sub>(3,5,6,9,10,11)</sub> | (−1,−2,3) |
| 3787<sub>(3,5,6,9,10,13)</sub> | (−1,−2,3) |
| 3788<sub>(3,5,6,9,11,12)</sub> | (−1,2,3) |
| 3790<sub>(3,5,6,9,12,13)</sub> | (−1,2,3) |
| 3792<sub>(3,5,6,10,11,13)</sub> | (−1,−2,3) |
| 3794<sub>(3,5,6,11,12,13)</sub> | (−1,2,3) |
| 3796<sub>(3,5,7,8,9,11)</sub> | (−1,2,3) |
| 3797<sub>(3,5,7,8,9,12)</sub> | (−1,2,3) |
| 3798<sub>(3,5,7,8,9,13)</sub> | (−1,2,3) |
| 3802<sub>(3,5,7,8,11,12)</sub> | (−1,2,3) |
| 3803<sub>(3,5,7,8,11,13)</sub> | (−1,2,3) |
| 3804<sub>(3,5,7,8,12,13)</sub> | (−1,2,3) |
| 3808<sub>(3,5,7,9,11,12)</sub> | (−1,2,3) |
| 3809<sub>(3,5,7,9,11,13)</sub> | (−1,2,3) |
| 3810<sub>(3,5,7,9,12,13)</sub> | (−1,2,3) |
| 3818<sub>(3,5,8,9,11,12)</sub> | (−1,2,3) |
| 3819<sub>(3,5,8,9,11,13)</sub> | (−1,2,3) |
| 3820<sub>(3,5,8,9,12,13)</sub> | (−1,2,3) |
| 3824<sub>(3,5,8,11,12,13)</sub> | (−1,2,3) |
| 3826<sub>(3,5,9,10,11,13)</sub> | (−1,−2,3) |
| 3828<sub>(3,5,9,11,12,13)</sub> | (−1,2,3) |
| 3831<sub>(3,6,7,8,9,11)</sub> | (−1,2,3) |
| 3832<sub>(3,6,7,8,9,12)</sub> | (−1,2,3) |
| 3833<sub>(3,6,7,8,9,13)</sub> | (−1,2,3) |
| 3837<sub>(3,6,7,8,11,12)</sub> | (−1,2,3) |
| 3838<sub>(3,6,7,8,11,13)</sub> | (−1,2,3) |
| 3839<sub>(3,6,7,8,12,13)</sub> | (−1,2,3) |
| 3843<sub>(3,6,7,9,11,12)</sub> | (−1,2,3) |
| 3844<sub>(3,6,7,9,11,13)</sub> | (−1,2,3) |
| 3845<sub>(3,6,7,9,12,13)</sub> | (−1,2,3) |
| 3849<sub>(3,6,7,11,12,13)</sub> | (−1,2,3) |
| 3854<sub>(3,6,8,9,11,13)</sub> | (−1,2,3) |
| 3855<sub>(3,6,8,9,12,13)</sub> | (−1,2,3) |
| 3859<sub>(3,6,8,11,12,13)</sub> | (−1,2,3) |
| 3861<sub>(3,6,9,10,11,13)</sub> | (−1,−2,3) |
| 3863<sub>(3,6,9,11,12,13)</sub> | (−1,2,3) |
| 3868<sub>(3,7,8,9,11,12)</sub> | (−1,2,3) |
| 3869<sub>(3,7,8,9,11,13)</sub> | (−1,2,3) |
| 3870<sub>(3,7,8,9,12,13)</sub> | (−1,2,3) |
| 3874<sub>(3,7,8,11,12,13)</sub> | (−1,2,3) |
| 3878<sub>(3,7,9,11,12,13)</sub> | (−1,2,3) |
| 3883<sub>(3,8,9,11,12,13)</sub> | (−1,2,3) |
| 3921<sub>(4,5,7,8,9,10)</sub> | (1,−2,3) |
| 3922<sub>(4,5,7,8,9,11)</sub> | (1,−2,3) |
| 3924<sub>(4,5,7,8,9,13)</sub> | (1,−2,3) |
| 3925<sub>(4,5,7,8,10,11)</sub> | (1,−2,3) |
| 3927<sub>(4,5,7,8,10,13)</sub> | (1,−2,3) |
| 3929<sub>(4,5,7,8,11,13)</sub> | (1,−2,3) |
| 3931<sub>(4,5,7,9,10,11)</sub> | (1,−2,3) |
| 3933<sub>(4,5,7,9,10,13)</sub> | (1,−2,3) |
| 3935<sub>(4,5,7,9,11,13)</sub> | (1,−2,3) |
| 3938<sub>(4,5,7,10,11,13)</sub> | (1,−2,3) |
| 3940<sub>(4,5,7,11,12,13)</sub> | (1,2,3) |
| 3941<sub>(4,5,8,9,10,11)</sub> | (1,−2,3) |
| 3945<sub>(4,5,8,9,11,13)</sub> | (1,−2,3) |
| 3948<sub>(4,5,8,10,11,13)</sub> | (1,−2,3) |
| 3952<sub>(4,5,9,10,11,13)</sub> | (1,−2,3) |
| 3991<sub>(4,7,8,9,10,11)</sub> | (1,−2,3) |
| 3995<sub>(4,7,8,9,11,13)</sub> | (1,−2,3) |
| 4002<sub>(4,7,9,10,11,13)</sub> | (1,−2,3) |
| 4007<sub>(4,8,9,10,11,13)</sub> | (1,−2,3) |
| 4013<sub>(5,6,7,8,9,11)</sub> | (−1,2,3) |
| 4014<sub>(5,6,7,8,9,12)</sub> | (−1,2,3) |
| 4015<sub>(5,6,7,8,9,13)</sub> | (−1,2,3) |
| 4019<sub>(5,6,7,8,11,12)</sub> | (−1,2,3) |
| 4020<sub>(5,6,7,8,11,13)</sub> | (−1,2,3) |
| 4025<sub>(5,6,7,9,11,12)</sub> | (−1,2,3) |
| 4026<sub>(5,6,7,9,11,13)</sub> | (−1,2,3) |
| 4027<sub>(5,6,7,9,12,13)</sub> | (−1,2,3) |
| 4031<sub>(5,6,7,11,12,13)</sub> | (−1,2,3) |
| 4035<sub>(5,6,8,9,11,12)</sub> | (−1,2,3) |
| 4036<sub>(5,6,8,9,11,13)</sub> | (−1,2,3) |
| 4037<sub>(5,6,8,9,12,13)</sub> | (−1,2,3) |
| 4041<sub>(5,6,8,11,12,13)</sub> | (−1,2,3) |
| 4043<sub>(5,6,9,10,11,13)</sub> | (−1,−2,3) |
| 4045<sub>(5,6,9,11,12,13)</sub> | (−1,2,3) |
| 4047<sub>(5,7,8,9,10,11)</sub> | (1,−2,3) |
| 4049<sub>(5,7,8,9,10,13)</sub> | (1,−2,3) |
| 4050<sub>(5,7,8,9,11,12)</sub> | (−1,2,3) |
| 4052<sub>(5,7,8,9,12,13)</sub> | (−1,2,3) |
| 4054<sub>(5,7,8,10,11,13)</sub> | (1,−2,3) |
| 4056<sub>(5,7,8,11,12,13)</sub> | (−1,2,3) |
| 4058<sub>(5,7,9,10,11,13)</sub> | (1,−2,3) |
| 4060<sub>(5,7,9,11,12,13)</sub> | (−1,2,3) |
| 4063<sub>(5,8,9,10,11,13)</sub> | (1,−2,3) |
| 4065<sub>(5,8,9,11,12,13)</sub> | (−1,2,3) |
| 4071<sub>(6,7,8,9,11,12)</sub> | (−1,2,3) |
| 4072<sub>(6,7,8,9,11,13)</sub> | (−1,2,3) |
| 4077<sub>(6,7,8,11,12,13)</sub> | (−1,2,3) |
| 4081<sub>(6,7,9,11,12,13)</sub> | (−1,2,3) |
| 4090<sub>(7,8,9,10,11,13)</sub> | (1,−2,3) |
| 4092<sub>(7,8,9,11,12,13)</sub> | (−1,2,3) |
| 4106<sub>(1,2,3,4,5,7,11)</sub> | (1,2,3) |
| 4107<sub>(1,2,3,4,5,7,12)</sub> | (1,2,3) |
| 4108<sub>(1,2,3,4,5,7,13)</sub> | (1,2,3) |
| 4121<sub>(1,2,3,4,5,11,12)</sub> | (1,2,3) |
| 4122<sub>(1,2,3,4,5,11,13)</sub> | (1,2,3) |
| 4123<sub>(1,2,3,4,5,12,13)</sub> | (1,2,3) |
| 4157<sub>(1,2,3,4,7,11,12)</sub> | (1,2,3) |
| 4158<sub>(1,2,3,4,7,11,13)</sub> | (1,2,3) |
| 4159<sub>(1,2,3,4,7,12,13)</sub> | (1,2,3) |
| 4179<sub>(1,2,3,4,11,12,13)</sub> | (1,2,3) |
| 4191<sub>(1,2,3,5,6,9,10)</sub> | (−1,−2,3) |
| 4192<sub>(1,2,3,5,6,9,11)</sub> | (−1,−2,3) |
| 4194<sub>(1,2,3,5,6,9,13)</sub> | (−1,−2,3) |
| 4195<sub>(1,2,3,5,6,10,11)</sub> | (−1,−2,3) |
| 4197<sub>(1,2,3,5,6,10,13)</sub> | (−1,−2,3) |
| 4199<sub>(1,2,3,5,6,11,13)</sub> | (−1,−2,3) |
| 4213<sub>(1,2,3,5,7,11,12)</sub> | (1,2,3) |
| 4214<sub>(1,2,3,5,7,11,13)</sub> | (1,2,3) |
| 4215<sub>(1,2,3,5,7,12,13)</sub> | (1,2,3) |
| 4226<sub>(1,2,3,5,9,10,11)</sub> | (−1,−2,3) |
| 4228<sub>(1,2,3,5,9,10,13)</sub> | (−1,−2,3) |
| 4230<sub>(1,2,3,5,9,11,13)</sub> | (−1,−2,3) |
| 4233<sub>(1,2,3,5,10,11,13)</sub> | (−1,−2,3) |
| 4235<sub>(1,2,3,5,11,12,13)</sub> | (1,2,3) |
| 4261<sub>(1,2,3,6,9,10,11)</sub> | (−1,−2,3) |
| 4263<sub>(1,2,3,6,9,10,13)</sub> | (−1,−2,3) |
| 4265<sub>(1,2,3,6,9,11,13)</sub> | (−1,−2,3) |
| 4268<sub>(1,2,3,6,10,11,13)</sub> | (−1,−2,3) |
| 4290<sub>(1,2,3,7,11,12,13)</sub> | (1,2,3) |
| 4302<sub>(1,2,3,9,10,11,13)</sub> | (−1,−2,3) |
| 4339<sub>(1,2,4,5,7,11,12)</sub> | (1,2,3) |
| 4340<sub>(1,2,4,5,7,11,13)</sub> | (1,2,3) |
| 4341<sub>(1,2,4,5,7,12,13)</sub> | (1,2,3) |
| 4361<sub>(1,2,4,5,11,12,13)</sub> | (1,2,3) |
| 4416<sub>(1,2,4,7,11,12,13)</sub> | (1,2,3) |
| 4457<sub>(1,2,5,6,9,10,11)</sub> | (−1,−2,3) |
| 4459<sub>(1,2,5,6,9,10,13)</sub> | (−1,−2,3) |
| 4461<sub>(1,2,5,6,9,11,13)</sub> | (−1,−2,3) |
| 4464<sub>(1,2,5,6,10,11,13)</sub> | (−1,−2,3) |
| 4486<sub>(1,2,5,7,11,12,13)</sub> | (1,2,3) |
| 4498<sub>(1,2,5,9,10,11,13)</sub> | (−1,−2,3) |
| 4533<sub>(1,2,6,9,10,11,13)</sub> | (−1,−2,3) |
| 4591<sub>(1,3,4,5,7,11,12)</sub> | (1,2,3) |
| 4592<sub>(1,3,4,5,7,11,13)</sub> | (1,2,3) |
| 4593<sub>(1,3,4,5,7,12,13)</sub> | (1,2,3) |
| 4613<sub>(1,3,4,5,11,12,13)</sub> | (1,2,3) |
| 4668<sub>(1,3,4,7,11,12,13)</sub> | (1,2,3) |
| 4709<sub>(1,3,5,6,9,10,11)</sub> | (−1,−2,3) |
| 4711<sub>(1,3,5,6,9,10,13)</sub> | (−1,−2,3) |
| 4713<sub>(1,3,5,6,9,11,13)</sub> | (−1,−2,3) |
| 4716<sub>(1,3,5,6,10,11,13)</sub> | (−1,−2,3) |
| 4738<sub>(1,3,5,7,11,12,13)</sub> | (1,2,3) |
| 4750<sub>(1,3,5,9,10,11,13)</sub> | (−1,−2,3) |
| 4785<sub>(1,3,6,9,10,11,13)</sub> | (−1,−2,3) |
| 4845<sub>(1,4,5,7,8,9,10)</sub> | (1,−2,3) |
| 4846<sub>(1,4,5,7,8,9,11)</sub> | (1,−2,3) |
| 4848<sub>(1,4,5,7,8,9,13)</sub> | (1,−2,3) |
| 4849<sub>(1,4,5,7,8,10,11)</sub> | (1,−2,3) |
| 4851<sub>(1,4,5,7,8,10,13)</sub> | (1,−2,3) |
| 4853<sub>(1,4,5,7,8,11,13)</sub> | (1,−2,3) |
| 4855<sub>(1,4,5,7,9,10,11)</sub> | (1,−2,3) |
| 4857<sub>(1,4,5,7,9,10,13)</sub> | (1,−2,3) |
| 4859<sub>(1,4,5,7,9,11,13)</sub> | (1,−2,3) |
| 4862<sub>(1,4,5,7,10,11,13)</sub> | (1,−2,3) |
| 4864<sub>(1,4,5,7,11,12,13)</sub> | (1,2,3) |
| 4865<sub>(1,4,5,8,9,10,11)</sub> | (1,−2,3) |
| 4867<sub>(1,4,5,8,9,10,13)</sub> | (1,−2,3) |
| 4869<sub>(1,4,5,8,9,11,13)</sub> | (1,−2,3) |
| 4872<sub>(1,4,5,8,10,11,13)</sub> | (1,−2,3) |
| 4876<sub>(1,4,5,9,10,11,13)</sub> | (1,−2,3) |
| 4915<sub>(1,4,7,8,9,10,11)</sub> | (1,−2,3) |
| 4917<sub>(1,4,7,8,9,10,13)</sub> | (1,−2,3) |
| 4919<sub>(1,4,7,8,9,11,13)</sub> | (1,−2,3) |
| 4922<sub>(1,4,7,8,10,11,13)</sub> | (1,−2,3) |
| 4926<sub>(1,4,7,9,10,11,13)</sub> | (1,−2,3) |
| 4931<sub>(1,4,8,9,10,11,13)</sub> | (1,−2,3) |
| 4967<sub>(1,5,6,9,10,11,13)</sub> | (−1,−2,3) |
| 4971<sub>(1,5,7,8,9,10,11)</sub> | (1,−2,3) |
| 4973<sub>(1,5,7,8,9,10,13)</sub> | (1,−2,3) |
| 4975<sub>(1,5,7,8,9,11,13)</sub> | (1,−2,3) |
| 4978<sub>(1,5,7,8,10,11,13)</sub> | (1,−2,3) |
| 4982<sub>(1,5,7,9,10,11,13)</sub> | (1,−2,3) |
| 4987<sub>(1,5,8,9,10,11,13)</sub> | (1,−2,3) |
| 5014<sub>(1,7,8,9,10,11,13)</sub> | (1,−2,3) |
| 5053<sub>(2,3,4,5,7,11,12)</sub> | (1,2,3) |
| 5054<sub>(2,3,4,5,7,11,13)</sub> | (1,2,3) |
| 5055<sub>(2,3,4,5,7,12,13)</sub> | (1,2,3) |
| 5075<sub>(2,3,4,5,11,12,13)</sub> | (1,2,3) |
| 5130<sub>(2,3,4,7,11,12,13)</sub> | (1,2,3) |
| 5171<sub>(2,3,5,6,9,10,11)</sub> | (−1,−2,3) |
| 5173<sub>(2,3,5,6,9,10,13)</sub> | (−1,−2,3) |
| 5175<sub>(2,3,5,6,9,11,13)</sub> | (−1,−2,3) |
| 5178<sub>(2,3,5,6,10,11,13)</sub> | (−1,−2,3) |
| 5200<sub>(2,3,5,7,11,12,13)</sub> | (1,2,3) |
| 5212<sub>(2,3,5,9,10,11,13)</sub> | (−1,−2,3) |
| 5247<sub>(2,3,6,9,10,11,13)</sub> | (−1,−2,3) |
| 5326<sub>(2,4,5,7,11,12,13)</sub> | (1,2,3) |
| 5429<sub>(2,5,6,9,10,11,13)</sub> | (−1,−2,3) |
| 5536<sub>(3,4,5,7,11,12,13)</sub> | (1,2,3) |
| 5609<sub>(3,5,6,7,8,9,11)</sub> | (−1,2,3) |
| 5610<sub>(3,5,6,7,8,9,12)</sub> | (−1,2,3) |
| 5611<sub>(3,5,6,7,8,9,13)</sub> | (−1,2,3) |
| 5615<sub>(3,5,6,7,8,11,12)</sub> | (−1,2,3) |
| 5616<sub>(3,5,6,7,8,11,13)</sub> | (−1,2,3) |
| 5617<sub>(3,5,6,7,8,12,13)</sub> | (−1,2,3) |
| 5621<sub>(3,5,6,7,9,11,12)</sub> | (−1,2,3) |
| 5622<sub>(3,5,6,7,9,11,13)</sub> | (−1,2,3) |
| 5623<sub>(3,5,6,7,9,12,13)</sub> | (−1,2,3) |
| 5627<sub>(3,5,6,7,11,12,13)</sub> | (−1,2,3) |
| 5631<sub>(3,5,6,8,9,11,12)</sub> | (−1,2,3) |
| 5632<sub>(3,5,6,8,9,11,13)</sub> | (−1,2,3) |
| 5633<sub>(3,5,6,8,9,12,13)</sub> | (−1,2,3) |
| 5637<sub>(3,5,6,8,11,12,13)</sub> | (−1,2,3) |
| 5639<sub>(3,5,6,9,10,11,13)</sub> | (−1,−2,3) |
| 5641<sub>(3,5,6,9,11,12,13)</sub> | (−1,2,3) |
| 5646<sub>(3,5,7,8,9,11,12)</sub> | (−1,2,3) |
| 5647<sub>(3,5,7,8,9,11,13)</sub> | (−1,2,3) |
| 5648<sub>(3,5,7,8,9,12,13)</sub> | (−1,2,3) |
| 5652<sub>(3,5,7,8,11,12,13)</sub> | (−1,2,3) |
| 5656<sub>(3,5,7,9,11,12,13)</sub> | (−1,2,3) |
| 5661<sub>(3,5,8,9,11,12,13)</sub> | (−1,2,3) |
| 5667<sub>(3,6,7,8,9,11,12)</sub> | (−1,2,3) |
| 5668<sub>(3,6,7,8,9,11,13)</sub> | (−1,2,3) |
| 5669<sub>(3,6,7,8,9,12,13)</sub> | (−1,2,3) |
| 5673<sub>(3,6,7,8,11,12,13)</sub> | (−1,2,3) |
| 5677<sub>(3,6,7,9,11,12,13)</sub> | (−1,2,3) |
| 5682<sub>(3,6,8,9,11,12,13)</sub> | (−1,2,3) |
| 5688<sub>(3,7,8,9,11,12,13)</sub> | (−1,2,3) |
| 5727<sub>(4,5,7,8,9,10,11)</sub> | (1,−2,3) |
| 5729<sub>(4,5,7,8,9,10,13)</sub> | (1,−2,3) |
| 5731<sub>(4,5,7,8,9,11,13)</sub> | (1,−2,3) |
| 5734<sub>(4,5,7,8,10,11,13)</sub> | (1,−2,3) |
| 5738<sub>(4,5,7,9,10,11,13)</sub> | (1,−2,3) |
| 5743<sub>(4,5,8,9,10,11,13)</sub> | (1,−2,3) |
| 5770<sub>(4,7,8,9,10,11,13)</sub> | (1,−2,3) |
| 5779<sub>(5,6,7,8,9,11,12)</sub> | (−1,2,3) |
| 5780<sub>(5,6,7,8,9,11,13)</sub> | (−1,2,3) |
| 5781<sub>(5,6,7,8,9,12,13)</sub> | (−1,2,3) |
| 5785<sub>(5,6,7,8,11,12,13)</sub> | (−1,2,3) |
| 5789<sub>(5,6,7,9,11,12,13)</sub> | (−1,2,3) |
| 5794<sub>(5,6,8,9,11,12,13)</sub> | (−1,2,3) |
| 5798<sub>(5,7,8,9,10,11,13)</sub> | (1,−2,3) |
| 5800<sub>(5,7,8,9,11,12,13)</sub> | (−1,2,3) |
| 5807<sub>(6,7,8,9,11,12,13)</sub> | (−1,2,3) |
| 5845<sub>(1,2,3,4,5,7,11,12)</sub> | (1,2,3) |
| 5846<sub>(1,2,3,4,5,7,11,13)</sub> | (1,2,3) |
| 5847<sub>(1,2,3,4,5,7,12,13)</sub> | (1,2,3) |
| 5867<sub>(1,2,3,4,5,11,12,13)</sub> | (1,2,3) |
| 5922<sub>(1,2,3,4,7,11,12,13)</sub> | (1,2,3) |
| 5963<sub>(1,2,3,5,6,9,10,11)</sub> | (−1,−2,3) |
| 5965<sub>(1,2,3,5,6,9,10,13)</sub> | (−1,−2,3) |
| 5967<sub>(1,2,3,5,6,9,11,13)</sub> | (−1,−2,3) |
| 5970<sub>(1,2,3,5,6,10,11,13)</sub> | (−1,−2,3) |
| 5992<sub>(1,2,3,5,7,11,12,13)</sub> | (1,2,3) |
| 6004<sub>(1,2,3,5,9,10,11,13)</sub> | (−1,−2,3) |
| 6039<sub>(1,2,3,6,9,10,11,13)</sub> | (−1,−2,3) |
| 6118<sub>(1,2,4,5,7,11,12,13)</sub> | (1,2,3) |
| 6221<sub>(1,2,5,6,9,10,11,13)</sub> | (−1,−2,3) |
| 6328<sub>(1,3,4,5,7,11,12,13)</sub> | (1,2,3) |
| 6431<sub>(1,3,5,6,9,10,11,13)</sub> | (−1,−2,3) |
| 6519<sub>(1,4,5,7,8,9,10,11)</sub> | (1,−2,3) |
| 6521<sub>(1,4,5,7,8,9,10,13)</sub> | (1,−2,3) |
| 6523<sub>(1,4,5,7,8,9,11,13)</sub> | (1,−2,3) |
| 6526<sub>(1,4,5,7,8,10,11,13)</sub> | (1,−2,3) |
| 6530<sub>(1,4,5,7,9,10,11,13)</sub> | (1,−2,3) |
| 6535<sub>(1,4,5,8,9,10,11,13)</sub> | (1,−2,3) |
| 6562<sub>(1,4,7,8,9,10,11,13)</sub> | (1,−2,3) |
| 6590<sub>(1,5,7,8,9,10,11,13)</sub> | (1,−2,3) |
| 6658<sub>(2,3,4,5,7,11,12,13)</sub> | (1,2,3) |
| 6761<sub>(2,3,5,6,9,10,11,13)</sub> | (−1,−2,3) |
| 7021<sub>(3,5,6,7,8,9,11,12)</sub> | (−1,2,3) |
| 7022<sub>(3,5,6,7,8,9,11,13)</sub> | (−1,2,3) |
| 7023<sub>(3,5,6,7,8,9,12,13)</sub> | (−1,2,3) |
| 7027<sub>(3,5,6,7,8,11,12,13)</sub> | (−1,2,3) |
| 7031<sub>(3,5,6,7,9,11,12,13)</sub> | (−1,2,3) |
| 7036<sub>(3,5,6,8,9,11,12,13)</sub> | (−1,2,3) |
| 7042<sub>(3,5,7,8,9,11,12,13)</sub> | (−1,2,3) |
| 7049<sub>(3,6,7,8,9,11,12,13)</sub> | (−1,2,3) |
| 7076<sub>(4,5,7,8,9,10,11,13)</sub> | (1,−2,3) |
| 7093<sub>(5,6,7,8,9,11,12,13)</sub> | (−1,2,3) |
| 7153<sub>(1,2,3,4,5,7,11,12,13)</sub> | (1,2,3) |
| 7256<sub>(1,2,3,5,6,9,10,11,13)</sub> | (−1,−2,3) |
| 7571<sub>(1,4,5,7,8,9,10,11,13)</sub> | (1,−2,3) |
| 7798<sub>(3,5,6,7,8,9,11,12,13)</sub> | (−1,2,3) |

</details>

#### Group T35\* ‡

\* The systems have four to five equations in three unknowns. ‡ The complete solution set requires more than three equations, even up to the permitted transformations.

**Representative** $394_{(1,2,4,11)}$

```math
\begin{aligned}
F(\{1,2,4,11\})&=\bigl\{(-1,1,1),\ (1,-1,-1),\ (-2,1,2),\ (2,-1,-2),\\
&\quad (2,-1,-1),\ (-2,1,1)\bigr\}.
\end{aligned}
```

<details>
<summary>Show 71 members and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 396<sub>(1,2,4,13)</sub> | (1,3,2) |
| 397<sub>(1,2,5,6)</sub> | (2,1,3) |
| 401<sub>(1,2,5,10)</sub> | (2,1,3) |
| 429<sub>(1,2,10,13)</sub> | (3,1,2) |
| 430<sub>(1,2,11,12)</sub> | (1,2,3) |
| 480<sub>(1,4,5,8)</sub> | (2,3,1) |
| 482<sub>(1,4,5,10)</sub> | (2,3,1) |
| 508<sub>(1,4,10,11)</sub> | (3,2,1) |
| 513<sub>(1,4,12,13)</sub> | (1,3,2) |
| 559<sub>(1,6,10,13)</sub> | (3,1,2) |
| 582<sub>(1,8,10,11)</sub> | (3,2,1) |
| 598<sub>(2,3,4,5)</sub> | (−2,−1,3) |
| 613<sub>(2,3,5,12)</sub> | (−2,−1,3) |
| 619<sub>(2,3,6,11)</sub> | (−1,−2,3) |
| 621<sub>(2,3,6,13)</sub> | (−1,−3,2) |
| 637<sub>(2,3,10,11)</sub> | (−1,−2,3) |
| 642<sub>(2,3,12,13)</sub> | (−3,−1,2) |
| 644<sub>(2,4,5,7)</sub> | (2,−3,1) |
| 681<sub>(2,5,6,9)</sub> | (−2,3,1) |
| 740<sub>(2,7,11,12)</sub> | (3,−2,1) |
| 753<sub>(2,9,10,11)</sub> | (−3,2,1) |
| 798<sub>(3,4,12,13)</sub> | (−3,−1,2) |
| 800<sub>(3,5,6,8)</sub> | (−2,−3,1) |
| 804<sub>(3,5,6,12)</sub> | (−2,−3,1) |
| 844<sub>(3,6,10,13)</sub> | (−1,−3,2) |
| 845<sub>(3,6,11,12)</sub> | (−3,−2,1) |
| 870<sub>(3,8,11,12)</sub> | (−3,−2,1) |
| 894<sub>(4,5,7,12)</sub> | (2,−3,1) |
| 896<sub>(4,5,8,9)</sub> | (−2,1,3) |
| 934<sub>(4,7,8,11)</sub> | (1,−2,3) |
| 936<sub>(4,7,8,13)</sub> | (1,−3,2) |
| 943<sub>(4,7,10,13)</sub> | (1,−3,2) |
| 944<sub>(4,7,11,12)</sub> | (3,−2,1) |
| 959<sub>(4,9,10,13)</sub> | (−3,1,2) |
| 967<sub>(5,6,7,8)</sub> | (2,−1,3) |
| 978<sub>(5,6,9,10)</sub> | (−2,3,1) |
| 991<sub>(5,7,8,12)</sub> | (2,−1,3) |
| 1003<sub>(5,8,9,10)</sub> | (−2,1,3) |
| 1037<sub>(6,7,12,13)</sub> | (3,−1,2) |
| 1039<sub>(6,8,9,11)</sub> | (−1,2,3) |
| 1041<sub>(6,8,9,13)</sub> | (−1,3,2) |
| 1048<sub>(6,9,10,11)</sub> | (−3,2,1) |
| 1053<sub>(6,9,12,13)</sub> | (−1,3,2) |
| 1062<sub>(7,8,10,11)</sub> | (1,−2,3) |
| 1067<sub>(7,8,12,13)</sub> | (3,−1,2) |
| 1080<sub>(8,9,10,13)</sub> | (−3,1,2) |
| 1081<sub>(8,9,11,12)</sub> | (−1,2,3) |
| 1171<sub>(1,2,4,11,12)</sub> | (1,2,3) |
| 1173<sub>(1,2,4,12,13)</sub> | (1,3,2) |
| 1177<sub>(1,2,5,6,10)</sub> | (2,1,3) |
| 1219<sub>(1,2,6,10,13)</sub> | (3,1,2) |
| 1392<sub>(1,4,5,8,10)</sub> | (2,3,1) |
| 1446<sub>(1,4,8,10,11)</sub> | (3,2,1) |
| 1594<sub>(2,3,4,5,12)</sub> | (−2,−1,3) |
| 1623<sub>(2,3,4,12,13)</sub> | (−3,−1,2) |
| 1667<sub>(2,3,6,10,11)</sub> | (−1,−2,3) |
| 1669<sub>(2,3,6,10,13)</sub> | (−1,−3,2) |
| 1719<sub>(2,4,5,7,12)</sub> | (2,−3,1) |
| 1769<sub>(2,4,7,11,12)</sub> | (3,−2,1) |
| 1803<sub>(2,5,6,9,10)</sub> | (−2,3,1) |
| 1873<sub>(2,6,9,10,11)</sub> | (−3,2,1) |
| 2011<sub>(3,5,6,8,12)</sub> | (−2,−3,1) |
| 2080<sub>(3,6,8,11,12)</sub> | (−3,−2,1) |
| 2164<sub>(4,5,8,9,10)</sub> | (−2,1,3) |
| 2223<sub>(4,7,8,10,11)</sub> | (1,−2,3) |
| 2225<sub>(4,7,8,10,13)</sub> | (1,−3,2) |
| 2241<sub>(4,8,9,10,13)</sub> | (−3,1,2) |
| 2257<sub>(5,6,7,8,12)</sub> | (2,−1,3) |
| 2333<sub>(6,7,8,12,13)</sub> | (3,−1,2) |
| 2347<sub>(6,8,9,11,12)</sub> | (−1,2,3) |
| 2349<sub>(6,8,9,12,13)</sub> | (−1,3,2) |

</details>

#### Group T36\* ‡

\* The systems have four equations in three unknowns. ‡ The complete solution set requires more than three equations, even up to the permitted transformations.

**Representative** $404_{(1,2,5,13)}$

```math
\begin{aligned}
F(\{1,2,5,13\})&=\bigl\{(1,-1,1),\ (-1,1,-1),\ (-1,1,1),\ (1,-1,-1),\\
&\quad (-1,2,-1),\ (1,-2,1)\bigr\}.
\end{aligned}
```

<details>
<summary>Show 23 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 431<sub>(1,2,11,13)</sub> | (2,1,3) |
| 483<sub>(1,4,5,11)</sub> | (1,3,2) |
| 512<sub>(1,4,11,13)</sub> | (2,3,1) |
| 536<sub>(1,5,10,11)</sub> | (3,1,2) |
| 538<sub>(1,5,10,13)</sub> | (3,2,1) |
| 614<sub>(2,3,5,13)</sub> | (−1,−2,3) |
| 641<sub>(2,3,11,13)</sub> | (−2,−1,3) |
| 803<sub>(3,5,6,11)</sub> | (−1,−3,2) |
| 824<sub>(3,5,11,12)</sub> | (−3,−1,2) |
| 826<sub>(3,5,12,13)</sub> | (−3,−2,1) |
| 846<sub>(3,6,11,13)</sub> | (−2,−3,1) |
| 893<sub>(4,5,7,11)</sub> | (1,−3,2) |
| 945<sub>(4,7,11,13)</sub> | (2,−3,1) |
| 979<sub>(5,6,9,11)</sub> | (−1,3,2) |
| 992<sub>(5,7,8,13)</sub> | (1,−2,3) |
| 1000<sub>(5,7,11,12)</sub> | (3,−1,2) |
| 1002<sub>(5,7,12,13)</sub> | (3,−2,1) |
| 1006<sub>(5,8,9,13)</sub> | (−1,2,3) |
| 1013<sub>(5,9,10,11)</sub> | (−3,1,2) |
| 1015<sub>(5,9,10,13)</sub> | (−3,2,1) |
| 1052<sub>(6,9,11,13)</sub> | (−2,3,1) |
| 1066<sub>(7,8,11,13)</sub> | (2,−1,3) |
| 1082<sub>(8,9,11,13)</sub> | (−2,1,3) |

</details>

#### Group T37\* † ‡

\* The systems have four equations in three unknowns. ‡ The complete solution set requires more than three equations, even up to the permitted transformations. † The explicit alternatives of Theorem 6 omit branches for all 24 systems.

**Representative** $411_{(1,2,6,13)}$

```math
\begin{aligned}
F(\{1,2,6,13\})&=\bigl\{(2,-2,1),\ (-2,2,-1),\ (1,-1,1),\ (-1,1,-1),\\
&\quad (-1,2,-1),\ (1,-2,1),\ (-2,3,-1),\ (2,-3,1)\bigr\}.
\end{aligned}
```

<details>
<summary>Show 23 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 432<sub>(1,2,12,13)</sub> | (2,1,3) |
| 501<sub>(1,4,8,11)</sub> | (1,3,2) |
| 511<sub>(1,4,11,12)</sub> | (2,3,1) |
| 517<sub>(1,5,6,10)</sub> | (3,2,1) |
| 528<sub>(1,5,8,10)</sub> | (3,1,2) |
| 606<sub>(2,3,4,13)</sub> | (−1,−2,3) |
| 639<sub>(2,3,10,13)</sub> | (−2,−1,3) |
| 661<sub>(2,4,7,11)</sub> | (1,−3,2) |
| 690<sub>(2,5,7,12)</sub> | (3,−1,2) |
| 697<sub>(2,5,9,10)</sub> | (−3,1,2) |
| 719<sub>(2,6,9,11)</sub> | (−1,3,2) |
| 769<sub>(3,4,5,12)</sub> | (−3,−2,1) |
| 815<sub>(3,5,8,12)</sub> | (−3,−1,2) |
| 835<sub>(3,6,8,11)</sub> | (−1,−3,2) |
| 842<sub>(3,6,10,11)</sub> | (−2,−3,1) |
| 901<sub>(4,5,9,10)</sub> | (−3,2,1) |
| 941<sub>(4,7,10,11)</sub> | (2,−3,1) |
| 950<sub>(4,8,9,13)</sub> | (−1,2,3) |
| 971<sub>(5,6,7,12)</sub> | (3,−2,1) |
| 1027<sub>(6,7,8,13)</sub> | (1,−2,3) |
| 1051<sub>(6,9,11,12)</sub> | (−2,3,1) |
| 1064<sub>(7,8,10,13)</sub> | (2,−1,3) |
| 1083<sub>(8,9,12,13)</sub> | (−2,1,3) |

</details>

#### Group T38\* ‡

\* The systems have four to five equations in three unknowns. ‡ The complete solution set requires more than three equations, even up to the permitted transformations.

**Representative** $412_{(1,2,7,8)}$

```math
F(\{1,2,7,8\})=\{(-1/2,1/2,1),\ (1/2,-1/2,-1),\ (1/2,1/2,-1),\ (-1/2,-1/2,1)\}.
```

<details>
<summary>Show 23 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 418<sub>(1,2,8,9)</sub> | (2,1,3) |
| 434<sub>(1,3,4,6)</sub> | (1,3,2) |
| 473<sub>(1,3,10,12)</sub> | (3,1,2) |
| 488<sub>(1,4,6,9)</sub> | (2,3,1) |
| 573<sub>(1,7,10,12)</sub> | (3,2,1) |
| 622<sub>(2,3,7,8)</sub> | (2,−1,3) |
| 628<sub>(2,3,8,9)</sub> | (−1,2,3) |
| 771<sub>(3,4,6,7)</sub> | (2,−3,1) |
| 874<sub>(3,9,10,12)</sub> | (−3,2,1) |
| 912<sub>(4,6,7,9)</sub> | (−1,3,2) |
| 1069<sub>(7,9,10,12)</sub> | (−3,1,2) |
| 1227<sub>(1,2,7,8,13)</sub> | (1,2,3) |
| 1241<sub>(1,2,8,9,13)</sub> | (2,1,3) |
| 1270<sub>(1,3,4,6,11)</sub> | (1,3,2) |
| 1317<sub>(1,3,5,10,12)</sub> | (3,1,2) |
| 1418<sub>(1,4,6,9,11)</sub> | (2,3,1) |
| 1493<sub>(1,5,7,10,12)</sub> | (3,2,1) |
| 1677<sub>(2,3,7,8,13)</sub> | (2,−1,3) |
| 1691<sub>(2,3,8,9,13)</sub> | (−1,2,3) |
| 1949<sub>(3,4,6,7,11)</sub> | (2,−3,1) |
| 2049<sub>(3,5,9,10,12)</sub> | (−3,2,1) |
| 2190<sub>(4,6,7,9,11)</sub> | (−1,3,2) |
| 2300<sub>(5,7,9,10,12)</sub> | (−3,1,2) |

</details>

#### Group T39\* ‡

\* The systems have four to six equations in three unknowns. ‡ The complete solution set requires more than three equations, even up to the permitted transformations.

**Representative** $413_{(1,2,7,9)}$

```math
F(\{1,2,7,9\})=\{(1/2,1/2,-1),\ (-1/2,-1/2,1)\}.
```

<details>
<summary>Show 47 members and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 437<sub>(1,3,4,9)</sub> | (1,3,2) |
| 450<sub>(1,3,6,7)</sub> | (−1,−3,2) |
| 457<sub>(1,3,7,8)</sub> | (1,−2,3) |
| 459<sub>(1,3,7,10)</sub> | (3,1,2) |
| 463<sub>(1,3,8,9)</sub> | (−1,2,3) |
| 470<sub>(1,3,9,12)</sub> | (−3,−1,2) |
| 543<sub>(1,6,7,9)</sub> | (−1,3,2) |
| 570<sub>(1,7,9,12)</sub> | (3,−1,2) |
| 623<sub>(2,3,7,9)</sub> | (−1,−2,3) |
| 779<sub>(3,4,7,9)</sub> | (1,−3,2) |
| 853<sub>(3,7,9,10)</sub> | (−3,1,2) |
| 1117<sub>(1,2,3,7,8)</sub> | (1,−2,3) |
| 1123<sub>(1,2,3,8,9)</sub> | (−1,2,3) |
| 1223<sub>(1,2,7,8,9)</sub> | (1,2,3) |
| 1231<sub>(1,2,7,9,13)</sub> | (1,2,3) |
| 1266<sub>(1,3,4,6,7)</sub> | (−1,−3,2) |
| 1268<sub>(1,3,4,6,9)</sub> | (1,3,2) |
| 1285<sub>(1,3,4,9,11)</sub> | (1,3,2) |
| 1303<sub>(1,3,5,7,10)</sub> | (3,1,2) |
| 1314<sub>(1,3,5,9,12)</sub> | (−3,−1,2) |
| 1325<sub>(1,3,6,7,11)</sub> | (−1,−3,2) |
| 1347<sub>(1,3,7,8,13)</sub> | (1,−2,3) |
| 1353<sub>(1,3,7,10,12)</sub> | (3,1,2) |
| 1361<sub>(1,3,8,9,13)</sub> | (−1,2,3) |
| 1369<sub>(1,3,9,10,12)</sub> | (−3,−1,2) |
| 1407<sub>(1,4,6,7,9)</sub> | (−1,3,2) |
| 1490<sub>(1,5,7,9,12)</sub> | (3,−1,2) |
| 1524<sub>(1,6,7,9,11)</sub> | (−1,3,2) |
| 1564<sub>(1,7,9,10,12)</sub> | (3,−1,2) |
| 1673<sub>(2,3,7,8,9)</sub> | (−1,−2,3) |
| 1681<sub>(2,3,7,9,13)</sub> | (−1,−2,3) |
| 1947<sub>(3,4,6,7,9)</sub> | (1,−3,2) |
| 1973<sub>(3,4,7,9,11)</sub> | (1,−3,2) |
| 2028<sub>(3,5,7,9,10)</sub> | (−3,1,2) |
| 2104<sub>(3,7,9,10,12)</sub> | (−3,1,2) |
| 2469<sub>(1,2,3,7,8,13)</sub> | (1,−2,3) |
| 2483<sub>(1,2,3,8,9,13)</sub> | (−1,2,3) |
| 2678<sub>(1,2,7,8,9,13)</sub> | (1,2,3) |
| 2741<sub>(1,3,4,6,7,11)</sub> | (−1,−3,2) |
| 2750<sub>(1,3,4,6,9,11)</sub> | (1,3,2) |
| 2825<sub>(1,3,5,7,10,12)</sub> | (3,1,2) |
| 2841<sub>(1,3,5,9,10,12)</sub> | (−3,−1,2) |
| 2982<sub>(1,4,6,7,9,11)</sub> | (−1,3,2) |
| 3092<sub>(1,5,7,9,10,12)</sub> | (3,−1,2) |
| 3350<sub>(2,3,7,8,9,13)</sub> | (−1,−2,3) |
| 3696<sub>(3,4,6,7,9,11)</sub> | (1,−3,2) |
| 3806<sub>(3,5,7,9,10,12)</sub> | (−3,1,2) |

</details>

#### Group T40\* ‡

\* The systems have four equations in three unknowns. ‡ The complete solution set requires more than three equations, even up to the permitted transformations.

**Representative** $417_{(1,2,7,13)}$

```math
\begin{aligned}
F(\{1,2,7,13\})&=\bigl\{(-1/2,1/2,1),\ (1/2,-1/2,-1),\ (-1,1,1),\ (1,-1,-1),\\
&\quad (3/2,-1/2,-1),\ (-3/2,1/2,1),\ (1/2,1/2,-1),\ (-1/2,-1/2,1)\bigr\}.
\end{aligned}
```

<details>
<summary>Show 23 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 426<sub>(1,2,9,13)</sub> | (2,1,3) |
| 439<sub>(1,3,4,11)</sub> | (1,3,2) |
| 446<sub>(1,3,5,10)</sub> | (3,1,2) |
| 448<sub>(1,3,5,12)</sub> | (−3,−1,2) |
| 454<sub>(1,3,6,11)</sub> | (−1,−3,2) |
| 505<sub>(1,4,9,11)</sub> | (2,3,1) |
| 523<sub>(1,5,7,10)</sub> | (3,2,1) |
| 525<sub>(1,5,7,12)</sub> | (3,−2,1) |
| 554<sub>(1,6,9,11)</sub> | (−2,3,1) |
| 567<sub>(1,7,8,13)</sub> | (1,−2,3) |
| 581<sub>(1,8,9,13)</sub> | (−2,1,3) |
| 627<sub>(2,3,7,13)</sub> | (−2,−1,3) |
| 636<sub>(2,3,9,13)</sub> | (−1,−2,3) |
| 781<sub>(3,4,7,11)</sub> | (2,−3,1) |
| 817<sub>(3,5,9,10)</sub> | (−3,2,1) |
| 819<sub>(3,5,9,12)</sub> | (−3,−2,1) |
| 830<sub>(3,6,7,11)</sub> | (−2,−3,1) |
| 852<sub>(3,7,8,13)</sub> | (2,−1,3) |
| 866<sub>(3,8,9,13)</sub> | (−1,2,3) |
| 938<sub>(4,7,9,11)</sub> | (1,−3,2) |
| 993<sub>(5,7,9,10)</sub> | (−3,1,2) |
| 995<sub>(5,7,9,12)</sub> | (3,−1,2) |
| 1029<sub>(6,7,9,11)</sub> | (−1,3,2) |

</details>

#### Group T41\* ‡

\* The systems have four equations in three unknowns. ‡ The complete solution set requires more than three equations, even up to the permitted transformations.

**Representative** $422_{(1,2,8,13)}$

```math
\begin{aligned}
F(\{1,2,8,13\})&=\bigl\{(1/2,-1/2,1),\ (-1/2,1/2,-1),\ (-1/2,1/2,1),\ (1/2,-1/2,-1),\\
&\quad (1/2,1/2,-1),\ (-1/2,-1/2,1)\bigr\}.
\end{aligned}
```

<details>
<summary>Show 11 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 490<sub>(1,4,6,11)</sub> | (1,3,2) |
| 537<sub>(1,5,10,12)</sub> | (3,1,2) |
| 632<sub>(2,3,8,13)</sub> | (−1,−2,3) |
| 732<sub>(2,7,8,13)</sub> | (1,−2,3) |
| 746<sub>(2,8,9,13)</sub> | (−1,2,3) |
| 775<sub>(3,4,6,11)</sub> | (−1,−3,2) |
| 822<sub>(3,5,10,12)</sub> | (−3,−1,2) |
| 914<sub>(4,6,7,11)</sub> | (1,−3,2) |
| 923<sub>(4,6,9,11)</sub> | (−1,3,2) |
| 998<sub>(5,7,10,12)</sub> | (3,−1,2) |
| 1014<sub>(5,9,10,12)</sub> | (−3,1,2) |

</details>

#### Group T42\* ‡

\* The systems have four equations in three unknowns. ‡ The complete solution set requires more than three equations, even up to the permitted transformations.

**Representative** $520_{(1,5,6,13)}$

```math
\begin{aligned}
F(\{1,5,6,13\})&=\bigl\{(1,-1,1),\ (-1,1,-1),\ (-1,3,-1),\ (1,-3,1),\\
&\quad (1,-2,1),\ (-1,2,-1)\bigr\}.
\end{aligned}
```

<details>
<summary>Show 11 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 529<sub>(1,5,8,11)</sub> | (1,3,2) |
| 597<sub>(1,11,12,13)</sub> | (2,1,3) |
| 689<sub>(2,5,7,11)</sub> | (1,−3,2) |
| 698<sub>(2,5,9,11)</sub> | (−1,3,2) |
| 770<sub>(3,4,5,13)</sub> | (−1,−2,3) |
| 814<sub>(3,5,8,11)</sub> | (−1,−3,2) |
| 880<sub>(3,10,11,13)</sub> | (−2,−1,3) |
| 904<sub>(4,5,9,13)</sub> | (−1,2,3) |
| 972<sub>(5,6,7,13)</sub> | (1,−2,3) |
| 1075<sub>(7,10,11,13)</sub> | (2,−1,3) |
| 1091<sub>(9,11,12,13)</sub> | (−2,1,3) |

</details>

#### Group T43\* ‡

\* The systems have four equations in three unknowns. ‡ The complete solution set requires more than three equations, even up to the permitted transformations.

**Representative** $540_{(1,5,11,13)}$

```math
\begin{aligned}
F(\{1,5,11,13\})&=\bigl\{(1,1,-1),\ (-1,-1,1),\ (1,-1,1),\ (-1,1,-1),\\
&\quad (-1,1,1),\ (1,-1,-1)\bigr\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| 825<sub>(3,5,11,13)</sub> | (−1,−2,3) |
| 1001<sub>(5,7,11,13)</sub> | (1,−2,3) |
| 1017<sub>(5,9,11,13)</sub> | (−1,2,3) |

#### Group T44\* † ‡

\* The systems have four equations in three unknowns. ‡ The complete solution set requires more than three equations, even up to the permitted transformations. † The explicit alternatives of Theorem 6 omit branches for all 4 systems. In system 551, [Remark 3](#systems-with-additional-solutions) gives 14 triples by intersecting the two sets of 18 triples for systems 131 and 135.

**Representative** $551_{(1,6,8,12)}$

```math
\begin{aligned}
F(\{1,6,8,12\})&=\bigl\{(2/3,2/3,-1/3),\ (-2/3,-2/3,1/3),\ (2/3,-1/3,2/3),\ (-2/3,1/3,-2/3),\\
&\quad (1/3,1/3,1/3),\ (-1/3,-1/3,-1/3),\ (-1/3,2/3,2/3),\ (1/3,-2/3,-2/3),\\
&\quad (2/3,-1/3,-1/3),\ (-2/3,1/3,1/3),\ (1/3,1/3,-2/3),\ (-1/3,-1/3,2/3),\\
&\quad (1/3,-2/3,1/3),\ (-1/3,2/3,-1/3)\bigr\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| 671<sub>(2,4,9,12)</sub> | (−1,2,3) |
| 709<sub>(2,6,7,10)</sub> | (1,−2,3) |
| 785<sub>(3,4,8,10)</sub> | (−1,−2,3) |

#### Group T45\* ‡

\* The systems have four to six equations in three unknowns. ‡ The complete solution set requires more than three equations, even up to the permitted transformations.

**Representative** $648_{(2,4,5,11)}$

```math
F(\{2,4,5,11\})=\{(-1,1,2),\ (1,-1,-2),\ (1,-1,-1),\ (-1,1,1)\}.
```

<details>
<summary>Show 95 members and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 650<sub>(2,4,5,13)</sub> | (1,3,2) |
| 677<sub>(2,4,11,13)</sub> | (−3,−1,2) |
| 683<sub>(2,5,6,11)</sub> | (−1,−2,3) |
| 685<sub>(2,5,6,13)</sub> | (−1,−3,2) |
| 701<sub>(2,5,10,11)</sub> | (−1,−2,3) |
| 703<sub>(2,5,10,13)</sub> | (−1,−3,2) |
| 704<sub>(2,5,11,12)</sub> | (1,2,3) |
| 706<sub>(2,5,12,13)</sub> | (1,3,2) |
| 726<sub>(2,6,11,13)</sub> | (3,1,2) |
| 760<sub>(2,10,11,13)</sub> | (3,1,2) |
| 762<sub>(2,11,12,13)</sub> | (−3,−1,2) |
| 898<sub>(4,5,8,11)</sub> | (1,−2,3) |
| 900<sub>(4,5,8,13)</sub> | (1,−3,2) |
| 905<sub>(4,5,10,11)</sub> | (1,−2,3) |
| 907<sub>(4,5,10,13)</sub> | (1,−3,2) |
| 908<sub>(4,5,11,12)</sub> | (1,2,3) |
| 910<sub>(4,5,12,13)</sub> | (1,3,2) |
| 955<sub>(4,8,11,13)</sub> | (−3,1,2) |
| 964<sub>(4,10,11,13)</sub> | (−3,1,2) |
| 966<sub>(4,11,12,13)</sub> | (−3,−1,2) |
| 975<sub>(5,6,8,11)</sub> | (−1,2,3) |
| 977<sub>(5,6,8,13)</sub> | (−1,3,2) |
| 982<sub>(5,6,10,11)</sub> | (−1,−2,3) |
| 984<sub>(5,6,10,13)</sub> | (−1,−3,2) |
| 985<sub>(5,6,11,12)</sub> | (−1,2,3) |
| 987<sub>(5,6,12,13)</sub> | (−1,3,2) |
| 1007<sub>(5,8,10,11)</sub> | (1,−2,3) |
| 1009<sub>(5,8,10,13)</sub> | (1,−3,2) |
| 1010<sub>(5,8,11,12)</sub> | (−1,2,3) |
| 1012<sub>(5,8,12,13)</sub> | (−1,3,2) |
| 1046<sub>(6,8,11,13)</sub> | (3,−1,2) |
| 1055<sub>(6,10,11,13)</sub> | (3,1,2) |
| 1057<sub>(6,11,12,13)</sub> | (3,−1,2) |
| 1085<sub>(8,10,11,13)</sub> | (−3,1,2) |
| 1087<sub>(8,11,12,13)</sub> | (3,−1,2) |
| 1172<sub>(1,2,4,11,13)</sub> | (−3,−1,2) |
| 1180<sub>(1,2,5,6,13)</sub> | (−1,−3,2) |
| 1198<sub>(1,2,5,10,13)</sub> | (−1,−3,2) |
| 1257<sub>(1,2,11,12,13)</sub> | (−3,−1,2) |
| 1393<sub>(1,4,5,8,11)</sub> | (1,−2,3) |
| 1400<sub>(1,4,5,10,11)</sub> | (1,−2,3) |
| 1461<sub>(1,4,11,12,13)</sub> | (−3,−1,2) |
| 1479<sub>(1,5,6,10,13)</sub> | (−1,−3,2) |
| 1502<sub>(1,5,8,10,11)</sub> | (1,−2,3) |
| 1595<sub>(2,3,4,5,13)</sub> | (1,3,2) |
| 1651<sub>(2,3,5,12,13)</sub> | (1,3,2) |
| 1671<sub>(2,3,6,11,13)</sub> | (3,1,2) |
| 1705<sub>(2,3,10,11,13)</sub> | (3,1,2) |
| 1718<sub>(2,4,5,7,11)</sub> | (1,2,3) |
| 1733<sub>(2,4,5,11,12)</sub> | (1,2,3) |
| 1735<sub>(2,4,5,12,13)</sub> | (1,3,2) |
| 1791<sub>(2,4,11,12,13)</sub> | (−3,−1,2) |
| 1804<sub>(2,5,6,9,11)</sub> | (−1,−2,3) |
| 1807<sub>(2,5,6,10,11)</sub> | (−1,−2,3) |
| 1809<sub>(2,5,6,10,13)</sub> | (−1,−3,2) |
| 1825<sub>(2,5,7,11,12)</sub> | (1,2,3) |
| 1838<sub>(2,5,9,10,11)</sub> | (−1,−2,3) |
| 1880<sub>(2,6,10,11,13)</sub> | (3,1,2) |
| 1945<sub>(3,4,5,12,13)</sub> | (1,3,2) |
| 2010<sub>(3,5,6,8,11)</sub> | (−1,2,3) |
| 2020<sub>(3,5,6,11,12)</sub> | (−1,2,3) |
| 2045<sub>(3,5,8,11,12)</sub> | (−1,2,3) |
| 2090<sub>(3,6,10,11,13)</sub> | (3,1,2) |
| 2161<sub>(4,5,7,11,12)</sub> | (1,2,3) |
| 2167<sub>(4,5,8,9,13)</sub> | (1,−3,2) |
| 2168<sub>(4,5,8,10,11)</sub> | (1,−2,3) |
| 2170<sub>(4,5,8,10,13)</sub> | (1,−3,2) |
| 2176<sub>(4,5,9,10,13)</sub> | (1,−3,2) |
| 2227<sub>(4,7,8,11,13)</sub> | (−3,1,2) |
| 2236<sub>(4,7,10,11,13)</sub> | (−3,1,2) |
| 2246<sub>(4,8,10,11,13)</sub> | (−3,1,2) |
| 2258<sub>(5,6,7,8,13)</sub> | (−1,3,2) |
| 2268<sub>(5,6,7,12,13)</sub> | (−1,3,2) |
| 2276<sub>(5,6,8,11,12)</sub> | (−1,2,3) |
| 2278<sub>(5,6,8,12,13)</sub> | (−1,3,2) |
| 2279<sub>(5,6,9,10,11)</sub> | (−1,−2,3) |
| 2298<sub>(5,7,8,12,13)</sub> | (−1,3,2) |
| 2311<sub>(5,8,9,10,13)</sub> | (1,−3,2) |
| 2348<sub>(6,8,9,11,13)</sub> | (3,−1,2) |
| 2353<sub>(6,8,11,12,13)</sub> | (3,−1,2) |
| 2357<sub>(6,9,11,12,13)</sub> | (3,−1,2) |
| 2366<sub>(7,8,10,11,13)</sub> | (−3,1,2) |
| 2377<sub>(8,9,11,12,13)</sub> | (3,−1,2) |
| 2583<sub>(1,2,4,11,12,13)</sub> | (−3,−1,2) |
| 2601<sub>(1,2,5,6,10,13)</sub> | (−1,−3,2) |
| 2960<sub>(1,4,5,8,10,11)</sub> | (1,−2,3) |
| 3199<sub>(2,3,4,5,12,13)</sub> | (1,3,2) |
| 3344<sub>(2,3,6,10,11,13)</sub> | (3,1,2) |
| 3415<sub>(2,4,5,7,11,12)</sub> | (1,2,3) |
| 3533<sub>(2,5,6,9,10,11)</sub> | (−1,−2,3) |
| 3782<sub>(3,5,6,8,11,12)</sub> | (−1,2,3) |
| 3943<sub>(4,5,8,9,10,13)</sub> | (1,−3,2) |
| 3998<sub>(4,7,8,10,11,13)</sub> | (−3,1,2) |
| 4021<sub>(5,6,7,8,12,13)</sub> | (−1,3,2) |
| 4086<sub>(6,8,9,11,12,13)</sub> | (3,−1,2) |

</details>

#### Group T46\* ‡

\* The systems have four to six equations in three unknowns. ‡ The complete solution set requires more than three equations, even up to the permitted transformations.

**Representative** $652_{(2,4,6,8)}$

```math
\begin{aligned}
F(\{2,4,6,8\})&=\bigl\{(1/2,1/2,1/2),\ (-1/2,-1/2,-1/2),\ (1/2,1/2,-1/2),\ (-1/2,-1/2,1/2),\\
&\quad (1/2,-1/2,1/2),\ (-1/2,1/2,-1/2),\ (1/2,-1/2,-1/2),\ (-1/2,1/2,1/2)\bigr\}.
\end{aligned}
```

<details>
<summary>Show 9 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 748<sub>(2,8,10,12)</sub> | (1,2,3) |
| 927<sub>(4,6,10,12)</sub> | (1,2,3) |
| 1743<sub>(2,4,6,8,10)</sub> | (1,2,3) |
| 1745<sub>(2,4,6,8,12)</sub> | (1,2,3) |
| 1752<sub>(2,4,6,10,12)</sub> | (1,2,3) |
| 1777<sub>(2,4,8,10,12)</sub> | (1,2,3) |
| 1868<sub>(2,6,8,10,12)</sub> | (1,2,3) |
| 2204<sub>(4,6,8,10,12)</sub> | (1,2,3) |
| 3458<sub>(2,4,6,8,10,12)</sub> | (1,2,3) |

</details>

#### Group T47\* ‡

\* The systems have four equations in three unknowns. ‡ The complete solution set requires more than three equations, even up to the permitted transformations.

**Representative** $654_{(2,4,6,10)}$

```math
\begin{aligned}
F(\{2,4,6,10\})&=\bigl\{(1/2,1/2,1/2),\ (-1/2,-1/2,-1/2),\ (1/2,1/2,-1/2),\ (-1/2,-1/2,1/2),\\
&\quad (-1/2,3/2,-1/2),\ (1/2,-3/2,1/2),\ (1/2,-1/2,1/2),\ (-1/2,1/2,-1/2),\\
&\quad (1/2,-1/2,-1/2),\ (-1/2,1/2,1/2)\bigr\}.
\end{aligned}
```

<details>
<summary>Show 11 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 656<sub>(2,4,6,12)</sub> | (−1,−2,3) |
| 665<sub>(2,4,8,10)</sub> | (1,3,2) |
| 667<sub>(2,4,8,12)</sub> | (1,−3,2) |
| 674<sub>(2,4,10,12)</sub> | (2,1,3) |
| 714<sub>(2,6,8,10)</sub> | (−1,3,2) |
| 716<sub>(2,6,8,12)</sub> | (−1,−3,2) |
| 723<sub>(2,6,10,12)</sub> | (−2,−1,3) |
| 918<sub>(4,6,8,10)</sub> | (−1,2,3) |
| 920<sub>(4,6,8,12)</sub> | (1,−2,3) |
| 952<sub>(4,8,10,12)</sub> | (2,−1,3) |
| 1043<sub>(6,8,10,12)</sub> | (−2,1,3) |

</details>

### V · involutive, involutive, involutive, involutive → tripotent

#### Group V1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(a,b,c,d)\in(\mathbb C^\times)^4\mid a+b+c+d\in \{1,-1,0\}\}.
```

<details>
<summary>Show 7 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 2<sub>(2)</sub> | (−1,−2,−3,4) |
| 3<sub>(3)</sub> | (1,2,−3,4) |
| 4<sub>(4)</sub> | (−1,−2,3,4) |
| 5<sub>(5)</sub> | (1,−2,3,4) |
| 6<sub>(6)</sub> | (−1,2,−3,4) |
| 7<sub>(7)</sub> | (1,−2,−3,4) |
| 8<sub>(8)</sub> | (−1,2,3,4) |

</details>

#### Group V2

**Representative** $9_{(1,2)}$

```math
\begin{aligned}
F(\{1,2\})&=\{(a,b,c,d)\in(\mathbb C^\times)^4\mid (a+b+c,d)\in \bigl\{(1/2,1/2),\ (-1/2,-1/2),\ (0,1),\ (0,-1),\\
&\quad (1/2,-1/2),\ (-1/2,1/2)\bigr\}\}.
\end{aligned}
```

<details>
<summary>Show 15 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 10<sub>(1,3)</sub> | (1,2,4,3) |
| 12<sub>(1,5)</sub> | (1,4,2,3) |
| 15<sub>(1,8)</sub> | (4,1,2,3) |
| 17<sub>(2,4)</sub> | (−1,−2,4,3) |
| 19<sub>(2,6)</sub> | (−1,4,−2,3) |
| 20<sub>(2,7)</sub> | (4,−1,−2,3) |
| 22<sub>(3,4)</sub> | (−1,−2,3,4) |
| 24<sub>(3,6)</sub> | (4,1,−2,3) |
| 25<sub>(3,7)</sub> | (1,4,−2,3) |
| 27<sub>(4,5)</sub> | (4,−1,2,3) |
| 30<sub>(4,8)</sub> | (−1,4,2,3) |
| 31<sub>(5,6)</sub> | (1,−2,3,4) |
| 32<sub>(5,7)</sub> | (1,−2,4,3) |
| 35<sub>(6,8)</sub> | (−1,2,4,3) |
| 36<sub>(7,8)</sub> | (−1,2,3,4) |

</details>

#### Group V3

**Representative** $11_{(1,4)}$

```math
\begin{aligned}
F(\{1,4\})&=\{(a,b,c,d)\in(\mathbb C^\times)^4\mid (a+b,c+d)\in \bigl\{(1,0),\ (-1,0),\ (1/2,1/2),\ (-1/2,-1/2),\\
&\quad (0,1),\ (0,-1),\ (1/2,-1/2),\ (-1/2,1/2),\\
&\quad (0,0)\bigr\}\}.
\end{aligned}
```

<details>
<summary>Show 11 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 13<sub>(1,6)</sub> | (1,3,2,4) |
| 14<sub>(1,7)</sub> | (1,3,4,2) |
| 16<sub>(2,3)</sub> | (1,2,−3,4) |
| 18<sub>(2,5)</sub> | (1,−3,2,4) |
| 21<sub>(2,8)</sub> | (−1,3,4,2) |
| 23<sub>(3,5)</sub> | (1,−3,4,2) |
| 26<sub>(3,8)</sub> | (−1,3,2,4) |
| 28<sub>(4,6)</sub> | (−1,−3,4,2) |
| 29<sub>(4,7)</sub> | (−1,−3,2,4) |
| 33<sub>(5,8)</sub> | (−1,2,3,4) |
| 34<sub>(6,7)</sub> | (−1,2,−3,4) |

</details>

#### Group V4

**Representative** $37_{(1,2,3)}$

```math
\begin{aligned}
F(\{1,2,3\})&=\{(a,b,c,d)\in(\mathbb C^\times)^4\mid (a+b,c,d)\in \bigl\{(0,1/2,1/2),\ (0,-1/2,-1/2),\ (-1/2,1,1/2),\\
&\quad (1/2,-1,-1/2),\ (-1/2,1/2,1),\ (1/2,-1/2,-1),\\
&\quad (-1,1,1),\ (1,-1,-1),\ (1,-1/2,-1/2),\\
&\quad (-1,1/2,1/2),\ (0,1/2,-1/2),\ (0,-1/2,1/2)\bigr\}\}.
\end{aligned}
```

<details>
<summary>Show 47 members and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 38<sub>(1,2,4)</sub> | (−1,−2,−3,4) |
| 39<sub>(1,2,5)</sub> | (1,3,2,4) |
| 40<sub>(1,2,6)</sub> | (−1,−3,−2,4) |
| 41<sub>(1,2,7)</sub> | (−3,−1,−2,4) |
| 42<sub>(1,2,8)</sub> | (3,1,2,4) |
| 43<sub>(1,3,4)</sub> | (1,2,−3,4) |
| 44<sub>(1,3,5)</sub> | (1,3,4,2) |
| 45<sub>(1,3,6)</sub> | (3,1,−4,2) |
| 46<sub>(1,3,7)</sub> | (1,3,−4,2) |
| 47<sub>(1,3,8)</sub> | (3,1,4,2) |
| 48<sub>(1,4,5)</sub> | (3,−4,1,2) |
| 51<sub>(1,4,8)</sub> | (−3,4,1,2) |
| 52<sub>(1,5,6)</sub> | (1,−3,2,4) |
| 53<sub>(1,5,7)</sub> | (1,−3,4,2) |
| 54<sub>(1,5,8)</sub> | (3,4,1,2) |
| 56<sub>(1,6,8)</sub> | (−3,1,4,2) |
| 57<sub>(1,7,8)</sub> | (−3,1,2,4) |
| 58<sub>(2,3,4)</sub> | (−1,−2,3,4) |
| 60<sub>(2,3,6)</sub> | (−3,4,−1,2) |
| 61<sub>(2,3,7)</sub> | (3,−4,−1,2) |
| 63<sub>(2,4,5)</sub> | (−3,−1,4,2) |
| 64<sub>(2,4,6)</sub> | (−1,−3,−4,2) |
| 65<sub>(2,4,7)</sub> | (−3,−1,−4,2) |
| 66<sub>(2,4,8)</sub> | (−1,−3,4,2) |
| 67<sub>(2,5,6)</sub> | (−1,3,−2,4) |
| 68<sub>(2,5,7)</sub> | (3,−1,−4,2) |
| 70<sub>(2,6,7)</sub> | (−3,−4,−1,2) |
| 71<sub>(2,6,8)</sub> | (−1,3,−4,2) |
| 72<sub>(2,7,8)</sub> | (3,−1,−2,4) |
| 73<sub>(3,4,5)</sub> | (−3,−1,2,4) |
| 74<sub>(3,4,6)</sub> | (3,1,−2,4) |
| 75<sub>(3,4,7)</sub> | (1,3,−2,4) |
| 76<sub>(3,4,8)</sub> | (−1,−3,2,4) |
| 77<sub>(3,5,6)</sub> | (−3,1,−2,4) |
| 78<sub>(3,5,7)</sub> | (1,−3,−4,2) |
| 80<sub>(3,6,7)</sub> | (3,4,−1,2) |
| 81<sub>(3,6,8)</sub> | (−3,1,−4,2) |
| 82<sub>(3,7,8)</sub> | (1,−3,−2,4) |
| 83<sub>(4,5,6)</sub> | (3,−1,2,4) |
| 84<sub>(4,5,7)</sub> | (3,−1,4,2) |
| 85<sub>(4,5,8)</sub> | (−3,−4,1,2) |
| 87<sub>(4,6,8)</sub> | (−1,3,4,2) |
| 88<sub>(4,7,8)</sub> | (−1,3,2,4) |
| 89<sub>(5,6,7)</sub> | (1,−2,3,4) |
| 90<sub>(5,6,8)</sub> | (−1,2,−3,4) |
| 91<sub>(5,7,8)</sub> | (1,−2,−3,4) |
| 92<sub>(6,7,8)</sub> | (−1,2,3,4) |

</details>

#### Group V5 †

† The explicit alternatives of Theorem 7 omit branches for all 8 systems.

**Representative** $49_{(1,4,6)}$

```math
\begin{aligned}
F(\{1,4,6\})&=\{(a,b,c,d)\in(\mathbb C^\times)^4\mid (a-d,b+d,c+d)\in \bigl\{(1,0,0),\ (-1,0,0),\ (1/2,1/2,0),\\
&\quad (-1/2,-1/2,0),\ (0,1,0),\ (0,-1,0),\\
&\quad (1/2,0,1/2),\ (-1/2,0,-1/2),\ (0,1/2,1/2),\\
&\quad (0,-1/2,-1/2),\ (-1/2,1,1/2),\ (1/2,-1,-1/2),\\
&\quad (0,0,1),\ (0,0,-1),\ (-1/2,1/2,1),\\
&\quad (1/2,-1/2,-1),\ (-1,1,1),\ (1,-1,-1),\\
&\quad (1,-1/2,-1/2),\ (-1,1/2,1/2),\ (1/2,0,-1/2),\\
&\quad (-1/2,0,1/2),\ (0,1/2,-1/2),\ (0,-1/2,1/2),\\
&\quad (1/2,-1/2,0),\ (-1/2,1/2,0),\ (0,0,0)\bigr\}\}.
\end{aligned}
```

<details>
<summary>Show 7 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 50<sub>(1,4,7)</sub> | (−1,−2,3,4) |
| 55<sub>(1,6,7)</sub> | (−1,2,−3,4) |
| 59<sub>(2,3,5)</sub> | (−1,−2,−3,4) |
| 62<sub>(2,3,8)</sub> | (1,2,−3,4) |
| 69<sub>(2,5,8)</sub> | (1,−2,3,4) |
| 79<sub>(3,5,8)</sub> | (−1,2,3,4) |
| 86<sub>(4,6,7)</sub> | (1,−2,−3,4) |

</details>

#### Group V6

**Representative** $93_{(1,2,3,4)}$

```math
\begin{aligned}
F(\{1,2,3,4\})&=\{(a,b,c,d)\in(\mathbb C^\times)^4\mid (a+b,c,d)\in \bigl\{(0,1/2,1/2),\ (0,-1/2,-1/2),\ (0,1/2,-1/2),\\
&\quad (0,-1/2,1/2)\bigr\}\}.
\end{aligned}
```

<details>
<summary>Show 11 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 102<sub>(1,2,5,6)</sub> | (1,3,2,4) |
| 107<sub>(1,2,7,8)</sub> | (3,1,2,4) |
| 113<sub>(1,3,5,7)</sub> | (1,3,4,2) |
| 116<sub>(1,3,6,8)</sub> | (3,1,4,2) |
| 120<sub>(1,4,5,8)</sub> | (3,4,1,2) |
| 135<sub>(2,3,6,7)</sub> | (3,4,−1,2) |
| 139<sub>(2,4,5,7)</sub> | (3,−1,4,2) |
| 142<sub>(2,4,6,8)</sub> | (−1,3,4,2) |
| 148<sub>(3,4,5,6)</sub> | (3,−1,2,4) |
| 153<sub>(3,4,7,8)</sub> | (−1,3,2,4) |
| 162<sub>(5,6,7,8)</sub> | (−1,2,3,4) |

</details>

#### Group V7

**Representative** $94_{(1,2,3,5)}$

```math
\begin{aligned}
F(\{1,2,3,5\})&=\bigl\{(-1/2,1/2,1/2,1/2),\ (1/2,-1/2,-1/2,-1/2),\ (-1,1,1/2,1/2),\\
&\quad (1,-1,-1/2,-1/2),\ (-1,1/2,1,1/2),\ (1,-1/2,-1,-1/2),\\
&\quad (-3/2,1,1,1/2),\ (3/2,-1,-1,-1/2),\ (-1,1/2,1/2,1),\\
&\quad (1,-1/2,-1/2,-1),\ (-3/2,1,1/2,1),\ (3/2,-1,-1/2,-1),\\
&\quad (-3/2,1/2,1,1),\ (3/2,-1/2,-1,-1),\ (-2,1,1,1),\\
&\quad (2,-1,-1,-1),\ (3/2,-1/2,-1/2,-1/2),\ (-3/2,1/2,1/2,1/2),\\
&\quad (1/2,1/2,-1/2,-1/2),\ (-1/2,-1/2,1/2,1/2),\ (1/2,-1/2,1/2,-1/2),\\
&\quad (-1/2,1/2,-1/2,1/2),\ (-1/2,1/2,1/2,-1/2),\ (1/2,-1/2,-1/2,1/2)\bigr\}.
\end{aligned}
```

<details>
<summary>Show 31 members and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 97<sub>(1,2,3,8)</sub> | (2,1,3,4) |
| 99<sub>(1,2,4,6)</sub> | (−1,−2,−3,4) |
| 100<sub>(1,2,4,7)</sub> | (−2,−1,−3,4) |
| 104<sub>(1,2,5,8)</sub> | (2,3,1,4) |
| 105<sub>(1,2,6,7)</sub> | (−2,−3,−1,4) |
| 109<sub>(1,3,4,6)</sub> | (2,1,−3,4) |
| 110<sub>(1,3,4,7)</sub> | (1,2,−3,4) |
| 114<sub>(1,3,5,8)</sub> | (2,3,4,1) |
| 115<sub>(1,3,6,7)</sub> | (2,3,−4,1) |
| 118<sub>(1,4,5,6)</sub> | (2,−3,1,4) |
| 119<sub>(1,4,5,7)</sub> | (2,−3,4,1) |
| 122<sub>(1,4,6,8)</sub> | (−2,3,4,1) |
| 123<sub>(1,4,7,8)</sub> | (−2,3,1,4) |
| 124<sub>(1,5,6,7)</sub> | (1,−2,3,4) |
| 127<sub>(1,6,7,8)</sub> | (−2,1,3,4) |
| 128<sub>(2,3,4,5)</sub> | (−2,−1,3,4) |
| 131<sub>(2,3,4,8)</sub> | (−1,−2,3,4) |
| 132<sub>(2,3,5,6)</sub> | (−2,3,−1,4) |
| 133<sub>(2,3,5,7)</sub> | (2,−3,−4,1) |
| 136<sub>(2,3,6,8)</sub> | (−2,3,−4,1) |
| 137<sub>(2,3,7,8)</sub> | (2,−3,−1,4) |
| 140<sub>(2,4,5,8)</sub> | (−2,−3,4,1) |
| 141<sub>(2,4,6,7)</sub> | (−2,−3,−4,1) |
| 145<sub>(2,5,6,8)</sub> | (−1,2,−3,4) |
| 146<sub>(2,5,7,8)</sub> | (2,−1,−3,4) |
| 150<sub>(3,4,5,8)</sub> | (−2,−3,1,4) |
| 151<sub>(3,4,6,7)</sub> | (2,3,−1,4) |
| 155<sub>(3,5,6,8)</sub> | (−2,1,−3,4) |
| 156<sub>(3,5,7,8)</sub> | (1,−2,−3,4) |
| 158<sub>(4,5,6,7)</sub> | (2,−1,3,4) |
| 161<sub>(4,6,7,8)</sub> | (−1,2,3,4) |

</details>

#### Group V8 †

† The explicit alternatives of Theorem 7 omit branches for all members except systems 95 and 96.

**Representative** $95_{(1,2,3,6)}$

```math
\begin{aligned}
F(\{1,2,3,6\})&=\bigl\{(1/2,-1/2,1/2,1/2),\ (-1/2,1/2,-1/2,-1/2),\ (-1/2,1/2,1/2,1/2),\\
&\quad (1/2,-1/2,-1/2,-1/2),\ (-1,1/2,1,1/2),\ (1,-1/2,-1,-1/2),\\
&\quad (1/2,-1,1/2,1),\ (-1/2,1,-1/2,-1),\ (-1/2,-1/2,1,1),\\
&\quad (1/2,1/2,-1,-1),\ (1/2,1/2,-1/2,-1/2),\ (-1/2,-1/2,1/2,1/2),\\
&\quad (-1/2,1/2,1/2,-1/2),\ (1/2,-1/2,-1/2,1/2),\ (-1,1,1/2,-1/2),\\
&\quad (1,-1,-1/2,1/2)\bigr\}.
\end{aligned}
```

<details>
<summary>Show 23 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 96<sub>(1,2,3,7)</sub> | (1,2,4,3) |
| 98<sub>(1,2,4,5)</sub> | (−1,−2,−3,4) |
| 101<sub>(1,2,4,8)</sub> | (−1,−2,−4,3) |
| 103<sub>(1,2,5,7)</sub> | (1,4,2,3) |
| 106<sub>(1,2,6,8)</sub> | (−1,−4,−2,3) |
| 108<sub>(1,3,4,5)</sub> | (1,2,−4,3) |
| 111<sub>(1,3,4,8)</sub> | (1,2,−3,4) |
| 112<sub>(1,3,5,6)</sub> | (1,−4,2,3) |
| 117<sub>(1,3,7,8)</sub> | (1,−4,−2,3) |
| 125<sub>(1,5,6,8)</sub> | (−1,2,−3,4) |
| 126<sub>(1,5,7,8)</sub> | (1,−2,−4,3) |
| 129<sub>(2,3,4,6)</sub> | (−1,−2,4,3) |
| 130<sub>(2,3,4,7)</sub> | (−1,−2,3,4) |
| 138<sub>(2,4,5,6)</sub> | (−1,4,−2,3) |
| 143<sub>(2,4,7,8)</sub> | (−1,4,2,3) |
| 144<sub>(2,5,6,7)</sub> | (1,−2,3,4) |
| 147<sub>(2,6,7,8)</sub> | (−1,2,4,3) |
| 149<sub>(3,4,5,7)</sub> | (1,4,−2,3) |
| 152<sub>(3,4,6,8)</sub> | (−1,−4,2,3) |
| 154<sub>(3,5,6,7)</sub> | (1,−2,4,3) |
| 157<sub>(3,6,7,8)</sub> | (−1,2,3,4) |
| 159<sub>(4,5,6,8)</sub> | (−1,2,−4,3) |
| 160<sub>(4,5,7,8)</sub> | (1,−2,−3,4) |

</details>

#### Group V9

**Representative** $121_{(1,4,6,7)}$

```math
\begin{aligned}
F(\{1,4,6,7\})&=\bigl\{(3/4,1/4,1/4,-1/4),\ (-3/4,-1/4,-1/4,1/4),\ (1/2,1/2,1/2,-1/2),\\
&\quad (-1/2,-1/2,-1/2,1/2),\ (3/4,1/4,-1/4,1/4),\ (-3/4,-1/4,1/4,-1/4),\\
&\quad (1/4,3/4,1/4,-1/4),\ (-1/4,-3/4,-1/4,1/4),\ (1/2,1/2,-1/2,1/2),\\
&\quad (-1/2,-1/2,1/2,-1/2),\ (1/4,3/4,-1/4,1/4),\ (-1/4,-3/4,1/4,-1/4),\\
&\quad (3/4,-1/4,1/4,1/4),\ (-3/4,1/4,-1/4,-1/4),\ (1/4,1/4,3/4,-1/4),\\
&\quad (-1/4,-1/4,-3/4,1/4),\ (1/4,1/4,1/4,1/4),\ (-1/4,-1/4,-1/4,-1/4),\\
&\quad (1/4,1/4,-1/4,3/4),\ (-1/4,-1/4,1/4,-3/4),\ (-1/4,3/4,1/4,1/4),\\
&\quad (1/4,-3/4,-1/4,-1/4),\ (1/2,-1/2,1/2,1/2),\ (-1/2,1/2,-1/2,-1/2),\\
&\quad (1/4,-1/4,3/4,1/4),\ (-1/4,1/4,-3/4,-1/4),\ (1/4,-1/4,1/4,3/4),\\
&\quad (-1/4,1/4,-1/4,-3/4),\ (-1/4,1/4,3/4,1/4),\ (1/4,-1/4,-3/4,-1/4),\\
&\quad (-1/4,1/4,1/4,3/4),\ (1/4,-1/4,-1/4,-3/4),\ (-1/2,1/2,1/2,1/2),\\
&\quad (1/2,-1/2,-1/2,-1/2),\ (3/4,-1/4,-1/4,-1/4),\ (-3/4,1/4,1/4,1/4),\\
&\quad (1/4,1/4,1/4,-3/4),\ (-1/4,-1/4,-1/4,3/4),\ (1/4,1/4,-1/4,-1/4),\\
&\quad (-1/4,-1/4,1/4,1/4),\ (1/4,1/4,-3/4,1/4),\ (-1/4,-1/4,3/4,-1/4),\\
&\quad (-1/4,3/4,-1/4,-1/4),\ (1/4,-3/4,1/4,1/4),\ (1/4,-1/4,1/4,-1/4),\\
&\quad (-1/4,1/4,-1/4,1/4),\ (1/4,-1/4,-1/4,1/4),\ (-1/4,1/4,1/4,-1/4)\bigr\}.
\end{aligned}
```

| Member | $\tau$ |
| --- | --- |
| 134<sub>(2,3,5,8)</sub> | (−1,2,3,4) |

#### Group V10\* † ‡

\* The systems have five equations in four unknowns. ‡ The complete solution set requires more than four equations, even up to the permitted transformations. † The explicit alternatives of Theorem 7 omit branches for all members except system 170.

**Representative** $163_{(1,2,3,4,5)}$

```math
\begin{aligned}
F(\{1,2,3,4,5\})&=\bigl\{(-1/2,1/2,1/2,1/2),\ (-1,1,1/2,1/2),\ (1/2,-1/2,-1/2,-1/2),\\
&\quad (1,-1,-1/2,-1/2),\ (1/2,-1/2,1/2,-1/2),\ (-1/2,1/2,1/2,-1/2),\\
&\quad (-1/2,1/2,-1/2,1/2),\ (1/2,-1/2,-1/2,1/2)\bigr\}.
\end{aligned}
```

<details>
<summary>Show 47 members and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 164<sub>(1,2,3,4,6)</sub> | (−1,−2,−3,4) |
| 165<sub>(1,2,3,4,7)</sub> | (1,2,−3,4) |
| 166<sub>(1,2,3,4,8)</sub> | (−1,−2,3,4) |
| 167<sub>(1,2,3,5,6)</sub> | (1,3,2,4) |
| 168<sub>(1,2,3,5,7)</sub> | (1,3,4,2) |
| 170<sub>(1,2,3,6,7)</sub> | (−3,−4,−1,2) |
| 171<sub>(1,2,3,6,8)</sub> | (3,1,4,2) |
| 172<sub>(1,2,3,7,8)</sub> | (3,1,2,4) |
| 173<sub>(1,2,4,5,6)</sub> | (−1,−3,−2,4) |
| 174<sub>(1,2,4,5,7)</sub> | (−3,−1,−4,2) |
| 175<sub>(1,2,4,5,8)</sub> | (3,4,1,2) |
| 177<sub>(1,2,4,6,8)</sub> | (−1,−3,−4,2) |
| 178<sub>(1,2,4,7,8)</sub> | (−3,−1,−2,4) |
| 179<sub>(1,2,5,6,7)</sub> | (1,−3,2,4) |
| 180<sub>(1,2,5,6,8)</sub> | (−1,3,−2,4) |
| 181<sub>(1,2,5,7,8)</sub> | (3,−1,−2,4) |
| 182<sub>(1,2,6,7,8)</sub> | (−3,1,2,4) |
| 183<sub>(1,3,4,5,6)</sub> | (3,1,−2,4) |
| 184<sub>(1,3,4,5,7)</sub> | (1,3,−4,2) |
| 185<sub>(1,3,4,5,8)</sub> | (−3,−4,1,2) |
| 187<sub>(1,3,4,6,8)</sub> | (3,1,−4,2) |
| 188<sub>(1,3,4,7,8)</sub> | (1,3,−2,4) |
| 189<sub>(1,3,5,6,7)</sub> | (1,−3,4,2) |
| 190<sub>(1,3,5,6,8)</sub> | (−3,1,−4,2) |
| 191<sub>(1,3,5,7,8)</sub> | (1,−3,−4,2) |
| 192<sub>(1,3,6,7,8)</sub> | (−3,1,4,2) |
| 194<sub>(1,4,5,6,8)</sub> | (3,−4,1,2) |
| 195<sub>(1,4,5,7,8)</sub> | (−3,4,1,2) |
| 197<sub>(1,5,6,7,8)</sub> | (1,−2,3,4) |
| 198<sub>(2,3,4,5,6)</sub> | (−3,−1,2,4) |
| 199<sub>(2,3,4,5,7)</sub> | (−3,−1,4,2) |
| 201<sub>(2,3,4,6,7)</sub> | (3,4,−1,2) |
| 202<sub>(2,3,4,6,8)</sub> | (−1,−3,4,2) |
| 203<sub>(2,3,4,7,8)</sub> | (−1,−3,2,4) |
| 204<sub>(2,3,5,6,7)</sub> | (−3,4,−1,2) |
| 207<sub>(2,3,6,7,8)</sub> | (3,−4,−1,2) |
| 208<sub>(2,4,5,6,7)</sub> | (3,−1,4,2) |
| 209<sub>(2,4,5,6,8)</sub> | (−1,3,−4,2) |
| 210<sub>(2,4,5,7,8)</sub> | (3,−1,−4,2) |
| 211<sub>(2,4,6,7,8)</sub> | (−1,3,4,2) |
| 212<sub>(2,5,6,7,8)</sub> | (−1,2,−3,4) |
| 213<sub>(3,4,5,6,7)</sub> | (3,−1,2,4) |
| 214<sub>(3,4,5,6,8)</sub> | (−3,1,−2,4) |
| 215<sub>(3,4,5,7,8)</sub> | (1,−3,−2,4) |
| 216<sub>(3,4,6,7,8)</sub> | (−1,3,2,4) |
| 217<sub>(3,5,6,7,8)</sub> | (1,−2,−3,4) |
| 218<sub>(4,5,6,7,8)</sub> | (−1,2,3,4) |

</details>

#### Group V11\* † ‡

\* The systems have five equations in four unknowns. ‡ The complete solution set requires more than four equations, even up to the permitted transformations. † The explicit alternatives of Theorem 7 omit branches for systems 169 and 176.

**Representative** $169_{(1,2,3,5,8)}$

```math
\begin{aligned}
F(\{1,2,3,5,8\})&=\bigl\{(1/2,1/2,-1/2,-1/2),\ (-1/2,-1/2,1/2,1/2),\ (1/2,-1/2,1/2,-1/2),\\
&\quad (-1/2,1/2,-1/2,1/2),\ (-1/2,1/2,1/2,-1/2),\ (1/2,-1/2,-1/2,1/2)\bigr\}.
\end{aligned}
```

<details>
<summary>Show 7 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 176<sub>(1,2,4,6,7)</sub> | (−1,−2,−3,4) |
| 186<sub>(1,3,4,6,7)</sub> | (1,2,−3,4) |
| 193<sub>(1,4,5,6,7)</sub> | (1,−2,3,4) |
| 196<sub>(1,4,6,7,8)</sub> | (−1,2,3,4) |
| 200<sub>(2,3,4,5,8)</sub> | (−1,−2,3,4) |
| 205<sub>(2,3,5,6,8)</sub> | (−1,2,−3,4) |
| 206<sub>(2,3,5,7,8)</sub> | (1,−2,−3,4) |

</details>

#### Group V12\* † ‡

\* The systems have six equations in four unknowns. ‡ The complete solution set requires more than four equations, even up to the permitted transformations. † The explicit alternatives of Theorem 7 omit branches for all members except system 246.

**Representative** $219_{(1,2,3,4,5,6)}$

```math
\begin{aligned}
F(\{1,2,3,4,5,6\})&=\bigl\{(-1/2,1/2,1/2,1/2),\ (1/2,-1/2,-1/2,-1/2),\ (-1/2,1/2,1/2,-1/2),\\
&\quad (1/2,-1/2,-1/2,1/2)\bigr\}.
\end{aligned}
```

<details>
<summary>Show 15 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 220<sub>(1,2,3,4,5,7)</sub> | (1,2,4,3) |
| 223<sub>(1,2,3,4,6,8)</sub> | (−1,−2,4,3) |
| 224<sub>(1,2,3,4,7,8)</sub> | (−1,−2,3,4) |
| 225<sub>(1,2,3,5,6,7)</sub> | (1,4,2,3) |
| 228<sub>(1,2,3,6,7,8)</sub> | (4,1,2,3) |
| 230<sub>(1,2,4,5,6,8)</sub> | (−1,4,−2,3) |
| 231<sub>(1,2,4,5,7,8)</sub> | (4,−1,−2,3) |
| 233<sub>(1,2,5,6,7,8)</sub> | (1,−2,3,4) |
| 235<sub>(1,3,4,5,6,8)</sub> | (4,1,−2,3) |
| 236<sub>(1,3,4,5,7,8)</sub> | (1,4,−2,3) |
| 238<sub>(1,3,5,6,7,8)</sub> | (1,−2,4,3) |
| 240<sub>(2,3,4,5,6,7)</sub> | (4,−1,2,3) |
| 243<sub>(2,3,4,6,7,8)</sub> | (−1,4,2,3) |
| 245<sub>(2,4,5,6,7,8)</sub> | (−1,2,4,3) |
| 246<sub>(3,4,5,6,7,8)</sub> | (−1,2,3,4) |

</details>

#### Group V13\* † ‡

\* The systems have six equations in four unknowns. ‡ The complete solution set requires more than four equations, even up to the permitted transformations. † The explicit alternatives of Theorem 7 omit branches for systems 221, 222, 226, 227, 229 and 232.

**Representative** $221_{(1,2,3,4,5,8)}$

```math
\begin{aligned}
F(\{1,2,3,4,5,8\})&=\bigl\{(1/2,-1/2,1/2,-1/2),\ (-1/2,1/2,1/2,-1/2),\ (-1/2,1/2,-1/2,1/2),\\
&\quad (1/2,-1/2,-1/2,1/2)\bigr\}.
\end{aligned}
```

<details>
<summary>Show 11 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 222<sub>(1,2,3,4,6,7)</sub> | (1,2,−3,4) |
| 226<sub>(1,2,3,5,6,8)</sub> | (1,3,2,4) |
| 227<sub>(1,2,3,5,7,8)</sub> | (1,3,4,2) |
| 229<sub>(1,2,4,5,6,7)</sub> | (1,−3,2,4) |
| 232<sub>(1,2,4,6,7,8)</sub> | (−1,3,4,2) |
| 234<sub>(1,3,4,5,6,7)</sub> | (1,−3,4,2) |
| 237<sub>(1,3,4,6,7,8)</sub> | (−1,3,2,4) |
| 239<sub>(1,4,5,6,7,8)</sub> | (−1,2,3,4) |
| 241<sub>(2,3,4,5,6,8)</sub> | (−1,−3,4,2) |
| 242<sub>(2,3,4,5,7,8)</sub> | (−1,−3,2,4) |
| 244<sub>(2,3,5,6,7,8)</sub> | (−1,2,−3,4) |

</details>

#### Group V14\* † ‡

\* The systems have seven equations in four unknowns. ‡ The complete solution set requires more than four equations, even up to the permitted transformations. † The explicit alternatives of Theorem 7 omit branches for all members except systems 253 and 254.

**Representative** $247_{(1,2,3,4,5,6,7)}$

```math
F(\{1,2,3,4,5,6,7\})=\{(-1/2,1/2,1/2,1/2),\ (1/2,-1/2,-1/2,-1/2)\}.
```

<details>
<summary>Show 7 other systems and their transformations</summary>

| Member | $\tau$ |
| --- | --- |
| 248<sub>(1,2,3,4,5,6,8)</sub> | (−1,−2,−3,4) |
| 249<sub>(1,2,3,4,5,7,8)</sub> | (1,2,−3,4) |
| 250<sub>(1,2,3,4,6,7,8)</sub> | (−1,−2,3,4) |
| 251<sub>(1,2,3,5,6,7,8)</sub> | (1,−2,3,4) |
| 252<sub>(1,2,4,5,6,7,8)</sub> | (−1,2,−3,4) |
| 253<sub>(1,3,4,5,6,7,8)</sub> | (1,−2,−3,4) |
| 254<sub>(2,3,4,5,6,7,8)</sub> | (−1,2,3,4) |

</details>

## Statistics, ZMC and NS

<details>
<summary>Show the counts, systems with zero columns and systems with no solution</summary>

### Statistics

C has nine labelled rows and 511 nonempty subsets. The nine singletons and 36 pairs give the first 45 tests. The other 466 subsets require all their row conditions. The numerical counts below concern D, T and V.

| Quantity | D | T | V |
| --- | --- | --- | --- |
| One-row equations | 5 | 13 | 8 |
| All systems | 31 | 8,191 | 255 |
| Systems solved by RREF | 15 | 377 | 162 |
| Intersections | 10 | 1,701 | 93 |
| Feasible systems | 15 | 1,899 | 254 |
| Groups | 4 | 47 | 14 |
| Groups consisting entirely of overdetermined systems | 0 (0.00%) | 18 (38.30%) | 5 (35.71%) |
| Groups containing at least one overdetermined system | 0 (0.00%) | 21 (44.68%) | 5 (35.71%) |

The counts refer to the complete catalogues over $\mathbb C$ before the restrictions of the paper are imposed. Each percentage refers to the groups in the same column.

### ZMC

For variable roots, a column is zero precisely when every occupied entry in it is zero. Where a zero input is allowed, delete that column and leave its coefficient arbitrary and nonzero.

The following systems have a zero column. A zero column requires the corresponding input to vanish.

| Catalogue | System | Feasible systems |
| --- | --- | --- |
| D | $4_{(4)}$, $5_{(5)}$ | 4, 5 |
| T | 2, 4–6, 8, 10–13, 28, 31, 34, 47, 48, 55, 56, 58, 61, 63, 70, 79, 86–91, 179, 182, 200, 258, 265, 272, 300, 309, 374–377, 694, 889, 1092 | 2, 4–6, 8, 10–13, 28, 31, 34, 47, 48, 55, 56, 58, 61, 63, 70, 79, 86–91, 182, 265, 300, 309, 375, 377 |
| V | None | None |

### NS

For C a support is infeasible if every assignment fails the row equations or forces a zero coefficient.

The following systems have no admissible solution.

<details>
<summary>T · All 6,292 system numbers</summary>

~~~text
179, 200, 258, 272, 374, 376, 389, 391–393, 399, 405, 406,
410, 414, 419–421, 425, 428, 436, 438, 444, 451, 455, 458,
464–466, 478, 487, 489, 491, 492, 502, 506, 509, 514, 515,
519, 530, 542, 544, 546–550, 552, 555, 558, 560, 562, 566,
580, 583, 585, 587, 591, 593, 594, 596, 599, 601–603, 609,
615, 616, 620, 624, 629–631, 635, 638, 643, 645–647, 651, 653,
655, 657–660, 664, 666, 668–670, 672, 673, 675, 679, 680, 684,
686–688, 692–696, 699, 702, 707, 708, 710–713, 715, 717, 720, 725,
727, 729–731, 733–735, 737–739, 743–745, 747, 749–752, 754, 756, 758, 759,
761, 763, 765–767, 772, 774, 776–778, 780, 784, 786–789, 791–795, 813,
829, 834, 843, 849, 857, 859, 863, 867–869, 879, 881, 883–889,
899, 903, 906, 911, 913, 915–917, 919, 921, 922, 924–926, 928–931,
935, 939, 942, 949, 954, 956, 958, 960, 962, 963, 965,
969, 974, 983, 1008, 1019, 1021, 1024, 1028, 1032–1034, 1038, 1042,
1044, 1049, 1054, 1056, 1063, 1074, 1076, 1079, 1084, 1086, 1088,
1090, 1092, 1094, 1096–1098, 1104, 1110, 1111, 1115, 1118, 1119, 1124–1126,
1130, 1133, 1138, 1140–1142, 1146–1155, 1159–1170, 1174, 1175, 1179, 1181–1183, 1187–1191,
1194, 1197, 1202–1212, 1215, 1218, 1220, 1222, 1224–1226, 1228–1230, 1232–1234, 1238–1240,
1242–1247, 1249, 1251, 1253, 1254, 1256, 1258, 1260–1262, 1267, 1269, 1271–1275,
1279–1284, 1286–1290, 1294, 1295, 1299, 1301, 1302, 1307–1311, 1322–1324, 1326–1332, 1335,
1338, 1340, 1342–1346, 1348–1352, 1354, 1358–1360, 1362–1367, 1371, 1373, 1374, 1376,
1378–1384, 1394, 1398, 1401, 1406, 1408, 1410–1417, 1419–1426, 1430, 1434, 1437,
1444, 1447, 1449, 1451, 1453, 1455, 1457, 1458, 1460, 1462–1472, 1475,
1478, 1480, 1482, 1486, 1500, 1503, 1505, 1507, 1511, 1513, 1514,
1516, 1518–1523, 1525–1542, 1544, 1546, 1548, 1549, 1551, 1552, 1555, 1558,
1560, 1562, 1566, 1568, 1569, 1571, 1574, 1576, 1578, 1579, 1581–1583,
1585–1588, 1590–1592, 1596–1605, 1609–1620, 1624, 1625, 1629, 1631–1633, 1637–1641, 1644, 1647,
1652–1662, 1665, 1668, 1670, 1672, 1674–1676, 1678–1680, 1682–1684, 1688–1690, 1692–1697, 1699,
1701, 1703, 1704, 1706, 1708–1717, 1721–1732, 1736–1742, 1744, 1746–1751, 1753–1768, 1772–1776,
1778–1790, 1792–1802, 1805, 1808, 1810, 1812–1824, 1828–1837, 1839, 1841, 1843, 1844,
1846, 1848–1867, 1869–1872, 1874, 1876, 1878, 1879, 1881–1885, 1887–1901, 1903–1913, 1915–1927,
1931–1942, 1946, 1948, 1950–1957, 1959–1972, 1974–1978, 1982–2000, 2004, 2009, 2018, 2024,
2032, 2034, 2038, 2042–2044, 2054, 2056, 2059, 2063, 2067–2069, 2073, 2077–2079,
2084, 2089, 2091, 2093, 2097–2099, 2103, 2105, 2109–2111, 2113–2115, 2119–2121, 2123,
2125, 2127–2148, 2152, 2156, 2159, 2166, 2169, 2171, 2173, 2175, 2177,
2179, 2180, 2182, 2184–2189, 2191–2203, 2205–2218, 2221, 2224, 2226, 2228, 2230,
2232, 2234, 2235, 2237, 2240, 2242, 2244, 2245, 2247–2249, 2251–2253, 2255,
2259, 2263–2265, 2269, 2273–2275, 2280, 2285, 2287, 2294, 2305, 2307, 2310,
2315, 2317, 2319, 2321, 2323, 2324, 2328–2330, 2334–2336, 2340–2342, 2344–2346, 2350–2352,
2354, 2356, 2358, 2360, 2365, 2367, 2369, 2371, 2373, 2374, 2376,
2378–2380, 2382–2384, 2388–2397, 2401–2412, 2416, 2417, 2421, 2423–2425, 2429–2433, 2436, 2439,
2444–2454, 2457, 2460, 2462, 2464–2468, 2470–2476, 2480–2482, 2484–2489, 2491, 2493, 2495,
2496, 2498, 2500–2509, 2513–2524, 2528–2560, 2564–2582, 2584–2594, 2597, 2600, 2602, 2604–2616,
2620–2629, 2631, 2633, 2635, 2636, 2638, 2640–2664, 2666, 2668, 2670, 2671,
2673–2677, 2679–2693, 2695–2705, 2707–2719, 2723–2734, 2738–2740, 2742–2749, 2751–2770, 2774–2792, 2794–2804, 2807,
2810, 2812, 2814–2824, 2826, 2830–2839, 2843, 2845, 2846, 2848, 2850–2874, 2876,
2878, 2880, 2881, 2883–2903, 2905–2915, 2917–2940, 2944, 2948, 2951, 2958, 2961,
2963, 2965, 2967, 2969, 2971, 2972, 2974, 2976–2981, 2983–3010, 3013, 3016,
3018, 3020, 3022, 3024, 3026, 3027, 3029, 3032, 3034, 3036, 3037,
3039–3041, 3043–3070, 3072, 3074, 3076, 3077, 3079, 3080, 3083, 3086, 3088,
3090, 3094, 3096, 3097, 3099, 3102, 3104, 3106, 3107, 3109–3111, 3113–3146,
3148–3150, 3152, 3154, 3156, 3157, 3159–3161, 3163–3166, 3168–3181, 3185–3196, 3200–3232, 3236–3254,
3256–3266, 3269, 3272, 3274, 3276–3288, 3292–3301, 3303, 3305, 3307, 3308, 3310,
3312–3336, 3338, 3340, 3342, 3343, 3345–3349, 3351–3365, 3367–3377, 3379–3414, 3418–3436, 3438–3457,
3459–3491, 3493–3532, 3534, 3536, 3538, 3539, 3541–3561, 3563–3573, 3575–3608, 3610–3666, 3670–3688,
3690–3695, 3697–3743, 3745–3759, 3761, 3765, 3769–3771, 3775, 3779–3781, 3786, 3791, 3793,
3795, 3799–3801, 3805, 3807, 3811–3813, 3815–3817, 3821–3823, 3825, 3827, 3829, 3830,
3834–3836, 3840–3842, 3846–3848, 3850–3852, 3856–3858, 3860, 3862, 3864–3867, 3871–3873, 3875–3877, 3879–3882,
3884–3920, 3923, 3926, 3928, 3930, 3932, 3934, 3936, 3937, 3939, 3942,
3944, 3946, 3947, 3949–3951, 3953–3990, 3992, 3994, 3996, 3997, 3999–4001, 4003–4006,
4008–4012, 4016–4018, 4022–4024, 4028–4030, 4032–4034, 4038–4040, 4042, 4044, 4046, 4048, 4053,
4055, 4057, 4059, 4061, 4062, 4064, 4066–4070, 4074–4076, 4078–4080, 4082–4085, 4087–4089,
4091, 4093–4105, 4109–4120, 4124–4156, 4160–4178, 4180–4190, 4193, 4196, 4198, 4200–4212, 4216–4225,
4227, 4229, 4231, 4232, 4234, 4236–4260, 4262, 4264, 4266, 4267, 4269–4289,
4291–4301, 4303–4338, 4342–4360, 4362–4415, 4417–4456, 4458, 4460, 4462, 4463, 4465–4485, 4487–4497,
4499–4532, 4534–4590, 4594–4612, 4614–4667, 4669–4708, 4710, 4712, 4714, 4715, 4717–4737, 4739–4749,
4751–4784, 4786–4844, 4847, 4850, 4852, 4854, 4856, 4858, 4860, 4861, 4863,
4866, 4868, 4870, 4871, 4873–4875, 4877–4914, 4916, 4918, 4920, 4921, 4923–4925,
4927–4930, 4932–4966, 4968–4970, 4972, 4974, 4976, 4977, 4979–4981, 4983–4986, 4988–5013, 5015–5052,
5056–5074, 5076–5129, 5131–5170, 5172, 5174, 5176, 5177, 5179–5199, 5201–5211, 5213–5246, 5248–5325,
5327–5428, 5430–5535, 5537–5608, 5612–5614, 5618–5620, 5624–5626, 5628–5630, 5634–5636, 5638, 5640, 5642–5645,
5649–5651, 5653–5655, 5657–5660, 5662–5666, 5670–5672, 5674–5676, 5678–5681, 5683–5687, 5689–5726, 5728, 5730,
5732, 5733, 5735–5737, 5739–5742, 5744–5769, 5771–5778, 5782–5784, 5786–5788, 5790–5793, 5795–5797, 5799,
5801–5806, 5808–5844, 5848–5866, 5868–5921, 5923–5962, 5964, 5966, 5968, 5969, 5971–5991, 5993–6003,
6005–6038, 6040–6117, 6119–6220, 6222–6327, 6329–6430, 6432–6518, 6520, 6522, 6524, 6525, 6527–6529,
6531–6534, 6536–6561, 6563–6589, 6591–6657, 6659–6760, 6762–7020, 7024–7026, 7028–7030, 7032–7035, 7037–7041, 7043–7048,
7050–7075, 7077–7092, 7094–7152, 7154–7255, 7257–7570, 7572–7797, 7799–8191
~~~

</details>

| Catalogue | System |
| --- | --- |
| D | 16–31 |
| V | $255_{(1,2,3,4,5,6,7,8)}$ |

</details>

## Julia implementation

[catalogue.jl](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/catalogue.jl)

[Comparison index](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/README.md)
