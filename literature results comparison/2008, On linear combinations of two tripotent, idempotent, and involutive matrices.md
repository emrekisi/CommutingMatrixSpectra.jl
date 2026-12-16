# On linear combinations of two tripotent, idempotent, and involutive matrices

M. Sarduvan, H. Özdemir. *Appl. Math. Comput. 200, 401–406* (2008). [Published paper](https://doi.org/10.1016/j.amc.2007.11.019)

## Our solution

We use $a,b\ne0$, commuting inputs and the targets $\{0,\pm1\}$, $\{0,1\}$ and $\{\pm1\}$ for tripotency, idempotency and involution, respectively. The first four problems exclude equality up to sign. For the involution target the common kernel must vanish. Theorem 2.5 allows equal inputs. We retain the nonzero assumption of (1.1) on p. 401.

**Two involutions, tripotent output**  
The rows in order are $(1,1), (1,-1)$.

| Group | System and row indices | All solutions |
| --- | --- | --- |
| T2 | $3_{(1,2)}$ | $\pm (1/2,1/2), \pm (1/2,-1/2)$ |

**Two involutions, idempotent output**  
The rows in order are $(1,1), (1,-1), (-1,1), (-1,-1)$.

| Group | System and row indices | All solutions |
| --- | --- | --- |
| I4 | $5_{(1,2)}$ | $(1/2,1/2), (1/2,-1/2)$ |
| I4 | $6_{(1,3)}$ | $(1/2,1/2), (-1/2,1/2)$ |
| I7 | $9_{(2,4)}$ | $(1/2,-1/2), (-1/2,-1/2)$ |
| I7 | $10_{(3,4)}$ | $(-1/2,1/2), (-1/2,-1/2)$ |
| I8 | $11_{(1,2,3)}$ | $(1/2,1/2)$ |
| I9 | $12_{(1,2,4)}$ | $(1/2,-1/2)$ |
| I9 | $13_{(1,3,4)}$ | $(-1/2,1/2)$ |
| I10 | $14_{(2,3,4)}$ | $(-1/2,-1/2)$ |

**Two nonzero tripotents, involutive output**  
The rows in order are $(1,1), (1,0), (1,-1), (0,1)$.

| Group | System and row indices | All solutions |
| --- | --- | --- |
| V2 | $5_{(1,2)}$ | $\pm (1,-2)$ |
| V2 | $7_{(1,4)}$ | $\pm (2,-1)$ |
| V2 | $8_{(2,3)}$ | $\pm (1,2)$ |
| V2 | $10_{(3,4)}$ | $\pm (2,1)$ |
| V3 | $9_{(2,4)}$ | $\pm (1,1), \pm (1,-1)$ |

**Two involutions, involutive output.** No solution.

**Two idempotents, involutive output**  
The rows in order are $(1,1), (1,0), (0,1)$.

| Group | System and row indices | All solutions |
| --- | --- | --- |
| P1 | $1_{(1)}$ | $a+b\in\{-1,1\}$ † |
| P2 | $4_{(1,2)}$ | $\pm (1,-2)$ |
| P2 | $5_{(1,3)}$ | $\pm (2,-1)$ |
| P3 | $6_{(2,3)}$ | $\pm (1,1), \pm (1,-1)$ |

If one reads (2.16) alone and permits a zero input, the other must be $I$ with coefficient $\pm1$. We do not count this extension.

## Comparison

| Published result · page | Group / system | Condition or comparison |
| --- | --- | --- |
| Theorem 2.1 · 403 | T2 / 3 | Four independent half signs. |
| 2.2 (a1) · 403 | I7, I10 / 9,10,14 | $(-1/2,-1/2)$ |
| 2.2 (a2) · 403 | I4, I8 / 5,6,11 | $(1/2,1/2)$ |
| 2.2 (a3) · 403 | I4, I7, I9 / 6,10,13 | $(-1/2,1/2)$ |
| 2.2 (a4) · 403 | I4, I7, I9 / 5,9,12 | $(1/2,-1/2)$ |
| 2.2 · 403 (b) | Outside scope | A noncommuting pair is required. |
| 2.3 (a) · 404 | V3 / 9 | $\pm(1,1)$ |
| 2.3 (b) · 404 | V3 / 9 | $\pm(1,-1)$ |
| 2.3 (c) · 404 | V2 / 10 | $\pm(2,1)$ |
| 2.3 (d) · 404 | V2 / 7 | $\pm(2,-1)$ |
| 2.3 (e) · 404 | V2 / 8 | $\pm(1,2)$ |
| 2.3 (f) · 404 | V2 / 5 | $\pm(1,-2)$ |
| 2.4 (a) · 404–405 | Empty | Both $a+b$ and $a-b$ must be signs. |
| 2.4 · 405 (b) | Outside scope | A noncommuting pair is required. |
| 2.5 (a1) · 405 | P3 / 6 | $P_1+P_2=I$ |
| 2.5 (a2) · 405 | P2 / 4 and part of P1 / 1 | $P_1=I$, $\pm(1,-2)$ |
| 2.5 (a3) · 405 | P2 / 5 and part of P1 / 1 | $P_2=I$, $\pm(2,-1)$ |
| 2.5 · 405 (b) | Outside scope | A noncommuting pair is required. |

## Verification

With two involutions the equal and opposite slopes must both occur. The tripotency and involution tests reduce to the two signed sums. For idempotency keep the original row signs. Substitution of the four half pairs gives exactly the listed supports. For Theorem 2.3, solving $(ax+by)^2=1$ on the four normalized rows gives the six alternatives. For Theorem 2.5 a common nonzero row and one axis force the corresponding input to be the identity. With both axes the common nonzero row is impossible.

† For $P_1=P_2=I$, the full lines $a+b=\pm1$ are missing from the list. For example $(3,-2)$ gives $I$ and satisfies none of (a1)–(a3). The marked families include a few points already in the list.

[Comparison index](README.md)
