# On idempotency and tripotency of linear combinations of two commuting tripotent matrices

H. Özdemir, M. Sarduvan, A. Y. Özban, N. Güler. *Appl. Math. Comput. 207, 197–201* (2009). [Published paper](https://doi.org/10.1016/j.amc.2008.10.017)

## Our solution

Let $T_1,T_2$ be nonzero commuting tripotents, $T_1\ne\pm T_2$ and $ab\ne0$. For tripotency the target is $\{0,\pm1\}$. We identify opposite nonzero rows. The rows in order are $(1,1), (1,0), (1,-1), (0,1)$.

| Group | System and row indices | All solutions |
| --- | --- | --- |
| G2 | $5_{(1,2)}$ | $\pm (1,-1), \pm (1,-2)$ |
| G2 | $7_{(1,4)}$ | $\pm (2,-1), \pm (1,-1)$ |
| G2 | $8_{(2,3)}$ | $\pm (1,2), \pm (1,1)$ |
| G2 | $10_{(3,4)}$ | $\pm (2,1), \pm (1,1)$ |
| G3 | $6_{(1,3)}$ | $\pm (1/2,1/2), \pm (1/2,-1/2)$ |
| G4 | $9_{(2,4)}$ | $\pm (1,1), \pm (1,-1)$ |
| G5 | $12_{(1,2,4)}$ | $\pm (1,-1)$ |
| G5 | $14_{(2,3,4)}$ | $\pm (1,1)$ |

For idempotency the target is $\{0,1\}$. No opposite rows are identified. The rows in order are $(1,1), (1,0), (1,-1), (0,1), (0,-1), (-1,1), (-1,0), (-1,-1)$.

| Group | System and row indices | All solutions |
| --- | --- | --- |
| I4 | $9_{(1,2)}, 18_{(2,5)}, 33_{(5,8)}, 39_{(1,2,5)}, 42_{(1,2,8)}, 54_{(1,5,8)}, 69_{(2,5,8)}, 104_{(1,2,5,8)}$ | $(1,-1)$ |
| I4 | $11_{(1,4)}, 29_{(4,7)}, 36_{(7,8)}, 50_{(1,4,7)}, 51_{(1,4,8)}, 57_{(1,7,8)}, 88_{(4,7,8)}, 123_{(1,4,7,8)}$ | $(-1,1)$ |
| I5 | $10_{(1,3)}$ | $(1/2,1/2), (1/2,-1/2)$ |
| I5 | $13_{(1,6)}$ | $(1/2,1/2), (-1/2,1/2)$ |
| I6 | $12_{(1,5)}$ | $(2,-1), (1,-1)$ |
| I6 | $14_{(1,7)}$ | $(-1,2), (-1,1)$ |
| I8 | $16_{(2,3)}, 17_{(2,4)}, 28_{(4,6)}, 58_{(2,3,4)}, 60_{(2,3,6)}, 64_{(2,4,6)}, 74_{(3,4,6)}, 129_{(2,3,4,6)}$ | $(1,1)$ |
| I9 | $19_{(2,6)}$ | $(1,2), (1,1)$ |
| I9 | $22_{(3,4)}$ | $(2,1), (1,1)$ |
| I10 | $21_{(2,8)}$ | $(1,-1), (1,-2)$ |
| I10 | $30_{(4,8)}$ | $(-1,1), (-2,1)$ |
| I11 | $23_{(3,5)}, 32_{(5,7)}, 34_{(6,7)}, 77_{(3,5,6)}, 78_{(3,5,7)}, 80_{(3,6,7)}, 89_{(5,6,7)}, 154_{(3,5,6,7)}$ | $(-1,-1)$ |
| I13 | $25_{(3,7)}$ | $(-1,-1), (-1,-2)$ |
| I13 | $31_{(5,6)}$ | $(-1,-1), (-2,-1)$ |
| I14 | $26_{(3,8)}$ | $(1/2,-1/2), (-1/2,-1/2)$ |
| I14 | $35_{(6,8)}$ | $(-1/2,1/2), (-1/2,-1/2)$ |
| I15 | $45_{(1,3,6)}$ | $(1/2,1/2)$ |
| I16 | $47_{(1,3,8)}$ | $(1/2,-1/2)$ |
| I16 | $56_{(1,6,8)}$ | $(-1/2,1/2)$ |
| I17 | $81_{(3,6,8)}$ | $(-1/2,-1/2)$ |

## Comparison

| Published result · page | Group / system | Condition or comparison |
| --- | --- | --- |
| Theorem 2.1 (a) · 198 | G3 / 6 | $(\pm1/2,\pm1/2)$ |
| Theorem 2.1 (b) · 198 | G2, G4, G5 / 5,7,9,12 | $\pm(1,-1)$ |
| Theorem 2.1 (c) · 198 | G2, G4, G5 / 8,9,10,14 | $\pm(1,1)$ |
| Theorem 2.1 (d) · 198 | G2 / 5 | $\pm(1,-2)$ |
| Theorem 2.1 (e) · 198 | G2 / 8 | $\pm(1,2)$ |
| Theorem 2.1 (f) · 198 | G2 / 7 | $\pm(2,-1)$ |
| Theorem 2.1 (g) · 198 | G2 / 10 | $\pm(2,1)$ |
| Corollary 2.1 (a) · 199 | G3 / 6 | Both signs in each original input. |
| Corollary 2.1 (b) · 199 | G2, G4, G5 / 5,7,9,12 | Both signs in each original input. |
| Corollary 2.1 (c) · 199 | G2, G4, G5 / 8,9,10,14 | Both signs in each original input. |
| Corollary 2.1 (d) · 199 | G2 / 5 | Both signs in each original input. Both signs in the output. |
| Corollary 2.1 (e) · 199 | G2 / 8 | Both signs in each original input. Both signs in the output. |
| Corollary 2.1 (f) · 199 | G2 / 7 | Both signs in each original input. Both signs in the output. |
| Corollary 2.1 (g) · 199 | G2 / 10 | Both signs in each original input. Both signs in the output. |
| Theorem 2.2 (a) · 199 | I5, I14, I15, I16, I17 / 10,13,26,35,45,47,56,81 | $(\vert a\vert ,\vert b\vert )=(1/2,1/2)$, real signs |
| Theorem 2.2 (b) · 199 | I4, I6, I8, I9, I10, I11, I13 / 40 systems | $(\vert a\vert ,\vert b\vert )=(1,1)$, real signs |
| Theorem 2.2 (c) · 199 | I6, I9, I10, I13 / 14,19,21,25 | $(\vert a\vert ,\vert b\vert )=(1,2)$, real signs |
| Theorem 2.2 (d) · 199 | I6, I9, I10, I13 / 12,22,30,31 | $(\vert a\vert ,\vert b\vert )=(2,1)$, real signs |
| Corollary 2.2 (a) · 200 | I15, I16, I17 / 45,47,56,81 | Both signs in each input. |
| Corollary 2.2 (b) · 200 | I4, I8, I11 / 42,51,54,57,60,74,77,80,104,123,129,154 | Both signs in each input. |
| Corollary 2.2 (c) · 200 | Empty | Both signs in each input. |
| Corollary 2.2 (d) · 200 | Empty | Both signs in each input. |

## Verification

On a common eigenspace, $T_1^2T_2$ and $T_1T_2^2$ act as $x^2y$ and $xy^2$. Equality excludes row 3, opposite values exclude row 1, and equal squares exclude the two axes. Equating one of these products to an input also excludes the opposite axis. These tests give the systems in the table. Conversely, imposing $a+b,a,a-b,b\in\{0,\pm1\}$ only for the rows present gives precisely the indicated pairs. The half signs are independent.

For Theorem 2.2 put $u=ax+by$. The tests in (a)–(d) become $2u-4abxy=x^2=y^2$, $u-2abxy=x^2+y^2$, $u=x^2$, $u=y^2$, respectively. Testing the four sign choices in each case recovers all and only the pairs above. For both corollaries the sign test precedes normalization. In 2.1(d)–(g) the input with coefficient of modulus 2 takes both signs on the common nonzero part, and so does the output. In 2.2(c),(d) this would contradict idempotency. Two rows with both signs in each column would give proportional columns, as in Remark 2.1.

[Comparison index](README.md)
