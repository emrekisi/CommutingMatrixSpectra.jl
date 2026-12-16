# Generalized quadraticity of linear combination of two generalized quadratic matrices

T. Petik, M. Uç, H. Özdemir. *Linear Multilinear Algebra 63, 2430–2439* (2015). [Published paper](https://doi.org/10.1080/03081087.2015.1016886)

## Our solution

Work first on $\operatorname{ran}P$. On $\ker P$ both inputs vanish. Write $A_i=\beta_i I+(\alpha_i-\beta_i)P_i$, $P_i^2=P_i$, with distinct input roots. For $a,b\ne0$ put $z=a\beta_1+b\beta_2$, $u=a(\alpha_1-\beta_1)$ and $v=b(\alpha_2-\beta_2)$. On the rows $A=11,B=10,C=01,D=00$ of $(P_1,P_2)$ the four values are $z+u+v,z+u,z+v,z$. Only occupied rows count. The source excludes $P_i=0$ and $P_1=P_2$. Put $H=\{\lambda,\mu\}$. For a fixed target $H$ assign a value in $H$ to every occupied row. On two independent original eigenvalue rows $(x,y),(x^\prime,y^\prime)$ with assigned values $h,k$ the solution is $(a,b)=(hy^\prime-ky,xk-x^\prime h)/(xy^\prime-x^\prime y)$. Check the remaining rows and discard zero coefficients. At rank one keep the line $ax+by=h$ if all other equations are consistent. A zero row requires output zero. The labels Q below identify support types for variable roots.

| Type | Support | Complete test for the assigned values |
| --- | --- | --- |
| Q1 | AD | Excluded by equality. |
| Q2 | BC | Both values in $H$. Use the line test if dependent. |
| Q3 | ACD | $A=D$ and $C$ is the other target. |
| Q4 | BCD | $B=C$ and $D$ is the other target. |
| Q5 | ABC | $B=C$ and $A$ is the other target. |
| Q6 | ABD | $A=D$ and $B$ is the other target. |
| Q7 | ABCD | Impossible for two target values. |
| Q8 | AB | Both values in $H$. |
| Q9 | AC | Both values in $H$. |

**2.2 · idempotency**  
The rows in order are $(1,1), (1,0), (0,1)$.

| Group | System and row indices | All solutions |
| --- | --- | --- |
| P2 | $4_{(1,2)}$ | $(1,-1)$ |
| P2 | $5_{(1,3)}$ | $(-1,1)$ |
| P3 | $6_{(2,3)}$ | $(1,1)$ |

**2.3 · idempotency**  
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

**2.4 · involution.** No solution for two involutions distinct up to sign.

**2.5 · involution, no common kernel**  
The rows in order are $(1,1), (1,0), (0,1)$.

| Group | System and row indices | All solutions |
| --- | --- | --- |
| V1 | $1_{(1)}$ | $a+b\in\{-1,1\}$ † |
| V2 | $4_{(1,2)}$ | $\pm (1,-2)$ |
| V2 | $5_{(1,3)}$ | $\pm (2,-1)$ |
| V3 | $6_{(2,3)}$ | $\pm (1,1), \pm (1,-1)$ |

† When one input is zero, the other must be $I$ with coefficient $\pm1$. The unused coefficient is arbitrary and nonzero.

## Comparison

| Published result · page | Group / system | Condition or comparison |
| --- | --- | --- |
| Theorem 1.1 (i) · 2 | Reduction | The quadratic equation on the range of $P$, zero on its kernel. |
| 1.1 (ii) | Reduction | Write the two spectral summands with disjoint projections adding to $P$. |
| 1.1 (iii) | Reduction | Substitute $Y=P-X$ to get $(\alpha-\beta)X+\beta P$. |
| 2.1 (i.a) · 3 / 2.7 (i) · 8–9 | Q2, Q4 | Disjoint inputs after normalization. |
| 2.1 (i.b), $i=1$ / 2.7 (ii) | Q6, Q8 | $P_2$ strictly contained in $P_1$. |
| 2.1 (i.b), $i=2$ / 2.7 (ii) | Q3, Q9 | Reverse containment. |
| 2.1 (i.c) / 2.7 (iii) | Q5 | Overlap without containment. |
| Theorem 2.1 (ii) | Outside scope | A noncommuting pair is required. |
| 2.2 (i1) · 6 | P3 / 6 | $(1,1)$ |
| 2.2 (i2) · 6 | P2 / 4 | $(1,-1)$ |
| 2.2 (i3) · 6 | P2 / 5 | $(-1,1)$ |
| 2.3 (i.a) · 6–7 | I7, I10 / 9,10,14 | $(-1/2,-1/2)$ |
| 2.3 (i.b) · 6–7 | I4, I8 / 5,6,11 | $(1/2,1/2)$ |
| 2.3 (i.c) · 6–7 | I4, I7, I9 / 6,10,13 | $(-1/2,1/2)$ |
| 2.3 (i.d) · 6–7 | I4, I7, I9 / 5,9,12 | $(1/2,-1/2)$ |
| 2.4 (i) · 7 | Empty | Distinct up to sign. |
| 2.5 (i1) · 8 | V3 / 6 | Complementary inputs, also some zero cases. |
| 2.5 (i2) | V2 / 4, part of V1 / 1 | First input is the identity. |
| 2.5 (i3) | V2 / 5, part of V1 / 1 | Second input is the identity. |
| 2.2 (ii) | Outside scope | A noncommuting pair is required. |
| 2.3 (ii) | Outside scope | A noncommuting pair is required. |
| 2.4 (ii) | Outside scope | A noncommuting pair is required. |
| 2.5 (ii) | Outside scope | A noncommuting pair is required. |
| 2.6 · 8 | Outside scope | Noncommuting inputs. |

## Verification

Let $f(w)=(w-\lambda)(w-\mu)$. The scalar restrictions in (i.a) are $f(B)=f(C)=0$ with $f(D)=0$ if D is present. In (i.b) adjacent nonzero steps force the two adjacent values to have sum $\lambda+\mu$. In (i.c), $f(A)=f(B)+f(C)-f(D)+2uv$ gives the printed identity on A and rules out D. In reverse these equations give the target on every occupied row. Taking $P=I$ gives 2.7. The fixed specializations follow by the signed sums in the output.

† Corollary 2.5 allows equal idempotents and zero inputs. When both are $I$, the entire lines $a+b=\pm1$ work. The pairs $(3,-2)$ for $(I,I)$ and $(1,3)$ for $(I,0)$ give $I$ outside (i1)–(i3). This does not affect Theorem 2.1 with its explicit exclusions.

[Comparison index](README.md)
