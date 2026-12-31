# Notes on the quadraticity of linear combinations of a cubic matrix and a quadratic matrix that commute

T. Petik, H. Özdemir, B. T. Gökmen. *Turkish Journal of Mathematics* **46** (2022), 3373–3390. [Published paper](https://doi.org/10.55730/1300-0098.3338)

[Result](#result-of-the-comparison) · [Additional solutions](#additional-solutions-and-supports) · [Counterexamples](#counterexamples) · [Comparison](#comparison) · [Groups](#groups) · [Julia](#julia-implementation)

## Problem

Let $A_1$ be cubic and $A_2$ quadratic, with $A_1A_2=A_2A_1$. We determine the nonzero pairs $(a,b)$ for which $aA_1+bA_2$ satisfies the prescribed quadratic equation. The definitions on p. 3374 allow absent roots. Catalogue P uses $(b,a)$ in the order idempotent, tripotent. The comparison gives the coefficients in the paper’s order $(a,b)$. Catalogues B, I and V refer to Corollaries 2.10, 2.11 and 2.12. In Theorem 2.7 we keep the original root order unless an interchange is specified.

| Catalogue | Inputs in coefficient order | Target |
| --- | --- | --- |
| P | idempotent, tripotent | idempotent |
| B | idempotent, idempotent | idempotent |
| I | tripotent, involutive | idempotent |
| V | involutive, involutive | idempotent |

## Result of the comparison

The prescribed roots need not all occur as eigenvalues. We first consider a fixed order of the roots in Theorem 2.7.

## Additional solutions and supports

**C2 † · Rows 31 and 32.** For the ordered roots $(1,2,4)$ and $(1,0)$, take $A_1=4I_2$, $A_2=\mathrm{diag}(0,1)$ and target $`\{4,5\}`$. We require $`4a,4a+b\in\{4,5\}`$. Since $b\ne0$, these two values must be distinct. They give $(1,1)$ and $(5/4,-1)$. Neither pair satisfies the additional tests in (a13)–(a15) for this order.

For the full cubic spectrum both quadratic levels must occur. Up to reordering, the two supports are $11,21,32$ and $12,21,31,32$.

**I1–I4 † · Corollary 2.11.** The published list includes the lines on which the occupied row has value zero. Setting its value equal to 1 gives the following additional lines. In each case $ab\ne0$.

| Group | System | Additional line |
| --- | --- | --- |
| I1 | 1 | $a+b=1$ |
| I2 | 2 | $a-b=1$ |
| I3 | 5 | $-a+b=1$ |
| I4 | 6 | $-a-b=1$ |

If $A_1=0$ and $A_2=\epsilon I$ with $\epsilon=\pm1$, then $b=\epsilon$ and $a$ is arbitrary and nonzero. A nonscalar involution alone cannot give an idempotent.

### Tests for the indicated inputs

For C2, only (a13)–(a15) can admit rows 31 and 32. At $(1,1)$, $(c_1,c_2,c_3,c_4)=(-6,0,-6,0)$, and neither choice of $i$ satisfies the extra equation in (a13) or (a14). At $(5/4,-1)$ the vector is $(-105/16,0,-75/8,0)$ with the same failure. Part (a15) also requires the equation of (a14).

In Corollary 2.11, $(3,-2)$ gives $I$ on system 1 and lies outside the printed list.

## Counterexamples

In Corollary 2.11(a6), take $a_1=a_2=1$, $A_1=\mathrm{diag}(1,1,0,-1)$ and $A_2=\mathrm{diag}(1,-1,1,1)$. The matrices commute and satisfy $A_1^3=A_1$ and $A_2^2=I_4$. We have $A_1+A_2=I_4+A_1A_2=\mathrm{diag}(2,0,1,0)$, which is not idempotent. In (e2) take $A_1=-I$ and $A_2=I$. The resulting matrix is $-I$.

## Comparison

| Published result | Page | Group | System | Condition | Solution |
| --- | --- | --- | --- | --- | --- |
| 2.1 | 3374–3375 | C1–C4 | Admissible edges | Split the rows at the third cubic root. | Admissible assignments on the indicated rows. |
| 2.2 | 3376 | C1–C4 | Admissible edges | On the first two levels read the two binary indicators simultaneously. | Admissible assignments on the indicated rows. |
| Corollary 2.3 | 3377 | C1–C4 | Admissible edges | (2.18) and (2.19) test the two parts of the support. | Admissible assignments on the indicated rows. |
| 2.4 (i) | 3377 | Third level | Edges 32 | 32 | Admissible assignments on the indicated rows. |
| 2.4 (ii) | 3377 | Third level | Edges 31 | 31 | Admissible assignments on the indicated rows. |
| 2.4 (iii) | 3377 | Third level | Edges 31,32 | 31,32 | Admissible assignments on the indicated rows. |
| 2.5 (a) / 2.6 (a) | 3377–3378 / 3380–3381 | First two levels | Edges 21 | 21 in a common block order. | Admissible assignments on the indicated rows. |
| 2.5 (b) / 2.6 (b) | 3377–3378 / 3380–3381 | First two levels | Edges 21,22 | 21,22 in a common block order. | Admissible assignments on the indicated rows. |
| 2.5 (c) / 2.6 (c) | 3377–3378 / 3380–3381 | First two levels | Edges 22 | 22 in a common block order. | Admissible assignments on the indicated rows. |
| 2.5 (d) / 2.6 (d) | 3377–3378 / 3380–3381 | First two levels | Edges 12 | 12 in a common block order. | Admissible assignments on the indicated rows. |
| 2.5 (e) / 2.6 (e) | 3377–3378 / 3380–3381 | First two levels | Edges 12,22 | 12,22 in a common block order. | Admissible assignments on the indicated rows. |
| 2.5 (f) / 2.6 (f) | 3377–3378 / 3380–3381 | First two levels | Edges 12,21 | 12,21 in a common block order. | Admissible assignments on the indicated rows. |
| 2.5 (g) / 2.6 (g) | 3377–3378 / 3380–3381 | First two levels | Edges 12,21,22 | 12,21,22 in a common block order. | Admissible assignments on the indicated rows. |
| 2.5 (h) / 2.6 (h) | 3377–3378 / 3380–3381 | First two levels | Edges 11 | 11 in a common block order. | Admissible assignments on the indicated rows. |
| 2.5 (k) / 2.6 (k) | 3377–3378 / 3380–3381 | First two levels | Edges 11,12 | 11,12 in a common block order. | Admissible assignments on the indicated rows. |
| 2.5 (l) / 2.6 (l) | 3377–3378 / 3380–3381 | First two levels | Edges 11,22 | 11,22 in a common block order. | Admissible assignments on the indicated rows. |
| 2.5 (m) / 2.6 (m) | 3377–3378 / 3380–3381 | First two levels | Edges 11,21 | 11,21 in a common block order. | Admissible assignments on the indicated rows. |
| 2.5 (n) / 2.6 (n) | 3377–3378 / 3380–3381 | First two levels | Edges 11,12,21 | 11,12,21 in a common block order. | Admissible assignments on the indicated rows. |
| 2.5 (p) / 2.6 (p) | 3377–3378 / 3380–3381 | First two levels | Edges 11,12,22 | 11,12,22 in a common block order. | Admissible assignments on the indicated rows. |
| 2.5 (r) / 2.6 (r) | 3377–3378 / 3380–3381 | First two levels | Edges 11,21,22 | 11,21,22 in a common block order. | Admissible assignments on the indicated rows. |
| 2.7 (a1) | 3382 | C2 | Edges 11, 32 | 11, 32 for $i=1$. Interchange 1 and 2 on the left where allowed. | Admissible assignments on the indicated rows. |
| 2.7 (a2) | 3382 | C3 | Edges 11, 12, 32 | 11, 12, 32 for $i=1$. Interchange 1 and 2 on the left where allowed. | Admissible assignments on the indicated rows. |
| 2.7 (a3) | 3382 | C2 | Edges 12, 32 | 12, 32 for $i=1$. Interchange 1 and 2 on the left where allowed. | Admissible assignments on the indicated rows. |
| 2.7 (a4) | 3383 | C4 | Edges 11, 12, 21, 32 | 11, 12, 21, 32 for $i=1$. Interchange 1 and 2 on the left where allowed. | Admissible assignments on the indicated rows. |
| 2.7 (a5) | 3383 | C3 | Edges 12, 21, 32 | 12, 21, 32 for $i=1$. Interchange 1 and 2 on the left where allowed. | Admissible assignments on the indicated rows. |
| 2.7 (a6) | 3383 | C3 | Edges 11, 21, 32 | 11, 21, 32 for $i=1$. Interchange 1 and 2 on the left where allowed. | Admissible assignments on the indicated rows. |
| 2.7 (a7) | 3383 | C2 | Edges 11, 31 | 11, 31 for $i=1$. Interchange 1 and 2 on the left where allowed. | Admissible assignments on the indicated rows. |
| 2.7 (a8) | 3383 | C3 | Edges 11, 12, 31 | 11, 12, 31 for $i=1$. Interchange 1 and 2 on the left where allowed. | Admissible assignments on the indicated rows. |
| 2.7 (a9) | 3383 | C2 | Edges 12, 31 | 12, 31 for $i=1$. Interchange 1 and 2 on the left where allowed. | Admissible assignments on the indicated rows. |
| 2.7 (a10) | 3383 | C4 | Edges 11, 12, 22, 31 | 11, 12, 22, 31 for $i=1$. Interchange 1 and 2 on the left where allowed. | Admissible assignments on the indicated rows. |
| 2.7 (a11) | 3383 | C3 | Edges 12, 21, 31 | 12, 21, 31 for $i=1$. Interchange 1 and 2 on the left where allowed. | Admissible assignments on the indicated rows. |
| 2.7 (a12) | 3383 | C3 | Edges 12, 22, 31 | 12, 22, 31 for $i=1$. Interchange 1 and 2 on the left where allowed. | Admissible assignments on the indicated rows. |
| 2.7 (a13) | 3383 | C3 | Edges 11, 31, 32 | 11, 31, 32 for $i=1$. Interchange 1 and 2 on the left where allowed. | Admissible assignments on the indicated rows. |
| 2.7 (a14) | 3384 | C3 | Edges 12, 31, 32 | 12, 31, 32 for $i=1$. Interchange 1 and 2 on the left where allowed. | Admissible assignments on the indicated rows. |
| 2.7 (a15) | 3384 | C4 | Edges 12, 21, 31, 32 | 12, 21, 31, 32 for $i=1$. Interchange 1 and 2 on the left where allowed. | Admissible assignments on the indicated rows. |
| 2.8 (a1) | 3385–3386 | P7 | $11_{(2,4)}$ | Coefficients in the paper’s order. | $(1,1)$ No common kernel. |
| 2.8 (a2) | 3385–3386 | P7 | $11_{(2,4)}$ | Coefficients in the paper’s order. | $(1,1)$ |
| 2.8 (a3) | 3385–3386 | P2, P8 | $3_{(3)}$, $13_{(3,4)}$ | Coefficients in the paper’s order. | $(1,1)$ No common kernel. |
| 2.8 (a4) | 3385–3386 | P2, P8 | $3_{(3)}$, $13_{(3,4)}$ | Coefficients in the paper’s order. | $(1,1)$ |
| 2.8 (a5) | 3385–3386 | P2, P7 | $3_{(3)}$, $10_{(2,3)}$ | Coefficients in the paper’s order. | $(1,1)$ |
| 2.8 (a6) | 3385–3386 | P2, P7, P8 | 3, 10, 11, 13, 22 | Coefficients in the paper’s order. | $(1,1)$ |
| 2.8 (b1) | 3385–3386 | P3 | $12_{(2,5)}$ | Coefficients in the paper’s order. | $(-1,1)$ No common kernel. |
| 2.8 (b2) | 3385–3386 | P3 | $12_{(2,5)}$ | Coefficients in the paper’s order. | $(-1,1)$ |
| 2.8 (b3) | 3385–3386 | P1, P6 | $1_{(1)}$, $9_{(1,5)}$ | Coefficients in the paper’s order. | $(-1,1)$ No common kernel. |
| 2.8 (b4) | 3385–3386 | P1, P6 | $1_{(1)}$, $9_{(1,5)}$ | Coefficients in the paper’s order. | $(-1,1)$ |
| 2.8 (b5) | 3385–3386 | P1, P3 | $1_{(1)}$, $6_{(1,2)}$ | Coefficients in the paper’s order. | $(-1,1)$ |
| 2.8 (b6) | 3385–3386 | P1, P3, P6 | 1, 6, 9, 12, 18 | Coefficients in the paper’s order. | $(-1,1)$ |
| 2.8 (c1) | 3385–3386 | P2, P9 | $3_{(3)}$, $14_{(3,5)}$ | Coefficients in the paper’s order. | $(-1,-1)$ No common kernel. |
| 2.8 (c2) | 3385–3386 | P2, P9 | $3_{(3)}$, $14_{(3,5)}$ | Coefficients in the paper’s order. | $(-1,-1)$ |
| 2.8 (d1) | 3385–3386 | P1, P5 | $1_{(1)}$, $8_{(1,4)}$ | Coefficients in the paper’s order. | $(1,-1)$ No common kernel. |
| 2.8 (d2) | 3385–3386 | P1, P5 | $1_{(1)}$, $8_{(1,4)}$ | Coefficients in the paper’s order. | $(1,-1)$ |
| 2.8 (e1) | 3385–3386 | P1, P6 | $1_{(1)}$, $9_{(1,5)}$ | Coefficients in the paper’s order. | $(-1,2)$ No common kernel. |
| 2.8 (e2) | 3385–3386 | P1, P6 | $1_{(1)}$, $9_{(1,5)}$ | Coefficients in the paper’s order. | $(-1,2)$ |
| 2.8 (f1) | 3385–3386 | P2, P8 | $3_{(3)}$, $13_{(3,4)}$ | Coefficients in the paper’s order. | $(1,2)$ No common kernel. |
| 2.8 (f2) | 3385–3386 | P2, P8 | $3_{(3)}$, $13_{(3,4)}$ | Coefficients in the paper’s order. | $(1,2)$ |
| 2.8 (g) | 3385–3386 | P1, P2, P4 | $1_{(1)}$, $3_{(3)}$, $7_{(1,3)}$ | Coefficients in the paper’s order. | $(\pm1/2,1/2)$ |
| 2.8 (h) | 3385–3386 | P1 | $1_{(1)}$ | Coefficients in the paper’s order. | $a+b=0,1$ |
| 2.8 (i) | 3385–3386 | P2 | $3_{(3)}$ | Coefficients in the paper’s order. | $a-b=0,-1$ |
| 2.9 (i) | 3386 | P7, P8 | $13_{(3,4)}$, $22_{(2,3,4)}$ | Both signs of the tripotent occur. | Impose the stated restriction on $F(S)$. |
| 2.9 (ii) | 3386 | P8 | $13_{(3,4)}$ | Both signs of the tripotent occur. | Impose the stated restriction on $F(S)$. |
| 2.9 (iii) | 3386 | P3, P6 | $9_{(1,5)}$, $18_{(1,2,5)}$ | Both signs of the tripotent occur. | Impose the stated restriction on $F(S)$. |
| 2.9 (iv) | 3386 | P6 | $9_{(1,5)}$ | Both signs of the tripotent occur. | Impose the stated restriction on $F(S)$. |
| 2.9 (v) | 3386 | P4 | $7_{(1,3)}$ | Both signs of the tripotent occur. | Impose the stated restriction on $F(S)$. |
| 2.10 (i) | 3386 | B3 | $6_{(2,3)}$ | Coefficients in the paper’s order. | $(1,1)$ |
| 2.10 (ii) | 3386 | B2 | $4_{(1,2)}$ | Coefficients in the paper’s order. | $(1,-1)$ |
| 2.10 (iii) | 3386 | B2 | $5_{(1,3)}$ | Coefficients in the paper’s order. | $(-1,1)$ |
| 2.11 (a1) | 3387–3389 | I2, I10 | $2_{(2)}$, $12_{(2,3)}$ | Coefficients in the paper’s order. | $(1,1)$ |
| 2.11 (a2) | 3387–3389 | I3, I14 | $5_{(5)}$, $17_{(3,5)}$ | Coefficients in the paper’s order. | $(1,1)$ |
| 2.11 (a3) | 3387–3389 | I2, I3, I10, I12, I14 | 2, 5, 12, 14, 17, 33 | Coefficients in the paper’s order. | $(1,1)$ |
| 2.11 (a4) | 3387–3389 | I2, I3, I10, I12, I14 | 2, 5, 12, 14, 17, 33 | Coefficients in the paper’s order. | $(1,1)$ |
| 2.11 (a5) | 3387–3389 | I2, I10 | $2_{(2)}$, $12_{(2,3)}$ | Coefficients in the paper’s order. | $(1,1)$ |
| 2.11 (a6) | 3387–3389 | I2, I3, I10, I12, I14 | 2, 5, 12, 14, 17, 33 | Insufficient.  Fails on row 1. | $(1,1)$ |
| 2.11 (b1) | 3387–3389 | I4, I15 | $6_{(6)}$, $18_{(3,6)}$ | Coefficients in the paper’s order. | $(-1,1)$ |
| 2.11 (b2) | 3387–3389 | I1, I6 | $1_{(1)}$, $8_{(1,3)}$ | Coefficients in the paper’s order. | $(-1,1)$ |
| 2.11 (b3) | 3387–3389 | I1, I4, I6, I9, I15 | 1, 6, 8, 11, 18, 28 | Coefficients in the paper’s order. | $(-1,1)$ |
| 2.11 (b4) | 3387–3389 | I1, I4, I6, I9, I15 | 1, 6, 8, 11, 18, 28 | Coefficients in the paper’s order. | $(-1,1)$ |
| 2.11 (b5) | 3387–3389 | I4, I15 | $6_{(6)}$, $18_{(3,6)}$ | Coefficients in the paper’s order. | $(-1,1)$ |
| 2.11 (b6) | 3387–3389 | I1, I4, I6, I9, I15 | 1, 6, 8, 11, 18, 28 | Insufficient.  Fails on row 5. | $(-1,1)$ |
| 2.11 (c1) | 3387–3389 | I1, I7 | $1_{(1)}$, $9_{(1,4)}$ | Coefficients in the paper’s order. | $(1,-1)$ |
| 2.11 (c2) | 3387–3389 | I4, I17 | $6_{(6)}$, $20_{(4,6)}$ | Coefficients in the paper’s order. | $(1,-1)$ |
| 2.11 (c3) | 3387–3389 | I1, I4, I7, I9, I17 | 1, 6, 9, 11, 20, 30 | Coefficients in the paper’s order. | $(1,-1)$ |
| 2.11 (c4) | 3387–3389 | I1, I4, I7, I9, I17 | 1, 6, 9, 11, 20, 30 | Coefficients in the paper’s order. | $(1,-1)$ |
| 2.11 (c5) | 3387–3389 | I1, I7 | $1_{(1)}$, $9_{(1,4)}$ | Coefficients in the paper’s order. | $(1,-1)$ |
| 2.11 (c6) | 3387–3389 | I1, I4, I7, I9, I17 | 1, 6, 9, 11, 20, 30 | Insufficient.  Fails on row 2. | $(1,-1)$ |
| 2.11 (d1) | 3387–3389 | I3, I16 | $5_{(5)}$, $19_{(4,5)}$ | Coefficients in the paper’s order. | $(-1,-1)$ |
| 2.11 (d2) | 3387–3389 | I2, I11 | $2_{(2)}$, $13_{(2,4)}$ | Coefficients in the paper’s order. | $(-1,-1)$ |
| 2.11 (d3) | 3387–3389 | I2, I3, I11, I12, I16 | 2, 5, 13, 14, 19, 35 | Coefficients in the paper’s order. | $(-1,-1)$ |
| 2.11 (d4) | 3387–3389 | I2, I3, I11, I12, I16 | 2, 5, 13, 14, 19, 35 | Coefficients in the paper’s order. | $(-1,-1)$ |
| 2.11 (d5) | 3387–3389 | I3, I16 | $5_{(5)}$, $19_{(4,5)}$ | Coefficients in the paper’s order. | $(-1,-1)$ |
| 2.11 (d6) | 3387–3389 | I2, I3, I11, I12, I16 | 2, 5, 13, 14, 19, 35 | Insufficient.  Fails on row 6. | $(-1,-1)$ |
| 2.11 (e1) | 3387–3389 | I2, I10 | $2_{(2)}$, $12_{(2,3)}$ | Coefficients in the paper’s order. | $(2,1)$ |
| 2.11 (e2) | 3387–3389 | I2, I10 | $2_{(2)}$, $12_{(2,3)}$ | Insufficient.  Fails on row 5. | $(2,1)$ |
| 2.11 (e3) | 3387–3389 | I2, I10 | $2_{(2)}$, $12_{(2,3)}$ | Coefficients in the paper’s order. | $(2,1)$ |
| 2.11 (f1) | 3387–3389 | I4, I15 | $6_{(6)}$, $18_{(3,6)}$ | Coefficients in the paper’s order. | $(-2,1)$ |
| 2.11 (f2) | 3387–3389 | I4, I15 | $6_{(6)}$, $18_{(3,6)}$ | Insufficient.  Fails on row 1. | $(-2,1)$ |
| 2.11 (f3) | 3387–3389 | I4, I15 | $6_{(6)}$, $18_{(3,6)}$ | Coefficients in the paper’s order. | $(-2,1)$ |
| 2.11 (g1) | 3387–3389 | I1, I7 | $1_{(1)}$, $9_{(1,4)}$ | Coefficients in the paper’s order. | $(2,-1)$ |
| 2.11 (g2) | 3387–3389 | I1, I7 | $1_{(1)}$, $9_{(1,4)}$ | Insufficient.  Fails on row 6. | $(2,-1)$ |
| 2.11 (g3) | 3387–3389 | I1, I7 | $1_{(1)}$, $9_{(1,4)}$ | Coefficients in the paper’s order. | $(2,-1)$ |
| 2.11 (h1) | 3387–3389 | I3, I16 | $5_{(5)}$, $19_{(4,5)}$ | Coefficients in the paper’s order. | $(-2,-1)$ |
| 2.11 (h2) | 3387–3389 | I3, I16 | $5_{(5)}$, $19_{(4,5)}$ | Insufficient.  Fails on row 2. | $(-2,-1)$ |
| 2.11 (h3) | 3387–3389 | I3, I16 | $5_{(5)}$, $19_{(4,5)}$ | Coefficients in the paper’s order. | $(-2,-1)$ |
| 2.11 (i1) | 3387–3389 | I1, I2, I3, I5, I8, I12, I19 | 1, 2, 5, 7, 10, 14, 24 | Coefficients in the paper’s order. | $(1/2,1/2)$ |
| 2.11 (i2) | 3387–3389 | I1, I3, I8 | $1_{(1)}$, $5_{(5)}$, $10_{(1,5)}$ | Coefficients in the paper’s order. | $(1/2,1/2)$ |
| 2.11 (j1) | 3387–3389 | I1, I3, I4, I8, I9, I18, I21 | 1, 5, 6, 10, 11, 21, 31 | Coefficients in the paper’s order. | $(-1/2,1/2)$ |
| 2.11 (j2) | 3387–3389 | I1, I3, I8 | $1_{(1)}$, $5_{(5)}$, $10_{(1,5)}$ | Coefficients in the paper’s order. | $(-1/2,1/2)$ |
| 2.11 (k1) | 3387–3389 | I1, I2, I4, I5, I9, I13, I20 | 1, 2, 6, 7, 11, 15, 25 | Coefficients in the paper’s order. | $(1/2,-1/2)$ |
| 2.11 (k2) | 3387–3389 | I2, I4, I13 | $2_{(2)}$, $6_{(6)}$, $15_{(2,6)}$ | Coefficients in the paper’s order. | $(1/2,-1/2)$ |
| 2.11 (l1) | 3387–3389 | I2, I3, I4, I12, I13, I18, I22 | 2, 5, 6, 14, 15, 21, 37 | Coefficients in the paper’s order. | $(-1/2,-1/2)$ |
| 2.11 (l2) | 3387–3389 | I2, I4, I13 | $2_{(2)}$, $6_{(6)}$, $15_{(2,6)}$ | Coefficients in the paper’s order. | $(-1/2,-1/2)$ |
| 2.11 (m) | 3387–3389 | I1, I4, I9 | $1_{(1)}$, $6_{(6)}$, $11_{(1,6)}$ | Coefficients in the paper’s order. | $a+b=0$ |
| 2.11 (n) | 3387–3389 | I2, I3, I12 | $2_{(2)}$, $5_{(5)}$, $14_{(2,5)}$ | Coefficients in the paper’s order. | $a-b=0$ |
| 2.12 (i) | 3389 | V7, V10 | $9_{(2,4)}$, $10_{(3,4)}$, $14_{(2,3,4)}$ | Coefficients in the paper’s order. | $(-1/2,-1/2)$ |
| 2.12 (ii) | 3389 | V4, V8 | $5_{(1,2)}$, $6_{(1,3)}$, $11_{(1,2,3)}$ | Coefficients in the paper’s order. | $(1/2,1/2)$ |
| 2.12 (iii) | 3389 | V4, V7, V9 | $6_{(1,3)}$, $10_{(3,4)}$, $13_{(1,3,4)}$ | Coefficients in the paper’s order. | $(-1/2,1/2)$ |
| 2.12 (iv) | 3389 | V4, V7, V9 | $5_{(1,2)}$, $9_{(2,4)}$, $12_{(1,2,4)}$ | Coefficients in the paper’s order. | $(1/2,-1/2)$ |

The sets in Theorem 2.7 are maximal for the stated matrix conditions. Some of their blocks may be absent. The comparison for Corollaries 2.8–2.12 uses the original coefficient order.

## One-row equations

<details>
<summary>Show the rows and their equations</summary>

For C let $x_i,y_j$ be the roots in the order used by the authors. Write $ij$ for the joint row $(x_i,y_j)$ and put $`H=\{h,\ell\}`$. Only occupied rows impose equations.

| Edge | Joint row | Equation |
| --- | --- | --- |
| 11 | $(x_1,y_1)$ | $a x_1+b y_1\in H$ |
| 12 | $(x_1,y_2)$ | $a x_1+b y_2\in H$ |
| 21 | $(x_2,y_1)$ | $a x_2+b y_1\in H$ |
| 22 | $(x_2,y_2)$ | $a x_2+b y_2\in H$ |
| 31 | $(x_3,y_1)$ | $a x_3+b y_1\in H$ |
| 32 | $(x_3,y_2)$ | $a x_3+b y_2\in H$ |

Let $S$ consist of the indices of the joint eigenvalue rows that occur, after the indicated normalization. We write $F(S)$ for the set of all coefficient tuples with nonzero entries satisfying the equations indexed by $S$.

#### P · idempotent, tripotent → idempotent

Take $`\Gamma=\{1,0\}`$. The zero row imposes no condition. The equations and the pairs in the P groups use the order $(b,a)$.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1)$ | $b+a\in\Gamma$ |
| 2 | $(1,0)$ | $b\in\Gamma$ |
| 3 | $(1,-1)$ | $b-a\in\Gamma$ |
| 4 | $(0,1)$ | $a\in\Gamma$ |
| 5 | $(0,-1)$ | $-a\in\Gamma$ |

#### B · idempotent, idempotent → idempotent

Take $`\Gamma=\{1,0\}`$. The zero row imposes no condition.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1)$ | $a+b\in\Gamma$ |
| 2 | $(1,0)$ | $a\in\Gamma$ |
| 3 | $(0,1)$ | $b\in\Gamma$ |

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

