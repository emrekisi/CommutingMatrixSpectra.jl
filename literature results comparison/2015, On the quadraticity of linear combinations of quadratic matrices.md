# On the quadraticity of linear combinations of quadratic matrices

M. Uç, H. Özdemir, A. Y. Özban. *Linear Multilinear Algebra 63, 1125–1137* (2015). [Published paper](https://doi.org/10.1080/03081087.2014.922967)

## Our solution

Write $A_i=\beta_i I+(\alpha_i-\beta_i)P_i$, $P_i^2=P_i$, with distinct input roots. For $a,b\ne0$ put $z=a\beta_1+b\beta_2$, $u=a(\alpha_1-\beta_1)$ and $v=b(\alpha_2-\beta_2)$. On the rows $A=11,B=10,C=01,D=00$ of $(P_1,P_2)$ the four values are $z+u+v,z+u,z+v,z$. Only occupied rows count. Both roots must occur in each column. Take $H=\{\alpha_3,\beta_3\}$. For a fixed target $H$ assign a value in $H$ to every occupied row. On two independent original eigenvalue rows $(x,y),(x^\prime,y^\prime)$ with assigned values $h,k$ the solution is $(a,b)=(hy^\prime-ky,xk-x^\prime h)/(xy^\prime-x^\prime y)$. Check the remaining rows and discard zero coefficients. At rank one keep the line $ax+by=h$ if all other equations are consistent. A zero row requires output zero. The labels Q below identify support types for variable roots.

| Type | Support | Complete test for the assigned values |
| --- | --- | --- |
| Q1 | AD | Both values in $H$. Use the line test if dependent. |
| Q2 | BC | Both values in $H$. Use the line test if dependent. |
| Q3 | ACD | $A=D$ and $C$ is the other target. |
| Q4 | BCD | $B=C$ and $D$ is the other target. |
| Q5 | ABC | $B=C$ and $A$ is the other target. |
| Q6 | ABD | $A=D$ and $B$ is the other target. |
| Q7 | ABCD | Impossible for two target values. |

**2.4 · idempotency**  
The rows in order are $(1,1), (1,0), (0,1)$.

| Group | System and row indices | All solutions |
| --- | --- | --- |
| P2 | $4_{(1,2)}$ | $(1,-1)$ |
| P2 | $5_{(1,3)}$ | $(-1,1)$ |
| P3 | $6_{(2,3)}$ | $(1,1)$ |

**2.5 · involution**  
The rows in order are $(1,1), (1,0), (0,1)$.

| Group | System and row indices | All solutions |
| --- | --- | --- |
| W3 | $6_{(2,3)}$ | $\pm (1,1), \pm (1,-1)$ |

**2.6 · idempotency**  
The rows in order are $(1,1), (1,-1), (0,1), (0,-1)$.

| Group | System and row indices | All solutions |
| --- | --- | --- |
| I5 | $7_{(1,4)}$ | $(2,-1), (1,-1)$ |
| I6 | $8_{(2,3)}$ | $(2,1), (1,1)$ |

**2.7 · involution**  
The rows in order are $(1,1), (1,-1), (0,1), (0,-1)$.

| Group | System and row indices | All solutions |
| --- | --- | --- |
| V3 | $7_{(1,4)}, 13_{(1,3,4)}$ | $\pm (2,-1)$ |
| V4 | $8_{(2,3)}, 14_{(2,3,4)}$ | $\pm (2,1)$ |

**2.8 · idempotency**  
The rows in order are $(1,1), (1,-1), (-1,1), (-1,-1)$.

| Group | System and row indices | All solutions |
| --- | --- | --- |
| J6 | $8_{(2,3)}$ | $a-b=0$ † |
| J8 | $11_{(1,2,3)}$ | $(1/2,1/2)$ |
| J9 | $12_{(1,2,4)}$ | $(1/2,-1/2)$ |
| J9 | $13_{(1,3,4)}$ | $(-1/2,1/2)$ |
| J10 | $14_{(2,3,4)}$ | $(-1/2,-1/2)$ |

**2.9 · involution**  
The rows in order are $(1,1), (1,-1)$.

| Group | System and row indices | All solutions |
| --- | --- | --- |
| K1 | $2_{(2)}$ | $a-b\in\{-1,1\}$ † |

## Comparison

| Published result · page | Group / system | Condition or comparison |
| --- | --- | --- |
| Theorem 2.2 · 5 | Outside scope | Noncommuting inputs. |
| 2.3 (1) · 5–6 | Q1 | Independent. |
| 2.3 (1) · 5–6 | Q1 | Dependent. Pivot on a nonzero row. |
| 2.3 (2) · 5–6 | Q2 | Independent. |
| 2.3 (2) · 5–6 | Q2 | Dependent. Pivot on a nonzero row. |
| 2.3 (3) · 5–6 | Q3 | Three blocks. |
| 2.3 (4) · 5–6 | Q4 | Three blocks. |
| 2.3 (5) · 5–6 | Q5 | Three blocks. |
| 2.3 (6) · 5–6 | Q6 | Three blocks. |
| 2.4 (1) (a) · 9 | P3 / 6 | Complementary |
| 2.4 (1) (b) · 9 | P2 / 5 | Contained |
| 2.4 (1) (c) · 9 | P3 / 6 | Disjoint with kernel |
| 2.4 (1) (d) · 9 | P2 / 4 | Containing |
| 2.4 (2) | Outside scope | A noncommuting pair is required. |
| 2.5 (1) · 9 | W3 / 6 | All displayed signs for this system. |
| 2.5 (2) | Outside scope | A noncommuting pair is required. |
| 2.6 (1) (a) · 9–10 | I5 / 7 | $(2,-1)$ |
| 2.6 (1) (b) · 9–10 | I5 / 7 | $(1,-1)$ |
| 2.6 (1) (c) · 9–10 | I6 / 8 | $(2,1)$ |
| 2.6 (1) (d) · 9–10 | I6 / 8 | $(1,1)$ |
| 2.6 (2) | Outside scope | A noncommuting pair is required. |
| 2.7 (1) (a) · 10 | V3 / 7 | All displayed signs for this system. |
| 2.7 (1) (b) · 10 | V4 / 8 | All displayed signs for this system. |
| 2.7 (1) (c) · 10 | V3 / 13 | All displayed signs for this system. |
| 2.7 (1) (d) · 10 | V4 / 14 | All displayed signs for this system. |
| 2.7 (2) | Outside scope | A noncommuting pair is required. |
| 2.8 (1) (a) · 10 | J9 / 13 | All displayed signs for this system. |
| 2.8 (1) (b) · 10 | J10 / 14 | All displayed signs for this system. |
| 2.8 (1) (c) · 10 | J8 / 11 | All displayed signs for this system. |
| 2.8 (1) (d) · 10 | J9 / 12 | All displayed signs for this system. |
| 2.8 (2) | Outside scope | A noncommuting pair is required. |
| 2.9 (1) · 11 | K1 / 2 | The paper states impossibility. Opposite inputs give this system. |
| 2.9 (2) | Outside scope | A noncommuting pair is required. |

## Verification

Each nonzero step $u,v$ changes the value. On a three-row path the two end values must agree. On the full square one would have both $u=v$ and $u=-v$, which is impossible. Substituting the assignments gives the published three-block equations, and solving those equations in reverse gives the same assignments. Only Q1 and Q2 allow dependence. If both first entries of a dependent pair vanish, the displayed division in 2.3 must use the second row. For example two equal idempotents ordered with root zero first give $a+b\in\{0,1\}$ for idempotency.

† In Corollaries 2.8 and 2.9 the hypothesis is that the inputs are different. Let $A=\operatorname{diag}(1,-1)$ and $B=-A$. For idempotency both signs force $a-b=0$, giving zero. For involution $a-b=\pm1$, for example $(2,1)$. Both families are missing from the respective lists. If opposite inputs are excluded as well, the four three-block cases in 2.8 are exhaustive and 2.9 has no commuting solution. In 2.7(d) the coefficient denoted by a sign has magnitude 1.

[Comparison index](README.md)
