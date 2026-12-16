# On quadraticity of linear combinations of two essentially cubic matrices that commute

T. Demirkol, İ. G. Ünlütürk. *Axioms 14, 848* (2025). [Published paper](https://doi.org/10.3390/axioms14110848)

## Our solution

Both commuting inputs attain their three distinct roots. Index the eigenvalues in the order used by the authors. An edge $ij$ denotes the joint row $(x_i,y_j)$. Give every edge a value $h$ or $l$ from the target and solve $ax_i+by_j=h$ or $l$, with $ab\ne0$. Adjacent edges must receive different values. Two independent rows with assigned values $u,v$ give

$$ (a,b)=\frac{(u y_{j^\prime}-v y_j,\ x_i v-x_{i^\prime}u)}{x_i y_{j^\prime}-x_{i^\prime}y_j}. $$

Check every remaining row. At rank one impose the consistent line and delete its intersections with the coordinate axes. A zero row must be assigned zero. At rank zero all nonzero pairs work if zero is a target. A path alternates between the two values, so each step between consecutive vertices on the same side changes the scaled eigenvalue by $h-l$ in a fixed direction. Thus a cycle cannot occur, and a vertex cannot have degree three. Conversely these assignments with the row tests are sufficient. Repeated target roots permit only a matching. Every vertex must occur. Up to separate permutations of the two root lists this leaves the following four local support types. The counts include all labelled supports before numerical coincidences. Use all path assignments and the displayed row test.

| Type | Representative edges | Supports | Assignments per support |
| --- | --- | --- | --- |
| C3 | 11,22,33 | 6 | 8 for distinct targets, 1 otherwise. |
| C4a | 11,21,22,33 | 36 | 4 for distinct targets. |
| C4b | 11,12,23,33 | 9 | 4 for distinct targets. |
| C5 | 11,21,22,32,33 | 36 | 2 for distinct targets. |
| C3 † | $(1,8),(2,6),(4,5)$, target $\{14,17\}$ | One given support | $(1,2)$ only. |
| C4b † | 11,12,23,33 with lists $(0,2,3)$ and $(0,1,-2)$ | Target $\{0,1\}$ | $a=b=1$ is the only pair. |
| C4b | Example 1 in its given order | One given support | $(1,-1),(-1,1)$ also work and are given in the source example. |

## Comparison

| Published result · page | Group / system | Condition or comparison |
| --- | --- | --- |
| 1 (i) · 1–2 | Preliminary | Quadratic polynomial identity. |
| 1 (ii) · 1–2 | Preliminary | Spectral inclusion. |
| 1 (iii) · 1–2 | Preliminary | Disjoint projections. |
| 1 (iv) · 1–2 | Preliminary | Shifted representation. |
| 2 (i) · 1–2 | Preliminary | Generalized quadratic polynomial identity. |
| 2 (ii) · 1–2 | Preliminary | Spectral inclusion. |
| 2 (iii) · 1–2 | Preliminary | Disjoint projections. |
| 2 (iv) · 1–2 | Preliminary | Shifted representation. |
| 3 (i) · 1–2 | Preliminary | Cubic polynomial identity. |
| 3 (ii) · 1–2 | Preliminary | Spectral inclusion. |
| 3 (iii) · 1–2 | Preliminary | Disjoint projections. |
| 3 (iv) · 1–2 | Preliminary | Shifted representation. |
| 4 (i) · 6 | C3, C4a, C4b, C5 | Third level 32. |
| 4 (ii) · 6 | C4a, C4b, C5 | Third level 32 33. |
| 4 (iii) · 6 | C3, C4a, C4b, C5 | Third level 33. |
| 5 (iv) · 7–8 | C4a, C4b, C5 | Third level 31 33. |
| 5 (v) · 7–8 | C4a, C4b, C5 | Third level 31 32. |
| 5 (vi) · 7–8 | C3, C4a, C4b, C5 | Third level 31. |
| 5 (vii) · 7–8 | C3, C4a, C4b | Third level 33. Also test 31, even though it is absent. |
| 5 (viii) · 7–8 | C3, C4a, C4b | Third level 32. Also test 31, even though it is absent. |
| 6 (1) · 15–16 | C3, C4a | Upper levels 12 23. |
| 6 (2) · 15–16 | C3, C4a | Upper levels 13 22. |
| 6 (3) · 15–16 | C4b | Upper levels 12 22. |
| 6 (4) · 15–16 | C4b | Upper levels 13 23. |
| 6 (5) · 15–16 | C3, C4a, C5 | Upper levels 21 13 23 or 21 13. Further scalar restrictions on 13 21. |
| 6 (6) · 15–16 | C3, C4a | Upper levels 21 13. |
| 6 (7) · 15–16 | C4a, C5 | Upper levels 21 13 23. |
| 6 (8) · 15–16 | C3, C4a, C5 | Upper levels 21 12 22 or 21 12. Further scalar restrictions on 12 21. |
| 6 (9) · 15–16 | C3, C4a | Upper levels 21 12. |
| 6 (10) · 15–16 | C4a, C5 | Upper levels 21 12 22. |
| 6 (11) · 15–16 | C4b | Upper levels 13 23. Further scalar restrictions on 13 23. |
| 6 (12) · 15–16 | C4b | Upper levels 12 22. Further scalar restrictions on 12 22. |
| 6 (13) · 15–16 | C3, C4a | Upper levels 12 23. Further scalar restrictions on 12 23. |
| 6 (14) · 15–16 | C3, C4a | Upper levels 22 13. Further scalar restrictions on 13 22. |
| 7 (15) · 21–22 | C3, C4a, C5 | Upper levels 11 21 13 or 21 13. |
| 7 (16) · 21–22 | C3, C4a, C5 | Upper levels 11 21 23 or 11 23. Further scalar restrictions on 11 23. |
| 7 (17) · 21–22 | C3, C4a, C5 | Upper levels 11 21 12 or 21 12. |
| 7 (18) · 21–22 | C3, C4a, C5 | Upper levels 11 21 22 or 11 22. Further scalar restrictions on 11 22. |
| 7 (19) · 21–22 | C4b | Upper levels 11 21. |
| 7 (20) · 21–22 | Empty | Upper levels 12 23. Further scalar restrictions on 12 23. |
| 7 (21) · 21–22 | Empty | Upper levels 13 22. Further scalar restrictions on 13 22. |
| 7 (22) · 21–22 | C3, C4a, C5 | Upper levels 11 13 23 or 11 23. Further scalar restrictions on 11 23. |
| 7 (23) · 21–22 | C3, C4a | Upper levels 11 23. |
| 7 (24) · 21–22 | C4a, C5 | Upper levels 11 13 23. Further scalar restrictions on 11 13 23. |
| 7 (25) · 21–22 | C3, C4a, C5 | Upper levels 11 12 22 or 11 22. Further scalar restrictions on 11 22. |
| 7 (26) · 21–22 | C3, C4a | Upper levels 11 22. |
| 7 (27) · 21–22 | C4a, C5 | Upper levels 11 12 22. |
| 7 (28) · 21–22 | C4b | Upper levels 13 23. |
| 7 (29) · 21–22 | C4b | Upper levels 12 22. |
| 7 (30) · 21–22 | C3, C4a | Upper levels 12 23. |
| 7 (31) · 21–22 | C3, C4a | Upper levels 13 22. |
| 8 (1) · 33 | C3, C4a | Eq. (7) · C4a on 11 13 23 32. Source intersections i × 5,7,22,24. |
| 8 (2) · 33 | C3 | Eq. (7) · C3 on 11 23 32. Source intersections i × 6,23. |
| 8 (3) · 33 | C3, C4a | Eq. (7) · C4a on 11 13 21 32. Source intersections i × 15,16. |
| 8 (4) · 34 | C3, C4a | Eq. (7) · C4a on 11 23 32 33. Source intersections ii × 6,23. |
| 8 (5) · 34 | C4b | Eq. (7) · C4b on 11 21 32 33. Source intersections ii × 19. |
| 8 (6) · 34 | C3, C4a | Eq. (7) · C4a on 11 22 32 33. Source intersections ii × 9,26. |
| 8 (7) · 34 | C3, C4a | No generic identity in this order. Source intersections ii × 9,26. |
| 8 (8) · 34 | C3, C4a, C4b, C5 | Eq. (7) · C5 on 11 13 21 32 33. Source intersections ii × 15,16. |
| 8 (9) · 34 | Empty | No generic identity in this order. See the residual check. Source intersections ii × 17,18. |
| 8 (10) · 35 | C3, C4a | Eq. (7) · C4a on 11 12 22 33. Source intersections iii × 8,10,25,27. |
| 8 (11) · 35 | C3 | No generic identity in this order. Sufficiency fails. Source intersections iii × 9,26. |
| 8 (12) · 35 | C3 | No generic identity in this order. Source intersections iii × 9,26. |
| 8 (13) · 35 | C3, C4a | Eq. (7) · C4a on 11 12 21 33. Source intersections iii × 17,18. |
| 8 (14) · 35 | C3, C4a | Eq. (7) · C4a on 12 23 31 33. Source intersections iv × 1,2. |
| 8 (15) · 35 | C4b | Eq. (7) · C4b on 12 22 31 33. Source intersections iv × 3. |
| 8 (16) · 35 | C3, C4a, C4b, C5 | Eq. (7) · C5 on 11 12 22 31 33. Source intersections iv × 8,10,25,27. |
| 8 (17) · 36 | C3, C4a | Eq. (7) · C4a on 11 22 31 33. Source intersections iv × 9,26. |
| 8 (18) · 36 | C3, C4a | No generic identity in this order. Source intersections iv × 9,26. |
| 8 (19) · 36 | C3, C4a, C4b, C5 | Eq. (7) · C5 on 11 12 23 31 33. Source intersections iv × 14,30. |
| 8 (20) · 36 | Empty | No generic identity in this order. See the residual check. Source intersections iv × 12,29. |
| 8 (21) · 36 | C3, C4a | Eq. (7) · C4a on 12 23 31 32. Source intersections v × 1,2. |
| 8 (22) · 36 | C4b | Eq. (7) · C4b on 13 23 31 32. Source intersections v × 4. |
| 8 (23) · 37 | C3, C4a, C4b, C5 | Eq. (7) · C5 on 11 13 23 31 32. Source intersections v/viii × 5,7,22,24. |
| 8 (24) · 37 | C3, C4a | Eq. (7) · C4a on 11 23 31 32. Source intersections v × 6,23. |
| 8 (25) · 37 | C3, C4a, C4b, C5 | Eq. (7) · C5 on 12 21 23 31 32. Retain the printed $r_i$. Source intersections v × 13,31. |
| 8 (26) · 37 | Empty | No generic identity in this order. See the residual check. Source intersections v × 13,31. |
| 8 (27) · 37 | C4b | No generic identity in this order. Source intersections v × 11,28. |
| 8 (28) · 37 | C3 | Eq. (7) · C3 on 12 23 31. Source intersections vi × 1,2. |
| 8 (29) · 38 | C3 | No generic identity in this order. Source intersections vi × 13,31. |
| 8 (30) · 38 | Empty | No generic identity in this order. See the residual check. Source intersections vi × 14,30. |
| 8 (31) · 38 | C3 | No generic identity in this order. Source intersections vii × 9,26. |
| 8 (32) · 38 | C3 | No generic identity in this order. Source intersections vii × 9,26. |
| 8 (33) · 39 | C3, C4a | No generic identity in this order. Source intersections vii × 8,10,25,27. |
| 8 (34) · 39 | C3, C4a | Eq. (7) · C4a on 11 23 31 32. Source intersections viii × 6,23. |
| Example 1 · 39–40 | C4b | $(\pm1,\pm1)$ by direct substitution. Only equal signs pass (5) with the printed definition and the given ordering. |
| Example 2 · 40–41 | C4a | $(-1/2,1/2)$ gives $(0,0,1,0)$ and passes (1). |

## Verification

**Theorems 4–7.** On the upper two levels $Z_3$ selects row 1, $Z_1$ selects column 1 and $M_1$ selects columns 1 and 2. At level 3 use $Z_2,M_4$ instead. We use the common two-block partition of the proof on pp. 11–22. A free projection can split a block. For the middle column we imposed the scalar conditions as well as the block restrictions and tested which completions solve the whole problem. The header of Theorem 5 adds the test at 31, and that of Theorem 7 adds the test at 11, even when the row is absent. All items imply their respective block equation in this interpretation. A further scalar restriction means that the converse fails for this individual item on the indicated partial support. Items (20),(21) of Theorem 7 have no full solution with three distinct roots on both sides.

† The block argument omits 16 distinct patterns on the upper levels of the 87 supports. For example, take the C4b row in the solution table. The ranks of $Z_1$ and $M_1$ on the three upper edges are 1 and 2. Neither is trivial and they cannot both be $I\oplus0$ in the same partition. Theorem 7 applies since edge 11 is present. If the similarities are read independently, Theorem 6(1) need not suffice. Take lists $(0,2,3)$ and $(-3,1,-2)$, target $\{0,1\}$, $a=b=1$ and edges $13,22,31$. The scalar equations of (1) test 12 and 23, which give 1 and 0. The actual upper edges give $-2$ and 3. Thus the two readings must be distinguished.

For Theorem 8 the middle column gives all support types having a nonempty intersection with each item as printed. They are existence statements for some data of the indicated type. The last column gives a representative generic identity with (7) when available, followed by the intersections cited by the authors. The foldout supplies separate counterexamples for every item except (26). For (9),(11),(20),(25),(30) the failure persists when (7) is used. The remaining nonempty items imply the row test with (7).

**Elimination check.** We tested all 265 supports meeting every row and column of the $3\times3$ array, including those ruled out by the path argument. Scale the shifted roots by their coefficients and divide by $a_1(w_i-r_1)$. This gives lists $(1,v,0)$ and $(s,t,0)$. In these units let $x$ be a shifted output and write its target equation as $x^2+Dx+J=0$. Then the two normalized linear coefficients are $1+v+D$ and $s+t+R$, where $R=(a_1/a_2)D$ as printed and $R=D$ in (7). We tested $DR\ne0$ and $D=R=0$ separately. In (25) the free difference $r_1-r_2$ for $i=2$ can realize the last scalar equality since $t\ne0$. The common value must remain nonzero.

For each support we substituted all of its rows in each matrix equation. We excluded $vst(v-1)(s-t)=0$ and imposed every additional nonvanishing condition. We tested the ideal with all target equations for an intersection, and separately with a single nonzero target residual for a failure. If $N$ is the product of the required nonzero factors, adjoining $zN-1$ gives an ordinary polynomial system. Its Gröbner basis over the rationals contains 1 exactly when there is no complex solution. The two coefficient conventions have the same nonempty support types except in (11). There the printed test admits a valid C3 example with $a_1=3$, $a_2=1$, roots $(1/3,-1/3,0)$, $(1+\sqrt2,\sqrt2-1,0)$, edges $12,21,33$ and target $\{0,\sqrt2\}$. With (7) that intersection is empty.

**Reverse direction.** Each component of the graph is a path. Assign one free scaled root to its first vertex and propagate the two target values alternately. We tested all $48+144+36+72=300$ labelled assignments by exact polynomial substitution in all 34 clauses and both index choices. Cases requiring a further equality on the parameters are not generic identities. For the four displayed support types, reorder the left and right roots as $(123,231)$, $(213,231)$, $(231,312)$ and $(213,132)$, respectively. Then the equations with (7) reduce identically to zero in (2),(1),(5),(8), respectively. These four certificates require no additional nonvanishing assumption beyond the hypotheses. They give coverage after reordering. For fixed roots the solution is the union of the row assignments above.

**Printed coefficient.** Equation (7) uses $a_2(2a_3-p_3-q_3)$ in $c_2$. Theorem 8 uses $a_1$ in that term. † For $A_1=\operatorname{diag}(1,2,4)$ and $A_2=\operatorname{diag}(8,6,5)$, $(1,2)$ gives $(17,14,14)$. Trying the eight assignments leaves only this pair. No printed clause accepts it in any of the 36 root orders. With (7), clauses (2),(12),(28) occur across these orders. In Example 1 the two opposite-sign pairs are already in the authors’ example. They are additional only relative to the literal test of (5) in that order.

**Forward direction.** Let $u=w_i-r_1$, $v=w_j-r_1$, $s=p_2-r_2$, $t=q_2-r_2$ and $k=2a_1a_2$. With (7), substitution into (8) gives $kutP_1$ in (9) and $-2kusP_2$ in (20). Neither vanishes. In (26), $c_3=c_4=-kut$ and $ut=vs$ would imply $a_1v=2a_2t$ and $a_2s=2a_1u$, inconsistent with $ut=vs$. In (30), the third level has $B_2=-sI$ on that block by the displayed product equation, leaving $2kvs$ in (8). These checks concern (7). They do not justify silently changing signs in the source.

**Counterexample to (11).** In the root orders $(-3,-2,0)$ and $(-3,2,0)$ take $A_1=\operatorname{diag}(-3,-2,0)$, $A_2=\operatorname{diag}(2,-3,0)$, $a_1=a_2=1$ and $(p_3,q_3)=(-6,0)$. Then $P_1=P_2=\operatorname{diag}(1,1,0)$, $(c_1,\ldots,c_5)=(1,5,-6,6,0)$ and $i=1,j=2$ gives both matrix equalities and the nonzero scalar equality in (11). The output values are $-1,-5,0$. The first two miss the target. The two definitions of $c_2$ agree here.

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

[Comparison index](README.md)