#### V · involutive, involutive → idempotent

Take $`\Gamma=\{1,0\}`$.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1)$ | $a+b\in\Gamma$ |
| 2 | $(1,-1)$ | $a-b\in\Gamma$ |
| 3 | $(-1,1)$ | $-a+b\in\Gamma$ |
| 4 | $(-1,-1)$ | $-a-b\in\Gamma$ |

</details>

## Groups

### C · One cubic and one quadratic input

For each assignment take two independent original rows $(x,y)$ and $(x^\prime,y^\prime)$ with assigned values $h_1,h_2$. The corresponding pair is

```math
(a,b)=\frac{(h_1y^\prime-h_2y,\ xh_2-x^\prime h_1)}{xy^\prime-x^\prime y}.
```

We retain the pair if $ab\ne0$ and all remaining equations hold. At rank one we take the line $ax+by=h_1$ of a nonzero row, subject to consistency and $ab\ne0$. A zero row requires zero output. At rank zero all pairs with $ab\ne0$ satisfy the row equations if every assigned value is zero. The union over the admissible assignments gives the full solution set. The following labels refer to support types for variable roots.

For distinct targets we alternate the two values along each path. A matching permits independent choices. C0 records the zero-row specialization.

| Local type | Support | Assignments and restrictions |
| --- | --- | --- |
| C0 | Only a zero row | All pairs if zero belongs to the target. |
| C1 | One edge | Either target. |
| C2 | Two edges | Both targets independently, unequal on adjacent edges. |
| C3 | Three edges | A path of length three or a two-edge path and a separate edge. |
| C4 | Four edges | A single alternating path. |

