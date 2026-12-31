# The generalized quadraticity of linear combinations of two commuting quadratic matrices

M. Uç, T. Petik, H. Özdemir. *Linear and Multilinear Algebra* **64** (2016), 1696–1715. [Published paper](https://doi.org/10.1080/03081087.2015.1114985)

[Result](#result-of-the-comparison) · [Counterexamples](#counterexamples) · [Comparison](#comparison) · [Groups](#groups) · [Julia](#julia-implementation)

## Problem

Let $A_1,A_2$ be commuting quadratic matrices and put $Y=aA_1+bA_2$, $ab\ne0$. We determine when $Y$ is generalized quadratic with respect to a nonzero idempotent $P$. We require $PY=YP=Y$ and $Y^2-sY+pP=0$, where $s=\alpha_3+\beta_3$ and $p=\alpha_3\beta_3$. We do not assume that $P$ commutes with both inputs. Theorem 2.2 requires both input roots in each column. The fixed catalogue V concerns the involutions $A_1\ne\pm A_2$ of Corollary 2.3.

## Result of the comparison

We recover all admissible pairs in Theorems 2.1 and 2.2 and Corollary 2.3.

**Condition in Theorem 2.2(iv.c).** The printed equality makes the two residuals equal. Both must vanish. In the example below, $Y=3I_2$ and $Y^2-Y=6I_2$. Thus, the equality holds although $Y$ is not idempotent. The additional condition $c_4=0$ excludes this pair.

## Counterexamples

In Theorem 2.2(iv.c) let $P=I_2$, $P_1=P_2=\mathrm{diag}(1,0)$ and take the ordered root lists $(2,1)$ and $(1,2)$ with $a=b=1$ and $`H=\{0,1\}`$. Then $u=1$, $v=-1$ and $z=3$. Thus $c_1=u(2z+u-s)=6$, $c_2=v(2z+v-s)=-4$, $c_3=2uv=-2$ and $c_4=z(z-s)=6$. The printed equality $c_1+c_2+c_3=0$ holds. Both residuals equal 6.

## Comparison

| Published result | Page | Group | System | Condition | Solution |
| --- | --- | --- | --- | --- | --- |
| 2.1 (i.a) | 1699 | S1 | Scalar | $P\ne I$, with $P\ne0$ throughout. | Scalar rule S1. |
| 2.1 (i.b) | 1699 | S1 | Scalar | $P=I$. | Scalar rule S1. |
| 2.1 (ii.a) | 1699–1700 | S2 | Two blocks | $w_1=0$, $P=I-P_j$ | Two-block rule S2. |
| 2.1 (ii.b) | 1699–1700 | S2 | Two blocks | $w_1=0$, $I-P_j\le P$, $p=0$ | Two-block rule S2. |
| 2.1 (ii.c) | 1699–1700 | S2 | Two blocks | $w_0=0$, $P=P_j$ | Two-block rule S2. |
| 2.1 (ii.d) | 1699–1700 | S2 | Two blocks | $w_0=0$, $P_j\le P$, $p=0$ | Two-block rule S2. |
| 2.1 (ii.e) | 1699–1700 | S2 | Two blocks | $P=I$, distinct target values | Two-block rule S2. |
| 2.2 (i.a) | 1700–1701 | Q7 | ABCD | $R=ABCD,\ E=AD$ | Assign the values on $E$ and its complement. |
| 2.2 (i.b) | 1700–1701 | Q7 | ABCD | $R=ABCD,\ E=ABD$ (maximal pattern, allow restrictions preserving both roots) | Assign the values on $E$ and its complement. |
| 2.2 (i.c) | 1700–1701 | Q5 | ABC | $R=ABC,\ E=AC$ | Assign the values on $E$ and its complement. |
| 2.2 (i.d) | 1700–1701 | Q5 | ABC | $R=ABC,\ E=A$ | Assign the values on $E$ and its complement. |
| 2.2 (i.e) | 1700–1701 | Q3, Q6 | ACD, ABD | $R=ABD,\ E=AD$ | Assign the values on $E$ and its complement. |
| 2.2 (i.f) | 1700–1701 | Q7 | ABCD | $R=ABCD,\ E=ABC$ | Assign the values on $E$ and its complement. |
| 2.2 (i.g) | 1700–1701 | Q5 | ABC | $R=ABC,\ E=ABC$ | Assign the values on $E$ and its complement. |
| 2.2 (i.h) | 1700–1701 | Q3, Q6 | ACD, ABD | $R=ABD,\ E=ABD$ | Assign the values on $E$ and its complement. |
| 2.2 (i.i) | 1700–1701 | Q3, Q6 | ACD, ABD | $R=ACD,\ E=AC$ | Assign the values on $E$ and its complement. |
| 2.2 (i.j) | 1700–1701 | Q1 | AD | $R=AD,\ E=AD$ | Assign the values on $E$ and its complement. |
| 2.2 (i.k) | 1700–1701 | Q1 | AD | $R=AD,\ E=A$ | Assign the values on $E$ and its complement. |
| 2.2 (ii.a) | 1700–1701 | Q7 | ABCD | $R=ABCD,\ E=BC$ | Assign the values on $E$ and its complement. |
| 2.2 (ii.b) | 1700–1701 | Q7 | ABCD | $R=ABCD,\ E=BCD$ (maximal pattern, allow restrictions preserving both roots) | Assign the values on $E$ and its complement. |
| 2.2 (ii.c) | 1700–1701 | Q5 | ABC | $R=ABC,\ E=BC$ | Assign the values on $E$ and its complement. |
| 2.2 (ii.d) | 1700–1701 | Q3, Q6 | ACD, ABD | $R=ABD,\ E=BD$ | Assign the values on $E$ and its complement. |
| 2.2 (ii.e) | 1700–1701 | Q3, Q6 | ACD, ABD | $R=ABD,\ E=B$ | Assign the values on $E$ and its complement. |
| 2.2 (ii.f) | 1700–1701 | Q1 | AD | $R=AD,\ E=D$ | Assign the values on $E$ and its complement. |
| 2.2 (iii.a) | 1700–1701 | Q4 | BCD | $R=BCD,\ E=D$ | Assign the values on $E$ and its complement. |
| 2.2 (iii.b) | 1700–1701 | Q4 | BCD | $R=BCD,\ E=BD$ | Assign the values on $E$ and its complement. |
| 2.2 (iii.c) | 1700–1701 | Q2 | BC | $R=BC,\ E=C$ | Assign the values on $E$ and its complement. |
| 2.2 (iii.d) | 1700–1701 | Q4 | BCD | $R=BCD,\ E=BC$ | Assign the values on $E$ and its complement. |
| 2.2 (iii.e) | 1700–1701 | Q4 | BCD | $R=BCD,\ E=BCD$ | Assign the values on $E$ and its complement. |
| 2.2 (iii.f) | 1700–1701 | Q2 | BC | $R=BC,\ E=BC$ | Assign the values on $E$ and its complement. |
| 2.2 (iv.a) | 1701 | Q2 | BC | $p=0$, $R=BC$. | Use the row equations on Q2. |
| 2.2 (iv.b) | 1701 | Q4 | BCD | $p=0$, $R=BCD$. | Use the row equations on Q4. |
| 2.2 (iv.c) | 1701 | Q1 | AD | $p=0$, $R=AD$. Also require $c_4=0$. | Use the row equations on Q1. |
| 2.2 (iv.d) | 1701 | Q6, Q3 | ABD, ACD | $p=0$, $R=ABD$. | Use the row equations on Q6, Q3. |
| 2.2 (iv.e) | 1701 | Q5 | ABC | $p=0$, $R=ABC$. | Use the row equations on Q5. |
| Corollary 2.3 | 1709 | V2 | $3_{(1,2)}$ | Both $a+b$ and $a-b$ in $`\{0,\pm1\}`$. | $(\pm1/2,\pm1/2)$ |

## One-row equations

<details>
<summary>Show the rows and their equations</summary>

Write $A_i=\beta_i I+(\alpha_i-\beta_i)P_i$, with $P_i^2=P_i$ and $\alpha_i\ne\beta_i$. Put $z=a\beta_1+b\beta_2$, $u=a(\alpha_1-\beta_1)$, $v=b(\alpha_2-\beta_2)$ and $`H=\{\alpha_3,\beta_3\}`$.

| Label | Row of $(P_1,P_2)$ | Value |
| --- | --- | --- |
| A | $(1,1)$ | $z+u+v$ |
| B | $(1,0)$ | $z+u$ |
| C | $(0,1)$ | $z+v$ |
| D | $(0,0)$ | $z$ |

If $p\ne0$, then $P=(sY-Y^2)/p$. On each joint block it acts as 0 or 1. Write $E$ for the nonempty set of blocks with value 1. Assign an element of $H$ on $E$ and zero elsewhere. If $p=0$, assign an element of $H$ on each occupied block and impose $PY=YP=Y$.

Let $S$ consist of the indices of the joint eigenvalue rows that occur, after the indicated normalization. We write $F(S)$ for the set of all coefficient tuples with nonzero entries satisfying the equations indexed by $S$.

Take $`\Gamma=\{1,0,-1\}`$. Opposite rows give the same condition. We retain the row whose first nonzero entry is 1.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,1)$ | $a+b\in\Gamma$ |
| 2 | $(1,-1)$ | $a-b\in\Gamma$ |

</details>

## Groups

### Variable quadratic roots

For each assignment take two independent original rows $(x,y)$ and $(x^\prime,y^\prime)$ with assigned values $h_1,h_2$. The corresponding pair is

```math
(a,b)=\frac{(h_1y^\prime-h_2y,\ xh_2-x^\prime h_1)}{xy^\prime-x^\prime y}.
```

We retain the pair if $ab\ne0$ and all remaining equations hold. At rank one we take the line $ax+by=h_1$ of a nonzero row, subject to consistency and $ab\ne0$. A zero row requires zero output. At rank zero all pairs with $ab\ne0$ satisfy the row equations if every assigned value is zero. The union over the admissible assignments gives the full solution set. The following labels refer to support types for variable roots.

For S2 let $A_i=k_i I$, write $(a_1,a_2)=(a,b)$, and put $\rho_1=a_j(\alpha_j-\beta_j)$ and $\rho_2=a_i k_i+a_j\beta_j$. A nonzero value requires the corresponding block in the range of $P$. The Q labels refer to the principal supports for $i=1,j=2$. Interchanging the inputs exchanges B and C. A smaller support is allowed only if both inputs remain essential, the scalar equations hold and $P\ne0$.

| Type | Occupied rows $R$ or inputs | Output |
| --- | --- | --- |
| S1 | Two scalars $k_1,k_2$ | For $P=I$ require $ak_1+bk_2\in H$. Otherwise require $ak_1+bk_2=0$ and $p=0$. |
| S2 | One scalar | Test $(w_1,w_0)=(\rho_1+\rho_2,\rho_2)$ on the two blocks of $P_j$ by the block rule. |
| Q1 | AD | Assign values by the rule above. |
| Q2 | BC | Assign values by the rule above. |
| Q3 | ACD | Assign values by the rule above. |
| Q4 | BCD | Assign values by the rule above. |
| Q5 | ABC | Assign values by the rule above. |
| Q6 | ABD | Assign values by the rule above. |
| Q7 | ABCD | At $p=0$ impossible. For $p\ne0$ the zero set is one vertex or an opposite pair. |

We list all feasible systems with no zero column. The map $\tau$ takes the solution set of the representative onto that of the member.

For this comparison we retain system 3.

#### Group V1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(h-t,t)\mid h\in \Gamma,\ t\ne0,\ h-t\ne0\}.
```

| Member | $\tau$ |
| --- | --- |
| $2_{(2)}$ | $(-1,2)$ |

The paper’s assumptions exclude this group.

#### Group V2

**Representative** $3_{(1,2)}$

```math
F(\{1,2\})=\{(1/2,1/2),\ (-1/2,-1/2),\ (1/2,-1/2),\ (-1/2,1/2)\}.
```

## Statistics, ZMC and NS

<details>
<summary>Show the counts, systems with zero columns and systems with no solution</summary>

### Statistics

The four labelled rows give 15 nonempty subsets before imposing the input conditions. Seven supports attain both roots of each input in Theorem 2.2. The scalar cases of Theorem 2.1 are listed separately. For variable roots the ranks, feasibility and group counts depend on the root values. The numerical counts below concern the fixed specializations.

| Quantity | Count |
| --- | --- |
| One-row equations | 2 |
| All systems | 3 |
| Systems solved by RREF | 3 |
| Intersections | 0 |
| Feasible systems | 3 |
| Groups | 2 |
| Groups consisting entirely of overdetermined systems | 0 (0.00%) |
| Groups containing at least one overdetermined system | 0 (0.00%) |

The counts refer to the complete catalogue over $\mathbb C$ before the restrictions of the paper are imposed. Both percentages refer to all groups.

### ZMC

A zero scalar input leaves its coefficient arbitrary and nonzero. Neither column can vanish when both inputs attain two distinct roots.

No system has a zero column.

### NS

In Q the full square is impossible for $p=0$. For $p\ne0$ one also tests the inactive blocks.

Every system has an admissible solution.

</details>

## Julia implementation

[catalogue.jl](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/catalogue.jl)

[Comparison index](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/README.md)
