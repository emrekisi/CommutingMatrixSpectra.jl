# On quadraticity of linear combinations of two essentially cubic matrices that commute

T. Demirkol, İ. G. Ünlütürk. *Axioms* **14** (2025), 848. [Published paper](https://doi.org/10.3390/axioms14110848)

[Result](#result-of-the-comparison) · [Additional solutions](#additional-solutions-and-supports) · [Counterexamples](#counterexamples) · [Comparison](#comparison) · [Groups](#groups) · [Julia](#julia-implementation)

## Problem

Let $A_1,A_2$ be commuting essentially cubic matrices. Each matrix attains three distinct roots. We determine all nonzero coefficients $a_1,a_2$ for which $a_1A_1+a_2A_2$ satisfies the prescribed quadratic equation. In the row equations we write $a=a_1$ and $b=a_2$.

For Theorems 4–7 we use the common two-block partition in the proof on pp. 11–22. A free projection may split a block. Theorems 5 and 7 also impose the scalar tests at 31 and 11, respectively, even when the corresponding row is absent. In Theorem 8 we distinguish the printed coefficient $c_2$ from the one in (7). The former uses $a_1$ in the term containing $2a_3-p_3-q_3$, whereas (7) uses $a_2$.

## Result of the comparison

We distinguish the common block decomposition in Theorems 4–7 from the coefficient condition in Theorem 8. The labels C3 and C4b refer to types of joint support.

## Additional solutions and supports

**C3 † · Theorem 8.** On the rows $(1,8),(2,6),(4,5)$, the unique pair $(1,2)$ gives $17,14,14$. With $c_2$ as printed in Theorem 8, none of the 36 orders of the two root lists admits this pair. With $c_2$ as in (7), the pair is recovered after reordering.

**C4b † · Common block decomposition.** For roots $(0,2,3)$ and $(0,1,-2)$, the rows 11, 12, 23 and 33 give $0,1,0,1$ at $(a,b)=(1,1)$. On the upper three rows the ranks of $Z_1$ and $M_1$ are 1 and 2. Thus, the two matrices cannot both have the form $I\oplus0$ in the same partition. This comparison uses the common partition in the proof of Theorems 4–7.

**Example 1.** The authors already give the opposite-sign pairs. The difference concerns only the test in (5) with the printed coefficient and the given order.

For the common two-block interpretation of Theorems 4–7, the upper levels of the 87 supports include 16 further patterns.

### Verification of C3

For $A_1=\mathrm{diag}(1,2,4)$ and $A_2=\mathrm{diag}(8,6,5)$, $(1,2)$ gives $(17,14,14)$. Trying the eight assignments leaves only this pair. No printed clause accepts it in any of the 36 root orders. With (7), clauses (2),(12),(28) occur across these orders.

## Counterexamples

If the similarities are read independently, Theorem 6(1) need not suffice. Take lists $(0,2,3)$ and $(-3,1,-2)$, target $`\{0,1\}`$, $a=b=1$ and edges $13,22,31$. The scalar equations of (1) test 12 and 23, which give 1 and 0. The actual upper edges give $-2$ and 3.

**Counterexample to Theorem 8(11).**

In the root orders $(-3,-2,0)$ and $(-3,2,0)$ take $A_1=\mathrm{diag}(-3,-2,0)$, $A_2=\mathrm{diag}(2,-3,0)$, $a_1=a_2=1$ and $(p_3,q_3)=(-6,0)$. Then $P_1=P_2=\mathrm{diag}(1,1,0)$, $(c_1,\ldots,c_5)=(1,5,-6,6,0)$ and $i=1,j=2$ gives both matrix equalities and the nonzero scalar equality in (11). The output values are $-1,-5,0$. The first two miss the target. The two definitions of $c_2$ agree here.

<details>
<summary>Counterexamples to sufficiency with the printed coefficient</summary>

Each line is a separate diagonal example. Take $a_1=R/D$, $a_2=1$, and write $m$ for the shift. In the selected order $(w_i,w_j,r_1)$ use $((1+m)/a_1,(v+m)/a_1,m/a_1)$. The second list is $(s,t,0)$. Take $i=1,j=2$ except in (25), where $i=2,j=1$. The edge labels below use the selected order. Each pair of diagonal entries is the pair of roots at that edge. Take $p_3,q_3$ to be the roots of $(X-m)^2+D(X-m)+J=0$. All conditions of the indicated item hold. At the indicated edge the shifted output $x$ satisfies $x^2+Dx+J\ne0$. The examples with $D=R$ also apply with (7). In (26) the scalar equations themselves are inconsistent.

| Item | Edges | $(v,s,t,D,R,J)$ | $m$ | Failing edge | $x$ |
| --- | --- | --- | --- | --- | --- |
| 1 | 11 23 32 | $(-2,-1,2,1,-1,-2)$ | $0$ | 11 | $0$ |
| 2 | 13 21 32 | $(-1,1,-1,-1/3,1/3,-2/3)$ | $0$ | 21 | $0$ |
| 3 | 13 21 32 | $(-2,1,3,-1,-3,0)$ | $0$ | 21 | $-1$ |
| 4 | 13 21 32 | $(-2,1,3,-1,-3,0)$ | $0$ | 21 | $-1$ |
| 5 | 11 21 32 33 | $(2,1,-1,-5,1,0)$ | $0$ | 11 | $2$ |
| 6 | 12 21 33 | $(2,-1,-1/3,-1/3,1/3,0)$ | $0$ | 12 | $2/3$ |
| 7 | 12 21 33 | $(1/3,-1,-1/3,-1/3,1/3,0)$ | $0$ | 12 | $2/3$ |
| 8 | 13 21 32 | $(-2,1,3,-1,-3,0)$ | $0$ | 21 | $-1$ |
| 9 | 12 21 33 | $(4,-2,1,-1,-1,0)$ | $0$ | 12 | $2$ |
| 10 | 11 22 33 | $(-1,1,1/3,-2/3,-10/3,0)$ | $0$ | 11 | $2$ |
| 11 | 12 21 33 | $(-1,-1,2,-1,-1,0)$ | $0$ | 12 | $3$ |
| 12 | 11 22 33 | $(2,1,1/2,-17/6,-7/6,0)$ | $0$ | 11 | $2$ |
| 13 | 12 21 33 | $(-1,1/3,1,-2/3,-10/3,0)$ | $0$ | 12 | $2$ |
| 14 | 12 23 31 | $(2,1/2,-2,-2,-1/2,0)$ | $0$ | 12 | $-1$ |
| 15 | 12 22 31 33 | $(2,-1,1,-5,1,0)$ | $0$ | 12 | $2$ |
| 16 | 11 22 33 | $(-2,-3,-2,5,3,0)$ | $0$ | 11 | $-2$ |
| 17 | 12 21 33 | $(-1/2,3/2,1,-5/2,-3/2,0)$ | $0$ | 12 | $2$ |
| 18 | 12 21 33 | $(3,-1,-3,-1,1,0)$ | $0$ | 12 | $-2$ |
| 19 | 13 22 31 | $(2,-1/2,-4,-1,1/2,0)$ | $0$ | 22 | $-2$ |
| 20 | 11 22 33 | $(2,3,2,-7,-7,0)$ | $0$ | 11 | $4$ |
| 21 | 12 23 31 | $(-2,2,-1,1,-1,-2)$ | $0$ | 12 | $0$ |
| 22 | 13 23 31 32 | $(2,-1,-2,-3,3,2)$ | $0$ | 31 | $-1$ |
| 23 | 11 23 32 | $(-2,-1,2,1,-1,-2)$ | $0$ | 11 | $0$ |
| 24 | 13 21 32 | $(-1/2,1/2,-1,-1/2,1/2,-1/2)$ | $0$ | 21 | $0$ |
| 25 | 12 23 31 | $(1/2,2,1,-3,-3,2)$ | $3/8$ | 23 | $1/2$ |
| 27 | 13 23 31 32 | $(-2,-1,2,1,-1,-2)$ | $0$ | 31 | $-1$ |
| 28 | 12 23 31 | $(-1,1,-1,1/3,-1/3,-2/3)$ | $0$ | 12 | $0$ |
| 29 | 12 23 31 | $(-1,-1/3,-1,5/3,7/3,2/3)$ | $0$ | 12 | $0$ |
| 30 | 13 21 32 | $(2,1,-1,-4,-4,3)$ | $0$ | 32 | $-1$ |
| 31 | 12 21 33 | $(-1/2,3/2,1,-5/2,-3/2,0)$ | $0$ | 12 | $2$ |
| 32 | 12 21 33 | $(3,-1,-3,-1,1,0)$ | $0$ | 12 | $-2$ |
| 33 | 11 22 33 | $(-2,-3,-2,5,3,0)$ | $0$ | 11 | $-2$ |
| 34 | 13 21 32 | $(-1/2,1/2,-1,-1/2,1/2,-1/2)$ | $0$ | 21 | $0$ |

</details>

## Comparison

| Published result | Page | Group | System | Condition | Solution |
| --- | --- | --- | --- | --- | --- |
| 1 (i) | 1–2 | Preliminary | — | Quadratic polynomial identity. | — |
| 1 (ii) | 1–2 | Preliminary | — | Spectral inclusion. | — |
| 1 (iii) | 1–2 | Preliminary | — | Disjoint projections. | — |
| 1 (iv) | 1–2 | Preliminary | — | Shifted representation. | — |
| 2 (i) | 1–2 | Preliminary | — | Generalized quadratic polynomial identity. | — |
| 2 (ii) | 1–2 | Preliminary | — | Spectral inclusion. | — |
| 2 (iii) | 1–2 | Preliminary | — | Disjoint projections. | — |
| 2 (iv) | 1–2 | Preliminary | — | Shifted representation. | — |
| 3 (i) | 1–2 | Preliminary | — | Cubic polynomial identity. | — |
| 3 (ii) | 1–2 | Preliminary | — | Spectral inclusion. | — |
| 3 (iii) | 1–2 | Preliminary | — | Disjoint projections. | — |
| 3 (iv) | 1–2 | Preliminary | — | Shifted representation. | — |
| Theorem 4 (i) | 6 | C3, C4a, C4b, C5 | Edges 32 | Third level 32. | Admissible assignments of the indicated types. |
| Theorem 4 (ii) | 6 | C4a, C4b, C5 | Edges 32 33 | Third level 32 33. | Admissible assignments of the indicated types. |
| Theorem 4 (iii) | 6 | C3, C4a, C4b, C5 | Edges 33 | Third level 33. | Admissible assignments of the indicated types. |
| Theorem 5 (iv) | 7–8 | C4a, C4b, C5 | Edges 31 33 | Third level 31 33. | Admissible assignments of the indicated types. |
| Theorem 5 (v) | 7–8 | C4a, C4b, C5 | Edges 31 32 | Third level 31 32. | Admissible assignments of the indicated types. |
| Theorem 5 (vi) | 7–8 | C3, C4a, C4b, C5 | Edges 31 | Third level 31. | Admissible assignments of the indicated types. |
| Theorem 5 (vii) | 7–8 | C3, C4a, C4b | Edges 33 | Third level 33. Also test 31, even though it is absent. | Admissible assignments of the indicated types. |
| Theorem 5 (viii) | 7–8 | C3, C4a, C4b | Edges 32 | Third level 32. Also test 31, even though it is absent. | Admissible assignments of the indicated types. |
| Theorem 6 (1) | 15–16 | C3, C4a | Edges 12 23 | Upper levels 12 23. | Admissible assignments of the indicated types. |
| Theorem 6 (2) | 15–16 | C3, C4a | Edges 13 22 | Upper levels 13 22. | Admissible assignments of the indicated types. |
| Theorem 6 (3) | 15–16 | C4b | Edges 12 22 | Upper levels 12 22. | Admissible assignments of the indicated types. |
| Theorem 6 (4) | 15–16 | C4b | Edges 13 23 | Upper levels 13 23. | Admissible assignments of the indicated types. |
| Theorem 6 (5) | 15–16 | C3, C4a, C5 | Edges 21 13 23 | Upper levels 21 13 23 or 21 13. Further scalar restrictions on 13 21. | Admissible assignments of the indicated types. |
| Theorem 6 (6) | 15–16 | C3, C4a | Edges 21 13 | Upper levels 21 13. | Admissible assignments of the indicated types. |
| Theorem 6 (7) | 15–16 | C4a, C5 | Edges 21 13 23 | Upper levels 21 13 23. | Admissible assignments of the indicated types. |
| Theorem 6 (8) | 15–16 | C3, C4a, C5 | Edges 21 12 22 | Upper levels 21 12 22 or 21 12. Further scalar restrictions on 12 21. | Admissible assignments of the indicated types. |
| Theorem 6 (9) | 15–16 | C3, C4a | Edges 21 12 | Upper levels 21 12. | Admissible assignments of the indicated types. |
| Theorem 6 (10) | 15–16 | C4a, C5 | Edges 21 12 22 | Upper levels 21 12 22. | Admissible assignments of the indicated types. |
| Theorem 6 (11) | 15–16 | C4b | Edges 13 23 | Upper levels 13 23. Further scalar restrictions on 13 23. | Admissible assignments of the indicated types. |
| Theorem 6 (12) | 15–16 | C4b | Edges 12 22 | Upper levels 12 22. Further scalar restrictions on 12 22. | Admissible assignments of the indicated types. |
| Theorem 6 (13) | 15–16 | C3, C4a | Edges 12 23 | Upper levels 12 23. Further scalar restrictions on 12 23. | Admissible assignments of the indicated types. |
| Theorem 6 (14) | 15–16 | C3, C4a | Edges 22 13 | Upper levels 22 13. Further scalar restrictions on 13 22. | Admissible assignments of the indicated types. |
| Theorem 7 (15) | 21–22 | C3, C4a, C5 | Edges 11 21 13 | Upper levels 11 21 13 or 21 13. | Admissible assignments of the indicated types. |
| Theorem 7 (16) | 21–22 | C3, C4a, C5 | Edges 11 21 23 | Upper levels 11 21 23 or 11 23. Further scalar restrictions on 11 23. | Admissible assignments of the indicated types. |
| Theorem 7 (17) | 21–22 | C3, C4a, C5 | Edges 11 21 12 | Upper levels 11 21 12 or 21 12. | Admissible assignments of the indicated types. |
| Theorem 7 (18) | 21–22 | C3, C4a, C5 | Edges 11 21 22 | Upper levels 11 21 22 or 11 22. Further scalar restrictions on 11 22. | Admissible assignments of the indicated types. |
| Theorem 7 (19) | 21–22 | C4b | Edges 11 21 | Upper levels 11 21. | Admissible assignments of the indicated types. |
| Theorem 7 (20) | 21–22 | Empty | Edges 12 23 | Upper levels 12 23. Further scalar restrictions on 12 23. | $\varnothing$ |
| Theorem 7 (21) | 21–22 | Empty | Edges 13 22 | Upper levels 13 22. Further scalar restrictions on 13 22. | $\varnothing$ |
| Theorem 7 (22) | 21–22 | C3, C4a, C5 | Edges 11 13 23 | Upper levels 11 13 23 or 11 23. Further scalar restrictions on 11 23. | Admissible assignments of the indicated types. |
| Theorem 7 (23) | 21–22 | C3, C4a | Edges 11 23 | Upper levels 11 23. | Admissible assignments of the indicated types. |
| Theorem 7 (24) | 21–22 | C4a, C5 | Edges 11 13 23 | Upper levels 11 13 23. Further scalar restrictions on 11 13 23. | Admissible assignments of the indicated types. |
| Theorem 7 (25) | 21–22 | C3, C4a, C5 | Edges 11 12 22 | Upper levels 11 12 22 or 11 22. Further scalar restrictions on 11 22. | Admissible assignments of the indicated types. |
| Theorem 7 (26) | 21–22 | C3, C4a | Edges 11 22 | Upper levels 11 22. | Admissible assignments of the indicated types. |
| Theorem 7 (27) | 21–22 | C4a, C5 | Edges 11 12 22 | Upper levels 11 12 22. | Admissible assignments of the indicated types. |
| Theorem 7 (28) | 21–22 | C4b | Edges 13 23 | Upper levels 13 23. | Admissible assignments of the indicated types. |
| Theorem 7 (29) | 21–22 | C4b | Edges 12 22 | Upper levels 12 22. | Admissible assignments of the indicated types. |
| Theorem 7 (30) | 21–22 | C3, C4a | Edges 12 23 | Upper levels 12 23. | Admissible assignments of the indicated types. |
| Theorem 7 (31) | 21–22 | C3, C4a | Edges 13 22 | Upper levels 13 22. | Admissible assignments of the indicated types. |
| Theorem 8 (1) | 33 | C3, C4a | Edges 11 13 23 32 | Printed coefficient. The second test uses (7). | Eq. (7) · C4a on 11 13 23 32. Source intersections i × 5,7,22,24. |
| Theorem 8 (2) | 33 | C3 | Edges 11 23 32 | Printed coefficient. The second test uses (7). | Eq. (7) · C3 on 11 23 32. Source intersections i × 6,23. |
| Theorem 8 (3) | 33 | C3, C4a | Edges 11 13 21 32 | Printed coefficient. The second test uses (7). | Eq. (7) · C4a on 11 13 21 32. Source intersections i × 15,16. |
| Theorem 8 (4) | 34 | C3, C4a | Edges 11 23 32 33 | Printed coefficient. The second test uses (7). | Eq. (7) · C4a on 11 23 32 33. Source intersections ii × 6,23. |
| Theorem 8 (5) | 34 | C4b | Edges 11 21 32 33 | Printed coefficient. The second test uses (7). | Eq. (7) · C4b on 11 21 32 33. Source intersections ii × 19. |
| Theorem 8 (6) | 34 | C3, C4a | Edges 11 22 32 33 | Printed coefficient. The second test uses (7). | Eq. (7) · C4a on 11 22 32 33. Source intersections ii × 9,26. |
| Theorem 8 (7) | 34 | C3, C4a | By support type | Printed coefficient. The second test uses (7). | No generic identity in this order. Source intersections ii × 9,26. |
| Theorem 8 (8) | 34 | C3, C4a, C4b, C5 | Edges 11 13 21 32 33 | Printed coefficient. The second test uses (7). | Eq. (7) · C5 on 11 13 21 32 33. Source intersections ii × 15,16. |
| Theorem 8 (9) | 34 | Empty | — | No generic identity in this order. Source intersections ii × 17,18. | $\varnothing$ |
| Theorem 8 (10) | 35 | C3, C4a | Edges 11 12 22 33 | Printed coefficient. The second test uses (7). | Eq. (7) · C4a on 11 12 22 33. Source intersections iii × 8,10,25,27. |
| Theorem 8 (11) | 35 | C3 | By support type | Printed coefficient. The second test uses (7). | No generic identity in this order. Sufficiency fails. Source intersections iii × 9,26. |
| Theorem 8 (12) | 35 | C3 | By support type | Printed coefficient. The second test uses (7). | No generic identity in this order. Source intersections iii × 9,26. |
| Theorem 8 (13) | 35 | C3, C4a | Edges 11 12 21 33 | Printed coefficient. The second test uses (7). | Eq. (7) · C4a on 11 12 21 33. Source intersections iii × 17,18. |
| Theorem 8 (14) | 35 | C3, C4a | Edges 12 23 31 33 | Printed coefficient. The second test uses (7). | Eq. (7) · C4a on 12 23 31 33. Source intersections iv × 1,2. |
| Theorem 8 (15) | 35 | C4b | Edges 12 22 31 33 | Printed coefficient. The second test uses (7). | Eq. (7) · C4b on 12 22 31 33. Source intersections iv × 3. |
| Theorem 8 (16) | 35 | C3, C4a, C4b, C5 | Edges 11 12 22 31 33 | Printed coefficient. The second test uses (7). | Eq. (7) · C5 on 11 12 22 31 33. Source intersections iv × 8,10,25,27. |
| Theorem 8 (17) | 36 | C3, C4a | Edges 11 22 31 33 | Printed coefficient. The second test uses (7). | Eq. (7) · C4a on 11 22 31 33. Source intersections iv × 9,26. |
| Theorem 8 (18) | 36 | C3, C4a | By support type | Printed coefficient. The second test uses (7). | No generic identity in this order. Source intersections iv × 9,26. |
| Theorem 8 (19) | 36 | C3, C4a, C4b, C5 | Edges 11 12 23 31 33 | Printed coefficient. The second test uses (7). | Eq. (7) · C5 on 11 12 23 31 33. Source intersections iv × 14,30. |
| Theorem 8 (20) | 36 | Empty | — | No generic identity in this order. Source intersections iv × 12,29. | $\varnothing$ |
| Theorem 8 (21) | 36 | C3, C4a | Edges 12 23 31 32 | Printed coefficient. The second test uses (7). | Eq. (7) · C4a on 12 23 31 32. Source intersections v × 1,2. |
| Theorem 8 (22) | 36 | C4b | Edges 13 23 31 32 | Printed coefficient. The second test uses (7). | Eq. (7) · C4b on 13 23 31 32. Source intersections v × 4. |
| Theorem 8 (23) | 37 | C3, C4a, C4b, C5 | Edges 11 13 23 31 32 | Printed coefficient. The second test uses (7). | Eq. (7) · C5 on 11 13 23 31 32. Source intersections v/viii × 5,7,22,24. |
| Theorem 8 (24) | 37 | C3, C4a | Edges 11 23 31 32 | Printed coefficient. The second test uses (7). | Eq. (7) · C4a on 11 23 31 32. Source intersections v × 6,23. |
| Theorem 8 (25) | 37 | C3, C4a, C4b, C5 | Edges 12 21 23 31 32 | Printed coefficient. The second test uses (7). | Eq. (7) · C5 on 12 21 23 31 32. Retain the printed $r_i$. Source intersections v × 13,31. |
| Theorem 8 (26) | 37 | Empty | — | No generic identity in this order. Source intersections v × 13,31. | $\varnothing$ |
| Theorem 8 (27) | 37 | C4b | By support type | Printed coefficient. The second test uses (7). | No generic identity in this order. Source intersections v × 11,28. |
| Theorem 8 (28) | 37 | C3 | Edges 12 23 31 | Printed coefficient. The second test uses (7). | Eq. (7) · C3 on 12 23 31. Source intersections vi × 1,2. |
| Theorem 8 (29) | 38 | C3 | By support type | Printed coefficient. The second test uses (7). | No generic identity in this order. Source intersections vi × 13,31. |
| Theorem 8 (30) | 38 | Empty | — | No generic identity in this order. Source intersections vi × 14,30. | $\varnothing$ |
| Theorem 8 (31) | 38 | C3 | By support type | Printed coefficient. The second test uses (7). | No generic identity in this order. Source intersections vii × 9,26. |
| Theorem 8 (32) | 38 | C3 | By support type | Printed coefficient. The second test uses (7). | No generic identity in this order. Source intersections vii × 9,26. |
| Theorem 8 (33) | 39 | C3, C4a | By support type | Printed coefficient. The second test uses (7). | No generic identity in this order. Source intersections vii × 8,10,25,27. |
| Theorem 8 (34) | 39 | C3, C4a | Edges 11 23 31 32 | Printed coefficient. The second test uses (7). | Eq. (7) · C4a on 11 23 31 32. Source intersections viii × 6,23. |
| Example 1 | 39–40 | C4b | By support type | The roots and order in the example. | $(\pm1,\pm1)$ by direct substitution. Only equal signs pass (5) with the printed definition and the given ordering. |
| Example 2 | 40–41 | C4a | By support type | The roots and order in the example. | $(-1/2,1/2)$ gives $(0,0,1,0)$ and passes (1). |

In Theorem 8 the Group column gives the types for which at least one solution also satisfies the printed item. This does not assert that every pair admitted by the item solves the problem. An example of an identity with (7) refers to the indicated order. For (9), (11), (20), (25) and (30), sufficiency still fails with (7).

## One-row equations

<details>
<summary>Show the rows and their equations</summary>

For C let $x_i,y_j$ be the roots in the order used by the authors. Write $ij$ for the joint row $(x_i,y_j)$ and put $`H=\{h,\ell\}`$. Only occupied rows impose equations.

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

</details>

## Groups

### Two essentially cubic inputs

For each assignment take two independent original rows $(x,y)$ and $(x^\prime,y^\prime)$ with assigned values $h_1,h_2$. The corresponding pair is

```math
(a,b)=\frac{(h_1y^\prime-h_2y,\ xh_2-x^\prime h_1)}{xy^\prime-x^\prime y}.
```

We retain the pair if $ab\ne0$ and all remaining equations hold. At rank one we take the line $ax+by=h_1$ of a nonzero row, subject to consistency and $ab\ne0$. A zero row requires zero output. At rank zero all pairs with $ab\ne0$ satisfy the row equations if every assigned value is zero. The union over the admissible assignments gives the full solution set. The following labels refer to support types for variable roots.

Each component is a path. For distinct targets we alternate the two values along each path independently. For repeated targets only C3 is possible. Up to separate permutations of the two root lists we obtain four types.

| Type | Representative edges | Supports | Assignments per support |
| --- | --- | --- | --- |
| C3 | 11,22,33 | 6 | 8 for distinct targets, 1 otherwise. |
| C4a | 11,21,22,33 | 36 | 4 for distinct targets. |
| C4b | 11,12,23,33 | 9 | 4 for distinct targets. |
| C5 | 11,21,22,32,33 | 36 | 2 for distinct targets. |

| Type | Support and target | Coefficient pairs |
| --- | --- | --- |
| C3 † | $(1,8),(2,6),(4,5)$ with target $`\{14,17\}`$ | $(1,2)$ only. |
| C4b † | 11,12,23,33 with root lists $(0,2,3)$ and $(0,1,-2)$ and target $`\{0,1\}`$ | $a=b=1$ is the only pair. |
| C4b | Example 1 in its given order | The opposite-sign pairs $(1,-1),(-1,1)$ also occur in the published example. |

† In C3 the pair $(1,2)$ is absent from the printed alternatives in all 36 root orders. With the coefficient in (7), the four support types C3, C4a, C4b and C5 are covered after reordering by (2), (1), (5) and (8), respectively. The corresponding orders of the two lists are $(123,231)$, $(213,231)$, $(231,312)$ and $(213,132)$.

† For C4b the ranks on the upper three rows preclude the common partition in the proof of Theorems 4–7.

The [four path types](../supplementary%20material/README.md#four-path-types) give the orders used to check coverage with (7).

## Statistics, ZMC and NS

<details>
<summary>Show the counts, systems with zero columns and systems with no solution</summary>

### Statistics

| Quantity | Count |
| --- | --- |
| Joint eigenvalue rows | 9 |
| Nonempty labelled subsets | 511 |
| Supports attaining all six input roots | 265 |
| Supports remaining after the path test | 87 |
| Support types up to separate permutations | 4 |
| Assignments for distinct targets before the coefficient test | 300 |

These counts concern labelled supports and assignments. The number of feasible systems, RREF computations, intersections and coefficient groups depends on the roots. Each of the 87 supports has more rows than coefficients.

### ZMC

Both inputs attain all their prescribed roots. A zero column is therefore impossible.

### NS

For a two-point target adjacent edges must have different values. A vertex of degree three is impossible. Along a path, successive scaled roots on the same side differ by the same nonzero step, so a cycle is impossible. For a repeated target only a matching remains. We discard every assignment inconsistent with the row equations or forcing a zero coefficient.

</details>

## Julia implementation

[catalogue.jl](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/catalogue.jl)

[Comparison index](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/README.md)