| Type | Occupied edges | Ordered root lists | Target | All coefficient pairs |
| --- | --- | --- | --- | --- |
| C2 † | 31,32 | $(1,2,4)$ and $(1,0)$ | $`\{4,5\}`$ | $(1,1),(5/4,-1)$ |

† With this order of the roots, both pairs fail the additional conditions in Theorem 2.7(a13)–(a15).

We list all feasible systems with no zero column. An asterisk indicates that every system in the group is overdetermined. The map $\tau$ takes the solution set of the representative onto that of the member.

A dagger † indicates a group with an additional solution, family or support. We identify the affected systems in each group.

### P · idempotent, tripotent → idempotent

#### Group P1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(h-t,t)\mid h\in \Gamma,\ t\ne0,\ h-t\ne0\}.
```

#### Group P2

**Representative** $3_{(3)}$

```math
F(\{3\})=\{(h+t,t)\mid h\in \Gamma,\ t\ne0,\ h+t\ne0\}.
```

#### Group P3

**Representative** $6_{(1,2)}$

```math
F(\{1,2\})=\{(1,-1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $12_{(2,5)}$ | $(1,2)$ |
| $18_{(1,2,5)}$ | $(1,2)$ |

#### Group P4

**Representative** $7_{(1,3)}$

```math
F(\{1,3\})=\{(1/2,1/2),\ (1/2,-1/2)\}.
```

#### Group P5

**Representative** $8_{(1,4)}$

```math
F(\{1,4\})=\{(-1,1)\}.
```

#### Group P6

**Representative** $9_{(1,5)}$

```math
F(\{1,5\})=\{(2,-1),\ (1,-1)\}.
```

#### Group P7

**Representative** $10_{(2,3)}$

```math
F(\{2,3\})=\{(1,1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $11_{(2,4)}$ | $(1,2)$ |
| $22_{(2,3,4)}$ | $(1,2)$ |

#### Group P8

**Representative** $13_{(3,4)}$

```math
F(\{3,4\})=\{(2,1),\ (1,1)\}.
```

#### Group P9

**Representative** $14_{(3,5)}$

```math
F(\{3,5\})=\{(-1,-1)\}.
```

### B · idempotent, idempotent → idempotent

For this comparison we retain systems 4–6.

#### Group B1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(h-t,t)\mid h\in \Gamma,\ t\ne0,\ h-t\ne0\}.
```

The paper’s assumptions exclude this group.

#### Group B2

**Representative** $4_{(1,2)}$

```math
F(\{1,2\})=\{(1,-1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $5_{(1,3)}$ | $(2,1)$ |

#### Group B3

**Representative** $6_{(2,3)}$

```math
F(\{2,3\})=\{(1,1)\}.
```

### I · tripotent, involutive → idempotent

#### Group I1 †

† For system 1, Corollary 2.11 omits the line $a+b=1$.

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(h-t,t)\mid h\in \Gamma,\ t\ne0,\ h-t\ne0\}.
```

The published list includes the cancellation line.

#### Group I2 †

† For system 2, Corollary 2.11 omits the line $a-b=1$.

**Representative** $2_{(2)}$

```math
F(\{2\})=\{(h+t,t)\mid h\in \Gamma,\ t\ne0,\ h+t\ne0\}.
```

The published list includes the cancellation line.

#### Group I3 †

† For system 5, Corollary 2.11 omits the line $-a+b=1$.

**Representative** $5_{(5)}$

```math
F(\{5\})=\{(h+t,t)\mid h\in \{-1,0\},\ t\ne0,\ h+t\ne0\}.
```

The published list includes the cancellation line.

#### Group I4 †

† For system 6, Corollary 2.11 omits the line $-a-b=1$.

**Representative** $6_{(6)}$

```math
F(\{6\})=\{(h-t,t)\mid h\in \{-1,0\},\ t\ne0,\ h-t\ne0\}.
```

The published list includes the cancellation line.

#### Group I5

**Representative** $7_{(1,2)}$

```math
F(\{1,2\})=\{(1/2,1/2),\ (1/2,-1/2)\}.
```

#### Group I6

**Representative** $8_{(1,3)}$

```math
F(\{1,3\})=\{(-1,1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $28_{(1,3,6)}$ | $(1,2)$ |

#### Group I7

**Representative** $9_{(1,4)}$

```math
F(\{1,4\})=\{(2,-1),\ (1,-1)\}.
```

#### Group I8

**Representative** $10_{(1,5)}$

```math
F(\{1,5\})=\{(1/2,1/2),\ (-1/2,1/2)\}.
```

#### Group I9

**Representative** $11_{(1,6)}$

```math
F(\{1,6\})=\{(-t,t)\mid t\in\mathbb C^\times\}.
```

#### Group I10

**Representative** $12_{(2,3)}$

```math
F(\{2,3\})=\{(2,1),\ (1,1)\}.
```

#### Group I11

**Representative** $13_{(2,4)}$

```math
F(\{2,4\})=\{(-1,-1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $35_{(2,4,5)}$ | $(1,2)$ |

#### Group I12

**Representative** $14_{(2,5)}$

```math
F(\{2,5\})=\{(t,t)\mid t\in\mathbb C^\times\}.
```

#### Group I13

**Representative** $15_{(2,6)}$

```math
F(\{2,6\})=\{(1/2,-1/2),\ (-1/2,-1/2)\}.
```

#### Group I14

**Representative** $17_{(3,5)}$

```math
F(\{3,5\})=\{(1,1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $33_{(2,3,5)}$ | $(1,2)$ |

#### Group I15

**Representative** $18_{(3,6)}$

```math
F(\{3,6\})=\{(-2,1),\ (-1,1)\}.
```

#### Group I16

**Representative** $19_{(4,5)}$

```math
F(\{4,5\})=\{(-2,-1),\ (-1,-1)\}.
```

#### Group I17

**Representative** $20_{(4,6)}$

```math
F(\{4,6\})=\{(1,-1)\}.
```

| Member | $\tau$ |
| --- | --- |
| $30_{(1,4,6)}$ | $(1,2)$ |

#### Group I18

**Representative** $21_{(5,6)}$

```math
F(\{5,6\})=\{(-1/2,1/2),\ (-1/2,-1/2)\}.
```

#### Group I19\*

**I19–I22 and V8–V10 \*.** Systems 24, 25, 31 and 37 in I and systems 11–14 in V have three equations in two unknowns. The corresponding pairs occur in Corollaries 2.11 and 2.12, respectively.

**Representative** $24_{(1,2,5)}$

```math
F(\{1,2,5\})=\{(1/2,1/2)\}.
```

#### Group I20\*

\* System 25 has three equations in two unknowns. The listed pairs occur in Corollary 2.11.

**Representative** $25_{(1,2,6)}$

```math
F(\{1,2,6\})=\{(1/2,-1/2)\}.
```

#### Group I21\*

\* System 31 has three equations in two unknowns. The listed pairs occur in Corollary 2.11.

**Representative** $31_{(1,5,6)}$

```math
F(\{1,5,6\})=\{(-1/2,1/2)\}.
```

#### Group I22\*

\* System 37 has three equations in two unknowns. The listed pairs occur in Corollary 2.11.

**Representative** $37_{(2,5,6)}$

```math
F(\{2,5,6\})=\{(-1/2,-1/2)\}.
```

### V · involutive, involutive → idempotent

For this comparison we retain systems 5, 6, 9–14.

#### Group V1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(h-t,t)\mid h\in \Gamma,\ t\ne0,\ h-t\ne0\}.
```

The paper’s assumptions exclude this group.

#### Group V2

**Representative** $2_{(2)}$

```math
F(\{2\})=\{(h+t,t)\mid h\in \Gamma,\ t\ne0,\ h+t\ne0\}.
```

| Member | $\tau$ |
| --- | --- |
| $3_{(3)}$ | $(2,1)$ |

The paper’s assumptions exclude this group.

#### Group V3

**Representative** $4_{(4)}$

```math
F(\{4\})=\{(h-t,t)\mid h\in \{-1,0\},\ t\ne0,\ h-t\ne0\}.
```

The paper’s assumptions exclude this group.

#### Group V4

**Representative** $5_{(1,2)}$

```math
F(\{1,2\})=\{(1/2,1/2),\ (1/2,-1/2)\}.
```

| Member | $\tau$ |
| --- | --- |
| $6_{(1,3)}$ | $(2,1)$ |

#### Group V5

**Representative** $7_{(1,4)}$

```math
F(\{1,4\})=\{(-t,t)\mid t\in\mathbb C^\times\}.
```

The paper’s assumptions exclude this group.

#### Group V6

**Representative** $8_{(2,3)}$

```math
F(\{2,3\})=\{(t,t)\mid t\in\mathbb C^\times\}.
```

The paper’s assumptions exclude this group.

#### Group V7

**Representative** $9_{(2,4)}$

```math
F(\{2,4\})=\{(1/2,-1/2),\ (-1/2,-1/2)\}.
```

| Member | $\tau$ |
| --- | --- |
| $10_{(3,4)}$ | $(2,1)$ |

#### Group V8\*

\* System 11 has three equations in two unknowns. The listed pairs occur in Corollary 2.12.

**Representative** $11_{(1,2,3)}$

```math
F(\{1,2,3\})=\{(1/2,1/2)\}.
```

#### Group V9\*

\* Systems 12 and 13 have three equations in two unknowns. The listed pairs occur in Corollary 2.12.

**Representative** $12_{(1,2,4)}$

```math
F(\{1,2,4\})=\{(1/2,-1/2)\}.
```

| Member | $\tau$ |
| --- | --- |
| $13_{(1,3,4)}$ | $(2,1)$ |

#### Group V10\*

\* System 14 has three equations in two unknowns. The listed pairs occur in Corollary 2.12.

**Representative** $14_{(2,3,4)}$

```math
F(\{2,3,4\})=\{(-1/2,-1/2)\}.
```

## Statistics, ZMC and NS

<details>
<summary>Show the counts, systems with zero columns and systems with no solution</summary>

### Statistics

C has six labelled rows and 63 nonempty subsets. With distinct targets, 45 subsets pass the degree and cycle restrictions before the scalar equations are imposed. There are 6, 15, 18 and 6 such subsets of sizes one to four, respectively. The numerical counts below concern the fixed specializations.

| Quantity | P | B | I | V |
| --- | --- | --- | --- | --- |
| One-row equations | 5 | 3 | 6 | 4 |
| All systems | 31 | 7 | 63 | 15 |
| Systems solved by RREF | 15 | 6 | 21 | 10 |
| Intersections | 7 | 1 | 17 | 5 |
| Feasible systems | 16 | 6 | 28 | 14 |
| Groups | 9 | 3 | 22 | 10 |
| Groups consisting entirely of overdetermined systems | 0 (0.00%) | 0 (0.00%) | 4 (18.18%) | 3 (30.00%) |
| Groups containing at least one overdetermined system | 2 (22.22%) | 0 (0.00%) | 8 (36.36%) | 3 (30.00%) |

The counts refer to the complete catalogues over $\mathbb C$ before the restrictions of the paper are imposed. Each percentage refers to the groups in the same column.

### ZMC

For variable roots, a column is zero precisely when every occupied entry in it is zero. Where a zero input is allowed, delete that column and leave its coefficient arbitrary and nonzero.

The following systems have a zero column. A zero column requires the corresponding input to vanish.

| Catalogue | System | Feasible systems |
| --- | --- | --- |
| P | $2_{(2)}$, $4_{(4)}$, $5_{(5)}$, $15_{(4,5)}$ | 2, 4, 5 |
| B | $2_{(2)}$, $3_{(3)}$ | 2, 3 |
| I | $3_{(3)}$, $4_{(4)}$, $16_{(3,4)}$ | 3, 4 |
| V | None | None |

### NS

For a two-point target adjacent edges must have different values. A vertex of degree three is impossible. Along a path, successive scaled roots on the same side differ by the same nonzero step, so a cycle is impossible. For a repeated target only a matching remains. We discard every assignment inconsistent with the row equations or forcing a zero coefficient.

The following systems have no admissible solution.

| Catalogue | System |
| --- | --- |
| P | 15–17, 19–21, 23–31 |
| B | $7_{(1,2,3)}$ |
| I | 16, 22, 23, 26, 27, 29, 32, 34, 36, 38–63 |
| V | $15_{(1,2,3,4)}$ |

</details>

## Julia implementation

[catalogue.jl](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/catalogue.jl)

[Comparison index](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/README.md)
