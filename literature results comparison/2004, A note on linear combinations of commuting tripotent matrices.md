# A note on linear combinations of commuting tripotent matrices

J. K. Baksalary, O. M. Baksalary, H. Özdemir. *Linear Algebra Appl. 388, 45–51* (2004). [Published paper](https://doi.org/10.1016/j.laa.2004.01.011)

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

For distinct idempotents in Corollary 2 the target stays the same. The rows in order are $(1,1), (1,0), (0,1)$.

| Group | System and row indices | All solutions |
| --- | --- | --- |
| P2 | $4_{(1,2)}$ | $\pm (1,-1), \pm (1,-2)$ |
| P2 | $5_{(1,3)}$ | $\pm (2,-1), \pm (1,-1)$ |
| P3 | $6_{(2,3)}$ | $\pm (1,1), \pm (1,-1)$ |
| P4 | $7_{(1,2,3)}$ | $\pm (1,-1)$ |

## Comparison

| Published result · page | Group / system | Condition or comparison |
| --- | --- | --- |
| Theorem (a) · 47 | G2, G4, G5 / 5,7,9,12 | $\pm(1,-1)$ |
| Theorem (b) · 47 | G2 / 5 | $\pm(1,-2)$ |
| Theorem (c) · 47 | G2 / 7 | $\pm(2,-1)$ |
| Theorem (d) · 47 | G2, G4, G5 / 8,9,10,14 | $\pm(1,1)$ |
| Theorem (e) · 47 | G2 / 8 | $\pm(1,2)$ |
| Theorem (f) · 47 | G2 / 10 | $\pm(2,1)$ |
| Theorem (g) · 47 | G3 / 6 | $(\pm1/2,\pm1/2)$ |
| Corollary 1 (a) · 50 | G4 / 9 | $T_1T_2=0$ |
| 1 (b) | G2 / 5,8 and G3 / 6 | $T_1T_2=T_2$. On $y\ne0$ one has $x=1$. The three subcases give 5, 8 and 6 in that order. |
| 1 (c) | G2 / 7,10 and G3 / 6 | Interchange $x,y$ in (b). The three subcases give 7, 10 and 6 in that order. |
| Corollary 2 (a) · 50–51 | P2–P4 / 4–7 | $\pm(1,-1)$ |
| Corollary 2 (b) · 50–51 | P2 / 4 | $\pm(1,-2)$ |
| Corollary 2 (c) · 50–51 | P2 / 5 | $\pm(2,-1)$ |
| Corollary 2 (d) · 50–51 | P3 / 6 | $\pm(1,1)$ |

## Verification

On a common eigenspace, $T_1^2T_2$ and $T_1T_2^2$ act as $x^2y$ and $xy^2$. Equality excludes row 3, opposite values exclude row 1, and equal squares exclude the two axes. Equating one of these products to an input also excludes the opposite axis. These tests give the systems in the table. Conversely, imposing $a+b,a,a-b,b\in\{0,\pm1\}$ only for the rows present gives precisely the indicated pairs. The half signs are independent. The three products $PQ$, $P(I-Q)$ and $(I-P)Q$ select rows 1, 2 and 3. Thus $PQ=0,Q,P$ select systems 6, 4 and 5, respectively, for distinct nonzero inputs. The common kernel contributes only zero.

[Comparison index](README.md)
