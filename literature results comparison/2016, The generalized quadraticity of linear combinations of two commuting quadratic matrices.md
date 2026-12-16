# The generalized quadraticity of linear combinations of two commuting quadratic matrices

M. Uç, T. Petik, H. Özdemir. *Linear Multilinear Algebra 64, 1696–1715* (2016). [Published paper](https://doi.org/10.1080/03081087.2015.1114985)

## Our solution

Write $A_i=\beta_i I+(\alpha_i-\beta_i)P_i$, $P_i^2=P_i$, with distinct input roots. For $a,b\ne0$ put $z=a\beta_1+b\beta_2$, $u=a(\alpha_1-\beta_1)$ and $v=b(\alpha_2-\beta_2)$. On the rows $A=11,B=10,C=01,D=00$ of $(P_1,P_2)$ the four values are $z+u+v,z+u,z+v,z$. Only occupied rows count. Put $H=\{\alpha_3,\beta_3\}$, $p=\alpha_3\beta_3$, $s=\alpha_3+\beta_3$ and $Y=aA_1+bA_2$. For $p\ne0$, $P=(sY-Y^2)/p$. On each occupied block $P$ must act as 0 or 1. Denote the blocks with value 1 by $E$. Assign a target in $H$ on $E$ and zero elsewhere. For $p=0$ assign a target in $H$ on every block and check $PY=YP=Y$ directly. Do not assume $P$ commutes with both inputs. On two independent original eigenvalue rows $(x,y),(x^\prime,y^\prime)$ with assigned values $h,k$ the solution is $(a,b)=(hy^\prime-ky,xk-x^\prime h)/(xy^\prime-x^\prime y)$. Check the remaining rows and discard zero coefficients. At rank one keep the line $ax+by=h$ if all other equations are consistent. A zero row requires output zero. The labels Q below identify support types for variable roots. We require $P\ne0$ throughout (p. 1698). In Theorem 2.2 both columns attain both roots.

| Type | Occupied rows $R$ or inputs | Output |
| --- | --- | --- |
| S1 | Two scalars $k_1,k_2$ | For $P=I$ require $ak_1+bk_2\in H$. Otherwise require $ak_1+bk_2=0$ and $p=0$. |
| S2 | One scalar | Test $(w_1,w_0)=(\rho_1+\rho_2,\rho_2)$ on the two blocks of $P_j$ as below. |
| Q1 | AD | Assign values by the rule above. |
| Q2 | BC | Assign values by the rule above. |
| Q3 | ACD | Assign values by the rule above. |
| Q4 | BCD | Assign values by the rule above. |
| Q5 | ABC | Assign values by the rule above. |
| Q6 | ABD | Assign values by the rule above. |
| Q7 | ABCD | At $p=0$ impossible. For $p\ne0$ the zero set is one vertex or an opposite pair. |
| V2 | Corollary 2.3 | $(a,b)=(\pm1/2,\pm1/2)$, independent signs. |

## Comparison

| Published result · page | Group / system | Condition or comparison |
| --- | --- | --- |
| 2.1 (i.a) · 1699 | S1 | $P\ne I$, with $P\ne0$ throughout. |
| 2.1 (i.b) | S1 | $P=I$. |
| 2.1 (ii.a) · 1699–1700 | S2 | $w_1=0$, $P=I-P_j$ |
| 2.1 (ii.b) · 1699–1700 | S2 | $w_1=0$, $I-P_j\le P$, $p=0$ |
| 2.1 (ii.c) · 1699–1700 | S2 | $w_0=0$, $P=P_j$ |
| 2.1 (ii.d) · 1699–1700 | S2 | $w_0=0$, $P_j\le P$, $p=0$ |
| 2.1 (ii.e) · 1699–1700 | S2 | $P=I$, distinct target values |
| 2.2 (i.a) · 1700–1701 | Q7 | $R=ABCD,\ E=AD$ |
| 2.2 (i.b) · 1700–1701 | Q7 | $R=ABCD,\ E=ABD$ (maximal pattern, see below) |
| 2.2 (i.c) · 1700–1701 | Q5 | $R=ABC,\ E=AC$ |
| 2.2 (i.d) · 1700–1701 | Q5 | $R=ABC,\ E=A$ |
| 2.2 (i.e) · 1700–1701 | Q3, Q6 | $R=ABD,\ E=AD$ |
| 2.2 (i.f) · 1700–1701 | Q7 | $R=ABCD,\ E=ABC$ |
| 2.2 (i.g) · 1700–1701 | Q5 | $R=ABC,\ E=ABC$ |
| 2.2 (i.h) · 1700–1701 | Q3, Q6 | $R=ABD,\ E=ABD$ |
| 2.2 (i.i) · 1700–1701 | Q3, Q6 | $R=ACD,\ E=AC$ |
| 2.2 (i.j) · 1700–1701 | Q1 | $R=AD,\ E=AD$ |
| 2.2 (i.k) · 1700–1701 | Q1 | $R=AD,\ E=A$ |
| 2.2 (ii.a) · 1700–1701 | Q7 | $R=ABCD,\ E=BC$ |
| 2.2 (ii.b) · 1700–1701 | Q7 | $R=ABCD,\ E=BCD$ (maximal pattern, see below) |
| 2.2 (ii.c) · 1700–1701 | Q5 | $R=ABC,\ E=BC$ |
| 2.2 (ii.d) · 1700–1701 | Q3, Q6 | $R=ABD,\ E=BD$ |
| 2.2 (ii.e) · 1700–1701 | Q3, Q6 | $R=ABD,\ E=B$ |
| 2.2 (ii.f) · 1700–1701 | Q1 | $R=AD,\ E=D$ |
| 2.2 (iii.a) · 1700–1701 | Q4 | $R=BCD,\ E=D$ |
| 2.2 (iii.b) · 1700–1701 | Q4 | $R=BCD,\ E=BD$ |
| 2.2 (iii.c) · 1700–1701 | Q2 | $R=BC,\ E=C$ |
| 2.2 (iii.d) · 1700–1701 | Q4 | $R=BCD,\ E=BC$ |
| 2.2 (iii.e) · 1700–1701 | Q4 | $R=BCD,\ E=BCD$ |
| 2.2 (iii.f) · 1700–1701 | Q2 | $R=BC,\ E=BC$ |
| 2.2 (iv.a) · 1701 | Q2 | $p=0$, $R=BC$. |
| 2.2 (iv.b) · 1701 | Q4 | $p=0$, $R=BCD$. |
| 2.2 (iv.c) · 1701 | Q1 | $p=0$, $R=AD$. Also require $c_4=0$. |
| 2.2 (iv.d) · 1701 | Q6, Q3 | $p=0$, $R=ABD$. |
| 2.2 (iv.e) · 1701 | Q5 | $p=0$, $R=ABC$. |
| Corollary 2.3 · 1709 | V2 / 3 | Both $a+b$ and $a-b$ in $\{0,\pm1\}$. |

## Verification

Use $i=1,j=2$ in the indexed conditions. Interchanging the inputs exchanges B and C. The entries give the principal supports. An identity can also hold on a restriction of the indicated support, provided both inputs remain essential, all the printed scalar equalities still hold and $P\ne0$. For example (i.b) allows removal of B or D when the remaining conditions permit it. Set $c_1=u(2z+u-s)$, $c_2=v(2z+v-s)$, $c_3=2uv$ and $c_4=z(z-s)$. For each row $(x,y)$ the polynomial test is exactly

$$c_4+c_1x+c_2y+c_3xy+p\,1_E(x,y)=0.$$

For $p=0$ omit the final term. The additional range equations force every inactive value to vanish. Adjacent values differ, so no two adjacent vertices can be inactive. Listing the possible inactive vertices gives the three families (i)–(iii), according as A is active, inactive or absent. On the full square the four values form a parallelogram. Three distinct values require one repeated diagonal. Substitution gives (i.a),(i.b),(i.f),(ii.a),(ii.b) up to interchange. On the three-row and two-row supports the same substitution gives the displayed restrictions. Conversely each row equation and the range equations imply the defining product in (1). For S2, $w_1-w_0\ne0$. If both values are nonzero then $P=I$. If just one is nonzero its block projection must be contained in $P$, with equality for $p\ne0$.

In Theorem 2.1(i.a), $Y=tI$ and $P\ne I$ imply $t=0$ by $YP=Y$. Thus $pP=0$ implies $p=0$ by the standing assumption. For S2 take $\rho_1=a_j(\alpha_j-\beta_j)$ and $\rho_2=a_ik_i+a_j\beta_j$. On the nonzero blocks the assigned values belong to $H$.

In (iv.c) the equation $c_1+c_2+c_3=0$ equates the two residuals. It does not set either to zero. Take $P=I$, $P_1=P_2=\operatorname{diag}(1,0)$, ordered roots $(2,1),(1,2)$, $a=b=1$ and $H=\{0,1\}$. Then $u=1,v=-1,z=3$, and the two residuals are both 6. The printed conditions hold but $Y=3I$ fails. Adding $c_4=0$ gives both directions. This removes spurious pairs and adds no coefficients. For Corollary 2.3 the commuting involutions satisfy $A_1\ne\pm A_2$, so both equal and opposite rows occur. This forces the four half pairs.

[Comparison index](README.md)
