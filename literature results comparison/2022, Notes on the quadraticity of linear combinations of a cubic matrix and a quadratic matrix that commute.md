# Notes on the quadraticity of linear combinations of a cubic matrix and a quadratic matrix that commute

T. Petik, H. Özdemir, B. T. Gökmen. *Turk. J. Math. 46, 3373–3390* (2022). [Published paper](https://doi.org/10.55730/1300-0098.3338)

## Our solution

Index the eigenvalues in the order used by the authors. An edge $ij$ denotes the joint row $(x_i,y_j)$. Give every edge a value $h$ or $l$ from the target and solve $ax_i+by_j=h$ or $l$, with $ab\ne0$. Adjacent edges must receive different values. Two independent rows with assigned values $u,v$ give

$$ (a,b)=\frac{(u y_{j^\prime}-v y_j,\ x_i v-x_{i^\prime}u)}{x_i y_{j^\prime}-x_{i^\prime}y_j}. $$

Check every remaining row. At rank one impose the consistent line and delete its intersections with the coordinate axes. A zero row must be assigned zero. At rank zero all nonzero pairs work if zero is a target. A path alternates between the two values, so each step between consecutive vertices on the same side changes the scaled eigenvalue by $h-l$ in a fixed direction. Thus a cycle cannot occur, and a vertex cannot have degree three. Conversely these assignments with the row tests are sufficient. Repeated target roots permit only a matching. Here there are three cubic and two quadratic root labels. The definitions on p. 3374 allow absent roots. C labels count edges and are local. The following fixed problems use the original group numbers.

| Local type | Support | All assignments before consistency tests |
| --- | --- | --- |
| C0 | Only a zero row | As above. |
| C1 | One edge | Either target. |
| C2 | Two edges | Both targets independently, unequal on adjacent edges. |
| C3 | Three edges | A path of length three or a two-edge path and a separate edge. |
| C4 | Four edges | A single alternating path. |
| C2 † | 31,32 for the scalar example below | $(1,1),(5/4,-1)$ |

**2.8–2.9 · idempotent and tripotent, in reversed order**  
The rows in order are $(1,1), (1,0), (1,-1), (0,1), (0,-1)$.

| Group | System and row indices | All solutions |
| --- | --- | --- |
| P1 | $1_{(1)}$ | $a+b\in\{0,1\}$ |
| P2 | $3_{(3)}$ | $a-b\in\{0,1\}$ |
| P3 | $6_{(1,2)}, 12_{(2,5)}, 18_{(1,2,5)}$ | $(1,-1)$ |
| P4 | $7_{(1,3)}$ | $(1/2,1/2), (1/2,-1/2)$ |
| P5 | $8_{(1,4)}$ | $(-1,1)$ |
| P6 | $9_{(1,5)}$ | $(2,-1), (1,-1)$ |
| P7 | $10_{(2,3)}, 11_{(2,4)}, 22_{(2,3,4)}$ | $(1,1)$ |
| P8 | $13_{(3,4)}$ | $(2,1), (1,1)$ |
| P9 | $14_{(3,5)}$ | $(-1,-1)$ |

In P the coefficient columns are $(b,a)$. The comparison below uses $(a,b)$ in the paper’s order.

**2.10 · two idempotents**  
The rows in order are $(1,1), (1,0), (0,1)$.

| Group | System and row indices | All solutions |
| --- | --- | --- |
| B2 | $4_{(1,2)}$ | $(1,-1)$ |
| B2 | $5_{(1,3)}$ | $(-1,1)$ |
| B3 | $6_{(2,3)}$ | $(1,1)$ |

**2.11 · tripotent and involution**  
The rows in order are $(1,1), (1,-1), (0,1), (0,-1), (-1,1), (-1,-1)$.

| Group | System and row indices | All solutions |
| --- | --- | --- |
| I1 | $1_{(1)}$ | $a+b\in\{0,1\}$ † |
| I2 | $2_{(2)}$ | $a-b\in\{0,1\}$ † |
| I3 | $5_{(5)}$ | $a-b\in\{-1,0\}$ † |
| I4 | $6_{(6)}$ | $a+b\in\{-1,0\}$ † |
| I5 | $7_{(1,2)}$ | $(1/2,1/2), (1/2,-1/2)$ |
| I6 | $8_{(1,3)}, 28_{(1,3,6)}$ | $(-1,1)$ |
| I7 | $9_{(1,4)}$ | $(2,-1), (1,-1)$ |
| I8 | $10_{(1,5)}$ | $(1/2,1/2), (-1/2,1/2)$ |
| I9 | $11_{(1,6)}$ | $a+b=0$ |
| I10 | $12_{(2,3)}$ | $(2,1), (1,1)$ |
| I11 | $13_{(2,4)}, 35_{(2,4,5)}$ | $(-1,-1)$ |
| I12 | $14_{(2,5)}$ | $a-b=0$ |
| I13 | $15_{(2,6)}$ | $(1/2,-1/2), (-1/2,-1/2)$ |
| I14 | $17_{(3,5)}, 33_{(2,3,5)}$ | $(1,1)$ |
| I15 | $18_{(3,6)}$ | $(-1,1), (-2,1)$ |
| I16 | $19_{(4,5)}$ | $(-1,-1), (-2,-1)$ |
| I17 | $20_{(4,6)}, 30_{(1,4,6)}$ | $(1,-1)$ |
| I18 | $21_{(5,6)}$ | $(-1/2,1/2), (-1/2,-1/2)$ |
| I19 | $24_{(1,2,5)}$ | $(1/2,1/2)$ |
| I20 | $25_{(1,2,6)}$ | $(1/2,-1/2)$ |
| I21 | $31_{(1,5,6)}$ | $(-1/2,1/2)$ |
| I22 | $37_{(2,5,6)}$ | $(-1/2,-1/2)$ |

† For a zero tripotent and an involution $\epsilon I$ use $b=\epsilon$, $a$ arbitrary and nonzero. A nonscalar involution alone cannot give an idempotent.

**2.12 · two involutions**  
The rows in order are $(1,1), (1,-1), (-1,1), (-1,-1)$.

| Group | System and row indices | All solutions |
| --- | --- | --- |
| V4 | $5_{(1,2)}$ | $(1/2,1/2), (1/2,-1/2)$ |
| V4 | $6_{(1,3)}$ | $(1/2,1/2), (-1/2,1/2)$ |
| V7 | $9_{(2,4)}$ | $(1/2,-1/2), (-1/2,-1/2)$ |
| V7 | $10_{(3,4)}$ | $(-1/2,1/2), (-1/2,-1/2)$ |
| V8 | $11_{(1,2,3)}$ | $(1/2,1/2)$ |
| V9 | $12_{(1,2,4)}$ | $(1/2,-1/2)$ |
| V9 | $13_{(1,3,4)}$ | $(-1/2,1/2)$ |
| V10 | $14_{(2,3,4)}$ | $(-1/2,-1/2)$ |

## Comparison

| Published result · page | Group / system | Condition or comparison |
| --- | --- | --- |
| 2.1 · 3374–3375 | C1–C4 | Split the rows at the third cubic root. |
| 2.2 · 3376 | C1–C4 | On the first two levels read the two binary indicators simultaneously. |
| Corollary 2.3 · 3377 | C1–C4 | (2.18) and (2.19) test the two parts of the support. |
| 2.4 (i) · 3377 | Third level | 32 |
| 2.4 (ii) · 3377 | Third level | 31 |
| 2.4 (iii) · 3377 | Third level | 31,32 |
| 2.5 (a) · 3377–3378 / 2.6 (a) · 3380–3381 | First two levels | 21 in a common block order. |
| 2.5 (b) · 3377–3378 / 2.6 (b) · 3380–3381 | First two levels | 21,22 in a common block order. |
| 2.5 (c) · 3377–3378 / 2.6 (c) · 3380–3381 | First two levels | 22 in a common block order. |
| 2.5 (d) · 3377–3378 / 2.6 (d) · 3380–3381 | First two levels | 12 in a common block order. |
| 2.5 (e) · 3377–3378 / 2.6 (e) · 3380–3381 | First two levels | 12,22 in a common block order. |
| 2.5 (f) · 3377–3378 / 2.6 (f) · 3380–3381 | First two levels | 12,21 in a common block order. |
| 2.5 (g) · 3377–3378 / 2.6 (g) · 3380–3381 | First two levels | 12,21,22 in a common block order. |
| 2.5 (h) · 3377–3378 / 2.6 (h) · 3380–3381 | First two levels | 11 in a common block order. |
| 2.5 (k) · 3377–3378 / 2.6 (k) · 3380–3381 | First two levels | 11,12 in a common block order. |
| 2.5 (l) · 3377–3378 / 2.6 (l) · 3380–3381 | First two levels | 11,22 in a common block order. |
| 2.5 (m) · 3377–3378 / 2.6 (m) · 3380–3381 | First two levels | 11,21 in a common block order. |
| 2.5 (n) · 3377–3378 / 2.6 (n) · 3380–3381 | First two levels | 11,12,21 in a common block order. |
| 2.5 (p) · 3377–3378 / 2.6 (p) · 3380–3381 | First two levels | 11,12,22 in a common block order. |
| 2.5 (r) · 3377–3378 / 2.6 (r) · 3380–3381 | First two levels | 11,21,22 in a common block order. |
| 2.7 (a1) · 3382 | C2 | 11, 32 for $i=1$. Interchange 1 and 2 on the left where allowed. |
| 2.7 (a2) · 3382 | C3 | 11, 12, 32 for $i=1$. Interchange 1 and 2 on the left where allowed. |
| 2.7 (a3) · 3382 | C2 | 12, 32 for $i=1$. Interchange 1 and 2 on the left where allowed. |
| 2.7 (a4) · 3383 | C4 | 11, 12, 21, 32 for $i=1$. Interchange 1 and 2 on the left where allowed. |
| 2.7 (a5) · 3383 | C3 | 12, 21, 32 for $i=1$. Interchange 1 and 2 on the left where allowed. |
| 2.7 (a6) · 3383 | C3 | 11, 21, 32 for $i=1$. Interchange 1 and 2 on the left where allowed. |
| 2.7 (a7) · 3383 | C2 | 11, 31 for $i=1$. Interchange 1 and 2 on the left where allowed. |
| 2.7 (a8) · 3383 | C3 | 11, 12, 31 for $i=1$. Interchange 1 and 2 on the left where allowed. |
| 2.7 (a9) · 3383 | C2 | 12, 31 for $i=1$. Interchange 1 and 2 on the left where allowed. |
| 2.7 (a10) · 3383 | C4 | 11, 12, 22, 31 for $i=1$. Interchange 1 and 2 on the left where allowed. |
| 2.7 (a11) · 3383 | C3 | 12, 21, 31 for $i=1$. Interchange 1 and 2 on the left where allowed. |
| 2.7 (a12) · 3383 | C3 | 12, 22, 31 for $i=1$. Interchange 1 and 2 on the left where allowed. |
| 2.7 (a13) · 3383 | C3 | 11, 31, 32 for $i=1$. Interchange 1 and 2 on the left where allowed. |
| 2.7 (a14) · 3384 | C3 | 12, 31, 32 for $i=1$. Interchange 1 and 2 on the left where allowed. |
| 2.7 (a15) · 3384 | C4 | 12, 21, 31, 32 for $i=1$. Interchange 1 and 2 on the left where allowed. |
| 2.8 (a1) · 3385–3386 | P7 / 11 | $(1,1)$ No common kernel. |
| 2.8 (a2) · 3385–3386 | P7 / 11 | $(1,1)$ |
| 2.8 (a3) · 3385–3386 | P2, P8 / 3,13 | $(1,1)$ No common kernel. |
| 2.8 (a4) · 3385–3386 | P2, P8 / 3,13 | $(1,1)$ |
| 2.8 (a5) · 3385–3386 | P2, P7 / 3,10 | $(1,1)$ |
| 2.8 (a6) · 3385–3386 | P2, P7, P8 / 3,10,11,13,22 | $(1,1)$ |
| 2.8 (b1) · 3385–3386 | P3 / 12 | $(-1,1)$ No common kernel. |
| 2.8 (b2) · 3385–3386 | P3 / 12 | $(-1,1)$ |
| 2.8 (b3) · 3385–3386 | P1, P6 / 1,9 | $(-1,1)$ No common kernel. |
| 2.8 (b4) · 3385–3386 | P1, P6 / 1,9 | $(-1,1)$ |
| 2.8 (b5) · 3385–3386 | P1, P3 / 1,6 | $(-1,1)$ |
| 2.8 (b6) · 3385–3386 | P1, P3, P6 / 1,6,9,12,18 | $(-1,1)$ |
| 2.8 (c1) · 3385–3386 | P2, P9 / 3,14 | $(-1,-1)$ No common kernel. |
| 2.8 (c2) · 3385–3386 | P2, P9 / 3,14 | $(-1,-1)$ |
| 2.8 (d1) · 3385–3386 | P1, P5 / 1,8 | $(1,-1)$ No common kernel. |
| 2.8 (d2) · 3385–3386 | P1, P5 / 1,8 | $(1,-1)$ |
| 2.8 (e1) · 3385–3386 | P1, P6 / 1,9 | $(-1,2)$ No common kernel. |
| 2.8 (e2) · 3385–3386 | P1, P6 / 1,9 | $(-1,2)$ |
| 2.8 (f1) · 3385–3386 | P2, P8 / 3,13 | $(1,2)$ No common kernel. |
| 2.8 (f2) · 3385–3386 | P2, P8 / 3,13 | $(1,2)$ |
| 2.8 (g) · 3385–3386 | P1, P2, P4 / 1,3,7 | $(\pm1/2,1/2)$ |
| 2.8 (h) · 3385–3386 | P1 / 1 | $a+b=0,1$ |
| 2.8 (i) · 3385–3386 | P2 / 3 | $a-b=0,-1$ |
| 2.9 (i) · 3386 | P7, P8 / 13,22 | Both signs of the tripotent occur. |
| 2.9 (ii) · 3386 | P8 / 13 | Both signs of the tripotent occur. |
| 2.9 (iii) · 3386 | P3, P6 / 9,18 | Both signs of the tripotent occur. |
| 2.9 (iv) · 3386 | P6 / 9 | Both signs of the tripotent occur. |
| 2.9 (v) · 3386 | P4 / 7 | Both signs of the tripotent occur. |
| 2.10 (i) · 3386 | B3 / 6 | $(1,1)$ |
| 2.10 (ii) · 3386 | B2 / 4 | $(1,-1)$ |
| 2.10 (iii) · 3386 | B2 / 5 | $(-1,1)$ |
| 2.11 (a1) · 3387–3389 | I2, I10 / 2,12 | $(1,1)$ |
| 2.11 (a2) · 3387–3389 | I3, I14 / 5,17 | $(1,1)$ |
| 2.11 (a3) · 3387–3389 | I2, I3, I10, I12, I14 / 2,5,12,14,17,33 | $(1,1)$ |
| 2.11 (a4) · 3387–3389 | I2, I3, I10, I12, I14 / 2,5,12,14,17,33 | $(1,1)$ |
| 2.11 (a5) · 3387–3389 | I2, I10 / 2,12 | $(1,1)$ |
| 2.11 (a6) · 3387–3389 | I2, I3, I10, I12, I14 / 2,5,12,14,17,33 | $(1,1)$ Insufficient. Fails on row 1. |
| 2.11 (b1) · 3387–3389 | I4, I15 / 6,18 | $(-1,1)$ |
| 2.11 (b2) · 3387–3389 | I1, I6 / 1,8 | $(-1,1)$ |
| 2.11 (b3) · 3387–3389 | I1, I4, I6, I9, I15 / 1,6,8,11,18,28 | $(-1,1)$ |
| 2.11 (b4) · 3387–3389 | I1, I4, I6, I9, I15 / 1,6,8,11,18,28 | $(-1,1)$ |
| 2.11 (b5) · 3387–3389 | I4, I15 / 6,18 | $(-1,1)$ |
| 2.11 (b6) · 3387–3389 | I1, I4, I6, I9, I15 / 1,6,8,11,18,28 | $(-1,1)$ Insufficient. Fails on row 5. |
| 2.11 (c1) · 3387–3389 | I1, I7 / 1,9 | $(1,-1)$ |
| 2.11 (c2) · 3387–3389 | I4, I17 / 6,20 | $(1,-1)$ |
| 2.11 (c3) · 3387–3389 | I1, I4, I7, I9, I17 / 1,6,9,11,20,30 | $(1,-1)$ |
| 2.11 (c4) · 3387–3389 | I1, I4, I7, I9, I17 / 1,6,9,11,20,30 | $(1,-1)$ |
| 2.11 (c5) · 3387–3389 | I1, I7 / 1,9 | $(1,-1)$ |
| 2.11 (c6) · 3387–3389 | I1, I4, I7, I9, I17 / 1,6,9,11,20,30 | $(1,-1)$ Insufficient. Fails on row 2. |
| 2.11 (d1) · 3387–3389 | I3, I16 / 5,19 | $(-1,-1)$ |
| 2.11 (d2) · 3387–3389 | I2, I11 / 2,13 | $(-1,-1)$ |
| 2.11 (d3) · 3387–3389 | I2, I3, I11, I12, I16 / 2,5,13,14,19,35 | $(-1,-1)$ |
| 2.11 (d4) · 3387–3389 | I2, I3, I11, I12, I16 / 2,5,13,14,19,35 | $(-1,-1)$ |
| 2.11 (d5) · 3387–3389 | I3, I16 / 5,19 | $(-1,-1)$ |
| 2.11 (d6) · 3387–3389 | I2, I3, I11, I12, I16 / 2,5,13,14,19,35 | $(-1,-1)$ Insufficient. Fails on row 6. |
| 2.11 (e1) · 3387–3389 | I2, I10 / 2,12 | $(2,1)$ |
| 2.11 (e2) · 3387–3389 | I2, I10 / 2,12 | $(2,1)$ Insufficient. Fails on row 5. |
| 2.11 (e3) · 3387–3389 | I2, I10 / 2,12 | $(2,1)$ |
| 2.11 (f1) · 3387–3389 | I4, I15 / 6,18 | $(-2,1)$ |
| 2.11 (f2) · 3387–3389 | I4, I15 / 6,18 | $(-2,1)$ Insufficient. Fails on row 1. |
| 2.11 (f3) · 3387–3389 | I4, I15 / 6,18 | $(-2,1)$ |
| 2.11 (g1) · 3387–3389 | I1, I7 / 1,9 | $(2,-1)$ |
| 2.11 (g2) · 3387–3389 | I1, I7 / 1,9 | $(2,-1)$ Insufficient. Fails on row 6. |
| 2.11 (g3) · 3387–3389 | I1, I7 / 1,9 | $(2,-1)$ |
| 2.11 (h1) · 3387–3389 | I3, I16 / 5,19 | $(-2,-1)$ |
| 2.11 (h2) · 3387–3389 | I3, I16 / 5,19 | $(-2,-1)$ Insufficient. Fails on row 2. |
| 2.11 (h3) · 3387–3389 | I3, I16 / 5,19 | $(-2,-1)$ |
| 2.11 (i1) · 3387–3389 | I1, I2, I3, I5, I8, I12, I19 / 1,2,5,7,10,14,24 | $(1/2,1/2)$ |
| 2.11 (i2) · 3387–3389 | I1, I3, I8 / 1,5,10 | $(1/2,1/2)$ |
| 2.11 (j1) · 3387–3389 | I1, I3, I4, I8, I9, I18, I21 / 1,5,6,10,11,21,31 | $(-1/2,1/2)$ |
| 2.11 (j2) · 3387–3389 | I1, I3, I8 / 1,5,10 | $(-1/2,1/2)$ |
| 2.11 (k1) · 3387–3389 | I1, I2, I4, I5, I9, I13, I20 / 1,2,6,7,11,15,25 | $(1/2,-1/2)$ |
| 2.11 (k2) · 3387–3389 | I2, I4, I13 / 2,6,15 | $(1/2,-1/2)$ |
| 2.11 (l1) · 3387–3389 | I2, I3, I4, I12, I13, I18, I22 / 2,5,6,14,15,21,37 | $(-1/2,-1/2)$ |
| 2.11 (l2) · 3387–3389 | I2, I4, I13 / 2,6,15 | $(-1/2,-1/2)$ |
| 2.11 (m) · 3387–3389 | I1, I4, I9 / 1,6,11 | $a+b=0$ |
| 2.11 (n) · 3387–3389 | I2, I3, I12 / 2,5,14 | $a-b=0$ |
| 2.12 (i) · 3389 | V7, V10 / 9,10,14 | $(-1/2,-1/2)$ |
| 2.12 (ii) · 3389 | V4, V8 / 5,6,11 | $(1/2,1/2)$ |
| 2.12 (iii) · 3389 | V4, V7, V9 / 6,10,13 | $(-1/2,1/2)$ |
| 2.12 (iv) · 3389 | V4, V7, V9 / 5,9,12 | $(1/2,-1/2)$ |

## Verification

The first two levels use $Z_1=1$ for the first cubic root and $M_1=1$ for the first quadratic root. Level 3 uses $M_2$. In 2.7 the edge sets give the largest supports allowed by the matrix conditions. Individual blocks may be absent. Restrictions inherit sufficiency. Indeed put $u_i=x_i-\gamma_1$, $v_j=y_j-\beta_2$. The scalar residual is $c_1u_i+c_2v_j+c_3[ i\ne3 ]+c_4+2abu_iv_j$. Substituting each printed coefficient condition makes this zero on the corresponding support. Conversely the equations for the displayed rows give those conditions when the blocks used to derive them are present. With the full cubic spectrum there must be two different quadratic levels. Up to root order the only supports are $11,21,32$ and $12,21,31,32$. The alternating assignments give (a6) and (a15), respectively. This reordering is separate from the fixed-label test.

† With ordered roots $(1,2,4)$ and $(1,0)$ take $A_1=4I_2$, $A_2=\operatorname{diag}(0,1)$ and target $\{4,5\}$. The equations are $4a,4a+b\in\{4,5\}$. They give exactly the two marked pairs. Both require rows 31 and 32. Only (a13)–(a15) can admit these two rows. At $(1,1)$, $(c_1,c_2,c_3,c_4)=(-6,0,-6,0)$, and neither choice of $i$ satisfies the extra equation in (a13) or (a14). At $(5/4,-1)$ the vector is $(-105/16,0,-75/8,0)$ with the same failure. Part (a15) also requires the equation of (a14). There is no contradiction to the full-spectrum calculation.

For 2.8–2.12 substitute $x,y$ for the two matrices on each row. For 2.8 test the common zero block separately. This gives equality in both directions in 2.8–2.10 and 2.12. In 2.11(a6), $A_1=A_2=I$ satisfies the matrix identity while the sum is $2I$. In (e2) take $A_1=-I,A_2=I$. The result is $-I$. The other failures listed in the table follow by sign changes. † Systems 1,2,5,6 lack the full line on which the sole row takes value 1. For instance $(3,-2)$ gives $I$ on system 1. The cancellation lines are already present. For $A_1=0$ the unused coefficient must be left free.

[Comparison index](README.md)
