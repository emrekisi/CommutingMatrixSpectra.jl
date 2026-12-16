# On some linear combinations of commuting involutive and idempotent matrices

M. Tošić. *Appl. Math. Comput. 233, 103–108* (2014). [Published paper](https://doi.org/10.1016/j.amc.2014.01.110)

## Our solution

All coefficients are nonzero. Put $D_k=\{0\}\cup\{t:t^{k-1}=1\}$. K1–K5 are local labels. K1 applies to $aI+bU$ for a nonscalar involution $U$ and to $aA+bB$ for odd $k$, $A\ne\pm B$. For even $k$ and two nonscalar involutions distinct up to sign, K2–K5 use the system numbers of I below. For the last two problems use $aP+bQ$ and $aI+bP+cQ$, respectively. Include the common kernel as a row in the latter problem.

| Group | System and row indices | All solutions |
| --- | --- | --- |
| K1 | Two signed sums | $(a,b)=((u+v)/2,(u-v)/2)$ with $u,v\in D_k,\ u\ne\pm v$. |
| K2 | 12 | $t(1,-1)/2,\ t^{k-1}=1$ |
| K3 | 11 | $t(1,1)/2,\ t^{k-1}=1$ |
| K4 | 13 | $t(-1,1)/2,\ t^{k-1}=1$ |
| K5 | 14 | $t(-1,-1)/2,\ t^{k-1}=1$ |

**Idempotent output**  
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

**Involutive output, no common kernel**  
The rows in order are $(1,1), (1,0), (0,1)$.

| Group | System and row indices | All solutions |
| --- | --- | --- |
| P1 | $1_{(1)}$ | $a+b\in\{-1,1\}$ † |
| P2 | $4_{(1,2)}$ | $\pm (1,-2)$ |
| P2 | $5_{(1,3)}$ | $\pm (2,-1)$ |
| P3 | $6_{(2,3)}$ | $\pm (1,1), \pm (1,-1)$ |

**Involutive output with an identity term**  
The rows in order are $(1,1,1), (1,1,0), (1,0,1), (1,0,0)$.

| Group | System and row indices | All solutions |
| --- | --- | --- |
| G2 | $5_{(1,2)}$ | $(a+b,c)\in\{(-1,2),(1,-2)\}$ † |
| G4 | $8_{(2,3)}$ | $(a+c,b-c)\in\{(-1,0),(-1,2),(1,-2),(1,0)\}$ † |
| G6 | $12_{(1,2,4)}$ | $\pm (1,-2,2)$ |
| G7 | $14_{(2,3,4)}$ | $\pm (1,-2,-2)$ |

† A zero idempotent deletes its column. Its coefficient is arbitrary and nonzero. For the identity term alone require $a=\pm1$. If one idempotent remains, impose $a+b=\pm1$ on its range and $a=\pm1$ on its kernel (use $c$ for the second). Without the identity term the remaining input must be $I$ with coefficient $\pm1$.

## Comparison

| Published result · page | Group / system | Condition or comparison |
| --- | --- | --- |
| Theorem 2.1 (i) · 104 | K1 | $v=0$ |
| Theorem 2.1 (ii) · 104 | K1 | $u=0$ |
| Theorem 2.1 (iii) · 104 | K1 | $uv\ne0$ |
| Theorem 2.3 (i) · 104 | K1 | $v=0$ |
| Theorem 2.3 (ii) · 104 | K1 | $u=0$ |
| Theorem 2.3 (iii) · 104 | K1 | $uv\ne0$ |
| Corollary 2.2 · 104 | K1 | $k=2$, identity first. |
| Corollary 2.4 · 105 | K1 | $k=3$, four half pairs. |
| 2.5 (i) · 105 / 2.7 (i) · 106 | K2 | Even $k$ / necessary for either projector at $k=4$. |
| 2.6 (i) · 105 | I7, I10 / 9,10,14 | Idempotency, scalar inputs allowed. |
| 2.5 (ii) · 105 / 2.7 (ii) · 106 | K3 | Even $k$ / necessary for either projector at $k=4$. |
| 2.6 (ii) · 105 | I4, I8 / 5,6,11 | Idempotency, scalar inputs allowed. |
| 2.5 (iii) · 105 / 2.7 (iii) · 106 | K4 | Even $k$ / necessary for either projector at $k=4$. |
| 2.6 (iii) · 105 | I4, I7, I9 / 6,10,13 | Idempotency, scalar inputs allowed. |
| 2.5 (iv) · 105 / 2.7 (iv) · 106 | K5 | Even $k$ / necessary for either projector at $k=4$. |
| 2.6 (iv) · 105 | I4, I7, I9 / 5,9,12 | Idempotency, scalar inputs allowed. |
| 3.1 / 3.2 · 106–107 (i) | Outside scope | Commutativity would give $A=B$. |
| 3.1 / 3.2 · 106–107 (ii) | Outside scope | Commutativity would give $A=B$. |
| 3.3 (a1) · 107 | P3 / 6 | Complementary projections. |
| 3.3 (a2) | P2 / 4 and part of P1 | First input identity. |
| 3.3 (a3) | P2 / 5 and part of P1 | Second input identity. |
| 3.3 (b) | Outside scope | A noncommuting pair is required. |
| 3.4 (i) · 107 | Rows 1,2,4 | Require $a+b\ne0$ and, if row 1 occurs, $a+b+c\ne0$. |
| 3.4 (ii) | G6 / 12, G2 / 5 | Row 2 required, row 3 forbidden. † Missing row 4 allows a free parameter. |
| 3.5 (i) · 107–108 | Rows 2,3,4 | Require $a+b$ and $a+c$ nonzero only on occupied rows 2 and 3. |
| 3.5 (ii) | G7 / 14, G4 / 8 | Row 1 forbidden. † Complementary projections give four lines. |

## Verification

For odd $k$, $D_k=-D_k$. For even $k$ its intersection with $-D_k$ is $\{0\}$. A pair of opposite rows therefore has to vanish in the even case. The other row fixes the nonzero value. Substitution gives the four displayed signs. Corollary 2.7 requires only necessity.

† Theorem 3.3 repeats the two-idempotent criterion. At $P=Q=I$ the complete answer is $a+b=\pm1$. In 3.4, $(P-Q)^2=P-Q$ forces $PQ=QP=Q$. With $P=I$ and $Q=\operatorname{diag}(1,0)$, $(3,-2,-2)$ gives $\operatorname{diag}(-1,1)$. In 3.5, $(P+Q)^2=P+Q$ gives $PQ=QP=0$. Take $P=\operatorname{diag}(1,0)$, $Q=I-P$. All $(a,\epsilon-a,\delta-a)$ with independent signs and nonzero components work. For example $(2,-1,-3)$ gives $\operatorname{diag}(1,-1)$. Neither example is on the corresponding printed list. If a zero input is admitted, testing only occupied rows also corrects the nonsingularity tests. A vanishing row expression on an absent block cannot make a matrix singular.

[Comparison index](README.md)
