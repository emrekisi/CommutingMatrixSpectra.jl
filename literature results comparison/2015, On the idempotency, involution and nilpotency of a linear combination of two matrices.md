# On the idempotency, involution and nilpotency of a linear combination of two matrices

C. Xu. *Linear Multilinear Algebra 63, 1664–1677* (2015). [Published paper](https://doi.org/10.1080/03081087.2014.966646)

## Our solution

Take nonzero commuting inputs and nonzero coefficients. A square-zero sum of simultaneously diagonalizable matrices vanishes. For idempotency and involution apply $ax+by\in\{0,1\}$ and $ax+by\in\{\pm1\}$, respectively.

**Two idempotents, square-zero output**  
The rows in order are $(1,1), (1,0), (0,1)$.

| Group | System and row indices | All solutions |
| --- | --- | --- |
| N1 | $1_{(1)}$ | $a+b=0$ |

**Idempotent and tripotent, square-zero output**  
The rows in order are $(1,1), (1,0), (1,-1), (0,1), (0,-1)$.

| Group | System and row indices | All solutions |
| --- | --- | --- |
| Z1 | $1_{(1)}$ | $a+b=0$ |
| Z2 | $3_{(3)}$ | $a-b=0$ |

**Tripotent and involution, idempotent output**  
The rows in order are $(1,1), (1,-1), (0,1), (0,-1), (-1,1), (-1,-1)$.

| Group | System and row indices | All solutions |
| --- | --- | --- |
| I1 | $1_{(1)}$ | $a+b\in\{0,1\}$ |
| I2 | $2_{(2)}$ | $a-b\in\{0,1\}$ |
| I3 | $5_{(5)}$ | $a-b\in\{-1,0\}$ |
| I4 | $6_{(6)}$ | $a+b\in\{-1,0\}$ |
| I5 | $7_{(1,2)}$ | $(1/2,1/2), (1/2,-1/2)$ † |
| I6 | $8_{(1,3)}, 28_{(1,3,6)}$ | $(-1,1)$ |
| I7 | $9_{(1,4)}$ | $(2,-1), (1,-1)$ |
| I8 | $10_{(1,5)}$ | $(1/2,1/2), (-1/2,1/2)$ † |
| I9 | $11_{(1,6)}$ | $a+b=0$ |
| I10 | $12_{(2,3)}$ | $(2,1), (1,1)$ |
| I11 | $13_{(2,4)}, 35_{(2,4,5)}$ | $(-1,-1)$ |
| I12 | $14_{(2,5)}$ | $a-b=0$ |
| I13 | $15_{(2,6)}$ | $(1/2,-1/2), (-1/2,-1/2)$ † |
| I14 | $17_{(3,5)}, 33_{(2,3,5)}$ | $(1,1)$ |
| I15 | $18_{(3,6)}$ | $(-1,1), (-2,1)$ |
| I16 | $19_{(4,5)}$ | $(-1,-1), (-2,-1)$ |
| I17 | $20_{(4,6)}, 30_{(1,4,6)}$ | $(1,-1)$ |
| I18 | $21_{(5,6)}$ | $(-1/2,1/2), (-1/2,-1/2)$ † |
| I19 | $24_{(1,2,5)}$ | $(1/2,1/2)$ † |
| I20 | $25_{(1,2,6)}$ | $(1/2,-1/2)$ † |
| I21 | $31_{(1,5,6)}$ | $(-1/2,1/2)$ † |
| I22 | $37_{(2,5,6)}$ | $(-1/2,-1/2)$ † |

**Tripotent and involution, involutive output**  
The rows in order are $(1,1), (1,-1), (0,1)$.

| Group | System and row indices | All solutions |
| --- | --- | --- |
| V1 | $1_{(1)}$ | $a+b\in\{-1,1\}$ |
| V1 | $2_{(2)}$ | $a-b\in\{-1,1\}$ |
| V2 | $5_{(1,3)}$ | $\pm (2,-1)$ |
| V2 | $6_{(2,3)}$ | $\pm (2,1)$ |

## Comparison

| Published result · page | Group / system | Condition or comparison |
| --- | --- | --- |
| 2.1 · 1668 | N1 / 1 | $P=Q$, $c=-1$. |
| 2.2 · 1669 | Z1 / 1, Z2 / 3 | $Q=P,\ c=-1$ or $Q=-P,\ c=1$. |
| Remark 2.3 · 1670 | N1, Z1, Z2 | The two commuting reductions above. |
| 2.4 (1) · 1670–1671 | I14, I17 / 17,20 | $a=1$, negative part only. |
| 2.4 (2) · 1670–1671 | I7, I10, I14, I17 / 9,12,30,33 | $a=1$, positive part and kernel. |
| 2.4 (3) · 1670–1671 | I6, I11 / 8,13 | $a=-1$, positive part only. |
| 2.4 (4) · 1670–1671 | I6, I11, I15, I16 / 18,19,28,35 | $a=-1$, negative part and kernel. |
| 2.4 (5) · 1670–1671 | I15, I16 / 18,19 | $a=-2$ |
| 2.4 (6) · 1670–1671 | I7, I10 / 9,12 | $a=2$ |
| 2.4 (7) · 1670–1671 | I3 / 5 | $b-a=0,1$ |
| 2.4 (8) · 1670–1671 | I4 / 6 | $a+b=0,-1$ |
| 2.4 (9) · 1670–1671 | I1 / 1 | $a+b=0,1$ |
| 2.4 (10) · 1670–1671 | I2 / 2 | $a-b=0,1$ |
| 2.4 (11) · 1670–1671 | I9, I12 / 11,14 | Cancellation, with the sign correction below. |
| 2.5 (1) · 1673 | V2 / 5,6 and points of V1 | $b=\pm1,\ a=\pm2$ with the indicated alignment. |
| 2.5 (2) · 1673–1674 | V1 / 1,2 | $Q=\pm P$, allowing the corresponding affine lines after correcting the second block sign. |

## Verification

For the first two problems set $(a,b)=(1,c)$. The kernel conditions in 2.2 give the signs above. Its subsequent restatement in terms of idempotency interchanges them. For 2.4, commutativity eliminates all off-diagonal blocks between distinct eigenvalues. If the kernel of $P$ is present then $by=1$ on it. Thus $b=\pm1$. Substitution on the other blocks gives precisely (1)–(6). Scalar rows give (7)–(10). For opposite row pairs in (11), $P$ must have blocks $I,-I$ on its positive and negative eigenspaces. The displayed second sign is positive. We use the eigenspace definition and require exact cancellation, since equal complex moduli alone do not imply it.

† With $P$ invertible and $Q\ne\pm P$, the half pairs in the eight marked systems are absent from 2.4. For example $P=I_2$, $Q=\operatorname{diag}(1,-1)$ and $a=b=1/2$ give $\operatorname{diag}(1,0)$. In 2.5 a nonsingular $P$ requires $Q=\pm P$, since both $a+b$ and $a-b$ cannot be signs with $ab\ne0$. Again the negative block of $P$ in (2) must be $-I$. For singular $P$, the zero row of its first coordinate fixes $b=\pm1$ and the remaining rows fix $a$. The noncommuting operator blocks are outside scope.

[Comparison index](README.md)
