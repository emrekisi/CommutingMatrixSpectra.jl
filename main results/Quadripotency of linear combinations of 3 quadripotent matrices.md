# Quadripotency of linear combinations of three commuting quadripotent matrices

## Problem

Let $A_1,\ldots,A_3\in\mathbb C^{n\times n}$ be nonzero pairwise commuting quadripotent matrices. We determine all $(c_1,\ldots,c_3)\in(\mathbb C^\times)^3$ for which $c_1A_1+\cdots+c_3A_3$ is quadripotent. For this purpose, we take $`\Lambda_1=\cdots=\Lambda_3=\Gamma=\{\omega,\omega^2,1,0\}`$, where $\omega=e^{2\pi i/3}$.

## Results

Of the 14,779 feasible systems, 42 have a zero column. The remaining 14,737 systems form 98 groups. In 56 of these groups, every system is overdetermined.

## Finding the solutions

Take rows 1, 7, 16, 20 and 21.

Run the following command from the `julia codes` directory.

~~~sh
julia query.jl 3_quadripotent 1 7 16 20 21
~~~

System $11380_{(1,7,16,20,21)}$ represents [Group 98](#group-98). Its three solutions are

```math
(\omega^2,\omega^2,1),\qquad (\omega,\omega,\omega^2),\qquad (1,1,\omega).
```

[One-row equations](#one-row-equations) · [Groups](#groups) · [Statistics](#statistics) · [ZMC and NS](#zmc-and-ns) · [Julia implementation](#julia-implementation)

## One-row equations

Put $`U=\{1,\omega,\omega^2\}`$. Since $u\Gamma=\Gamma$ for every $u\in U$, the rows $r,\omega r,\omega^2r$ yield the same condition on the coefficients. The zero row imposes no restriction. We take the 21 rows whose first nonzero entry is 1 as representatives.

| $j$ | $r_j$ | Equation |
|---:|:---:|:---|
| 1 | $(1,\omega,\omega)$ | $c_1+\omega c_2+\omega c_3\in\Gamma$ |
| 2 | $(1,\omega,\omega^2)$ | $c_1+\omega c_2+\omega^2c_3\in\Gamma$ |
| 3 | $(1,\omega,1)$ | $c_1+\omega c_2+c_3\in\Gamma$ |
| 4 | $(1,\omega,0)$ | $c_1+\omega c_2\in\Gamma$ |
| 5 | $(1,\omega^2,\omega)$ | $c_1+\omega^2c_2+\omega c_3\in\Gamma$ |
| 6 | $(1,\omega^2,\omega^2)$ | $c_1+\omega^2c_2+\omega^2c_3\in\Gamma$ |
| 7 | $(1,\omega^2,1)$ | $c_1+\omega^2c_2+c_3\in\Gamma$ |
| 8 | $(1,\omega^2,0)$ | $c_1+\omega^2c_2\in\Gamma$ |
| 9 | $(1,1,\omega)$ | $c_1+c_2+\omega c_3\in\Gamma$ |
| 10 | $(1,1,\omega^2)$ | $c_1+c_2+\omega^2c_3\in\Gamma$ |
| 11 | $(1,1,1)$ | $c_1+c_2+c_3\in\Gamma$ |
| 12 | $(1,1,0)$ | $c_1+c_2\in\Gamma$ |
| 13 | $(1,0,\omega)$ | $c_1+\omega c_3\in\Gamma$ |
| 14 | $(1,0,\omega^2)$ | $c_1+\omega^2c_3\in\Gamma$ |
| 15 | $(1,0,1)$ | $c_1+c_3\in\Gamma$ |
| 16 | $(1,0,0)$ | $c_1\in\Gamma$ |
| 17 | $(0,1,\omega)$ | $c_2+\omega c_3\in\Gamma$ |
| 18 | $(0,1,\omega^2)$ | $c_2+\omega^2c_3\in\Gamma$ |
| 19 | $(0,1,1)$ | $c_2+c_3\in\Gamma$ |
| 20 | $(0,1,0)$ | $c_2\in\Gamma$ |
| 21 | $(0,0,1)$ | $c_3\in\Gamma$ |

Let $S$ be the set of indices $j$ for which $ur_j$ belongs to the joint support for some $u\in U$. The required condition holds if and only if the equations indexed by $S$ hold simultaneously. We denote the set of admissible coefficient vectors by $F(S)$.

## Groups

For example, the solutions of system 11380 in Group 98 give those of system 12051 under the transformation $\tau=(123,120)$. Thus, $(1,1,\omega)$ gives $(\omega,\omega^2,\omega)$.

An asterisk indicates that every system in the group is overdetermined.

The 14,737 feasible systems with no zero column form 98 groups. See the [results index](README.md#groups-and-transformations) for the notation.

<details>
<summary>Groups by minimum number of rows</summary>

Of the **14,779 feasible systems**, 42 have a zero column. For nonzero input matrices the remaining **14,737 systems form 98 groups**. Exactly **56 groups (57.14%)** consist entirely of overdetermined systems.

For a group $G$, let $k_{\min}(G)$ be the least number of rows in any of its systems. The group contains only overdetermined systems if and only if $k_{\min}(G)>3$. The row count refers to the system after reduction by the cube roots of unity.

| Minimum rows | Group numbers | Groups | All systems overdetermined |
|---:|---:|---:|:---:|
| 1 | 1 | 1 | No |
| 2 | 2–8 | 7 | No |
| 3 | 9–42 | 34 | No |
| 4 | 43–90 | 48 | Yes |
| 5 | 91–98 | 8 | Yes |
| **Total** | | **98** | **56 groups** |

</details>

<details>
<summary>Feasible systems by size</summary>

The last column counts each feasible system with no zero column once. Of these, 13,248 have more than 3 rows. A system of this size can belong to a group that also contains smaller systems.

| Rows | All feasible | With a zero column | With no zero column |
|---:|---:|---:|---:|
| 1 | 21 | 12 | 9 |
| 2 | 210 | 30 | 180 |
| 3 | 1,300 | 0 | 1,300 |
| 4 | 3,996 | 0 | 3,996 |
| 5 | 4,833 | 0 | 4,833 |
| 6 | 2,988 | 0 | 2,988 |
| 7 | 1,152 | 0 | 1,152 |
| 8 | 252 | 0 | 252 |
| 9 | 27 | 0 | 27 |
| **Total** | **14,779** | **42** | **14,737** |

No system with more than 9 rows is feasible.

</details>

### Group 1

**Representative** $1_{(1)}$

The solution set is the union of the following families.

- $(\omega^2+(-\omega)t_{1}+(-\omega)t_{2}, t_{1}, t_{2}),\qquad t_1,\ldots,t_{2}\in\mathbb C^\times,\quad \omega^2+(-\omega)t_{1}+(-\omega)t_{2}\ne0$.
- $(\omega+(-\omega)t_{1}+(-\omega)t_{2}, t_{1}, t_{2}),\qquad t_1,\ldots,t_{2}\in\mathbb C^\times,\quad \omega+(-\omega)t_{1}+(-\omega)t_{2}\ne0$.
- $((-\omega)t_{1}+(-\omega)t_{2}, t_{1}, t_{2}),\qquad t_1,\ldots,t_{2}\in\mathbb C^\times,\quad (-\omega)t_{1}+(-\omega)t_{2}\ne0$.
- $(1+(-\omega)t_{1}+(-\omega)t_{2}, t_{1}, t_{2}),\qquad t_1,\ldots,t_{2}\in\mathbb C^\times,\quad 1+(-\omega)t_{1}+(-\omega)t_{2}\ne0$.

| Member | $\tau$ |
|:---|:---:|
| 2<sub>(2)</sub> | (123,110) |
| 3<sub>(3)</sub> | (123,220) |
| 5<sub>(5)</sub> | (123,020) |
| 6<sub>(6)</sub> | (123,100) |
| 7<sub>(7)</sub> | (123,210) |
| 9<sub>(9)</sub> | (123,010) |
| 10<sub>(10)</sub> | (123,120) |
| 11<sub>(11)</sub> | (123,200) |

### Group 2

**Representative** $22_{(1,2)}$

The solution set is the union of the following families.

- $(-1+(-\omega)t_{1}, t_{1}, -1),\qquad t_1\in\mathbb C^\times,\quad -1+(-\omega)t_{1}\ne0$.
- $(-2/3-1/3\omega+(-\omega)t_{1}, t_{1}, -1/3+1/3\omega),\qquad t_1\in\mathbb C^\times,\quad -2/3-1/3\omega+(-\omega)t_{1}\ne0$.
- $(-1/3+1/3\omega+(-\omega)t_{1}, t_{1}, -2/3-1/3\omega),\qquad t_1\in\mathbb C^\times,\quad -1/3+1/3\omega+(-\omega)t_{1}\ne0$.
- $(-1/3-2/3\omega+(-\omega)t_{1}, t_{1}, 1/3-1/3\omega),\qquad t_1\in\mathbb C^\times,\quad -1/3-2/3\omega+(-\omega)t_{1}\ne0$.
- $((-\omega)t_{1}, t_{1}, \omega^2),\qquad t_1\in\mathbb C^\times$.
- $((-\omega)t_{1}, t_{1}, \omega),\qquad t_1\in\mathbb C^\times$.
- $((-\omega)t_{1}, t_{1}, 1),\qquad t_1\in\mathbb C^\times$.
- $(1/3+2/3\omega+(-\omega)t_{1}, t_{1}, 2/3+1/3\omega),\qquad t_1\in\mathbb C^\times,\quad 1/3+2/3\omega+(-\omega)t_{1}\ne0$.
- $(-\omega+(-\omega)t_{1}, t_{1}, -\omega),\qquad t_1\in\mathbb C^\times,\quad -\omega+(-\omega)t_{1}\ne0$.
- $(1/3-1/3\omega+(-\omega)t_{1}, t_{1}, -1/3-2/3\omega),\qquad t_1\in\mathbb C^\times,\quad 1/3-1/3\omega+(-\omega)t_{1}\ne0$.
- $(2/3+1/3\omega+(-\omega)t_{1}, t_{1}, 1/3+2/3\omega),\qquad t_1\in\mathbb C^\times,\quad 2/3+1/3\omega+(-\omega)t_{1}\ne0$.
- $(1+\omega+(-\omega)t_{1}, t_{1}, 1+\omega),\qquad t_1\in\mathbb C^\times,\quad 1+\omega+(-\omega)t_{1}\ne0$.

| Member | $\tau$ |
|:---|:---:|
| 23<sub>(1,3)</sub> | (123,220) |
| 25<sub>(1,5)</sub> | (132,000) |
| 26<sub>(1,6)</sub> | (312,220) |
| 29<sub>(1,9)</sub> | (132,010) |
| 31<sub>(1,11)</sub> | (312,120) |
| 42<sub>(2,3)</sub> | (123,110) |
| 45<sub>(2,6)</sub> | (132,110) |
| 46<sub>(2,7)</sub> | (312,000) |
| 48<sub>(2,9)</sub> | (312,200) |
| 49<sub>(2,10)</sub> | (132,120) |
| 62<sub>(3,5)</sub> | (312,110) |
| 64<sub>(3,7)</sub> | (132,220) |
| 67<sub>(3,10)</sub> | (312,010) |
| 68<sub>(3,11)</sub> | (132,200) |
| 96<sub>(5,6)</sub> | (123,020) |
| 97<sub>(5,7)</sub> | (123,210) |
| 99<sub>(5,9)</sub> | (132,020) |
| 100<sub>(5,10)</sub> | (312,210) |
| 112<sub>(6,7)</sub> | (123,100) |
| 115<sub>(6,10)</sub> | (132,100) |
| 116<sub>(6,11)</sub> | (312,020) |
| 128<sub>(7,9)</sub> | (312,100) |
| 130<sub>(7,11)</sub> | (132,210) |
| 154<sub>(9,10)</sub> | (123,010) |
| 155<sub>(9,11)</sub> | (123,200) |
| 166<sub>(10,11)</sub> | (123,120) |

### Group 3

**Representative** $24_{(1,4)}$

The solution set is the union of the following families.

- $(\omega^2+(-\omega)t_{1}, t_{1}, -1-2\omega),\qquad t_1\in\mathbb C^\times,\quad \omega^2+(-\omega)t_{1}\ne0$.
- $(\omega^2+(-\omega)t_{1}, t_{1}, -\omega),\qquad t_1\in\mathbb C^\times,\quad \omega^2+(-\omega)t_{1}\ne0$.
- $(\omega^2+(-\omega)t_{1}, t_{1}, 1-\omega),\qquad t_1\in\mathbb C^\times,\quad \omega^2+(-\omega)t_{1}\ne0$.
- $(\omega+(-\omega)t_{1}, t_{1}, -2-\omega),\qquad t_1\in\mathbb C^\times,\quad \omega+(-\omega)t_{1}\ne0$.
- $(\omega+(-\omega)t_{1}, t_{1}, -1+\omega),\qquad t_1\in\mathbb C^\times,\quad \omega+(-\omega)t_{1}\ne0$.
- $(\omega+(-\omega)t_{1}, t_{1}, -1),\qquad t_1\in\mathbb C^\times,\quad \omega+(-\omega)t_{1}\ne0$.
- $((-\omega)t_{1}, t_{1}, \omega^2),\qquad t_1\in\mathbb C^\times$.
- $((-\omega)t_{1}, t_{1}, \omega),\qquad t_1\in\mathbb C^\times$.
- $((-\omega)t_{1}, t_{1}, 1),\qquad t_1\in\mathbb C^\times$.
- $(1+(-\omega)t_{1}, t_{1}, 1+2\omega),\qquad t_1\in\mathbb C^\times,\quad 1+(-\omega)t_{1}\ne0$.
- $(1+(-\omega)t_{1}, t_{1}, 1+\omega),\qquad t_1\in\mathbb C^\times,\quad 1+(-\omega)t_{1}\ne0$.
- $(1+(-\omega)t_{1}, t_{1}, 2+\omega),\qquad t_1\in\mathbb C^\times,\quad 1+(-\omega)t_{1}\ne0$.

| Member | $\tau$ |
|:---|:---:|
| 33<sub>(1,13)</sub> | (132,000) |
| 39<sub>(1,19)</sub> | (312,120) |
| 43<sub>(2,4)</sub> | (123,110) |
| 53<sub>(2,14)</sub> | (132,110) |
| 56<sub>(2,17)</sub> | (312,200) |
| 61<sub>(3,4)</sub> | (123,220) |
| 72<sub>(3,15)</sub> | (132,220) |
| 75<sub>(3,18)</sub> | (312,010) |
| 98<sub>(5,8)</sub> | (123,020) |
| 103<sub>(5,13)</sub> | (132,020) |
| 108<sub>(5,18)</sub> | (312,110) |
| 113<sub>(6,8)</sub> | (123,100) |
| 119<sub>(6,14)</sub> | (132,100) |
| 124<sub>(6,19)</sub> | (312,220) |
| 127<sub>(7,8)</sub> | (123,210) |
| 134<sub>(7,15)</sub> | (132,210) |
| 136<sub>(7,17)</sub> | (312,000) |
| 156<sub>(9,12)</sub> | (123,010) |
| 157<sub>(9,13)</sub> | (132,010) |
| 161<sub>(9,17)</sub> | (312,100) |
| 167<sub>(10,12)</sub> | (123,120) |
| 169<sub>(10,14)</sub> | (132,120) |
| 173<sub>(10,18)</sub> | (312,210) |
| 177<sub>(11,12)</sub> | (123,200) |
| 180<sub>(11,15)</sub> | (132,200) |
| 184<sub>(11,19)</sub> | (312,020) |

### Group 4

**Representative** $27_{(1,7)}$

The solution set is the union of the following families.

- $(-1+(\omega^2)t_{1}, -1+(\omega^2)t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad -1+(\omega^2)t_{1}\ne0$.
- $(\omega^2+(\omega^2)t_{1}, (\omega^2)t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad \omega^2+(\omega^2)t_{1}\ne0$.
- $(-2/3-1/3\omega+(\omega^2)t_{1}, -1/3+1/3\omega+(\omega^2)t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad -2/3-1/3\omega+(\omega^2)t_{1}\ne0,\ -1/3+1/3\omega+(\omega^2)t_{1}\ne0$.
- $(-1/3+1/3\omega+(\omega^2)t_{1}, -2/3-1/3\omega+(\omega^2)t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad -1/3+1/3\omega+(\omega^2)t_{1}\ne0,\ -2/3-1/3\omega+(\omega^2)t_{1}\ne0$.
- $(\omega+(\omega^2)t_{1}, (\omega^2)t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad \omega+(\omega^2)t_{1}\ne0$.
- $(-1/3-2/3\omega+(\omega^2)t_{1}, 1/3-1/3\omega+(\omega^2)t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad -1/3-2/3\omega+(\omega^2)t_{1}\ne0,\ 1/3-1/3\omega+(\omega^2)t_{1}\ne0$.
- $((\omega^2)t_{1}, \omega^2+(\omega^2)t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad \omega^2+(\omega^2)t_{1}\ne0$.
- $((\omega^2)t_{1}, \omega+(\omega^2)t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad \omega+(\omega^2)t_{1}\ne0$.
- $((\omega^2)t_{1}, (\omega^2)t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times$.
- $((\omega^2)t_{1}, 1+(\omega^2)t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad 1+(\omega^2)t_{1}\ne0$.
- $(1/3+2/3\omega+(\omega^2)t_{1}, 2/3+1/3\omega+(\omega^2)t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad 1/3+2/3\omega+(\omega^2)t_{1}\ne0,\ 2/3+1/3\omega+(\omega^2)t_{1}\ne0$.
- $(-\omega+(\omega^2)t_{1}, -\omega+(\omega^2)t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad -\omega+(\omega^2)t_{1}\ne0$.
- $(1/3-1/3\omega+(\omega^2)t_{1}, -1/3-2/3\omega+(\omega^2)t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad 1/3-1/3\omega+(\omega^2)t_{1}\ne0,\ -1/3-2/3\omega+(\omega^2)t_{1}\ne0$.
- $(2/3+1/3\omega+(\omega^2)t_{1}, 1/3+2/3\omega+(\omega^2)t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad 2/3+1/3\omega+(\omega^2)t_{1}\ne0,\ 1/3+2/3\omega+(\omega^2)t_{1}\ne0$.
- $(1+\omega+(\omega^2)t_{1}, 1+\omega+(\omega^2)t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad 1+\omega+(\omega^2)t_{1}\ne0$.
- $(1+(\omega^2)t_{1}, (\omega^2)t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad 1+(\omega^2)t_{1}\ne0$.

| Member | $\tau$ |
|:---|:---:|
| 30<sub>(1,10)</sub> | (123,120) |
| 44<sub>(2,5)</sub> | (123,110) |
| 50<sub>(2,11)</sub> | (123,200) |
| 63<sub>(3,6)</sub> | (123,220) |
| 66<sub>(3,9)</sub> | (123,010) |
| 101<sub>(5,11)</sub> | (123,020) |
| 114<sub>(6,9)</sub> | (123,100) |
| 129<sub>(7,10)</sub> | (123,210) |

### Group 5

**Representative** $28_{(1,8)}$

The solution set is the union of the following families.

- $(-1+(-1/3-2/3\omega)t_{1}, -1+(-2/3-1/3\omega)t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad -1+(-1/3-2/3\omega)t_{1}\ne0,\ -1+(-2/3-1/3\omega)t_{1}\ne0$.
- $(\omega^2+(-1/3-2/3\omega)t_{1}, (-2/3-1/3\omega)t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad \omega^2+(-1/3-2/3\omega)t_{1}\ne0$.
- $(-2/3-1/3\omega+(-1/3-2/3\omega)t_{1}, -1/3+1/3\omega+(-2/3-1/3\omega)t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad -2/3-1/3\omega+(-1/3-2/3\omega)t_{1}\ne0$.
- $(-1/3+1/3\omega+(-1/3-2/3\omega)t_{1}, -2/3-1/3\omega+(-2/3-1/3\omega)t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad -1/3+1/3\omega+(-1/3-2/3\omega)t_{1}\ne0,\ -2/3-1/3\omega+(-2/3-1/3\omega)t_{1}\ne0$.
- $(\omega+(-1/3-2/3\omega)t_{1}, (-2/3-1/3\omega)t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad \omega+(-1/3-2/3\omega)t_{1}\ne0$.
- $(-1/3-2/3\omega+(-1/3-2/3\omega)t_{1}, 1/3-1/3\omega+(-2/3-1/3\omega)t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad -1/3-2/3\omega+(-1/3-2/3\omega)t_{1}\ne0,\ 1/3-1/3\omega+(-2/3-1/3\omega)t_{1}\ne0$.
- $((-1/3-2/3\omega)t_{1}, \omega^2+(-2/3-1/3\omega)t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad \omega^2+(-2/3-1/3\omega)t_{1}\ne0$.
- $((-1/3-2/3\omega)t_{1}, \omega+(-2/3-1/3\omega)t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad \omega+(-2/3-1/3\omega)t_{1}\ne0$.
- $((-1/3-2/3\omega)t_{1}, (-2/3-1/3\omega)t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times$.
- $((-1/3-2/3\omega)t_{1}, 1+(-2/3-1/3\omega)t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad 1+(-2/3-1/3\omega)t_{1}\ne0$.
- $(1/3+2/3\omega+(-1/3-2/3\omega)t_{1}, 2/3+1/3\omega+(-2/3-1/3\omega)t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad 1/3+2/3\omega+(-1/3-2/3\omega)t_{1}\ne0$.
- $(-\omega+(-1/3-2/3\omega)t_{1}, -\omega+(-2/3-1/3\omega)t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad -\omega+(-1/3-2/3\omega)t_{1}\ne0,\ -\omega+(-2/3-1/3\omega)t_{1}\ne0$.
- $(1/3-1/3\omega+(-1/3-2/3\omega)t_{1}, -1/3-2/3\omega+(-2/3-1/3\omega)t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad 1/3-1/3\omega+(-1/3-2/3\omega)t_{1}\ne0$.
- $(2/3+1/3\omega+(-1/3-2/3\omega)t_{1}, 1/3+2/3\omega+(-2/3-1/3\omega)t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad 2/3+1/3\omega+(-1/3-2/3\omega)t_{1}\ne0,\ 1/3+2/3\omega+(-2/3-1/3\omega)t_{1}\ne0$.
- $(1+\omega+(-1/3-2/3\omega)t_{1}, 1+\omega+(-2/3-1/3\omega)t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad 1+\omega+(-1/3-2/3\omega)t_{1}\ne0,\ 1+\omega+(-2/3-1/3\omega)t_{1}\ne0$.
- $(1+(-1/3-2/3\omega)t_{1}, (-2/3-1/3\omega)t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad 1+(-1/3-2/3\omega)t_{1}\ne0$.

<details>
<summary>Show 53 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 32<sub>(1,12)</sub> | (213,120) |
| 34<sub>(1,14)</sub> | (132,000) |
| 35<sub>(1,15)</sub> | (231,210) |
| 37<sub>(1,17)</sub> | (312,120) |
| 38<sub>(1,18)</sub> | (321,210) |
| 47<sub>(2,8)</sub> | (123,110) |
| 51<sub>(2,12)</sub> | (213,200) |
| 52<sub>(2,13)</sub> | (231,020) |
| 54<sub>(2,15)</sub> | (132,110) |
| 57<sub>(2,18)</sub> | (312,200) |
| 58<sub>(2,19)</sub> | (321,020) |
| 65<sub>(3,8)</sub> | (123,220) |
| 69<sub>(3,12)</sub> | (213,010) |
| 70<sub>(3,13)</sub> | (132,220) |
| 71<sub>(3,14)</sub> | (231,100) |
| 74<sub>(3,17)</sub> | (321,100) |
| 76<sub>(3,19)</sub> | (312,010) |
| 79<sub>(4,5)</sub> | (213,110) |
| 80<sub>(4,6)</sub> | (213,220) |
| 81<sub>(4,7)</sub> | (213,000) |
| 83<sub>(4,9)</sub> | (123,010) |
| 84<sub>(4,10)</sub> | (123,120) |
| 85<sub>(4,11)</sub> | (123,200) |
| 102<sub>(5,12)</sub> | (123,020) |
| 104<sub>(5,14)</sub> | (132,020) |
| 105<sub>(5,15)</sub> | (231,200) |
| 107<sub>(5,17)</sub> | (321,200) |
| 109<sub>(5,19)</sub> | (312,110) |
| 117<sub>(6,12)</sub> | (123,100) |
| 118<sub>(6,13)</sub> | (231,010) |
| 120<sub>(6,15)</sub> | (132,100) |
| 122<sub>(6,17)</sub> | (312,220) |
| 123<sub>(6,18)</sub> | (321,010) |
| 131<sub>(7,12)</sub> | (123,210) |
| 132<sub>(7,13)</sub> | (132,210) |
| 133<sub>(7,14)</sub> | (231,120) |
| 137<sub>(7,18)</sub> | (312,000) |
| 138<sub>(7,19)</sub> | (321,120) |
| 141<sub>(8,9)</sub> | (213,100) |
| 142<sub>(8,10)</sub> | (213,210) |
| 143<sub>(8,11)</sub> | (213,020) |
| 158<sub>(9,14)</sub> | (132,010) |
| 159<sub>(9,15)</sub> | (231,220) |
| 162<sub>(9,18)</sub> | (312,100) |
| 163<sub>(9,19)</sub> | (321,220) |
| 168<sub>(10,13)</sub> | (231,000) |
| 170<sub>(10,15)</sub> | (132,120) |
| 172<sub>(10,17)</sub> | (321,000) |
| 174<sub>(10,19)</sub> | (312,210) |
| 178<sub>(11,13)</sub> | (132,200) |
| 179<sub>(11,14)</sub> | (231,110) |
| 182<sub>(11,17)</sub> | (312,020) |
| 183<sub>(11,18)</sub> | (321,110) |

</details>

### Group 6

**Representative** $36_{(1,16)}$

The solution set is the union of the following families.

- $(\omega^2, -1-2\omega-t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad -1-2\omega-t_{1}\ne0$.
- $(\omega^2, -t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times$.
- $(\omega^2, -\omega-t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad -\omega-t_{1}\ne0$.
- $(\omega^2, 1-\omega-t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad 1-\omega-t_{1}\ne0$.
- $(\omega, -2-\omega-t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad -2-\omega-t_{1}\ne0$.
- $(\omega, -1+\omega-t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad -1+\omega-t_{1}\ne0$.
- $(\omega, -1-t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad -1-t_{1}\ne0$.
- $(\omega, -t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times$.
- $(1, -t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times$.
- $(1, 1+2\omega-t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad 1+2\omega-t_{1}\ne0$.
- $(1, 1+\omega-t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad 1+\omega-t_{1}\ne0$.
- $(1, 2+\omega-t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad 2+\omega-t_{1}\ne0$.

| Member | $\tau$ |
|:---|:---:|
| 40<sub>(1,20)</sub> | (213,120) |
| 41<sub>(1,21)</sub> | (231,210) |
| 55<sub>(2,16)</sub> | (123,110) |
| 59<sub>(2,20)</sub> | (213,200) |
| 60<sub>(2,21)</sub> | (231,020) |
| 73<sub>(3,16)</sub> | (123,220) |
| 77<sub>(3,20)</sub> | (213,010) |
| 78<sub>(3,21)</sub> | (231,100) |
| 106<sub>(5,16)</sub> | (123,020) |
| 110<sub>(5,20)</sub> | (213,110) |
| 111<sub>(5,21)</sub> | (231,200) |
| 121<sub>(6,16)</sub> | (123,100) |
| 125<sub>(6,20)</sub> | (213,220) |
| 126<sub>(6,21)</sub> | (231,010) |
| 135<sub>(7,16)</sub> | (123,210) |
| 139<sub>(7,20)</sub> | (213,000) |
| 140<sub>(7,21)</sub> | (231,120) |
| 160<sub>(9,16)</sub> | (123,010) |
| 164<sub>(9,20)</sub> | (213,100) |
| 165<sub>(9,21)</sub> | (231,220) |
| 171<sub>(10,16)</sub> | (123,120) |
| 175<sub>(10,20)</sub> | (213,210) |
| 176<sub>(10,21)</sub> | (231,000) |
| 181<sub>(11,16)</sub> | (123,200) |
| 185<sub>(11,20)</sub> | (213,020) |
| 186<sub>(11,21)</sub> | (231,110) |

### Group 7

**Representative** $87_{(4,13)}$

The solution set is the union of the following families.

- $(\omega^2+(-\omega)t_{1}, -1-2\omega+t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad \omega^2+(-\omega)t_{1}\ne0,\ -1-2\omega+t_{1}\ne0$.
- $(\omega^2+(-\omega)t_{1}, t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad \omega^2+(-\omega)t_{1}\ne0$.
- $(\omega^2+(-\omega)t_{1}, -\omega+t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad \omega^2+(-\omega)t_{1}\ne0$.
- $(\omega^2+(-\omega)t_{1}, 1-\omega+t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad \omega^2+(-\omega)t_{1}\ne0,\ 1-\omega+t_{1}\ne0$.
- $(\omega+(-\omega)t_{1}, -2-\omega+t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad \omega+(-\omega)t_{1}\ne0,\ -2-\omega+t_{1}\ne0$.
- $(\omega+(-\omega)t_{1}, -1+\omega+t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad \omega+(-\omega)t_{1}\ne0,\ -1+\omega+t_{1}\ne0$.
- $(\omega+(-\omega)t_{1}, -1+t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad \omega+(-\omega)t_{1}\ne0$.
- $(\omega+(-\omega)t_{1}, t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad \omega+(-\omega)t_{1}\ne0$.
- $((-\omega)t_{1}, \omega^2+t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad \omega^2+t_{1}\ne0$.
- $((-\omega)t_{1}, \omega+t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad \omega+t_{1}\ne0$.
- $((-\omega)t_{1}, t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times$.
- $((-\omega)t_{1}, 1+t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad 1+t_{1}\ne0$.
- $(1+(-\omega)t_{1}, t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad 1+(-\omega)t_{1}\ne0$.
- $(1+(-\omega)t_{1}, 1+2\omega+t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad 1+(-\omega)t_{1}\ne0,\ 1+2\omega+t_{1}\ne0$.
- $(1+(-\omega)t_{1}, 1+\omega+t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad 1+(-\omega)t_{1}\ne0$.
- $(1+(-\omega)t_{1}, 2+\omega+t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad 1+(-\omega)t_{1}\ne0,\ 2+\omega+t_{1}\ne0$.

| Member | $\tau$ |
|:---|:---:|
| 88<sub>(4,14)</sub> | (123,110) |
| 89<sub>(4,15)</sub> | (123,220) |
| 91<sub>(4,17)</sub> | (213,200) |
| 92<sub>(4,18)</sub> | (213,010) |
| 93<sub>(4,19)</sub> | (213,120) |
| 145<sub>(8,13)</sub> | (123,020) |
| 146<sub>(8,14)</sub> | (123,100) |
| 147<sub>(8,15)</sub> | (123,210) |
| 149<sub>(8,17)</sub> | (213,000) |
| 150<sub>(8,18)</sub> | (213,110) |
| 151<sub>(8,19)</sub> | (213,220) |
| 187<sub>(12,13)</sub> | (123,010) |
| 188<sub>(12,14)</sub> | (123,120) |
| 189<sub>(12,15)</sub> | (123,200) |
| 191<sub>(12,17)</sub> | (213,100) |
| 192<sub>(12,18)</sub> | (213,210) |
| 193<sub>(12,19)</sub> | (213,020) |
| 199<sub>(13,17)</sub> | (231,220) |
| 200<sub>(13,18)</sub> | (231,200) |
| 201<sub>(13,19)</sub> | (231,210) |
| 206<sub>(14,17)</sub> | (231,020) |
| 207<sub>(14,18)</sub> | (231,000) |
| 208<sub>(14,19)</sub> | (231,010) |
| 212<sub>(15,17)</sub> | (231,120) |
| 213<sub>(15,18)</sub> | (231,100) |
| 214<sub>(15,19)</sub> | (231,110) |

### Group 8

**Representative** $95_{(4,21)}$

The solution set is the union of the following families.

- $(\omega^2+(-\omega)t_{1}, t_{1}, \omega^2),\qquad t_1\in\mathbb C^\times,\quad \omega^2+(-\omega)t_{1}\ne0$.
- $(\omega^2+(-\omega)t_{1}, t_{1}, \omega),\qquad t_1\in\mathbb C^\times,\quad \omega^2+(-\omega)t_{1}\ne0$.
- $(\omega^2+(-\omega)t_{1}, t_{1}, 1),\qquad t_1\in\mathbb C^\times,\quad \omega^2+(-\omega)t_{1}\ne0$.
- $(\omega+(-\omega)t_{1}, t_{1}, \omega^2),\qquad t_1\in\mathbb C^\times,\quad \omega+(-\omega)t_{1}\ne0$.
- $(\omega+(-\omega)t_{1}, t_{1}, \omega),\qquad t_1\in\mathbb C^\times,\quad \omega+(-\omega)t_{1}\ne0$.
- $(\omega+(-\omega)t_{1}, t_{1}, 1),\qquad t_1\in\mathbb C^\times,\quad \omega+(-\omega)t_{1}\ne0$.
- $((-\omega)t_{1}, t_{1}, \omega^2),\qquad t_1\in\mathbb C^\times$.
- $((-\omega)t_{1}, t_{1}, \omega),\qquad t_1\in\mathbb C^\times$.
- $((-\omega)t_{1}, t_{1}, 1),\qquad t_1\in\mathbb C^\times$.
- $(1+(-\omega)t_{1}, t_{1}, \omega^2),\qquad t_1\in\mathbb C^\times,\quad 1+(-\omega)t_{1}\ne0$.
- $(1+(-\omega)t_{1}, t_{1}, \omega),\qquad t_1\in\mathbb C^\times,\quad 1+(-\omega)t_{1}\ne0$.
- $(1+(-\omega)t_{1}, t_{1}, 1),\qquad t_1\in\mathbb C^\times,\quad 1+(-\omega)t_{1}\ne0$.

| Member | $\tau$ |
|:---|:---:|
| 153<sub>(8,21)</sub> | (123,100) |
| 195<sub>(12,21)</sub> | (123,200) |
| 202<sub>(13,20)</sub> | (132,000) |
| 209<sub>(14,20)</sub> | (132,100) |
| 215<sub>(15,20)</sub> | (132,200) |
| 217<sub>(16,17)</sub> | (312,000) |
| 218<sub>(16,18)</sub> | (312,010) |
| 219<sub>(16,19)</sub> | (312,020) |

### Group 9

**Representative** $232_{(1,2,3)}$

The solution set is the union of the following families.

- $((-\omega)t_{1}, t_{1}, \omega^2),\qquad t_1\in\mathbb C^\times$.
- $((-\omega)t_{1}, t_{1}, \omega),\qquad t_1\in\mathbb C^\times$.
- $((-\omega)t_{1}, t_{1}, 1),\qquad t_1\in\mathbb C^\times$.

<details>
<summary>Show 143 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 233<sub>(1,2,4)</sub> | (123,000) |
| 250<sub>(1,2,21)</sub> | (123,000) |
| 251<sub>(1,3,4)</sub> | (123,000) |
| 268<sub>(1,3,21)</sub> | (123,000) |
| 285<sub>(1,4,21)</sub> | (123,000) |
| 289<sub>(1,5,9)</sub> | (132,000) |
| 293<sub>(1,5,13)</sub> | (132,000) |
| 300<sub>(1,5,20)</sub> | (132,000) |
| 306<sub>(1,6,11)</sub> | (312,020) |
| 311<sub>(1,6,16)</sub> | (312,020) |
| 314<sub>(1,6,19)</sub> | (312,020) |
| 347<sub>(1,9,13)</sub> | (132,000) |
| 354<sub>(1,9,20)</sub> | (132,000) |
| 371<sub>(1,11,16)</sub> | (312,020) |
| 374<sub>(1,11,19)</sub> | (312,020) |
| 392<sub>(1,13,20)</sub> | (132,000) |
| 409<sub>(1,16,19)</sub> | (312,020) |
| 422<sub>(2,3,4)</sub> | (123,000) |
| 439<sub>(2,3,21)</sub> | (123,000) |
| 456<sub>(2,4,21)</sub> | (123,000) |
| 476<sub>(2,6,10)</sub> | (132,100) |
| 480<sub>(2,6,14)</sub> | (132,100) |
| 486<sub>(2,6,20)</sub> | (132,100) |
| 489<sub>(2,7,9)</sub> | (312,000) |
| 496<sub>(2,7,16)</sub> | (312,000) |
| 497<sub>(2,7,17)</sub> | (312,000) |
| 521<sub>(2,9,16)</sub> | (312,000) |
| 522<sub>(2,9,17)</sub> | (312,000) |
| 530<sub>(2,10,14)</sub> | (132,100) |
| 536<sub>(2,10,20)</sub> | (132,100) |
| 570<sub>(2,14,20)</sub> | (132,100) |
| 578<sub>(2,16,17)</sub> | (312,000) |
| 609<sub>(3,4,21)</sub> | (123,000) |
| 614<sub>(3,5,10)</sub> | (312,010) |
| 620<sub>(3,5,16)</sub> | (312,010) |
| 622<sub>(3,5,18)</sub> | (312,010) |
| 644<sub>(3,7,11)</sub> | (132,200) |
| 648<sub>(3,7,15)</sub> | (132,200) |
| 653<sub>(3,7,20)</sub> | (132,200) |
| 685<sub>(3,10,16)</sub> | (312,010) |
| 687<sub>(3,10,18)</sub> | (312,010) |
| 694<sub>(3,11,15)</sub> | (132,200) |
| 699<sub>(3,11,20)</sub> | (132,200) |
| 729<sub>(3,15,20)</sub> | (132,200) |
| 732<sub>(3,16,18)</sub> | (312,010) |
| 882<sub>(5,6,7)</sub> | (123,100) |
| 883<sub>(5,6,8)</sub> | (123,100) |
| 896<sub>(5,6,21)</sub> | (123,100) |
| 897<sub>(5,7,8)</sub> | (123,100) |
| 910<sub>(5,7,21)</sub> | (123,100) |
| 923<sub>(5,8,21)</sub> | (123,100) |
| 927<sub>(5,9,13)</sub> | (132,000) |
| 934<sub>(5,9,20)</sub> | (132,000) |
| 941<sub>(5,10,16)</sub> | (312,010) |
| 943<sub>(5,10,18)</sub> | (312,010) |
| 972<sub>(5,13,20)</sub> | (132,000) |
| 988<sub>(5,16,18)</sub> | (312,010) |
| 1002<sub>(6,7,8)</sub> | (123,100) |
| 1015<sub>(6,7,21)</sub> | (123,100) |
| 1028<sub>(6,8,21)</sub> | (123,100) |
| 1044<sub>(6,10,14)</sub> | (132,100) |
| 1050<sub>(6,10,20)</sub> | (132,100) |
| 1056<sub>(6,11,16)</sub> | (312,020) |
| 1059<sub>(6,11,19)</sub> | (312,020) |
| 1084<sub>(6,14,20)</sub> | (132,100) |
| 1094<sub>(6,16,19)</sub> | (312,020) |
| 1119<sub>(7,8,21)</sub> | (123,100) |
| 1126<sub>(7,9,16)</sub> | (312,000) |
| 1127<sub>(7,9,17)</sub> | (312,000) |
| 1146<sub>(7,11,15)</sub> | (132,200) |
| 1151<sub>(7,11,20)</sub> | (132,200) |
| 1181<sub>(7,15,20)</sub> | (132,200) |
| 1183<sub>(7,16,17)</sub> | (312,000) |
| 1276<sub>(9,10,11)</sub> | (123,200) |
| 1277<sub>(9,10,12)</sub> | (123,200) |
| 1286<sub>(9,10,21)</sub> | (123,200) |
| 1287<sub>(9,11,12)</sub> | (123,200) |
| 1296<sub>(9,11,21)</sub> | (123,200) |
| 1305<sub>(9,12,21)</sub> | (123,200) |
| 1312<sub>(9,13,20)</sub> | (132,000) |
| 1327<sub>(9,16,17)</sub> | (312,000) |
| 1342<sub>(10,11,12)</sub> | (123,200) |
| 1351<sub>(10,11,21)</sub> | (123,200) |
| 1360<sub>(10,12,21)</sub> | (123,200) |
| 1374<sub>(10,14,20)</sub> | (132,100) |
| 1383<sub>(10,16,18)</sub> | (312,010) |
| 1405<sub>(11,12,21)</sub> | (123,200) |
| 1425<sub>(11,15,20)</sub> | (132,200) |
| 1429<sub>(11,16,19)</sub> | (312,020) |
| 1562<sub>(1,2,3,4)</sub> | (123,000) |
| 1579<sub>(1,2,3,21)</sub> | (123,000) |
| 1596<sub>(1,2,4,21)</sub> | (123,000) |
| 1749<sub>(1,3,4,21)</sub> | (123,000) |
| 2067<sub>(1,5,9,13)</sub> | (132,000) |
| 2074<sub>(1,5,9,20)</sub> | (132,000) |
| 2112<sub>(1,5,13,20)</sub> | (132,000) |
| 2196<sub>(1,6,11,16)</sub> | (312,020) |
| 2199<sub>(1,6,11,19)</sub> | (312,020) |
| 2234<sub>(1,6,16,19)</sub> | (312,020) |
| 2452<sub>(1,9,13,20)</sub> | (132,000) |
| 2569<sub>(1,11,16,19)</sub> | (312,020) |
| 2718<sub>(2,3,4,21)</sub> | (123,000) |
| 3153<sub>(2,6,10,14)</sub> | (132,100) |
| 3159<sub>(2,6,10,20)</sub> | (132,100) |
| 3193<sub>(2,6,14,20)</sub> | (132,100) |
| 3235<sub>(2,7,9,16)</sub> | (312,000) |
| 3236<sub>(2,7,9,17)</sub> | (312,000) |
| 3292<sub>(2,7,16,17)</sub> | (312,000) |
| 3436<sub>(2,9,16,17)</sub> | (312,000) |
| 3483<sub>(2,10,14,20)</sub> | (132,100) |
| 3866<sub>(3,5,10,16)</sub> | (312,010) |
| 3868<sub>(3,5,10,18)</sub> | (312,010) |
| 3913<sub>(3,5,16,18)</sub> | (312,010) |
| 4071<sub>(3,7,11,15)</sub> | (132,200) |
| 4076<sub>(3,7,11,20)</sub> | (132,200) |
| 4106<sub>(3,7,15,20)</sub> | (132,200) |
| 4308<sub>(3,10,16,18)</sub> | (312,010) |
| 4350<sub>(3,11,15,20)</sub> | (132,200) |
| 5167<sub>(5,6,7,8)</sub> | (123,100) |
| 5180<sub>(5,6,7,21)</sub> | (123,100) |
| 5193<sub>(5,6,8,21)</sub> | (123,100) |
| 5284<sub>(5,7,8,21)</sub> | (123,100) |
| 5477<sub>(5,9,13,20)</sub> | (132,000) |
| 5548<sub>(5,10,16,18)</sub> | (312,010) |
| 5739<sub>(6,7,8,21)</sub> | (123,100) |
| 5994<sub>(6,10,14,20)</sub> | (132,100) |
| 6049<sub>(6,11,16,19)</sub> | (312,020) |
| 6311<sub>(7,9,16,17)</sub> | (312,000) |
| 6409<sub>(7,11,15,20)</sub> | (132,200) |
| 6832<sub>(9,10,11,12)</sub> | (123,200) |
| 6841<sub>(9,10,11,21)</sub> | (123,200) |
| 6850<sub>(9,10,12,21)</sub> | (123,200) |
| 6895<sub>(9,11,12,21)</sub> | (123,200) |
| 7060<sub>(10,11,12,21)</sub> | (123,200) |
| 7563<sub>(1,2,3,4,21)</sub> | (123,000) |
| 10322<sub>(1,5,9,13,20)</sub> | (132,000) |
| 10894<sub>(1,6,11,16,19)</sub> | (312,020) |
| 14715<sub>(2,6,10,14,20)</sub> | (132,100) |
| 15032<sub>(2,7,9,16,17)</sub> | (312,000) |
| 17329<sub>(3,5,10,16,18)</sub> | (312,010) |
| 18190<sub>(3,7,11,15,20)</sub> | (132,200) |
| 21720<sub>(5,6,7,8,21)</sub> | (123,100) |
| 26617<sub>(9,10,11,12,21)</sub> | (123,200) |

</details>

### Group 10

**Representative** $234_{(1,2,5)}$

The admissible coefficient vectors are

- $(-1+\omega,-1,-1),\quad (-1,\omega^2,\omega^2),\quad (-2/3+2/3\omega,-1,-1/3+1/3\omega)$,
- $(-2/3+2/3\omega,-2/3-1/3\omega,-2/3-1/3\omega),\quad (-2/3+2/3\omega,-1/3+1/3\omega,-1),\quad (\omega^2,\omega^2,-\omega)$,
- $(\omega^2,-\omega,\omega^2),\quad (-2/3-1/3\omega,\omega^2,-1/3-2/3\omega),\quad (-2/3-1/3\omega,-2/3-1/3\omega,1/3-1/3\omega)$,
- $(-2/3-1/3\omega,-1/3-2/3\omega,\omega^2),\quad (-2/3-1/3\omega,1/3-1/3\omega,-2/3-1/3\omega),\quad (-1/3+1/3\omega,-1/3+1/3\omega,-1/3+1/3\omega)$,
- $(\omega,-1,\omega),\quad (\omega,\omega,-1),\quad (-1-2\omega,-\omega,-\omega)$,
- $(-2/3-4/3\omega,-1/3-2/3\omega,-\omega),\quad (-2/3-4/3\omega,-\omega,-1/3-2/3\omega),\quad (-2/3-4/3\omega,1/3-1/3\omega,1/3-1/3\omega)$,
- $(-1/3-2/3\omega,-1/3-2/3\omega,-1/3-2/3\omega),\quad (1/3+2/3\omega,-2/3-1/3\omega,1/3+2/3\omega),\quad (1/3+2/3\omega,-1/3+1/3\omega,\omega)$,
- $(1/3+2/3\omega,\omega,-1/3+1/3\omega),\quad (1/3+2/3\omega,1/3+2/3\omega,-2/3-1/3\omega),\quad (-\omega,1,1)$,
- $(1/3-1/3\omega,1/3+2/3\omega,1/3-1/3\omega),\quad (1/3-1/3\omega,1/3-1/3\omega,1/3+2/3\omega),\quad (1/3-1/3\omega,2/3+1/3\omega,1)$,
- $(1/3-1/3\omega,1,2/3+1/3\omega),\quad (2/3+1/3\omega,2/3+1/3\omega,2/3+1/3\omega),\quad (1+\omega,\omega,\omega)$,
- $(1,1+\omega,1),\quad (1,1,1+\omega),\quad (4/3+2/3\omega,1/3+2/3\omega,1/3+2/3\omega)$,
- $(4/3+2/3\omega,2/3+1/3\omega,1+\omega),\quad (4/3+2/3\omega,1+\omega,2/3+1/3\omega),\quad (2+\omega,1+\omega,1+\omega)$.

| Member | $\tau$ |
|:---|:---:|
| 240<sub>(1,2,11)</sub> | (213,120) |
| 254<sub>(1,3,7)</sub> | (123,220) |
| 257<sub>(1,3,10)</sub> | (213,010) |
| 291<sub>(1,5,11)</sub> | (231,210) |
| 302<sub>(1,6,7)</sub> | (213,220) |
| 305<sub>(1,6,10)</sub> | (231,010) |
| 318<sub>(1,7,9)</sub> | (231,220) |
| 344<sub>(1,9,10)</sub> | (123,010) |
| 424<sub>(2,3,6)</sub> | (123,110) |
| 427<sub>(2,3,9)</sub> | (213,200) |
| 458<sub>(2,5,7)</sub> | (213,000) |
| 461<sub>(2,5,10)</sub> | (231,000) |
| 475<sub>(2,6,9)</sub> | (231,020) |
| 491<sub>(2,7,11)</sub> | (231,120) |
| 527<sub>(2,10,11)</sub> | (123,120) |
| 610<sub>(3,5,6)</sub> | (213,110) |
| 613<sub>(3,5,9)</sub> | (231,200) |
| 630<sub>(3,6,11)</sub> | (231,110) |
| 643<sub>(3,7,10)</sub> | (231,100) |
| 669<sub>(3,9,11)</sub> | (123,200) |
| 884<sub>(5,6,9)</sub> | (123,020) |
| 900<sub>(5,7,11)</sub> | (123,210) |
| 936<sub>(5,10,11)</sub> | (213,210) |
| 1004<sub>(6,7,10)</sub> | (123,100) |
| 1030<sub>(6,9,11)</sub> | (213,020) |
| 1120<sub>(7,9,10)</sub> | (213,100) |

### Group 11

**Representative** $235_{(1,2,6)}$

The admissible coefficient vectors are

- $(-1,\omega^2,\omega),\quad (-1,-2/3-1/3\omega,-1/3+1/3\omega),\quad (\omega^2,-\omega,\omega)$,
- $(\omega^2,1/3-1/3\omega,-1/3+1/3\omega),\quad (\omega^2,1,-1),\quad (-2/3-1/3\omega,-1/3-2/3\omega,\omega)$,
- $(-2/3-1/3\omega,2/3+1/3\omega,-1),\quad (-1/3+1/3\omega,-1,1/3-1/3\omega),\quad (-1/3+1/3\omega,\omega^2,1/3+2/3\omega)$,
- $(\omega,-1,1),\quad (\omega,\omega^2,1+\omega),\quad (\omega,-2/3-1/3\omega,2/3+1/3\omega)$,
- $(-1/3-2/3\omega,-\omega,1/3+2/3\omega),\quad (-1/3-2/3\omega,1,-2/3-1/3\omega),\quad (1/3+2/3\omega,-1/3+1/3\omega,1)$,
- $(1/3+2/3\omega,-1/3-2/3\omega,1+\omega),\quad (-\omega,1/3-1/3\omega,-1/3-2/3\omega),\quad (-\omega,1,\omega^2)$,
- $(1/3-1/3\omega,-1/3+1/3\omega,-\omega),\quad (1/3-1/3\omega,2/3+1/3\omega,\omega^2),\quad (2/3+1/3\omega,\omega,1/3-1/3\omega)$,
- $(2/3+1/3\omega,1+\omega,-2/3-1/3\omega),\quad (1+\omega,\omega,1),\quad (1+\omega,1/3+2/3\omega,2/3+1/3\omega)$,
- $(1,\omega,-\omega),\quad (1,1/3+2/3\omega,-1/3-2/3\omega),\quad (1,1+\omega,\omega^2)$.

| Member | $\tau$ |
|:---|:---:|
| 238<sub>(1,2,9)</sub> | (132,010) |
| 252<sub>(1,3,5)</sub> | (123,220) |
| 258<sub>(1,3,11)</sub> | (132,200) |
| 286<sub>(1,5,6)</sub> | (132,000) |
| 345<sub>(1,9,11)</sub> | (123,200) |
| 425<sub>(2,3,7)</sub> | (123,110) |
| 428<sub>(2,3,10)</sub> | (132,120) |
| 473<sub>(2,6,7)</sub> | (132,110) |
| 515<sub>(2,9,10)</sub> | (123,010) |
| 611<sub>(3,5,7)</sub> | (132,220) |
| 680<sub>(3,10,11)</sub> | (123,120) |
| 885<sub>(5,6,10)</sub> | (123,020) |
| 898<sub>(5,7,9)</sub> | (123,210) |
| 924<sub>(5,9,10)</sub> | (132,020) |
| 1005<sub>(6,7,11)</sub> | (123,100) |
| 1041<sub>(6,10,11)</sub> | (132,100) |
| 1121<sub>(7,9,11)</sub> | (132,210) |

### Group 12

**Representative** $236_{(1,2,7)}$

The admissible coefficient vectors are

- $(-1,-2-\omega,-\omega),\quad (-1,-4/3-2/3\omega,1/3-1/3\omega),\quad (-1,\omega^2,1)$,
- $(\omega^2,\omega^2,-\omega),\quad (\omega^2,-1/3-2/3\omega,1/3-1/3\omega),\quad (\omega^2,-\omega,1)$,
- $(-2/3-1/3\omega,-4/3-2/3\omega,-\omega),\quad (-2/3-1/3\omega,-2/3-1/3\omega,1/3-1/3\omega),\quad (-2/3-1/3\omega,-1/3-2/3\omega,1)$,
- $(-1/3+1/3\omega,-4/3-2/3\omega,-1/3-2/3\omega),\quad (-1/3+1/3\omega,-1/3+1/3\omega,-1/3+1/3\omega),\quad (-1/3+1/3\omega,-1/3-2/3\omega,2/3+1/3\omega)$,
- $(\omega,-1,\omega^2),\quad (\omega,-1/3+1/3\omega,-2/3-1/3\omega),\quad (\omega,\omega,-1)$,
- $(-1/3-2/3\omega,-1/3-2/3\omega,-1/3-2/3\omega),\quad (-1/3-2/3\omega,2/3+1/3\omega,-1/3+1/3\omega),\quad (-1/3-2/3\omega,2/3-2/3\omega,2/3+1/3\omega)$,
- $(1/3+2/3\omega,-1/3+1/3\omega,\omega^2),\quad (1/3+2/3\omega,1/3+2/3\omega,-2/3-1/3\omega),\quad (1/3+2/3\omega,2/3+4/3\omega,-1)$,
- $(-\omega,2/3-2/3\omega,1/3+2/3\omega),\quad (-\omega,1,\omega),\quad (-\omega,1-\omega,1+\omega)$,
- $(1/3-1/3\omega,1/3-1/3\omega,1/3+2/3\omega),\quad (1/3-1/3\omega,2/3+1/3\omega,\omega),\quad (1/3-1/3\omega,2/3-2/3\omega,1+\omega)$,
- $(2/3+1/3\omega,-1/3+1/3\omega,-1/3-2/3\omega),\quad (2/3+1/3\omega,2/3+4/3\omega,-1/3+1/3\omega),\quad (2/3+1/3\omega,2/3+1/3\omega,2/3+1/3\omega)$,
- $(1+\omega,\omega,\omega^2),\quad (1+\omega,2/3+4/3\omega,-2/3-1/3\omega),\quad (1+\omega,1+2\omega,-1)$,
- $(1,2/3+1/3\omega,1/3+2/3\omega),\quad (1,1+\omega,\omega),\quad (1,1,1+\omega)$.

| Member | $\tau$ |
|:---|:---:|
| 239<sub>(1,2,10)</sub> | (213,120) |
| 253<sub>(1,3,6)</sub> | (123,220) |
| 256<sub>(1,3,9)</sub> | (213,010) |
| 287<sub>(1,5,7)</sub> | (213,000) |
| 290<sub>(1,5,10)</sub> | (132,000) |
| 304<sub>(1,6,9)</sub> | (132,010) |
| 320<sub>(1,7,11)</sub> | (132,210) |
| 356<sub>(1,10,11)</sub> | (123,120) |
| 423<sub>(2,3,5)</sub> | (123,110) |
| 429<sub>(2,3,11)</sub> | (213,200) |
| 457<sub>(2,5,6)</sub> | (213,110) |
| 460<sub>(2,5,9)</sub> | (132,020) |
| 477<sub>(2,6,11)</sub> | (132,110) |
| 490<sub>(2,7,10)</sub> | (132,120) |
| 516<sub>(2,9,11)</sub> | (123,200) |
| 615<sub>(3,5,11)</sub> | (132,200) |
| 626<sub>(3,6,7)</sub> | (213,220) |
| 629<sub>(3,6,10)</sub> | (132,100) |
| 642<sub>(3,7,9)</sub> | (132,220) |
| 668<sub>(3,9,10)</sub> | (123,010) |
| 886<sub>(5,6,11)</sub> | (123,020) |
| 899<sub>(5,7,10)</sub> | (123,210) |
| 925<sub>(5,9,11)</sub> | (213,020) |
| 1003<sub>(6,7,9)</sub> | (123,100) |
| 1029<sub>(6,9,10)</sub> | (213,100) |
| 1132<sub>(7,10,11)</sub> | (213,210) |

### Group 13

**Representative** $237_{(1,2,8)}$

The admissible coefficient vectors are

- $(-2/3+2/3\omega,-1/3+1/3\omega,-1),\quad (-2/3+1/3\omega,-2/3,-1/3+1/3\omega),\quad (-2/3,-1-1/3\omega,1/3-1/3\omega)$,
- $(-1/3+2/3\omega,-1/3,-2/3-1/3\omega),\quad (-2/3-1/3\omega,-4/3-2/3\omega,-\omega),\quad (-2/3-1/3\omega,2/3+1/3\omega,-1)$,
- $(-1/3+1/3\omega,-2/3-1/3\omega,\omega^2),\quad (-1/3+1/3\omega,-2/3-1/3\omega,\omega),\quad (-1/3+1/3\omega,-2/3-1/3\omega,1)$,
- $(-1/3+1/3\omega,1/3+2/3\omega,-1),\quad (-2/3-2/3\omega,1/3,-1/3+1/3\omega),\quad (-1/3,-1-2/3\omega,-1/3-2/3\omega)$,
- $(-1/3,1/3\omega,-1/3+1/3\omega),\quad (2/3\omega,-1/3-1/3\omega,2/3+1/3\omega),\quad (-2/3-\omega,-1/3\omega,1/3-1/3\omega)$,
- $(-1/3-1/3\omega,-1/3,1/3-1/3\omega),\quad (-1/3-1/3\omega,2/3,-2/3-1/3\omega),\quad (1/3\omega,-2/3-2/3\omega,1/3+2/3\omega)$,
- $(1/3\omega,1/3+1/3\omega,-2/3-1/3\omega),\quad (-2/3-4/3\omega,-1/3-2/3\omega,-\omega),\quad (-1/3-2/3\omega,-2/3-1/3\omega,-\omega)$,
- $(-1/3-2/3\omega,1/3-1/3\omega,\omega^2),\quad (-1/3-2/3\omega,1/3-1/3\omega,\omega),\quad (-1/3-2/3\omega,1/3-1/3\omega,1)$,
- $(1/3+2/3\omega,-1/3-2/3\omega,1+\omega),\quad (1/3+2/3\omega,2/3+4/3\omega,-1),\quad (-1/3-\omega,-2/3\omega,-1/3-2/3\omega)$,
- $(-1/3\omega,-1/3-1/3\omega,-1/3-2/3\omega),\quad (-1/3\omega,2/3-1/3\omega,2/3+1/3\omega),\quad (1/3+1/3\omega,1/3+\omega,-1/3+1/3\omega)$,
- $(1/3+1/3\omega,1/3,2/3+1/3\omega),\quad (-2/3\omega,1/3-2/3\omega,1/3+2/3\omega),\quad (1/3,2/3\omega,1/3-1/3\omega)$,
- $(1/3,-1/3\omega,1/3+2/3\omega),\quad (2/3+2/3\omega,2/3+\omega,-2/3-1/3\omega),\quad (1/3-1/3\omega,-1/3+1/3\omega,-\omega)$,
- $(1/3-1/3\omega,2/3-2/3\omega,1+\omega),\quad (2/3+1/3\omega,1/3+2/3\omega,\omega^2),\quad (2/3+1/3\omega,1/3+2/3\omega,\omega)$,
- $(2/3+1/3\omega,1/3+2/3\omega,1),\quad (2/3+1/3\omega,1/3-1/3\omega,1+\omega),\quad (2/3,1/3\omega,-1/3-2/3\omega)$,
- $(1+2/3\omega,2/3+2/3\omega,2/3+1/3\omega),\quad (1+1/3\omega,1/3+1/3\omega,1/3+2/3\omega),\quad (4/3+2/3\omega,2/3+1/3\omega,1+\omega)$.

<details>
<summary>Show 53 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 241<sub>(1,2,12)</sub> | (213,120) |
| 255<sub>(1,3,8)</sub> | (123,220) |
| 259<sub>(1,3,12)</sub> | (213,010) |
| 294<sub>(1,5,14)</sub> | (132,000) |
| 295<sub>(1,5,15)</sub> | (231,210) |
| 312<sub>(1,6,17)</sub> | (312,220) |
| 313<sub>(1,6,18)</sub> | (321,010) |
| 348<sub>(1,9,14)</sub> | (132,010) |
| 349<sub>(1,9,15)</sub> | (231,220) |
| 372<sub>(1,11,17)</sub> | (312,120) |
| 373<sub>(1,11,18)</sub> | (321,210) |
| 426<sub>(2,3,8)</sub> | (123,110) |
| 430<sub>(2,3,12)</sub> | (213,200) |
| 479<sub>(2,6,13)</sub> | (231,020) |
| 481<sub>(2,6,15)</sub> | (132,110) |
| 498<sub>(2,7,18)</sub> | (312,000) |
| 499<sub>(2,7,19)</sub> | (321,120) |
| 523<sub>(2,9,18)</sub> | (312,200) |
| 524<sub>(2,9,19)</sub> | (321,020) |
| 529<sub>(2,10,13)</sub> | (231,000) |
| 531<sub>(2,10,15)</sub> | (132,120) |
| 621<sub>(3,5,17)</sub> | (321,200) |
| 623<sub>(3,5,19)</sub> | (312,110) |
| 646<sub>(3,7,13)</sub> | (132,220) |
| 647<sub>(3,7,14)</sub> | (231,100) |
| 686<sub>(3,10,17)</sub> | (321,100) |
| 688<sub>(3,10,19)</sub> | (312,010) |
| 692<sub>(3,11,13)</sub> | (132,200) |
| 693<sub>(3,11,14)</sub> | (231,110) |
| 746<sub>(4,5,6)</sub> | (213,110) |
| 747<sub>(4,5,7)</sub> | (213,000) |
| 762<sub>(4,6,7)</sub> | (213,220) |
| 804<sub>(4,9,10)</sub> | (123,010) |
| 805<sub>(4,9,11)</sub> | (123,200) |
| 816<sub>(4,10,11)</sub> | (123,120) |
| 887<sub>(5,6,12)</sub> | (123,020) |
| 901<sub>(5,7,12)</sub> | (123,210) |
| 928<sub>(5,9,14)</sub> | (132,020) |
| 929<sub>(5,9,15)</sub> | (231,200) |
| 942<sub>(5,10,17)</sub> | (321,000) |
| 944<sub>(5,10,19)</sub> | (312,210) |
| 1006<sub>(6,7,12)</sub> | (123,100) |
| 1043<sub>(6,10,13)</sub> | (231,010) |
| 1045<sub>(6,10,15)</sub> | (132,100) |
| 1057<sub>(6,11,17)</sub> | (312,020) |
| 1058<sub>(6,11,18)</sub> | (321,110) |
| 1128<sub>(7,9,18)</sub> | (312,100) |
| 1129<sub>(7,9,19)</sub> | (321,220) |
| 1144<sub>(7,11,13)</sub> | (132,210) |
| 1145<sub>(7,11,14)</sub> | (231,120) |
| 1198<sub>(8,9,10)</sub> | (213,100) |
| 1199<sub>(8,9,11)</sub> | (213,020) |
| 1210<sub>(8,10,11)</sub> | (213,210) |

</details>

### Group 14

**Representative** $242_{(1,2,13)}$

The admissible coefficient vectors are

- $(-2-\omega,-1-2\omega,\omega^2),\quad (-1+\omega,-2-\omega,\omega^2),\quad (-2-2\omega,-1-2\omega,-\omega)$,
- $(-5/3-4/3\omega,-1-2\omega,-1/3-2/3\omega),\quad (-4/3-2/3\omega,-\omega,-2/3-1/3\omega),\quad (-1,-2-\omega,-\omega)$,
- $(-1,\omega^2,\omega^2),\quad (-2/3+2/3\omega,-2-\omega,-1/3-2/3\omega),\quad (-1/3+4/3\omega,-1,-2/3-1/3\omega)$,
- $(2\omega,-1+\omega,-1),\quad (-4/3-5/3\omega,-\omega,1/3-1/3\omega),\quad (\omega^2,\omega^2,-\omega)$,
- $(-2/3-1/3\omega,\omega^2,-1/3-2/3\omega),\quad (-1/3+1/3\omega,-1,1/3-1/3\omega),\quad (\omega,\omega,-1)$,
- $(1/3+5/3\omega,-1+\omega,-1/3+1/3\omega),\quad (-1-2\omega,1-\omega,1),\quad (-2/3-4/3\omega,1-\omega,2/3+1/3\omega)$,
- $(-1/3-2/3\omega,-\omega,1/3+2/3\omega),\quad (1/3+2/3\omega,\omega,-1/3+1/3\omega),\quad (2/3+4/3\omega,-1,1/3+2/3\omega)$,
- $(1+2\omega,-1+\omega,\omega),\quad (-\omega,1,1),\quad (-\omega,1-\omega,1+\omega)$,
- $(1/3-1/3\omega,1,2/3+1/3\omega),\quad (2/3+1/3\omega,1+\omega,-2/3-1/3\omega),\quad (1+\omega,\omega,\omega)$,
- $(1+\omega,1+2\omega,-1),\quad (2/3-2/3\omega,1+\omega,1/3-1/3\omega),\quad (1,1,1+\omega)$,
- $(4/3+2/3\omega,1+2\omega,-1/3+1/3\omega),\quad (1-\omega,2+\omega,1),\quad (4/3-1/3\omega,2+\omega,2/3+1/3\omega)$,
- $(5/3+1/3\omega,1+\omega,1/3+2/3\omega),\quad (2+\omega,1+2\omega,\omega),\quad (2,2+\omega,1+\omega)$.

<details>
<summary>Show 53 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 248<sub>(1,2,19)</sub> | (213,120) |
| 262<sub>(1,3,15)</sub> | (123,220) |
| 265<sub>(1,3,18)</sub> | (213,010) |
| 269<sub>(1,4,5)</sub> | (132,000) |
| 275<sub>(1,4,11)</sub> | (312,120) |
| 299<sub>(1,5,19)</sub> | (231,210) |
| 303<sub>(1,6,8)</sub> | (312,220) |
| 309<sub>(1,6,14)</sub> | (321,010) |
| 346<sub>(1,9,12)</sub> | (132,010) |
| 351<sub>(1,9,17)</sub> | (231,220) |
| 368<sub>(1,11,13)</sub> | (321,210) |
| 432<sub>(2,3,14)</sub> | (123,110) |
| 435<sub>(2,3,17)</sub> | (213,200) |
| 441<sub>(2,4,6)</sub> | (132,110) |
| 444<sub>(2,4,9)</sub> | (312,200) |
| 483<sub>(2,6,17)</sub> | (231,020) |
| 488<sub>(2,7,8)</sub> | (312,000) |
| 495<sub>(2,7,15)</sub> | (321,120) |
| 519<sub>(2,9,14)</sub> | (321,020) |
| 528<sub>(2,10,12)</sub> | (132,120) |
| 534<sub>(2,10,18)</sub> | (231,000) |
| 595<sub>(3,4,7)</sub> | (132,220) |
| 598<sub>(3,4,10)</sub> | (312,010) |
| 612<sub>(3,5,8)</sub> | (312,110) |
| 617<sub>(3,5,13)</sub> | (321,200) |
| 651<sub>(3,7,18)</sub> | (231,100) |
| 684<sub>(3,10,15)</sub> | (321,100) |
| 691<sub>(3,11,12)</sub> | (132,200) |
| 698<sub>(3,11,19)</sub> | (231,110) |
| 888<sub>(5,6,13)</sub> | (123,020) |
| 893<sub>(5,6,18)</sub> | (213,110) |
| 904<sub>(5,7,15)</sub> | (123,210) |
| 906<sub>(5,7,17)</sub> | (213,000) |
| 911<sub>(5,8,9)</sub> | (132,020) |
| 932<sub>(5,9,18)</sub> | (231,200) |
| 937<sub>(5,10,12)</sub> | (312,210) |
| 939<sub>(5,10,14)</sub> | (321,000) |
| 1008<sub>(6,7,14)</sub> | (123,100) |
| 1013<sub>(6,7,19)</sub> | (213,220) |
| 1017<sub>(6,8,10)</sub> | (132,100) |
| 1049<sub>(6,10,19)</sub> | (231,010) |
| 1052<sub>(6,11,12)</sub> | (312,020) |
| 1055<sub>(6,11,15)</sub> | (321,110) |
| 1109<sub>(7,8,11)</sub> | (132,210) |
| 1122<sub>(7,9,12)</sub> | (312,100) |
| 1123<sub>(7,9,13)</sub> | (321,220) |
| 1148<sub>(7,11,17)</sub> | (231,120) |
| 1278<sub>(9,10,13)</sub> | (123,010) |
| 1282<sub>(9,10,17)</sub> | (213,100) |
| 1290<sub>(9,11,15)</sub> | (123,200) |
| 1294<sub>(9,11,19)</sub> | (213,020) |
| 1344<sub>(10,11,14)</sub> | (123,120) |
| 1348<sub>(10,11,18)</sub> | (213,210) |

</details>

### Group 15

**Representative** $243_{(1,2,14)}$

The admissible coefficient vectors are

- $(-2-\omega,-1-2\omega,\omega),\quad (-1+\omega,-2-\omega,\omega),\quad (-2-2\omega,1-\omega,-1)$,
- $(-5/3-4/3\omega,-\omega,-1/3+1/3\omega),\quad (-4/3-2/3\omega,-1-2\omega,1/3+2/3\omega),\quad (-1,\omega^2,\omega)$,
- $(-1,-1-2\omega,1+\omega),\quad (-2/3+2/3\omega,-1,-1/3+1/3\omega),\quad (-1/3+4/3\omega,-2-\omega,1/3+2/3\omega)$,
- $(2\omega,-2-\omega,1+\omega),\quad (-4/3-5/3\omega,1-\omega,-2/3-1/3\omega),\quad (\omega^2,1,-1)$,
- $(-2/3-1/3\omega,-\omega,2/3+1/3\omega),\quad (-1/3+1/3\omega,\omega^2,1/3+2/3\omega),\quad (\omega,\omega^2,1+\omega)$,
- $(1/3+5/3\omega,-1,2/3+1/3\omega),\quad (-1-2\omega,1-\omega,\omega^2),\quad (-2/3-4/3\omega,-\omega,-1/3-2/3\omega)$,
- $(-1/3-2/3\omega,1,-2/3-1/3\omega),\quad (1/3+2/3\omega,-1,-1/3-2/3\omega),\quad (2/3+4/3\omega,-1+\omega,1/3-1/3\omega)$,
- $(1+2\omega,-1+\omega,1),\quad (-\omega,1,\omega^2),\quad (-\omega,2+\omega,-1)$,
- $(1/3-1/3\omega,1+\omega,-1/3+1/3\omega),\quad (2/3+1/3\omega,\omega,1/3-1/3\omega),\quad (1+\omega,-1+\omega,-\omega)$,
- $(1+\omega,\omega,1),\quad (2/3-2/3\omega,2+\omega,-2/3-1/3\omega),\quad (1,\omega,-\omega)$,
- $(4/3+2/3\omega,1+\omega,2/3+1/3\omega),\quad (1-\omega,2+\omega,\omega^2),\quad (4/3-1/3\omega,1+\omega,-1/3-2/3\omega)$,
- $(5/3+1/3\omega,1+2\omega,1/3-1/3\omega),\quad (2+\omega,1+2\omega,1),\quad (2,1+2\omega,-\omega)$.

<details>
<summary>Show 53 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 246<sub>(1,2,17)</sub> | (213,120) |
| 260<sub>(1,3,13)</sub> | (123,220) |
| 266<sub>(1,3,19)</sub> | (213,010) |
| 270<sub>(1,4,6)</sub> | (312,220) |
| 273<sub>(1,4,9)</sub> | (132,010) |
| 288<sub>(1,5,8)</sub> | (132,000) |
| 298<sub>(1,5,18)</sub> | (231,210) |
| 308<sub>(1,6,13)</sub> | (321,010) |
| 353<sub>(1,9,19)</sub> | (231,220) |
| 367<sub>(1,11,12)</sub> | (312,120) |
| 370<sub>(1,11,15)</sub> | (321,210) |
| 433<sub>(2,3,15)</sub> | (123,110) |
| 436<sub>(2,3,18)</sub> | (213,200) |
| 442<sub>(2,4,7)</sub> | (312,000) |
| 445<sub>(2,4,10)</sub> | (132,120) |
| 474<sub>(2,6,8)</sub> | (132,110) |
| 485<sub>(2,6,19)</sub> | (231,020) |
| 494<sub>(2,7,14)</sub> | (321,120) |
| 517<sub>(2,9,12)</sub> | (312,200) |
| 518<sub>(2,9,13)</sub> | (321,020) |
| 533<sub>(2,10,17)</sub> | (231,000) |
| 593<sub>(3,4,5)</sub> | (312,110) |
| 599<sub>(3,4,11)</sub> | (132,200) |
| 619<sub>(3,5,15)</sub> | (321,200) |
| 641<sub>(3,7,8)</sub> | (132,220) |
| 650<sub>(3,7,17)</sub> | (231,100) |
| 681<sub>(3,10,12)</sub> | (312,010) |
| 683<sub>(3,10,14)</sub> | (321,100) |
| 697<sub>(3,11,18)</sub> | (231,110) |
| 889<sub>(5,6,14)</sub> | (123,020) |
| 894<sub>(5,6,19)</sub> | (213,110) |
| 902<sub>(5,7,13)</sub> | (123,210) |
| 907<sub>(5,7,18)</sub> | (213,000) |
| 912<sub>(5,8,10)</sub> | (312,210) |
| 926<sub>(5,9,12)</sub> | (132,020) |
| 931<sub>(5,9,17)</sub> | (231,200) |
| 938<sub>(5,10,13)</sub> | (321,000) |
| 1009<sub>(6,7,15)</sub> | (123,100) |
| 1011<sub>(6,7,17)</sub> | (213,220) |
| 1018<sub>(6,8,11)</sub> | (312,020) |
| 1042<sub>(6,10,12)</sub> | (132,100) |
| 1048<sub>(6,10,18)</sub> | (231,010) |
| 1054<sub>(6,11,14)</sub> | (321,110) |
| 1107<sub>(7,8,9)</sub> | (312,100) |
| 1125<sub>(7,9,15)</sub> | (321,220) |
| 1143<sub>(7,11,12)</sub> | (132,210) |
| 1150<sub>(7,11,19)</sub> | (231,120) |
| 1279<sub>(9,10,14)</sub> | (123,010) |
| 1283<sub>(9,10,18)</sub> | (213,100) |
| 1288<sub>(9,11,13)</sub> | (123,200) |
| 1292<sub>(9,11,17)</sub> | (213,020) |
| 1345<sub>(10,11,15)</sub> | (123,120) |
| 1349<sub>(10,11,19)</sub> | (213,210) |

</details>

### Group 16

**Representative** $244_{(1,2,15)}$

The admissible coefficient vectors are

- $(-2-\omega,-1-2\omega,1),\quad (-1+\omega,-2-\omega,1),\quad (-2-2\omega,-3\omega,1+\omega)$,
- $(-5/3-4/3\omega,-2\omega,2/3+1/3\omega),\quad (-4/3-2/3\omega,\omega^2,1/3-1/3\omega),\quad (-1,-2-\omega,-\omega)$,
- $(-1,\omega^2,1),\quad (-1,-1-2\omega,1+\omega),\quad (-2/3+2/3\omega,\omega^2,2/3+1/3\omega)$,
- $(-1/3+4/3\omega,-2,1/3-1/3\omega),\quad (2\omega,-3,-\omega),\quad (-4/3-5/3\omega,-2\omega,1/3+2/3\omega)$,
- $(\omega^2,-2\omega,1+\omega),\quad (-2/3-1/3\omega,\omega^2,-1/3-2/3\omega),\quad (-2/3-1/3\omega,-\omega,2/3+1/3\omega)$,
- $(-1/3+1/3\omega,-1,1/3-1/3\omega),\quad (-1/3+1/3\omega,\omega^2,1/3+2/3\omega),\quad (\omega,-2,-\omega)$,
- $(1/3+5/3\omega,-2,-1/3-2/3\omega),\quad (-1-2\omega,1-\omega,\omega),\quad (-2/3-4/3\omega,1,-1/3+1/3\omega)$,
- $(-1/3-2/3\omega,-\omega,1/3+2/3\omega),\quad (-1/3-2/3\omega,1,-2/3-1/3\omega),\quad (1/3+2/3\omega,-1,-1/3-2/3\omega)$,
- $(1/3+2/3\omega,\omega,-1/3+1/3\omega),\quad (2/3+4/3\omega,\omega,-2/3-1/3\omega),\quad (1+2\omega,-1+\omega,\omega^2)$,
- $(-\omega,1,\omega),\quad (-\omega,1-\omega,1+\omega),\quad (-\omega,2+\omega,-1)$,
- $(1/3-1/3\omega,1+\omega,-1/3+1/3\omega),\quad (1/3-1/3\omega,1,2/3+1/3\omega),\quad (2/3+1/3\omega,\omega,1/3-1/3\omega)$,
- $(2/3+1/3\omega,1+\omega,-2/3-1/3\omega),\quad (1+\omega,-1+\omega,-\omega),\quad (1+\omega,\omega,\omega^2)$,
- $(1+\omega,1+2\omega,-1),\quad (2/3-2/3\omega,1,1/3+2/3\omega),\quad (1,2+2\omega,-1)$,
- $(4/3+2/3\omega,\omega,-1/3-2/3\omega),\quad (1-\omega,2+\omega,\omega),\quad (4/3-1/3\omega,2+2\omega,-1/3+1/3\omega)$,
- $(5/3+1/3\omega,2+2\omega,-2/3-1/3\omega),\quad (2+\omega,1+2\omega,\omega^2),\quad (2,3+3\omega,-1)$.

<details>
<summary>Show 53 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 247<sub>(1,2,18)</sub> | (213,120) |
| 261<sub>(1,3,14)</sub> | (123,220) |
| 264<sub>(1,3,17)</sub> | (213,010) |
| 292<sub>(1,5,12)</sub> | (132,000) |
| 297<sub>(1,5,17)</sub> | (231,210) |
| 307<sub>(1,6,12)</sub> | (312,220) |
| 310<sub>(1,6,15)</sub> | (321,010) |
| 331<sub>(1,8,9)</sub> | (132,010) |
| 333<sub>(1,8,11)</sub> | (312,120) |
| 352<sub>(1,9,18)</sub> | (231,220) |
| 369<sub>(1,11,14)</sub> | (321,210) |
| 431<sub>(2,3,13)</sub> | (123,110) |
| 437<sub>(2,3,19)</sub> | (213,200) |
| 478<sub>(2,6,12)</sub> | (132,110) |
| 484<sub>(2,6,18)</sub> | (231,020) |
| 492<sub>(2,7,12)</sub> | (312,000) |
| 493<sub>(2,7,13)</sub> | (321,120) |
| 502<sub>(2,8,9)</sub> | (312,200) |
| 503<sub>(2,8,10)</sub> | (132,120) |
| 520<sub>(2,9,15)</sub> | (321,020) |
| 535<sub>(2,10,19)</sub> | (231,000) |
| 616<sub>(3,5,12)</sub> | (312,110) |
| 618<sub>(3,5,14)</sub> | (321,200) |
| 645<sub>(3,7,12)</sub> | (132,220) |
| 652<sub>(3,7,19)</sub> | (231,100) |
| 656<sub>(3,8,10)</sub> | (312,010) |
| 657<sub>(3,8,11)</sub> | (132,200) |
| 682<sub>(3,10,13)</sub> | (321,100) |
| 696<sub>(3,11,17)</sub> | (231,110) |
| 749<sub>(4,5,9)</sub> | (132,020) |
| 750<sub>(4,5,10)</sub> | (312,210) |
| 765<sub>(4,6,10)</sub> | (132,100) |
| 766<sub>(4,6,11)</sub> | (312,020) |
| 778<sub>(4,7,9)</sub> | (312,100) |
| 780<sub>(4,7,11)</sub> | (132,210) |
| 890<sub>(5,6,15)</sub> | (123,020) |
| 892<sub>(5,6,17)</sub> | (213,110) |
| 903<sub>(5,7,14)</sub> | (123,210) |
| 908<sub>(5,7,19)</sub> | (213,000) |
| 933<sub>(5,9,19)</sub> | (231,200) |
| 940<sub>(5,10,15)</sub> | (321,000) |
| 1007<sub>(6,7,13)</sub> | (123,100) |
| 1012<sub>(6,7,18)</sub> | (213,220) |
| 1047<sub>(6,10,17)</sub> | (231,010) |
| 1053<sub>(6,11,13)</sub> | (321,110) |
| 1124<sub>(7,9,14)</sub> | (321,220) |
| 1149<sub>(7,11,18)</sub> | (231,120) |
| 1280<sub>(9,10,15)</sub> | (123,010) |
| 1284<sub>(9,10,19)</sub> | (213,100) |
| 1289<sub>(9,11,14)</sub> | (123,200) |
| 1293<sub>(9,11,18)</sub> | (213,020) |
| 1343<sub>(10,11,13)</sub> | (123,120) |
| 1347<sub>(10,11,17)</sub> | (213,210) |

</details>

### Group 17

**Representative** $245_{(1,2,16)}$

The admissible coefficient vectors are

- $(\omega^2,\omega^2,-\omega),\quad (\omega^2,-2/3-4/3\omega,-1/3-2/3\omega),\quad (\omega^2,-1/3-2/3\omega,1/3-1/3\omega)$,
- $(\omega^2,-1/3-5/3\omega,1/3+2/3\omega),\quad (\omega^2,-\omega,\omega^2),\quad (\omega^2,-\omega,\omega)$,
- $(\omega^2,-\omega,1),\quad (\omega^2,1/3-1/3\omega,-1/3+1/3\omega),\quad (\omega^2,-2\omega,1+\omega)$,
- $(\omega^2,1/3-4/3\omega,2/3+1/3\omega),\quad (\omega^2,2/3-2/3\omega,-2/3-1/3\omega),\quad (\omega^2,1,-1)$,
- $(\omega,-2,-\omega),\quad (\omega,-5/3-1/3\omega,-1/3-2/3\omega),\quad (\omega,-4/3+1/3\omega,1/3-1/3\omega)$,
- $(\omega,-4/3-2/3\omega,1/3+2/3\omega),\quad (\omega,-1,\omega^2),\quad (\omega,-1,\omega)$,
- $(\omega,-1,1),\quad (\omega,-2/3+2/3\omega,-1/3+1/3\omega),\quad (\omega,\omega^2,1+\omega)$,
- $(\omega,-2/3-1/3\omega,2/3+1/3\omega),\quad (\omega,-1/3+1/3\omega,-2/3-1/3\omega),\quad (\omega,\omega,-1)$,
- $(1,\omega,-\omega),\quad (1,1/3+2/3\omega,-1/3-2/3\omega),\quad (1,2/3+4/3\omega,1/3-1/3\omega)$,
- $(1,2/3+1/3\omega,1/3+2/3\omega),\quad (1,1+\omega,\omega^2),\quad (1,1+\omega,\omega)$,
- $(1,1+\omega,1),\quad (1,4/3+5/3\omega,-1/3+1/3\omega),\quad (1,1,1+\omega)$,
- $(1,4/3+2/3\omega,2/3+1/3\omega),\quad (1,5/3+4/3\omega,-2/3-1/3\omega),\quad (1,2+2\omega,-1)$.

<details>
<summary>Show 53 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 249<sub>(1,2,20)</sub> | (213,120) |
| 263<sub>(1,3,16)</sub> | (123,220) |
| 267<sub>(1,3,20)</sub> | (213,010) |
| 296<sub>(1,5,16)</sub> | (132,000) |
| 301<sub>(1,5,21)</sub> | (231,210) |
| 315<sub>(1,6,20)</sub> | (312,220) |
| 316<sub>(1,6,21)</sub> | (321,010) |
| 350<sub>(1,9,16)</sub> | (132,010) |
| 355<sub>(1,9,21)</sub> | (231,220) |
| 375<sub>(1,11,20)</sub> | (312,120) |
| 376<sub>(1,11,21)</sub> | (321,210) |
| 434<sub>(2,3,16)</sub> | (123,110) |
| 438<sub>(2,3,20)</sub> | (213,200) |
| 482<sub>(2,6,16)</sub> | (132,110) |
| 487<sub>(2,6,21)</sub> | (231,020) |
| 500<sub>(2,7,20)</sub> | (312,000) |
| 501<sub>(2,7,21)</sub> | (321,120) |
| 525<sub>(2,9,20)</sub> | (312,200) |
| 526<sub>(2,9,21)</sub> | (321,020) |
| 532<sub>(2,10,16)</sub> | (132,120) |
| 537<sub>(2,10,21)</sub> | (231,000) |
| 624<sub>(3,5,20)</sub> | (312,110) |
| 625<sub>(3,5,21)</sub> | (321,200) |
| 649<sub>(3,7,16)</sub> | (132,220) |
| 654<sub>(3,7,21)</sub> | (231,100) |
| 689<sub>(3,10,20)</sub> | (312,010) |
| 690<sub>(3,10,21)</sub> | (321,100) |
| 695<sub>(3,11,16)</sub> | (132,200) |
| 700<sub>(3,11,21)</sub> | (231,110) |
| 891<sub>(5,6,16)</sub> | (123,020) |
| 895<sub>(5,6,20)</sub> | (213,110) |
| 905<sub>(5,7,16)</sub> | (123,210) |
| 909<sub>(5,7,20)</sub> | (213,000) |
| 930<sub>(5,9,16)</sub> | (132,020) |
| 935<sub>(5,9,21)</sub> | (231,200) |
| 945<sub>(5,10,20)</sub> | (312,210) |
| 946<sub>(5,10,21)</sub> | (321,000) |
| 1010<sub>(6,7,16)</sub> | (123,100) |
| 1014<sub>(6,7,20)</sub> | (213,220) |
| 1046<sub>(6,10,16)</sub> | (132,100) |
| 1051<sub>(6,10,21)</sub> | (231,010) |
| 1060<sub>(6,11,20)</sub> | (312,020) |
| 1061<sub>(6,11,21)</sub> | (321,110) |
| 1130<sub>(7,9,20)</sub> | (312,100) |
| 1131<sub>(7,9,21)</sub> | (321,220) |
| 1147<sub>(7,11,16)</sub> | (132,210) |
| 1152<sub>(7,11,21)</sub> | (231,120) |
| 1281<sub>(9,10,16)</sub> | (123,010) |
| 1285<sub>(9,10,20)</sub> | (213,100) |
| 1291<sub>(9,11,16)</sub> | (123,200) |
| 1295<sub>(9,11,20)</sub> | (213,020) |
| 1346<sub>(10,11,16)</sub> | (123,120) |
| 1350<sub>(10,11,20)</sub> | (213,210) |

</details>

### Group 18

**Representative** $271_{(1,4,7)}$

The admissible coefficient vectors are

- $(-2,-2-\omega,1-\omega),\quad (-2-\omega,\omega^2,1-\omega),\quad (-5/3-1/3\omega,-4/3-2/3\omega,1-\omega)$,
- $(-4/3+1/3\omega,-5/3-1/3\omega,-\omega),\quad (-1+\omega,-2,-1-2\omega),\quad (-4/3-2/3\omega,-2/3-1/3\omega,-\omega)$,
- $(-1,-1,-1-2\omega),\quad (-1,-1,-\omega),\quad (-1,-1,1-\omega)$,
- $(-1,\omega^2,1),\quad (-2/3+2/3\omega,-4/3+1/3\omega,-1-2\omega),\quad (\omega^2,-1-2\omega,2+\omega)$,
- $(\omega^2,-\omega,1),\quad (-2/3-1/3\omega,-1/3-2/3\omega,1),\quad (-1/3+1/3\omega,-2/3+2/3\omega,-\omega)$,
- $(\omega,-1+\omega,-1-2\omega),\quad (\omega,-1,\omega^2),\quad (-1-2\omega,-2\omega,2+\omega)$,
- $(-2/3-4/3\omega,-1/3-5/3\omega,2+\omega),\quad (-1/3-2/3\omega,-2/3-4/3\omega,1+\omega),\quad (1/3+2/3\omega,-1/3+1/3\omega,\omega^2)$,
- $(2/3+4/3\omega,1/3+2/3\omega,-1),\quad (1+2\omega,\omega,-2-\omega),\quad (-1/3-5/3\omega,1/3-4/3\omega,1+\omega)$,
- $(-\omega,-\omega,1+2\omega),\quad (-\omega,-\omega,1+\omega),\quad (-\omega,-\omega,2+\omega)$,
- $(-\omega,1,\omega),\quad (1/3-1/3\omega,2/3+1/3\omega,\omega),\quad (2/3+1/3\omega,4/3+2/3\omega,-1)$,
- $(1+\omega,\omega,\omega^2),\quad (1+\omega,1+\omega,-2-\omega),\quad (1+\omega,1+\omega,-1+\omega)$,
- $(1+\omega,1+\omega,-1),\quad (4/3+5/3\omega,2/3+4/3\omega,-2-\omega),\quad (-2\omega,1-\omega,1+2\omega)$,
- $(1/3-4/3\omega,2/3-2/3\omega,1+2\omega),\quad (2/3-2/3\omega,1/3-1/3\omega,1+\omega),\quad (1,1+\omega,\omega)$,
- $(1,2+\omega,-1+\omega),\quad (4/3+2/3\omega,5/3+4/3\omega,-1+\omega),\quad (5/3+4/3\omega,4/3+5/3\omega,-1)$,
- $(2+2\omega,1+2\omega,-2-\omega),\quad (1-\omega,1,1+2\omega),\quad (2+\omega,2+2\omega,-1+\omega)$.

<details>
<summary>Show 53 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 274<sub>(1,4,10)</sub> | (213,120) |
| 317<sub>(1,7,8)</sub> | (213,000) |
| 322<sub>(1,7,13)</sub> | (231,210) |
| 324<sub>(1,7,15)</sub> | (132,210) |
| 326<sub>(1,7,17)</sub> | (321,120) |
| 328<sub>(1,7,19)</sub> | (312,120) |
| 357<sub>(1,10,12)</sub> | (123,120) |
| 358<sub>(1,10,13)</sub> | (132,000) |
| 359<sub>(1,10,14)</sub> | (231,000) |
| 363<sub>(1,10,18)</sub> | (312,210) |
| 364<sub>(1,10,19)</sub> | (321,210) |
| 440<sub>(2,4,5)</sub> | (123,110) |
| 446<sub>(2,4,11)</sub> | (213,200) |
| 459<sub>(2,5,8)</sub> | (213,110) |
| 464<sub>(2,5,13)</sub> | (132,020) |
| 465<sub>(2,5,14)</sub> | (231,020) |
| 468<sub>(2,5,17)</sub> | (312,200) |
| 469<sub>(2,5,18)</sub> | (321,200) |
| 538<sub>(2,11,12)</sub> | (123,200) |
| 540<sub>(2,11,14)</sub> | (132,110) |
| 541<sub>(2,11,15)</sub> | (231,110) |
| 543<sub>(2,11,17)</sub> | (321,020) |
| 545<sub>(2,11,19)</sub> | (312,020) |
| 594<sub>(3,4,6)</sub> | (123,220) |
| 597<sub>(3,4,9)</sub> | (213,010) |
| 627<sub>(3,6,8)</sub> | (213,220) |
| 633<sub>(3,6,14)</sub> | (132,100) |
| 634<sub>(3,6,15)</sub> | (231,100) |
| 637<sub>(3,6,18)</sub> | (312,010) |
| 638<sub>(3,6,19)</sub> | (321,010) |
| 670<sub>(3,9,12)</sub> | (123,010) |
| 671<sub>(3,9,13)</sub> | (231,220) |
| 673<sub>(3,9,15)</sub> | (132,220) |
| 675<sub>(3,9,17)</sub> | (312,100) |
| 676<sub>(3,9,18)</sub> | (321,100) |
| 913<sub>(5,8,11)</sub> | (123,020) |
| 947<sub>(5,11,12)</sub> | (213,020) |
| 948<sub>(5,11,13)</sub> | (231,200) |
| 950<sub>(5,11,15)</sub> | (132,200) |
| 953<sub>(5,11,18)</sub> | (312,110) |
| 954<sub>(5,11,19)</sub> | (321,110) |
| 1016<sub>(6,8,9)</sub> | (123,100) |
| 1031<sub>(6,9,12)</sub> | (213,100) |
| 1032<sub>(6,9,13)</sub> | (132,010) |
| 1033<sub>(6,9,14)</sub> | (231,010) |
| 1036<sub>(6,9,17)</sub> | (321,220) |
| 1038<sub>(6,9,19)</sub> | (312,220) |
| 1108<sub>(7,8,10)</sub> | (123,210) |
| 1133<sub>(7,10,12)</sub> | (213,210) |
| 1135<sub>(7,10,14)</sub> | (132,120) |
| 1136<sub>(7,10,15)</sub> | (231,120) |
| 1138<sub>(7,10,17)</sub> | (312,000) |
| 1139<sub>(7,10,18)</sub> | (321,000) |

</details>

### Group 19

**Representative** $272_{(1,4,8)}$

The admissible coefficient vectors are

- $(-1,-1,-1-2\omega),\quad (-1,-1,-\omega),\quad (-1,-1,1-\omega)$,
- $(-2/3-1/3\omega,-1/3+1/3\omega,-1-2\omega),\quad (-2/3-1/3\omega,-1/3+1/3\omega,-\omega),\quad (-2/3-1/3\omega,-1/3+1/3\omega,1-\omega)$,
- $(-1/3+1/3\omega,-2/3-1/3\omega,\omega^2),\quad (-1/3+1/3\omega,-2/3-1/3\omega,\omega),\quad (-1/3+1/3\omega,-2/3-1/3\omega,1)$,
- $(-1/3-2/3\omega,1/3-1/3\omega,\omega^2),\quad (-1/3-2/3\omega,1/3-1/3\omega,\omega),\quad (-1/3-2/3\omega,1/3-1/3\omega,1)$,
- $(1/3+2/3\omega,2/3+1/3\omega,-2-\omega),\quad (1/3+2/3\omega,2/3+1/3\omega,-1+\omega),\quad (1/3+2/3\omega,2/3+1/3\omega,-1)$,
- $(-\omega,-\omega,1+2\omega),\quad (-\omega,-\omega,1+\omega),\quad (-\omega,-\omega,2+\omega)$,
- $(1/3-1/3\omega,-1/3-2/3\omega,1+2\omega),\quad (1/3-1/3\omega,-1/3-2/3\omega,1+\omega),\quad (1/3-1/3\omega,-1/3-2/3\omega,2+\omega)$,
- $(2/3+1/3\omega,1/3+2/3\omega,\omega^2),\quad (2/3+1/3\omega,1/3+2/3\omega,\omega),\quad (2/3+1/3\omega,1/3+2/3\omega,1)$,
- $(1+\omega,1+\omega,-2-\omega),\quad (1+\omega,1+\omega,-1+\omega),\quad (1+\omega,1+\omega,-1)$.

<details>
<summary>Show 53 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 276<sub>(1,4,12)</sub> | (213,120) |
| 386<sub>(1,13,14)</sub> | (132,000) |
| 387<sub>(1,13,15)</sub> | (231,210) |
| 413<sub>(1,17,19)</sub> | (312,120) |
| 416<sub>(1,18,19)</sub> | (321,210) |
| 443<sub>(2,4,8)</sub> | (123,110) |
| 447<sub>(2,4,12)</sub> | (213,200) |
| 557<sub>(2,13,14)</sub> | (231,020) |
| 565<sub>(2,14,15)</sub> | (132,110) |
| 583<sub>(2,17,18)</sub> | (312,200) |
| 584<sub>(2,17,19)</sub> | (321,020) |
| 596<sub>(3,4,8)</sub> | (123,220) |
| 600<sub>(3,4,12)</sub> | (213,010) |
| 711<sub>(3,13,15)</sub> | (132,220) |
| 718<sub>(3,14,15)</sub> | (231,100) |
| 736<sub>(3,17,18)</sub> | (321,100) |
| 740<sub>(3,18,19)</sub> | (312,010) |
| 748<sub>(4,5,8)</sub> | (213,110) |
| 763<sub>(4,6,8)</sub> | (213,220) |
| 777<sub>(4,7,8)</sub> | (213,000) |
| 806<sub>(4,9,12)</sub> | (123,010) |
| 817<sub>(4,10,12)</sub> | (123,120) |
| 827<sub>(4,11,12)</sub> | (123,200) |
| 914<sub>(5,8,12)</sub> | (123,020) |
| 966<sub>(5,13,14)</sub> | (132,020) |
| 967<sub>(5,13,15)</sub> | (231,200) |
| 992<sub>(5,17,18)</sub> | (321,200) |
| 996<sub>(5,18,19)</sub> | (312,110) |
| 1019<sub>(6,8,12)</sub> | (123,100) |
| 1071<sub>(6,13,14)</sub> | (231,010) |
| 1079<sub>(6,14,15)</sub> | (132,100) |
| 1098<sub>(6,17,19)</sub> | (312,220) |
| 1101<sub>(6,18,19)</sub> | (321,010) |
| 1110<sub>(7,8,12)</sub> | (123,210) |
| 1163<sub>(7,13,15)</sub> | (132,210) |
| 1170<sub>(7,14,15)</sub> | (231,120) |
| 1188<sub>(7,17,18)</sub> | (312,000) |
| 1189<sub>(7,17,19)</sub> | (321,120) |
| 1200<sub>(8,9,12)</sub> | (213,100) |
| 1211<sub>(8,10,12)</sub> | (213,210) |
| 1221<sub>(8,11,12)</sub> | (213,020) |
| 1306<sub>(9,13,14)</sub> | (132,010) |
| 1307<sub>(9,13,15)</sub> | (231,220) |
| 1332<sub>(9,17,18)</sub> | (312,100) |
| 1333<sub>(9,17,19)</sub> | (321,220) |
| 1361<sub>(10,13,14)</sub> | (231,000) |
| 1369<sub>(10,14,15)</sub> | (132,120) |
| 1387<sub>(10,17,18)</sub> | (321,000) |
| 1391<sub>(10,18,19)</sub> | (312,210) |
| 1407<sub>(11,13,15)</sub> | (132,200) |
| 1414<sub>(11,14,15)</sub> | (231,110) |
| 1433<sub>(11,17,19)</sub> | (312,020) |
| 1436<sub>(11,18,19)</sub> | (321,110) |

</details>

### Group 20

**Representative** $277_{(1,4,13)}$

The admissible coefficient vectors are

- $(-3-2\omega,-1-2\omega,-1-2\omega),\quad (-2,-2-\omega,-1-2\omega),\quad (-2,-1-2\omega,-2-\omega)$,
- $(-1+2\omega,-2-\omega,-2-\omega),\quad (-2-\omega,\omega^2,-1-2\omega),\quad (-2-\omega,-1-2\omega,\omega^2)$,
- $(-1+\omega,-2-\omega,\omega^2),\quad (-1+\omega,\omega^2,-2-\omega),\quad (-2-2\omega,-\omega,-\omega)$,
- $(-1,-1,-\omega),\quad (-1,\omega^2,\omega^2),\quad (-1,-\omega,-1)$,
- $(2\omega,-1,-1),\quad (-2-3\omega,1-\omega,1-\omega),\quad (1+3\omega,-1+\omega,-1+\omega)$,
- $(-1-2\omega,1,1-\omega),\quad (-1-2\omega,1-\omega,1),\quad (1+2\omega,-1+\omega,\omega)$,
- $(1+2\omega,\omega,-1+\omega),\quad (-\omega,-\omega,1+\omega),\quad (-\omega,1+\omega,-\omega)$,
- $(-\omega,1,1),\quad (1+\omega,-1,1+\omega),\quad (1+\omega,\omega,\omega)$,
- $(1+\omega,1+\omega,-1),\quad (-2\omega,1-\omega,2+\omega),\quad (-2\omega,2+\omega,1-\omega)$,
- $(2+2\omega,-1+\omega,1+2\omega),\quad (2+2\omega,1+2\omega,-1+\omega),\quad (1-\omega,1,2+\omega)$,
- $(1-\omega,2+\omega,1),\quad (2+\omega,\omega,1+2\omega),\quad (2+\omega,1+2\omega,\omega)$,
- $(2,1+\omega,1+\omega),\quad (2-\omega,2+\omega,2+\omega),\quad (3+\omega,1+2\omega,1+2\omega)$.

| Member | $\tau$ |
|:---|:---:|
| 283<sub>(1,4,19)</sub> | (213,120) |
| 391<sub>(1,13,19)</sub> | (231,210) |
| 449<sub>(2,4,14)</sub> | (123,110) |
| 452<sub>(2,4,17)</sub> | (213,200) |
| 567<sub>(2,14,17)</sub> | (231,020) |
| 603<sub>(3,4,15)</sub> | (123,220) |
| 606<sub>(3,4,18)</sub> | (213,010) |
| 727<sub>(3,15,18)</sub> | (231,100) |
| 915<sub>(5,8,13)</sub> | (123,020) |
| 920<sub>(5,8,18)</sub> | (213,110) |
| 970<sub>(5,13,18)</sub> | (231,200) |
| 1021<sub>(6,8,14)</sub> | (123,100) |
| 1026<sub>(6,8,19)</sub> | (213,220) |
| 1083<sub>(6,14,19)</sub> | (231,010) |
| 1113<sub>(7,8,15)</sub> | (123,210) |
| 1115<sub>(7,8,17)</sub> | (213,000) |
| 1178<sub>(7,15,17)</sub> | (231,120) |
| 1297<sub>(9,12,13)</sub> | (123,010) |
| 1301<sub>(9,12,17)</sub> | (213,100) |
| 1309<sub>(9,13,17)</sub> | (231,220) |
| 1353<sub>(10,12,14)</sub> | (123,120) |
| 1357<sub>(10,12,18)</sub> | (213,210) |
| 1372<sub>(10,14,18)</sub> | (231,000) |
| 1399<sub>(11,12,15)</sub> | (123,200) |
| 1403<sub>(11,12,19)</sub> | (213,020) |
| 1424<sub>(11,15,19)</sub> | (231,110) |

### Group 21

**Representative** $278_{(1,4,14)}$

The admissible coefficient vectors are

- $(-3-2\omega,-3\omega,-1+\omega),\quad (-2,-3-3\omega,1+2\omega),\quad (-2,-1-2\omega,-1+\omega)$,
- $(-1+2\omega,-4-2\omega,1+2\omega),\quad (-2-\omega,-1-2\omega,\omega),\quad (-2-\omega,-2\omega,-1+\omega)$,
- $(-1+\omega,-3-2\omega,1+2\omega),\quad (-1+\omega,-2-\omega,\omega),\quad (-2-2\omega,1-2\omega,-1)$,
- $(-1,-2-2\omega,1+\omega),\quad (-1,\omega^2,\omega),\quad (-1,-\omega,-1)$,
- $(2\omega,-3-\omega,1+\omega),\quad (-2-3\omega,2-2\omega,-2-\omega),\quad (\omega^2,1-\omega,-2-\omega)$,
- $(\omega^2,1-\omega,-1+\omega),\quad (\omega^2,1-\omega,-1),\quad (\omega,-2-\omega,1+2\omega)$,
- $(\omega,-2-\omega,1+\omega),\quad (\omega,-2-\omega,2+\omega),\quad (1+3\omega,-3,2+\omega)$,
- $(-1-2\omega,1-\omega,\omega^2),\quad (-1-2\omega,2-\omega,-2-\omega),\quad (1+2\omega,-2,2+\omega)$,
- $(1+2\omega,-1+\omega,1),\quad (-\omega,1+\omega,-\omega),\quad (-\omega,1,\omega^2)$,
- $(-\omega,2,-1),\quad (1+\omega,-1,1+\omega),\quad (1+\omega,2\omega,-\omega)$,
- $(1+\omega,\omega,1),\quad (-2\omega,2+\omega,-1-2\omega),\quad (-2\omega,3,-2-\omega)$,
- $(1,1+2\omega,-1-2\omega),\quad (1,1+2\omega,-\omega),\quad (1,1+2\omega,1-\omega)$,
- $(2+2\omega,-1+\omega,2+\omega),\quad (2+2\omega,3\omega,1-\omega),\quad (1-\omega,2+2\omega,-1-2\omega)$,
- $(1-\omega,2+\omega,\omega^2),\quad (2+\omega,1+3\omega,1-\omega),\quad (2+\omega,1+2\omega,1)$,
- $(2,2+3\omega,-\omega),\quad (2-\omega,3+3\omega,-1-2\omega),\quad (3+\omega,2+4\omega,1-\omega)$.

<details>
<summary>Show 53 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 281<sub>(1,4,17)</sub> | (213,120) |
| 335<sub>(1,8,13)</sub> | (132,000) |
| 383<sub>(1,12,19)</sub> | (312,120) |
| 390<sub>(1,13,18)</sub> | (231,210) |
| 404<sub>(1,15,19)</sub> | (321,210) |
| 450<sub>(2,4,15)</sub> | (123,110) |
| 453<sub>(2,4,18)</sub> | (213,200) |
| 507<sub>(2,8,14)</sub> | (132,110) |
| 552<sub>(2,12,17)</sub> | (312,200) |
| 560<sub>(2,13,17)</sub> | (321,020) |
| 569<sub>(2,14,19)</sub> | (231,020) |
| 601<sub>(3,4,13)</sub> | (123,220) |
| 607<sub>(3,4,19)</sub> | (213,010) |
| 661<sub>(3,8,15)</sub> | (132,220) |
| 706<sub>(3,12,18)</sub> | (312,010) |
| 721<sub>(3,14,18)</sub> | (321,100) |
| 726<sub>(3,15,17)</sub> | (231,100) |
| 758<sub>(4,5,18)</sub> | (312,110) |
| 774<sub>(4,6,19)</sub> | (312,220) |
| 786<sub>(4,7,17)</sub> | (312,000) |
| 807<sub>(4,9,13)</sub> | (132,010) |
| 819<sub>(4,10,14)</sub> | (132,120) |
| 830<sub>(4,11,15)</sub> | (132,200) |
| 916<sub>(5,8,14)</sub> | (123,020) |
| 921<sub>(5,8,19)</sub> | (213,110) |
| 957<sub>(5,12,13)</sub> | (132,020) |
| 969<sub>(5,13,17)</sub> | (231,200) |
| 983<sub>(5,15,18)</sub> | (321,200) |
| 1022<sub>(6,8,15)</sub> | (123,100) |
| 1024<sub>(6,8,17)</sub> | (213,220) |
| 1063<sub>(6,12,14)</sub> | (132,100) |
| 1076<sub>(6,13,19)</sub> | (321,010) |
| 1082<sub>(6,14,18)</sub> | (231,010) |
| 1111<sub>(7,8,13)</sub> | (123,210) |
| 1116<sub>(7,8,18)</sub> | (213,000) |
| 1155<sub>(7,12,15)</sub> | (132,210) |
| 1172<sub>(7,14,17)</sub> | (321,120) |
| 1180<sub>(7,15,19)</sub> | (231,120) |
| 1205<sub>(8,9,17)</sub> | (312,100) |
| 1217<sub>(8,10,18)</sub> | (312,210) |
| 1228<sub>(8,11,19)</sub> | (312,020) |
| 1298<sub>(9,12,14)</sub> | (123,010) |
| 1302<sub>(9,12,18)</sub> | (213,100) |
| 1311<sub>(9,13,19)</sub> | (231,220) |
| 1322<sub>(9,15,17)</sub> | (321,220) |
| 1354<sub>(10,12,15)</sub> | (123,120) |
| 1358<sub>(10,12,19)</sub> | (213,210) |
| 1365<sub>(10,13,18)</sub> | (321,000) |
| 1371<sub>(10,14,17)</sub> | (231,000) |
| 1397<sub>(11,12,13)</sub> | (123,200) |
| 1401<sub>(11,12,17)</sub> | (213,020) |
| 1418<sub>(11,14,19)</sub> | (321,110) |
| 1423<sub>(11,15,18)</sub> | (231,110) |

</details>

### Group 22

**Representative** $279_{(1,4,15)}$

The admissible coefficient vectors are

- $(-3-2\omega,-2-4\omega,2+\omega),\quad (-2,-3-3\omega,2+\omega),\quad (-2,-2-\omega,1-\omega)$,
- $(-1+2\omega,-3,1-\omega),\quad (-2-\omega,-2-3\omega,2+\omega),\quad (-2-\omega,-1-2\omega,1)$,
- $(-1+\omega,-2,1-\omega),\quad (-1+\omega,-2-\omega,1),\quad (-2-2\omega,-1-3\omega,1+\omega)$,
- $(-1,-2-2\omega,1+\omega),\quad (-1,-1,-\omega),\quad (-1,\omega^2,1)$,
- $(2\omega,-2+\omega,-\omega),\quad (-2-3\omega,-3\omega,1+2\omega),\quad (\omega^2,-1-2\omega,1+2\omega)$,
- $(\omega^2,-1-2\omega,1+\omega),\quad (\omega^2,-1-2\omega,2+\omega),\quad (\omega,-1+\omega,-1-2\omega)$,
- $(\omega,-1+\omega,-\omega),\quad (\omega,-1+\omega,1-\omega),\quad (1+3\omega,-2+2\omega,-1-2\omega)$,
- $(-1-2\omega,-2\omega,1+2\omega),\quad (-1-2\omega,1-\omega,\omega),\quad (1+2\omega,-1+2\omega,-1-2\omega)$,
- $(1+2\omega,-1+\omega,\omega^2),\quad (-\omega,-\omega,1+\omega),\quad (-\omega,1,\omega)$,
- $(-\omega,2,-1),\quad (1+\omega,2\omega,-\omega),\quad (1+\omega,\omega,\omega^2)$,
- $(1+\omega,1+\omega,-1),\quad (-2\omega,1-\omega,1+2\omega),\quad (-2\omega,3,-1+\omega)$,
- $(1,2+\omega,-2-\omega),\quad (1,2+\omega,-1+\omega),\quad (1,2+\omega,-1)$,
- $(2+2\omega,3\omega,-1-2\omega),\quad (2+2\omega,1+2\omega,-2-\omega),\quad (1-\omega,2+\omega,\omega)$,
- $(1-\omega,3+\omega,-1+\omega),\quad (2+\omega,1+2\omega,\omega^2),\quad (2+\omega,2+2\omega,-2-\omega)$,
- $(2,3+2\omega,-1),\quad (2-\omega,4+2\omega,-1+\omega),\quad (3+\omega,3+3\omega,-2-\omega)$.

<details>
<summary>Show 53 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 282<sub>(1,4,18)</sub> | (213,120) |
| 341<sub>(1,8,19)</sub> | (312,120) |
| 377<sub>(1,12,13)</sub> | (132,000) |
| 389<sub>(1,13,17)</sub> | (231,210) |
| 398<sub>(1,14,19)</sub> | (321,210) |
| 448<sub>(2,4,13)</sub> | (123,110) |
| 454<sub>(2,4,19)</sub> | (213,200) |
| 510<sub>(2,8,17)</sub> | (312,200) |
| 549<sub>(2,12,14)</sub> | (132,110) |
| 568<sub>(2,14,18)</sub> | (231,020) |
| 573<sub>(2,15,17)</sub> | (321,020) |
| 602<sub>(3,4,14)</sub> | (123,220) |
| 605<sub>(3,4,17)</sub> | (213,010) |
| 664<sub>(3,8,18)</sub> | (312,010) |
| 703<sub>(3,12,15)</sub> | (132,220) |
| 714<sub>(3,13,18)</sub> | (321,100) |
| 728<sub>(3,15,19)</sub> | (231,100) |
| 753<sub>(4,5,13)</sub> | (132,020) |
| 769<sub>(4,6,14)</sub> | (132,100) |
| 784<sub>(4,7,15)</sub> | (132,210) |
| 811<sub>(4,9,17)</sub> | (312,100) |
| 823<sub>(4,10,18)</sub> | (312,210) |
| 834<sub>(4,11,19)</sub> | (312,020) |
| 917<sub>(5,8,15)</sub> | (123,020) |
| 919<sub>(5,8,17)</sub> | (213,110) |
| 962<sub>(5,12,18)</sub> | (312,110) |
| 971<sub>(5,13,19)</sub> | (231,200) |
| 977<sub>(5,14,18)</sub> | (321,200) |
| 1020<sub>(6,8,13)</sub> | (123,100) |
| 1025<sub>(6,8,18)</sub> | (213,220) |
| 1068<sub>(6,12,19)</sub> | (312,220) |
| 1081<sub>(6,14,17)</sub> | (231,010) |
| 1089<sub>(6,15,19)</sub> | (321,010) |
| 1112<sub>(7,8,14)</sub> | (123,210) |
| 1117<sub>(7,8,19)</sub> | (213,000) |
| 1157<sub>(7,12,17)</sub> | (312,000) |
| 1165<sub>(7,13,17)</sub> | (321,120) |
| 1179<sub>(7,15,18)</sub> | (231,120) |
| 1201<sub>(8,9,13)</sub> | (132,010) |
| 1213<sub>(8,10,14)</sub> | (132,120) |
| 1224<sub>(8,11,15)</sub> | (132,200) |
| 1299<sub>(9,12,15)</sub> | (123,010) |
| 1303<sub>(9,12,19)</sub> | (213,100) |
| 1310<sub>(9,13,18)</sub> | (231,220) |
| 1316<sub>(9,14,17)</sub> | (321,220) |
| 1352<sub>(10,12,13)</sub> | (123,120) |
| 1356<sub>(10,12,17)</sub> | (213,210) |
| 1373<sub>(10,14,19)</sub> | (231,000) |
| 1378<sub>(10,15,18)</sub> | (321,000) |
| 1398<sub>(11,12,14)</sub> | (123,200) |
| 1402<sub>(11,12,18)</sub> | (213,020) |
| 1411<sub>(11,13,19)</sub> | (321,110) |
| 1422<sub>(11,15,17)</sub> | (231,110) |

</details>

### Group 23

**Representative** $280_{(1,4,16)}$

The admissible coefficient vectors are

- $(\omega^2,-1-2\omega,1+2\omega),\quad (\omega^2,-1-2\omega,1+\omega),\quad (\omega^2,-1-2\omega,2+\omega)$,
- $(\omega^2,-\omega,\omega^2),\quad (\omega^2,-\omega,\omega),\quad (\omega^2,-\omega,1)$,
- $(\omega^2,1-\omega,-2-\omega),\quad (\omega^2,1-\omega,-1+\omega),\quad (\omega^2,1-\omega,-1)$,
- $(\omega,-2-\omega,1+2\omega),\quad (\omega,-2-\omega,1+\omega),\quad (\omega,-2-\omega,2+\omega)$,
- $(\omega,-1+\omega,-1-2\omega),\quad (\omega,-1+\omega,-\omega),\quad (\omega,-1+\omega,1-\omega)$,
- $(\omega,-1,\omega^2),\quad (\omega,-1,\omega),\quad (\omega,-1,1)$,
- $(1,1+2\omega,-1-2\omega),\quad (1,1+2\omega,-\omega),\quad (1,1+2\omega,1-\omega)$,
- $(1,1+\omega,\omega^2),\quad (1,1+\omega,\omega),\quad (1,1+\omega,1)$,
- $(1,2+\omega,-2-\omega),\quad (1,2+\omega,-1+\omega),\quad (1,2+\omega,-1)$.

<details>
<summary>Show 53 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 284<sub>(1,4,20)</sub> | (213,120) |
| 388<sub>(1,13,16)</sub> | (132,000) |
| 393<sub>(1,13,21)</sub> | (231,210) |
| 419<sub>(1,19,20)</sub> | (312,120) |
| 420<sub>(1,19,21)</sub> | (321,210) |
| 451<sub>(2,4,16)</sub> | (123,110) |
| 455<sub>(2,4,20)</sub> | (213,200) |
| 566<sub>(2,14,16)</sub> | (132,110) |
| 571<sub>(2,14,21)</sub> | (231,020) |
| 585<sub>(2,17,20)</sub> | (312,200) |
| 586<sub>(2,17,21)</sub> | (321,020) |
| 604<sub>(3,4,16)</sub> | (123,220) |
| 608<sub>(3,4,20)</sub> | (213,010) |
| 725<sub>(3,15,16)</sub> | (132,220) |
| 730<sub>(3,15,21)</sub> | (231,100) |
| 741<sub>(3,18,20)</sub> | (312,010) |
| 742<sub>(3,18,21)</sub> | (321,100) |
| 918<sub>(5,8,16)</sub> | (123,020) |
| 922<sub>(5,8,20)</sub> | (213,110) |
| 968<sub>(5,13,16)</sub> | (132,020) |
| 973<sub>(5,13,21)</sub> | (231,200) |
| 997<sub>(5,18,20)</sub> | (312,110) |
| 998<sub>(5,18,21)</sub> | (321,200) |
| 1023<sub>(6,8,16)</sub> | (123,100) |
| 1027<sub>(6,8,20)</sub> | (213,220) |
| 1080<sub>(6,14,16)</sub> | (132,100) |
| 1085<sub>(6,14,21)</sub> | (231,010) |
| 1104<sub>(6,19,20)</sub> | (312,220) |
| 1105<sub>(6,19,21)</sub> | (321,010) |
| 1114<sub>(7,8,16)</sub> | (123,210) |
| 1118<sub>(7,8,20)</sub> | (213,000) |
| 1177<sub>(7,15,16)</sub> | (132,210) |
| 1182<sub>(7,15,21)</sub> | (231,120) |
| 1190<sub>(7,17,20)</sub> | (312,000) |
| 1191<sub>(7,17,21)</sub> | (321,120) |
| 1300<sub>(9,12,16)</sub> | (123,010) |
| 1304<sub>(9,12,20)</sub> | (213,100) |
| 1308<sub>(9,13,16)</sub> | (132,010) |
| 1313<sub>(9,13,21)</sub> | (231,220) |
| 1334<sub>(9,17,20)</sub> | (312,100) |
| 1335<sub>(9,17,21)</sub> | (321,220) |
| 1355<sub>(10,12,16)</sub> | (123,120) |
| 1359<sub>(10,12,20)</sub> | (213,210) |
| 1370<sub>(10,14,16)</sub> | (132,120) |
| 1375<sub>(10,14,21)</sub> | (231,000) |
| 1392<sub>(10,18,20)</sub> | (312,210) |
| 1393<sub>(10,18,21)</sub> | (321,000) |
| 1400<sub>(11,12,16)</sub> | (123,200) |
| 1404<sub>(11,12,20)</sub> | (213,020) |
| 1421<sub>(11,15,16)</sub> | (132,200) |
| 1426<sub>(11,15,21)</sub> | (231,110) |
| 1439<sub>(11,19,20)</sub> | (312,020) |
| 1440<sub>(11,19,21)</sub> | (321,110) |

</details>

### Group 24

**Representative** $319_{(1,7,10)}$

The admissible coefficient vectors are

- $(-2/3-1/3\omega,-2/3-1/3\omega,1/3+2/3\omega),\quad (-2/3-1/3\omega,1/3+2/3\omega,-2/3-1/3\omega),\quad (-2/3-1/3\omega,1/3-1/3\omega,1/3-1/3\omega)$,
- $(-1/3+1/3\omega,-1/3+1/3\omega,-1/3+1/3\omega),\quad (-1/3+1/3\omega,-1/3-2/3\omega,2/3+1/3\omega),\quad (-1/3+1/3\omega,2/3+1/3\omega,-1/3-2/3\omega)$,
- $(-2/3-2/3\omega,-1/3,1/3+1/3\omega),\quad (-2/3-2/3\omega,-1/3\omega,-1/3\omega),\quad (-2/3-2/3\omega,1/3+1/3\omega,-1/3)$,
- $(-1/3,-2/3-2/3\omega,1/3+1/3\omega),\quad (-1/3,-1/3,2/3\omega),\quad (-1/3,2/3\omega,-1/3)$,
- $(-1/3,-1/3\omega,2/3),\quad (-1/3,1/3+1/3\omega,-2/3-2/3\omega),\quad (-1/3,2/3,-1/3\omega)$,
- $(2/3\omega,-1/3,-1/3),\quad (2/3\omega,-1/3\omega,1/3+1/3\omega),\quad (2/3\omega,1/3+1/3\omega,-1/3\omega)$,
- $(-1/3-1/3\omega,-1/3-1/3\omega,1/3),\quad (-1/3-1/3\omega,1/3\omega,1/3\omega),\quad (-1/3-1/3\omega,1/3,-1/3-1/3\omega)$,
- $(1/3\omega,-1/3-1/3\omega,1/3\omega),\quad (1/3\omega,1/3\omega,-1/3-1/3\omega),\quad (1/3\omega,1/3,1/3)$,
- $(-1/3-2/3\omega,-1/3+1/3\omega,2/3+1/3\omega),\quad (-1/3-2/3\omega,-1/3-2/3\omega,-1/3-2/3\omega),\quad (-1/3-2/3\omega,2/3+1/3\omega,-1/3+1/3\omega)$,
- $(1/3+2/3\omega,-2/3-1/3\omega,-2/3-1/3\omega),\quad (1/3+2/3\omega,1/3+2/3\omega,1/3-1/3\omega),\quad (1/3+2/3\omega,1/3-1/3\omega,1/3+2/3\omega)$,
- $(-1/3\omega,-2/3-2/3\omega,-1/3\omega),\quad (-1/3\omega,-1/3,2/3),\quad (-1/3\omega,2/3\omega,1/3+1/3\omega)$,
- $(-1/3\omega,-1/3\omega,-2/3-2/3\omega),\quad (-1/3\omega,1/3+1/3\omega,2/3\omega),\quad (-1/3\omega,2/3,-1/3)$,
- $(1/3+1/3\omega,-2/3-2/3\omega,-1/3),\quad (1/3+1/3\omega,-1/3,-2/3-2/3\omega),\quad (1/3+1/3\omega,2/3\omega,-1/3\omega)$,
- $(1/3+1/3\omega,-1/3\omega,2/3\omega),\quad (1/3+1/3\omega,1/3+1/3\omega,2/3),\quad (1/3+1/3\omega,2/3,1/3+1/3\omega)$,
- $(1/3,-1/3-1/3\omega,-1/3-1/3\omega),\quad (1/3,1/3\omega,1/3),\quad (1/3,1/3,1/3\omega)$,
- $(1/3-1/3\omega,-2/3-1/3\omega,1/3-1/3\omega),\quad (1/3-1/3\omega,1/3+2/3\omega,1/3+2/3\omega),\quad (1/3-1/3\omega,1/3-1/3\omega,-2/3-1/3\omega)$,
- $(2/3+1/3\omega,-1/3+1/3\omega,-1/3-2/3\omega),\quad (2/3+1/3\omega,-1/3-2/3\omega,-1/3+1/3\omega),\quad (2/3+1/3\omega,2/3+1/3\omega,2/3+1/3\omega)$,
- $(2/3,-1/3,-1/3\omega),\quad (2/3,-1/3\omega,-1/3),\quad (2/3,1/3+1/3\omega,1/3+1/3\omega)$.

| Member | $\tau$ |
|:---|:---:|
| 462<sub>(2,5,11)</sub> | (123,200) |
| 628<sub>(3,6,9)</sub> | (123,100) |

### Group 25

**Representative** $321_{(1,7,12)}$

The admissible coefficient vectors are

- $(-1-1/2\omega,-1/2\omega,1/2-1/2\omega),\quad (-1/2+1/2\omega,1/2+1/2\omega,-1/2-\omega),\quad (-5/6-2/3\omega,-1/6-1/3\omega,-1/2\omega)$,
- $(-2/3-1/3\omega,-1/3-2/3\omega,1),\quad (-1/2,-1/2-\omega,1+1/2\omega),\quad (-1/2,1/2+\omega,-1-1/2\omega)$,
- $(-1/2,1/2,-1/2\omega),\quad (-1/3+1/3\omega,1/3+2/3\omega,\omega^2),\quad (-1/6+2/3\omega,1/6+1/3\omega,-1/2\omega)$,
- $(-2/3-5/6\omega,-1/3-1/6\omega,1/2+1/2\omega),\quad (-1/2-1/2\omega,-1/2-1/2\omega,-1/2-\omega),\quad (-1/2-1/2\omega,-1/2-1/2\omega,1/2+\omega)$,
- $(-1/2-1/2\omega,-1/2-1/2\omega,1/2),\quad (-1/2-1/2\omega,-1/2-1/2\omega,3/2),\quad (-1/2-1/2\omega,1/2+1/2\omega,-1/2)$,
- $(-1/3-1/6\omega,-2/3-5/6\omega,1/2+1/2\omega),\quad (-1/3-1/6\omega,1/3+1/6\omega,-1/2-1/2\omega),\quad (-1/6+1/6\omega,1/6+5/6\omega,-1/2)$,
- $(-1/6+1/6\omega,1/6-1/6\omega,1/2),\quad (1/2\omega,1/2\omega,-3/2-3/2\omega),\quad (1/2\omega,1/2\omega,-1/2+1/2\omega)$,
- $(1/2\omega,1/2\omega,-1/2-1/2\omega),\quad (1/2\omega,1/2\omega,1/2-1/2\omega),\quad (1/2\omega,-1/2\omega,1/2+1/2\omega)$,
- $(1/6+5/6\omega,-1/6+1/6\omega,-1/2),\quad (-1/2-\omega,-1/2,1+1/2\omega),\quad (-1/3-2/3\omega,-2/3-1/3\omega,1)$,
- $(-1/6-1/3\omega,-5/6-2/3\omega,-1/2\omega),\quad (-1/6-1/3\omega,1/6+1/3\omega,1/2\omega),\quad (1/6+1/3\omega,-1/6+2/3\omega,-1/2\omega)$,
- $(1/6+1/3\omega,-1/6-1/3\omega,1/2\omega),\quad (1/3+2/3\omega,-1/3+1/3\omega,\omega^2),\quad (1/2+\omega,-1/2,-1-1/2\omega)$,
- $(-1/2\omega,-1-1/2\omega,1/2-1/2\omega),\quad (-1/2\omega,1/2\omega,1/2+1/2\omega),\quad (-1/2\omega,1+1/2\omega,-1/2+1/2\omega)$,
- $(1/6-1/6\omega,-1/6+1/6\omega,1/2),\quad (1/6-1/6\omega,5/6+1/6\omega,-1/2),\quad (1/3+1/6\omega,-1/3-1/6\omega,-1/2-1/2\omega)$,
- $(1/3+1/6\omega,2/3-1/6\omega,1/2+1/2\omega),\quad (1/2+1/2\omega,-1/2+1/2\omega,-1/2-\omega),\quad (1/2+1/2\omega,-1/2-1/2\omega,-1/2)$,
- $(1/2+1/2\omega,1/2-1/2\omega,1/2+\omega),\quad (1/3-1/3\omega,2/3+1/3\omega,\omega),\quad (1/2,-1/2,-1/2\omega)$,
- $(1/2,1/2,-1-1/2\omega),\quad (1/2,1/2,3/2\omega),\quad (1/2,1/2,1/2\omega)$,
- $(1/2,1/2,1+1/2\omega),\quad (2/3+1/3\omega,1/3-1/3\omega,\omega),\quad (1/2-1/2\omega,1/2+1/2\omega,1/2+\omega)$,
- $(2/3-1/6\omega,1/3+1/6\omega,1/2+1/2\omega),\quad (5/6+1/6\omega,1/6-1/6\omega,-1/2),\quad (1+1/2\omega,-1/2\omega,-1/2+1/2\omega)$.

| Member | $\tau$ |
|:---|:---:|
| 323<sub>(1,7,14)</sub> | (132,210) |
| 327<sub>(1,7,18)</sub> | (312,120) |
| 332<sub>(1,8,10)</sub> | (123,120) |
| 360<sub>(1,10,15)</sub> | (132,000) |
| 362<sub>(1,10,17)</sub> | (312,210) |
| 463<sub>(2,5,12)</sub> | (123,110) |
| 466<sub>(2,5,15)</sub> | (132,020) |
| 470<sub>(2,5,19)</sub> | (312,200) |
| 504<sub>(2,8,11)</sub> | (123,200) |
| 539<sub>(2,11,13)</sub> | (132,110) |
| 544<sub>(2,11,18)</sub> | (312,020) |
| 631<sub>(3,6,12)</sub> | (123,220) |
| 632<sub>(3,6,13)</sub> | (132,100) |
| 636<sub>(3,6,17)</sub> | (312,010) |
| 655<sub>(3,8,9)</sub> | (123,010) |
| 672<sub>(3,9,14)</sub> | (132,220) |
| 677<sub>(3,9,19)</sub> | (312,100) |
| 751<sub>(4,5,11)</sub> | (123,020) |
| 764<sub>(4,6,9)</sub> | (123,100) |
| 779<sub>(4,7,10)</sub> | (123,210) |
| 949<sub>(5,11,14)</sub> | (132,200) |
| 952<sub>(5,11,17)</sub> | (312,110) |
| 1034<sub>(6,9,15)</sub> | (132,010) |
| 1037<sub>(6,9,18)</sub> | (312,220) |
| 1134<sub>(7,10,13)</sub> | (132,120) |
| 1140<sub>(7,10,19)</sub> | (312,000) |

### Group 26

**Representative** $325_{(1,7,16)}$

The admissible coefficient vectors are

- $(\omega^2,-2-\omega,1-\omega),\quad (\omega^2,-2-2\omega,1),\quad (\omega^2,-5/3-4/3\omega,2/3-2/3\omega)$,
- $(\omega^2,-4/3-2/3\omega,4/3-1/3\omega),\quad (\omega^2,-1,1),\quad (\omega^2,-4/3-5/3\omega,4/3+2/3\omega)$,
- $(\omega^2,\omega^2,-\omega),\quad (\omega^2,\omega^2,1+\omega),\quad (\omega^2,\omega^2,1)$,
- $(\omega^2,\omega^2,2),\quad (\omega^2,-2/3-1/3\omega,2/3+1/3\omega),\quad (\omega^2,-1-2\omega,2+\omega)$,
- $(\omega^2,-2/3-4/3\omega,5/3+1/3\omega),\quad (\omega^2,-1/3-2/3\omega,1/3-1/3\omega),\quad (\omega^2,-\omega,1)$,
- $(\omega,-1+\omega,-1-2\omega),\quad (\omega,-1,\omega^2),\quad (\omega,-2/3+2/3\omega,-4/3-5/3\omega)$,
- $(\omega,-1/3+4/3\omega,-2/3-4/3\omega),\quad (\omega,2\omega,\omega^2),\quad (\omega,-1/3+1/3\omega,-2/3-1/3\omega)$,
- $(\omega,\omega,-2-2\omega),\quad (\omega,\omega,-1),\quad (\omega,\omega,\omega^2)$,
- $(\omega,\omega,-\omega),\quad (\omega,1/3+5/3\omega,-4/3-2/3\omega),\quad (\omega,1/3+2/3\omega,-1/3-2/3\omega)$,
- $(\omega,2/3+4/3\omega,-5/3-4/3\omega),\quad (\omega,1+2\omega,-2-\omega),\quad (\omega,1+\omega,\omega^2)$,
- $(1,-\omega,\omega),\quad (1,1/3-1/3\omega,-1/3+1/3\omega),\quad (1,2/3+1/3\omega,1/3+2/3\omega)$,
- $(1,1+\omega,\omega),\quad (1,2/3-2/3\omega,1/3+5/3\omega),\quad (1,1,-1)$,
- $(1,1,2\omega),\quad (1,1,\omega),\quad (1,1,1+\omega)$,
- $(1,4/3+2/3\omega,-1/3+4/3\omega),\quad (1,1-\omega,1+2\omega),\quad (1,4/3-1/3\omega,2/3+4/3\omega)$,
- $(1,5/3+1/3\omega,-2/3+2/3\omega),\quad (1,2+\omega,-1+\omega),\quad (1,2,\omega)$.

| Member | $\tau$ |
|:---|:---:|
| 329<sub>(1,7,20)</sub> | (213,000) |
| 330<sub>(1,7,21)</sub> | (231,210) |
| 361<sub>(1,10,16)</sub> | (123,120) |
| 365<sub>(1,10,20)</sub> | (213,120) |
| 366<sub>(1,10,21)</sub> | (231,000) |
| 467<sub>(2,5,16)</sub> | (123,110) |
| 471<sub>(2,5,20)</sub> | (213,110) |
| 472<sub>(2,5,21)</sub> | (231,020) |
| 542<sub>(2,11,16)</sub> | (123,200) |
| 546<sub>(2,11,20)</sub> | (213,200) |
| 547<sub>(2,11,21)</sub> | (231,110) |
| 635<sub>(3,6,16)</sub> | (123,220) |
| 639<sub>(3,6,20)</sub> | (213,220) |
| 640<sub>(3,6,21)</sub> | (231,100) |
| 674<sub>(3,9,16)</sub> | (123,010) |
| 678<sub>(3,9,20)</sub> | (213,010) |
| 679<sub>(3,9,21)</sub> | (231,220) |
| 951<sub>(5,11,16)</sub> | (123,020) |
| 955<sub>(5,11,20)</sub> | (213,020) |
| 956<sub>(5,11,21)</sub> | (231,200) |
| 1035<sub>(6,9,16)</sub> | (123,100) |
| 1039<sub>(6,9,20)</sub> | (213,100) |
| 1040<sub>(6,9,21)</sub> | (231,010) |
| 1137<sub>(7,10,16)</sub> | (123,210) |
| 1141<sub>(7,10,20)</sub> | (213,210) |
| 1142<sub>(7,10,21)</sub> | (231,120) |

### Group 27

**Representative** $334_{(1,8,12)}$

The admissible coefficient vectors are

- $(-1,1+\omega,-3-3\omega),\quad (-1,1+\omega,-2-\omega),\quad (-1,1+\omega,-2-2\omega)$,
- $(-1,1+\omega,-1-2\omega),\quad (-2/3-1/3\omega,2/3+1/3\omega,-2-2\omega),\quad (-2/3-1/3\omega,2/3+1/3\omega,-1)$,
- $(-2/3-1/3\omega,2/3+1/3\omega,\omega^2),\quad (-2/3-1/3\omega,2/3+1/3\omega,-\omega),\quad (-1/3+1/3\omega,1/3+2/3\omega,-2-2\omega)$,
- $(-1/3+1/3\omega,1/3+2/3\omega,-1),\quad (-1/3+1/3\omega,1/3+2/3\omega,\omega^2),\quad (-1/3+1/3\omega,1/3+2/3\omega,-\omega)$,
- $(-1/3-2/3\omega,-2/3-1/3\omega,-\omega),\quad (-1/3-2/3\omega,-2/3-1/3\omega,1+\omega),\quad (-1/3-2/3\omega,-2/3-1/3\omega,1)$,
- $(-1/3-2/3\omega,-2/3-1/3\omega,2),\quad (1/3+2/3\omega,-1/3-2/3\omega,-1),\quad (1/3+2/3\omega,-1/3-2/3\omega,2\omega)$,
- $(1/3+2/3\omega,-1/3-2/3\omega,\omega),\quad (1/3+2/3\omega,-1/3-2/3\omega,1+\omega),\quad (-\omega,-1,1-\omega)$,
- $(-\omega,-1,2+\omega),\quad (-\omega,-1,2),\quad (-\omega,-1,3)$,
- $(1/3-1/3\omega,-1/3+1/3\omega,-\omega),\quad (1/3-1/3\omega,-1/3+1/3\omega,1+\omega),\quad (1/3-1/3\omega,-1/3+1/3\omega,1)$,
- $(1/3-1/3\omega,-1/3+1/3\omega,2),\quad (2/3+1/3\omega,1/3-1/3\omega,-1),\quad (2/3+1/3\omega,1/3-1/3\omega,2\omega)$,
- $(2/3+1/3\omega,1/3-1/3\omega,\omega),\quad (2/3+1/3\omega,1/3-1/3\omega,1+\omega),\quad (1+\omega,-\omega,-1+\omega)$,
- $(1+\omega,-\omega,3\omega),\quad (1+\omega,-\omega,2\omega),\quad (1+\omega,-\omega,1+2\omega)$.

| Member | $\tau$ |
|:---|:---:|
| 394<sub>(1,14,15)</sub> | (132,000) |
| 412<sub>(1,17,18)</sub> | (312,120) |
| 505<sub>(2,8,12)</sub> | (123,110) |
| 558<sub>(2,13,15)</sub> | (132,110) |
| 587<sub>(2,18,19)</sub> | (312,200) |
| 658<sub>(3,8,12)</sub> | (123,220) |
| 710<sub>(3,13,14)</sub> | (132,220) |
| 737<sub>(3,17,19)</sub> | (312,010) |
| 752<sub>(4,5,12)</sub> | (123,020) |
| 767<sub>(4,6,12)</sub> | (123,100) |
| 781<sub>(4,7,12)</sub> | (123,210) |
| 791<sub>(4,8,9)</sub> | (123,010) |
| 792<sub>(4,8,10)</sub> | (123,120) |
| 793<sub>(4,8,11)</sub> | (123,200) |
| 974<sub>(5,14,15)</sub> | (132,020) |
| 993<sub>(5,17,19)</sub> | (312,110) |
| 1072<sub>(6,13,15)</sub> | (132,100) |
| 1097<sub>(6,17,18)</sub> | (312,220) |
| 1162<sub>(7,13,14)</sub> | (132,210) |
| 1192<sub>(7,18,19)</sub> | (312,000) |
| 1314<sub>(9,14,15)</sub> | (132,010) |
| 1336<sub>(9,18,19)</sub> | (312,100) |
| 1362<sub>(10,13,15)</sub> | (132,120) |
| 1388<sub>(10,17,19)</sub> | (312,210) |
| 1406<sub>(11,13,14)</sub> | (132,200) |
| 1432<sub>(11,17,18)</sub> | (312,020) |

### Group 28

**Representative** $336_{(1,8,14)}$

The admissible coefficient vectors are

- $(-5/7+3/7\omega,-4/7+1/7\omega,-4/7+1/7\omega),\quad (-6/7-2/7\omega,-9/7-3/7\omega,5/7+4/7\omega),\quad (-6/7-2/7\omega,5/7+4/7\omega,-9/7-3/7\omega)$,
- $(-4/7+1/7\omega,-6/7-2/7\omega,1/7+5/7\omega),\quad (-4/7+1/7\omega,1/7+5/7\omega,-6/7-2/7\omega),\quad (-2/7+4/7\omega,-3/7-1/7\omega,-3/7-1/7\omega)$,
- $(-5/7-4/7\omega,-4/7+1/7\omega,3/7+1/7\omega),\quad (-5/7-4/7\omega,3/7+1/7\omega,-4/7+1/7\omega),\quad (-3/7-1/7\omega,-8/7-5/7\omega,6/7+2/7\omega)$,
- $(-3/7-1/7\omega,-1/7+2/7\omega,-1/7+2/7\omega),\quad (-3/7-1/7\omega,6/7+2/7\omega,-8/7-5/7\omega),\quad (-1/7+2/7\omega,-5/7-4/7\omega,-5/7-4/7\omega)$,
- $(-1/7+2/7\omega,-5/7-4/7\omega,2/7+10/7\omega),\quad (-1/7+2/7\omega,-5/7-4/7\omega,2/7+3/7\omega),\quad (-1/7+2/7\omega,-5/7-4/7\omega,9/7+3/7\omega)$,
- $(-1/7+2/7\omega,2/7+10/7\omega,-5/7-4/7\omega),\quad (-1/7+2/7\omega,2/7+3/7\omega,-5/7-4/7\omega),\quad (-1/7+2/7\omega,9/7+3/7\omega,-5/7-4/7\omega)$,
- $(1/7+5/7\omega,-2/7-3/7\omega,5/7+4/7\omega),\quad (1/7+5/7\omega,5/7+4/7\omega,-2/7-3/7\omega),\quad (-4/7-6/7\omega,1/7-2/7\omega,1/7-2/7\omega)$,
- $(-2/7-3/7\omega,-10/7-8/7\omega,4/7-1/7\omega),\quad (-2/7-3/7\omega,-3/7+6/7\omega,4/7-1/7\omega),\quad (-2/7-3/7\omega,-3/7-1/7\omega,4/7-1/7\omega)$,
- $(-2/7-3/7\omega,4/7-1/7\omega,-10/7-8/7\omega),\quad (-2/7-3/7\omega,4/7-1/7\omega,-3/7+6/7\omega),\quad (-2/7-3/7\omega,4/7-1/7\omega,-3/7-1/7\omega)$,
- $(-2/7-3/7\omega,4/7-1/7\omega,4/7-1/7\omega),\quad (2/7+3/7\omega,-4/7-6/7\omega,3/7+8/7\omega),\quad (2/7+3/7\omega,3/7+8/7\omega,-4/7-6/7\omega)$,
- $(2/7+3/7\omega,3/7+1/7\omega,3/7+1/7\omega),\quad (-3/7-8/7\omega,-1/7-5/7\omega,-1/7-5/7\omega),\quad (4/7+6/7\omega,-1/7-5/7\omega,6/7+9/7\omega)$,
- $(4/7+6/7\omega,6/7+9/7\omega,-1/7-5/7\omega),\quad (-1/7-5/7\omega,-5/7-4/7\omega,2/7-4/7\omega),\quad (-1/7-5/7\omega,2/7-4/7\omega,-5/7-4/7\omega)$,
- $(1/7-2/7\omega,-2/7+4/7\omega,5/7-3/7\omega),\quad (1/7-2/7\omega,-2/7-3/7\omega,-2/7-3/7\omega),\quad (1/7-2/7\omega,5/7-3/7\omega,-2/7+4/7\omega)$,
- $(3/7+1/7\omega,-6/7-9/7\omega,1/7+5/7\omega),\quad (3/7+1/7\omega,1/7+5/7\omega,-6/7-9/7\omega),\quad (3/7+1/7\omega,1/7+5/7\omega,1/7+5/7\omega)$,
- $(3/7+1/7\omega,1/7+5/7\omega,1/7-2/7\omega),\quad (3/7+1/7\omega,1/7+5/7\omega,8/7-2/7\omega),\quad (3/7+1/7\omega,1/7-2/7\omega,1/7+5/7\omega)$,
- $(3/7+1/7\omega,8/7-2/7\omega,1/7+5/7\omega),\quad (5/7+4/7\omega,4/7+6/7\omega,4/7-1/7\omega),\quad (5/7+4/7\omega,4/7-1/7\omega,4/7+6/7\omega)$,
- $(2/7-4/7\omega,-4/7+1/7\omega,3/7-6/7\omega),\quad (2/7-4/7\omega,3/7-6/7\omega,-4/7+1/7\omega),\quad (4/7-1/7\omega,-1/7+2/7\omega,-1/7-5/7\omega)$,
- $(4/7-1/7\omega,-1/7-5/7\omega,-1/7+2/7\omega),\quad (6/7+2/7\omega,2/7+3/7\omega,2/7+3/7\omega),\quad (8/7+5/7\omega,5/7+4/7\omega,5/7+4/7\omega)$.

| Member | $\tau$ |
|:---|:---:|
| 381<sub>(1,12,17)</sub> | (213,120) |
| 403<sub>(1,15,18)</sub> | (231,210) |
| 508<sub>(2,8,15)</sub> | (123,110) |
| 553<sub>(2,12,18)</sub> | (213,200) |
| 562<sub>(2,13,19)</sub> | (231,020) |
| 659<sub>(3,8,13)</sub> | (123,220) |
| 707<sub>(3,12,19)</sub> | (213,010) |
| 720<sub>(3,14,17)</sub> | (231,100) |
| 759<sub>(4,5,19)</sub> | (213,110) |
| 772<sub>(4,6,17)</sub> | (213,220) |
| 787<sub>(4,7,18)</sub> | (213,000) |
| 808<sub>(4,9,14)</sub> | (123,010) |
| 820<sub>(4,10,15)</sub> | (123,120) |
| 828<sub>(4,11,13)</sub> | (123,200) |
| 958<sub>(5,12,14)</sub> | (123,020) |
| 982<sub>(5,15,17)</sub> | (231,200) |
| 1064<sub>(6,12,15)</sub> | (123,100) |
| 1075<sub>(6,13,18)</sub> | (231,010) |
| 1153<sub>(7,12,13)</sub> | (123,210) |
| 1174<sub>(7,14,19)</sub> | (231,120) |
| 1206<sub>(8,9,18)</sub> | (213,100) |
| 1218<sub>(8,10,19)</sub> | (213,210) |
| 1226<sub>(8,11,17)</sub> | (213,020) |
| 1324<sub>(9,15,19)</sub> | (231,220) |
| 1364<sub>(10,13,17)</sub> | (231,000) |
| 1417<sub>(11,14,18)</sub> | (231,110) |

### Group 29

**Representative** $337_{(1,8,15)}$

The admissible coefficient vectors are

- $(-3/2-1/2\omega,-3/2,1/2-1/2\omega),\quad (-1+1/2\omega,-1/2+1/2\omega,-3/2\omega),\quad (-1,-1,-\omega)$,
- $(-1-1/2\omega,-3/2-1/2\omega,1+1/2\omega),\quad (-1-1/2\omega,-1/2+1/2\omega,-1/2\omega),\quad (-1/2+1/2\omega,-1/2,1/2-1/2\omega)$,
- $(-1/2+1/2\omega,1/2+\omega,-1/2-3/2\omega),\quad (\omega^2,-2-\omega,2+\omega),\quad (-1/2,-1-1/2\omega,-1/2-\omega)$,
- $(-1/2,-1-1/2\omega,1/2+\omega),\quad (-1/2,-1-1/2\omega,1/2),\quad (-1/2,-1-1/2\omega,3/2)$,
- $(-1/2,3/2\omega,-1/2-\omega),\quad (-1/2,1/2\omega,-1/2-\omega),\quad (-1/2,1+1/2\omega,-1/2-\omega)$,
- $(\omega,1+2\omega,-1-2\omega),\quad (-1/2-1/2\omega,-3/2-\omega,3/2+1/2\omega),\quad (-1/2-1/2\omega,-1/2,1/2+1/2\omega)$,
- $(-1/2-1/2\omega,1/2,-1/2-1/2\omega),\quad (1/2\omega,-1/2-1/2\omega,1/2\omega),\quad (1/2\omega,1/2+3/2\omega,-1-3/2\omega)$,
- $(1/2\omega,1/2+1/2\omega,-1/2\omega),\quad (-1/2-\omega,-1-1/2\omega,3/2+\omega),\quad (-1/2-\omega,-1/2\omega,1/2+\omega)$,
- $(1/2+\omega,1+3/2\omega,-1/2-\omega),\quad (1/2+\omega,1+1/2\omega,-1/2),\quad (-1/2-3/2\omega,-1/2-\omega,3/2+3/2\omega)$,
- $(-1/2\omega,-3/2-3/2\omega,1+1/2\omega),\quad (-1/2\omega,-1/2+1/2\omega,1+1/2\omega),\quad (-1/2\omega,-1/2-1/2\omega,1+1/2\omega)$,
- $(-1/2\omega,1/2-1/2\omega,-1-1/2\omega),\quad (-1/2\omega,1/2-1/2\omega,3/2\omega),\quad (-1/2\omega,1/2-1/2\omega,1/2\omega)$,
- $(-1/2\omega,1/2-1/2\omega,1+1/2\omega),\quad (1/2+1/2\omega,-1/2-\omega,-1/2+1/2\omega),\quad (1/2+1/2\omega,1/2+\omega,-3/2-3/2\omega)$,
- $(1/2+1/2\omega,1/2+\omega,-1/2+1/2\omega),\quad (1/2+1/2\omega,1/2+\omega,-1/2-1/2\omega),\quad (1/2+1/2\omega,1/2+\omega,1/2-1/2\omega)$,
- $(1/2+1/2\omega,1/2,-1/2+1/2\omega),\quad (1/2+1/2\omega,3/2,-1/2+1/2\omega),\quad (1+3/2\omega,3/2+3/2\omega,-1-1/2\omega)$,
- $(-\omega,-\omega,1+\omega),\quad (1/2,1/2\omega,1/2),\quad (1/2,-1/2\omega,-1/2)$,
- $(1/2,1-1/2\omega,-1/2+\omega),\quad (1+\omega,1+\omega,-1),\quad (1/2-1/2\omega,-1/2-\omega,1/2+1/2\omega)$,
- $(1/2-1/2\omega,1/2-\omega,-1/2+1/2\omega),\quad (1+1/2\omega,1/2+1/2\omega,-1-1/2\omega),\quad (1+1/2\omega,1/2-1/2\omega,-1+1/2\omega)$,
- $(1/2-\omega,-3/2\omega,1/2+\omega),\quad (1,1-\omega,-1+\omega),\quad (3/2+\omega,1+1/2\omega,-3/2)$.

<details>
<summary>Show 53 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 339<sub>(1,8,17)</sub> | (312,120) |
| 378<sub>(1,12,14)</sub> | (132,000) |
| 382<sub>(1,12,18)</sub> | (213,120) |
| 397<sub>(1,14,18)</sub> | (321,210) |
| 402<sub>(1,15,17)</sub> | (231,210) |
| 506<sub>(2,8,13)</sub> | (123,110) |
| 511<sub>(2,8,18)</sub> | (312,200) |
| 550<sub>(2,12,15)</sub> | (132,110) |
| 554<sub>(2,12,19)</sub> | (213,200) |
| 561<sub>(2,13,18)</sub> | (231,020) |
| 575<sub>(2,15,19)</sub> | (321,020) |
| 660<sub>(3,8,14)</sub> | (123,220) |
| 665<sub>(3,8,19)</sub> | (312,010) |
| 701<sub>(3,12,13)</sub> | (132,220) |
| 705<sub>(3,12,17)</sub> | (213,010) |
| 713<sub>(3,13,17)</sub> | (321,100) |
| 722<sub>(3,14,19)</sub> | (231,100) |
| 754<sub>(4,5,14)</sub> | (132,020) |
| 757<sub>(4,5,17)</sub> | (213,110) |
| 770<sub>(4,6,15)</sub> | (132,100) |
| 773<sub>(4,6,18)</sub> | (213,220) |
| 782<sub>(4,7,13)</sub> | (132,210) |
| 788<sub>(4,7,19)</sub> | (213,000) |
| 809<sub>(4,9,15)</sub> | (123,010) |
| 812<sub>(4,9,18)</sub> | (312,100) |
| 818<sub>(4,10,13)</sub> | (123,120) |
| 824<sub>(4,10,19)</sub> | (312,210) |
| 829<sub>(4,11,14)</sub> | (123,200) |
| 832<sub>(4,11,17)</sub> | (312,020) |
| 959<sub>(5,12,15)</sub> | (123,020) |
| 963<sub>(5,12,19)</sub> | (312,110) |
| 976<sub>(5,14,17)</sub> | (321,200) |
| 984<sub>(5,15,19)</sub> | (231,200) |
| 1062<sub>(6,12,13)</sub> | (123,100) |
| 1066<sub>(6,12,17)</sub> | (312,220) |
| 1074<sub>(6,13,17)</sub> | (231,010) |
| 1088<sub>(6,15,18)</sub> | (321,010) |
| 1154<sub>(7,12,14)</sub> | (123,210) |
| 1158<sub>(7,12,18)</sub> | (312,000) |
| 1167<sub>(7,13,19)</sub> | (321,120) |
| 1173<sub>(7,14,18)</sub> | (231,120) |
| 1202<sub>(8,9,14)</sub> | (132,010) |
| 1207<sub>(8,9,19)</sub> | (213,100) |
| 1214<sub>(8,10,15)</sub> | (132,120) |
| 1216<sub>(8,10,17)</sub> | (213,210) |
| 1222<sub>(8,11,13)</sub> | (132,200) |
| 1227<sub>(8,11,18)</sub> | (213,020) |
| 1318<sub>(9,14,19)</sub> | (321,220) |
| 1323<sub>(9,15,18)</sub> | (231,220) |
| 1366<sub>(10,13,19)</sub> | (231,000) |
| 1377<sub>(10,15,17)</sub> | (321,000) |
| 1410<sub>(11,13,18)</sub> | (321,110) |
| 1416<sub>(11,14,17)</sub> | (231,110) |

</details>

### Group 30

**Representative** $338_{(1,8,16)}$

The admissible coefficient vectors are

- $(\omega^2,-2-\omega,1-\omega),\quad (\omega^2,-2-\omega,2+\omega),\quad (\omega^2,-2-\omega,2)$,
- $(\omega^2,-2-\omega,3),\quad (\omega^2,-1+\omega,-3\omega),\quad (\omega^2,-1+\omega,1-\omega)$,
- $(\omega^2,-1+\omega,1-2\omega),\quad (\omega^2,-1+\omega,2-2\omega),\quad (\omega^2,-1,-2\omega)$,
- $(\omega^2,-1,1),\quad (\omega^2,-1,1-\omega),\quad (\omega^2,-1,2-\omega)$,
- $(\omega,1+2\omega,-3-3\omega),\quad (\omega,1+2\omega,-2-\omega),\quad (\omega,1+2\omega,-2-2\omega)$,
- $(\omega,1+2\omega,-1-2\omega),\quad (\omega,1+\omega,-3-2\omega),\quad (\omega,1+\omega,-2)$,
- $(\omega,1+\omega,-2-\omega),\quad (\omega,1+\omega,\omega^2),\quad (\omega,2+\omega,-4-2\omega)$,
- $(\omega,2+\omega,-3),\quad (\omega,2+\omega,-3-\omega),\quad (\omega,2+\omega,-2-\omega)$,
- $(1,-1-2\omega,1+2\omega),\quad (1,-1-2\omega,2+4\omega),\quad (1,-1-2\omega,2+3\omega)$,
- $(1,-1-2\omega,3+3\omega),\quad (1,-\omega,\omega),\quad (1,-\omega,1+3\omega)$,
- $(1,-\omega,1+2\omega),\quad (1,-\omega,2+2\omega),\quad (1,1-\omega,-1+\omega)$,
- $(1,1-\omega,3\omega),\quad (1,1-\omega,2\omega),\quad (1,1-\omega,1+2\omega)$.

<details>
<summary>Show 53 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 384<sub>(1,12,20)</sub> | (213,120) |
| 395<sub>(1,14,16)</sub> | (132,000) |
| 406<sub>(1,15,21)</sub> | (231,210) |
| 414<sub>(1,17,20)</sub> | (312,120) |
| 418<sub>(1,18,21)</sub> | (321,210) |
| 509<sub>(2,8,16)</sub> | (123,110) |
| 555<sub>(2,12,20)</sub> | (213,200) |
| 564<sub>(2,13,21)</sub> | (231,020) |
| 572<sub>(2,15,16)</sub> | (132,110) |
| 588<sub>(2,18,20)</sub> | (312,200) |
| 591<sub>(2,19,21)</sub> | (321,020) |
| 662<sub>(3,8,16)</sub> | (123,220) |
| 708<sub>(3,12,20)</sub> | (213,010) |
| 712<sub>(3,13,16)</sub> | (132,220) |
| 724<sub>(3,14,21)</sub> | (231,100) |
| 739<sub>(3,17,21)</sub> | (321,100) |
| 743<sub>(3,19,20)</sub> | (312,010) |
| 760<sub>(4,5,20)</sub> | (213,110) |
| 775<sub>(4,6,20)</sub> | (213,220) |
| 789<sub>(4,7,20)</sub> | (213,000) |
| 810<sub>(4,9,16)</sub> | (123,010) |
| 821<sub>(4,10,16)</sub> | (123,120) |
| 831<sub>(4,11,16)</sub> | (123,200) |
| 960<sub>(5,12,16)</sub> | (123,020) |
| 975<sub>(5,14,16)</sub> | (132,020) |
| 986<sub>(5,15,21)</sub> | (231,200) |
| 995<sub>(5,17,21)</sub> | (321,200) |
| 999<sub>(5,19,20)</sub> | (312,110) |
| 1065<sub>(6,12,16)</sub> | (123,100) |
| 1078<sub>(6,13,21)</sub> | (231,010) |
| 1086<sub>(6,15,16)</sub> | (132,100) |
| 1099<sub>(6,17,20)</sub> | (312,220) |
| 1103<sub>(6,18,21)</sub> | (321,010) |
| 1156<sub>(7,12,16)</sub> | (123,210) |
| 1164<sub>(7,13,16)</sub> | (132,210) |
| 1176<sub>(7,14,21)</sub> | (231,120) |
| 1193<sub>(7,18,20)</sub> | (312,000) |
| 1196<sub>(7,19,21)</sub> | (321,120) |
| 1208<sub>(8,9,20)</sub> | (213,100) |
| 1219<sub>(8,10,20)</sub> | (213,210) |
| 1229<sub>(8,11,20)</sub> | (213,020) |
| 1315<sub>(9,14,16)</sub> | (132,010) |
| 1326<sub>(9,15,21)</sub> | (231,220) |
| 1337<sub>(9,18,20)</sub> | (312,100) |
| 1340<sub>(9,19,21)</sub> | (321,220) |
| 1368<sub>(10,13,21)</sub> | (231,000) |
| 1376<sub>(10,15,16)</sub> | (132,120) |
| 1390<sub>(10,17,21)</sub> | (321,000) |
| 1394<sub>(10,19,20)</sub> | (312,210) |
| 1408<sub>(11,13,16)</sub> | (132,200) |
| 1420<sub>(11,14,21)</sub> | (231,110) |
| 1434<sub>(11,17,20)</sub> | (312,020) |
| 1438<sub>(11,18,21)</sub> | (321,110) |

</details>

### Group 31

**Representative** $340_{(1,8,18)}$

The admissible coefficient vectors are

- $(-6/7+3/7\omega,-4/7+2/7\omega,-5/7-1/7\omega),\quad (-9/7-6/7\omega,1/7+3/7\omega,-4/7-5/7\omega),\quad (-2/7+8/7\omega,1/7+3/7\omega,-4/7-5/7\omega)$,
- $(-3/7+5/7\omega,-2/7+1/7\omega,-6/7-4/7\omega),\quad (-4/7+2/7\omega,-5/7-1/7\omega,-1/7+4/7\omega),\quad (-5/7-1/7\omega,-8/7-3/7\omega,4/7+5/7\omega)$,
- $(-5/7-1/7\omega,-1/7+4/7\omega,-3/7-2/7\omega),\quad (-5/7-1/7\omega,6/7+4/7\omega,-3/7-9/7\omega),\quad (-6/7-4/7\omega,3/7+2/7\omega,-5/7-8/7\omega)$,
- $(-8/7-10/7\omega,-3/7-2/7\omega,5/7+1/7\omega),\quad (-1/7+4/7\omega,-3/7-2/7\omega,-9/7-6/7\omega),\quad (-1/7+4/7\omega,-3/7-2/7\omega,-2/7+8/7\omega)$,
- $(-1/7+4/7\omega,-3/7-2/7\omega,-2/7+1/7\omega),\quad (-1/7+4/7\omega,-3/7-2/7\omega,5/7+1/7\omega),\quad (-1/7+4/7\omega,4/7+5/7\omega,-2/7-6/7\omega)$,
- $(-2/7+1/7\omega,-6/7-4/7\omega,3/7+2/7\omega),\quad (-2/7+1/7\omega,1/7+3/7\omega,-4/7-5/7\omega),\quad (-3/7-2/7\omega,-2/7+1/7\omega,1/7+3/7\omega)$,
- $(-3/7-2/7\omega,5/7+1/7\omega,1/7-4/7\omega),\quad (-4/7-5/7\omega,-5/7-1/7\omega,6/7+4/7\omega),\quad (-4/7-5/7\omega,2/7-1/7\omega,-8/7-10/7\omega)$,
- $(-4/7-5/7\omega,2/7-1/7\omega,-1/7+4/7\omega),\quad (-4/7-5/7\omega,2/7-1/7\omega,-1/7-3/7\omega),\quad (-4/7-5/7\omega,2/7-1/7\omega,6/7-3/7\omega)$,
- $(3/7+9/7\omega,2/7-1/7\omega,-1/7+4/7\omega),\quad (-5/7-8/7\omega,-1/7-3/7\omega,4/7-2/7\omega),\quad (2/7+6/7\omega,-1/7-3/7\omega,-3/7+5/7\omega)$,
- $(1/7+3/7\omega,-4/7-5/7\omega,-5/7-1/7\omega),\quad (1/7+3/7\omega,3/7+2/7\omega,2/7-1/7\omega),\quad (-1/7-3/7\omega,-3/7-2/7\omega,5/7+1/7\omega)$,
- $(-1/7-3/7\omega,4/7-2/7\omega,-2/7+1/7\omega),\quad (-2/7-6/7\omega,1/7-4/7\omega,-4/7-5/7\omega),\quad (-3/7-9/7\omega,-2/7-6/7\omega,1/7-4/7\omega)$,
- $(4/7+5/7\omega,-2/7-6/7\omega,-6/7+3/7\omega),\quad (4/7+5/7\omega,5/7+8/7\omega,1/7-4/7\omega),\quad (4/7+5/7\omega,5/7+1/7\omega,1/7+3/7\omega)$,
- $(3/7+2/7\omega,2/7+6/7\omega,-1/7-3/7\omega),\quad (3/7+2/7\omega,2/7-1/7\omega,-1/7+4/7\omega),\quad (2/7-1/7\omega,-1/7+4/7\omega,4/7+5/7\omega)$,
- $(2/7-1/7\omega,-1/7-3/7\omega,-3/7-2/7\omega),\quad (1/7-4/7\omega,-4/7+2/7\omega,9/7+6/7\omega),\quad (1/7-4/7\omega,-4/7-5/7\omega,2/7-1/7\omega)$,
- $(1/7-4/7\omega,3/7-5/7\omega,-5/7-1/7\omega),\quad (6/7+4/7\omega,4/7+5/7\omega,5/7+1/7\omega),\quad (5/7+1/7\omega,1/7+3/7\omega,-4/7-5/7\omega)$,
- $(5/7+1/7\omega,1/7+3/7\omega,3/7+9/7\omega),\quad (5/7+1/7\omega,1/7+3/7\omega,3/7+2/7\omega),\quad (5/7+1/7\omega,1/7+3/7\omega,10/7+2/7\omega)$,
- $(5/7+1/7\omega,1/7-4/7\omega,-4/7+2/7\omega),\quad (4/7-2/7\omega,-2/7+1/7\omega,8/7+3/7\omega),\quad (9/7+6/7\omega,6/7+4/7\omega,4/7+5/7\omega)$,
- $(8/7+3/7\omega,3/7+2/7\omega,2/7+6/7\omega),\quad (6/7-3/7\omega,-3/7-2/7\omega,5/7+1/7\omega),\quad (10/7+2/7\omega,2/7-1/7\omega,-1/7+4/7\omega)$.

| Member | $\tau$ |
|:---|:---:|
| 379<sub>(1,12,15)</sub> | (213,120) |
| 396<sub>(1,14,17)</sub> | (132,000) |
| 512<sub>(2,8,19)</sub> | (123,110) |
| 548<sub>(2,12,13)</sub> | (213,200) |
| 574<sub>(2,15,18)</sub> | (132,110) |
| 663<sub>(3,8,17)</sub> | (123,220) |
| 702<sub>(3,12,14)</sub> | (213,010) |
| 715<sub>(3,13,19)</sub> | (132,220) |
| 755<sub>(4,5,15)</sub> | (213,110) |
| 768<sub>(4,6,13)</sub> | (213,220) |
| 783<sub>(4,7,14)</sub> | (213,000) |
| 813<sub>(4,9,19)</sub> | (123,010) |
| 822<sub>(4,10,17)</sub> | (123,120) |
| 833<sub>(4,11,18)</sub> | (123,200) |
| 961<sub>(5,12,17)</sub> | (123,020) |
| 978<sub>(5,14,19)</sub> | (132,020) |
| 1067<sub>(6,12,18)</sub> | (123,100) |
| 1087<sub>(6,15,17)</sub> | (132,100) |
| 1159<sub>(7,12,19)</sub> | (123,210) |
| 1166<sub>(7,13,18)</sub> | (132,210) |
| 1203<sub>(8,9,15)</sub> | (213,100) |
| 1212<sub>(8,10,13)</sub> | (213,210) |
| 1223<sub>(8,11,14)</sub> | (213,020) |
| 1317<sub>(9,14,18)</sub> | (132,010) |
| 1379<sub>(10,15,19)</sub> | (132,120) |
| 1409<sub>(11,13,17)</sub> | (132,200) |

### Group 32

**Representative** $342_{(1,8,20)}$

The admissible coefficient vectors are

- $(-2-\omega,\omega,-2-4\omega),\quad (-2-\omega,\omega,-1-2\omega),\quad (-2-\omega,\omega,-1-3\omega)$,
- $(-2-\omega,\omega,-3\omega),\quad (-1+\omega,\omega,-3-3\omega),\quad (-1+\omega,\omega,-2-\omega)$,
- $(-1+\omega,\omega,-2-2\omega),\quad (-1+\omega,\omega,-1-2\omega),\quad (-1,\omega,-2-3\omega)$,
- $(-1,\omega,\omega^2),\quad (-1,\omega,-1-2\omega),\quad (-1,\omega,-2\omega)$,
- $(-1-2\omega,\omega^2,1-\omega),\quad (-1-2\omega,\omega^2,2+\omega),\quad (-1-2\omega,\omega^2,2)$,
- $(-1-2\omega,\omega^2,3),\quad (1+2\omega,1,-3),\quad (1+2\omega,1,-2+2\omega)$,
- $(1+2\omega,1,-2+\omega),\quad (1+2\omega,1,-1+\omega),\quad (-\omega,\omega^2,1)$,
- $(-\omega,\omega^2,2+2\omega),\quad (-\omega,\omega^2,2+\omega),\quad (-\omega,\omega^2,3+\omega)$,
- $(1+\omega,1,-2),\quad (1+\omega,1,-1+2\omega),\quad (1+\omega,1,-1+\omega)$,
- $(1+\omega,1,\omega),\quad (1-\omega,\omega^2,2+\omega),\quad (1-\omega,\omega^2,3+3\omega)$,
- $(1-\omega,\omega^2,3+2\omega),\quad (1-\omega,\omega^2,4+2\omega),\quad (2+\omega,1,-1+\omega)$,
- $(2+\omega,1,3\omega),\quad (2+\omega,1,2\omega),\quad (2+\omega,1,1+2\omega)$.

<details>
<summary>Show 53 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 380<sub>(1,12,16)</sub> | (213,120) |
| 400<sub>(1,14,21)</sub> | (132,000) |
| 401<sub>(1,15,16)</sub> | (231,210) |
| 415<sub>(1,17,21)</sub> | (312,120) |
| 417<sub>(1,18,20)</sub> | (321,210) |
| 513<sub>(2,8,20)</sub> | (123,110) |
| 551<sub>(2,12,16)</sub> | (213,200) |
| 559<sub>(2,13,16)</sub> | (231,020) |
| 577<sub>(2,15,21)</sub> | (132,110) |
| 589<sub>(2,18,21)</sub> | (312,200) |
| 590<sub>(2,19,20)</sub> | (321,020) |
| 666<sub>(3,8,20)</sub> | (123,220) |
| 704<sub>(3,12,16)</sub> | (213,010) |
| 717<sub>(3,13,21)</sub> | (132,220) |
| 719<sub>(3,14,16)</sub> | (231,100) |
| 738<sub>(3,17,20)</sub> | (321,100) |
| 744<sub>(3,19,21)</sub> | (312,010) |
| 756<sub>(4,5,16)</sub> | (213,110) |
| 771<sub>(4,6,16)</sub> | (213,220) |
| 785<sub>(4,7,16)</sub> | (213,000) |
| 814<sub>(4,9,20)</sub> | (123,010) |
| 825<sub>(4,10,20)</sub> | (123,120) |
| 835<sub>(4,11,20)</sub> | (123,200) |
| 964<sub>(5,12,20)</sub> | (123,020) |
| 980<sub>(5,14,21)</sub> | (132,020) |
| 981<sub>(5,15,16)</sub> | (231,200) |
| 994<sub>(5,17,20)</sub> | (321,200) |
| 1000<sub>(5,19,21)</sub> | (312,110) |
| 1069<sub>(6,12,20)</sub> | (123,100) |
| 1073<sub>(6,13,16)</sub> | (231,010) |
| 1091<sub>(6,15,21)</sub> | (132,100) |
| 1100<sub>(6,17,21)</sub> | (312,220) |
| 1102<sub>(6,18,20)</sub> | (321,010) |
| 1160<sub>(7,12,20)</sub> | (123,210) |
| 1169<sub>(7,13,21)</sub> | (132,210) |
| 1171<sub>(7,14,16)</sub> | (231,120) |
| 1194<sub>(7,18,21)</sub> | (312,000) |
| 1195<sub>(7,19,20)</sub> | (321,120) |
| 1204<sub>(8,9,16)</sub> | (213,100) |
| 1215<sub>(8,10,16)</sub> | (213,210) |
| 1225<sub>(8,11,16)</sub> | (213,020) |
| 1320<sub>(9,14,21)</sub> | (132,010) |
| 1321<sub>(9,15,16)</sub> | (231,220) |
| 1338<sub>(9,18,21)</sub> | (312,100) |
| 1339<sub>(9,19,20)</sub> | (321,220) |
| 1363<sub>(10,13,16)</sub> | (231,000) |
| 1381<sub>(10,15,21)</sub> | (132,120) |
| 1389<sub>(10,17,20)</sub> | (321,000) |
| 1395<sub>(10,19,21)</sub> | (312,210) |
| 1413<sub>(11,13,21)</sub> | (132,200) |
| 1415<sub>(11,14,16)</sub> | (231,110) |
| 1435<sub>(11,17,21)</sub> | (312,020) |
| 1437<sub>(11,18,20)</sub> | (321,110) |

</details>

### Group 33

**Representative** $343_{(1,8,21)}$

The admissible coefficient vectors are

- $(-4/3+1/3\omega,-2/3+2/3\omega,\omega^2),\quad (-4/3-2/3\omega,-5/3-1/3\omega,1),\quad (-4/3-2/3\omega,1/3+2/3\omega,\omega^2)$,
- $(-1,\omega,\omega^2),\quad (-2/3+2/3\omega,-1/3+1/3\omega,\omega^2),\quad (-1/3+4/3\omega,1/3+2/3\omega,\omega^2)$,
- $(-4/3-5/3\omega,-2/3-1/3\omega,1),\quad (\omega^2,-1,1),\quad (-2/3-1/3\omega,-4/3-2/3\omega,1)$,
- $(-2/3-1/3\omega,2/3+1/3\omega,\omega^2),\quad (-1/3+1/3\omega,-2/3-1/3\omega,\omega^2),\quad (-1/3+1/3\omega,-2/3-1/3\omega,\omega)$,
- $(-1/3+1/3\omega,-2/3-1/3\omega,1),\quad (-1/3+1/3\omega,1/3+5/3\omega,\omega^2),\quad (-1/3+1/3\omega,1/3+2/3\omega,\omega^2)$,
- $(-1/3+1/3\omega,4/3+2/3\omega,\omega^2),\quad (\omega,1+\omega,\omega^2),\quad (-2/3-4/3\omega,-1/3-2/3\omega,1)$,
- $(-1/3-2/3\omega,-5/3-4/3\omega,1),\quad (-1/3-2/3\omega,-2/3+2/3\omega,1),\quad (-1/3-2/3\omega,-2/3-1/3\omega,1)$,
- $(-1/3-2/3\omega,1/3-1/3\omega,\omega^2),\quad (-1/3-2/3\omega,1/3-1/3\omega,\omega),\quad (-1/3-2/3\omega,1/3-1/3\omega,1)$,
- $(1/3+2/3\omega,-1/3-2/3\omega,\omega),\quad (1/3+2/3\omega,2/3+4/3\omega,\omega^2),\quad (2/3+4/3\omega,1/3-1/3\omega,\omega)$,
- $(2/3+4/3\omega,4/3+5/3\omega,\omega^2),\quad (-1/3-5/3\omega,-2/3-4/3\omega,1),\quad (-\omega,\omega^2,1)$,
- $(1/3-1/3\omega,-1/3+1/3\omega,1),\quad (1/3-1/3\omega,2/3-2/3\omega,\omega),\quad (2/3+1/3\omega,-2/3-4/3\omega,\omega)$,
- $(2/3+1/3\omega,1/3+2/3\omega,\omega^2),\quad (2/3+1/3\omega,1/3+2/3\omega,\omega),\quad (2/3+1/3\omega,1/3+2/3\omega,1)$,
- $(2/3+1/3\omega,1/3-1/3\omega,\omega),\quad (2/3+1/3\omega,4/3-1/3\omega,\omega),\quad (1+\omega,1,\omega)$,
- $(2/3-2/3\omega,-2/3-1/3\omega,1),\quad (2/3-2/3\omega,1/3-4/3\omega,\omega),\quad (1,-\omega,\omega)$,
- $(4/3+2/3\omega,2/3+1/3\omega,\omega),\quad (5/3+4/3\omega,4/3+2/3\omega,\omega),\quad (5/3+1/3\omega,1/3-1/3\omega,\omega)$.

<details>
<summary>Show 53 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 385<sub>(1,12,21)</sub> | (213,120) |
| 399<sub>(1,14,20)</sub> | (132,000) |
| 405<sub>(1,15,20)</sub> | (231,210) |
| 407<sub>(1,16,17)</sub> | (312,120) |
| 408<sub>(1,16,18)</sub> | (321,210) |
| 514<sub>(2,8,21)</sub> | (123,110) |
| 556<sub>(2,12,21)</sub> | (213,200) |
| 563<sub>(2,13,20)</sub> | (231,020) |
| 576<sub>(2,15,20)</sub> | (132,110) |
| 579<sub>(2,16,18)</sub> | (312,200) |
| 580<sub>(2,16,19)</sub> | (321,020) |
| 667<sub>(3,8,21)</sub> | (123,220) |
| 709<sub>(3,12,21)</sub> | (213,010) |
| 716<sub>(3,13,20)</sub> | (132,220) |
| 723<sub>(3,14,20)</sub> | (231,100) |
| 731<sub>(3,16,17)</sub> | (321,100) |
| 733<sub>(3,16,19)</sub> | (312,010) |
| 761<sub>(4,5,21)</sub> | (213,110) |
| 776<sub>(4,6,21)</sub> | (213,220) |
| 790<sub>(4,7,21)</sub> | (213,000) |
| 815<sub>(4,9,21)</sub> | (123,010) |
| 826<sub>(4,10,21)</sub> | (123,120) |
| 836<sub>(4,11,21)</sub> | (123,200) |
| 965<sub>(5,12,21)</sub> | (123,020) |
| 979<sub>(5,14,20)</sub> | (132,020) |
| 985<sub>(5,15,20)</sub> | (231,200) |
| 987<sub>(5,16,17)</sub> | (321,200) |
| 989<sub>(5,16,19)</sub> | (312,110) |
| 1070<sub>(6,12,21)</sub> | (123,100) |
| 1077<sub>(6,13,20)</sub> | (231,010) |
| 1090<sub>(6,15,20)</sub> | (132,100) |
| 1092<sub>(6,16,17)</sub> | (312,220) |
| 1093<sub>(6,16,18)</sub> | (321,010) |
| 1161<sub>(7,12,21)</sub> | (123,210) |
| 1168<sub>(7,13,20)</sub> | (132,210) |
| 1175<sub>(7,14,20)</sub> | (231,120) |
| 1184<sub>(7,16,18)</sub> | (312,000) |
| 1185<sub>(7,16,19)</sub> | (321,120) |
| 1209<sub>(8,9,21)</sub> | (213,100) |
| 1220<sub>(8,10,21)</sub> | (213,210) |
| 1230<sub>(8,11,21)</sub> | (213,020) |
| 1319<sub>(9,14,20)</sub> | (132,010) |
| 1325<sub>(9,15,20)</sub> | (231,220) |
| 1328<sub>(9,16,18)</sub> | (312,100) |
| 1329<sub>(9,16,19)</sub> | (321,220) |
| 1367<sub>(10,13,20)</sub> | (231,000) |
| 1380<sub>(10,15,20)</sub> | (132,120) |
| 1382<sub>(10,16,17)</sub> | (321,000) |
| 1384<sub>(10,16,19)</sub> | (312,210) |
| 1412<sub>(11,13,20)</sub> | (132,200) |
| 1419<sub>(11,14,20)</sub> | (231,110) |
| 1427<sub>(11,16,17)</sub> | (312,020) |
| 1428<sub>(11,16,18)</sub> | (321,110) |

</details>

### Group 34

**Representative** $410_{(1,16,20)}$

The admissible coefficient vectors are

- $(\omega^2,\omega^2,-\omega),\quad (\omega^2,\omega^2,1+\omega),\quad (\omega^2,\omega^2,1)$,
- $(\omega^2,\omega^2,2),\quad (\omega^2,\omega,-1-3\omega),\quad (\omega^2,\omega,-\omega)$,
- $(\omega^2,\omega,-2\omega),\quad (\omega^2,\omega,1-2\omega),\quad (\omega^2,1,-2-2\omega)$,
- $(\omega^2,1,-1),\quad (\omega^2,1,\omega^2),\quad (\omega^2,1,-\omega)$,
- $(\omega,\omega^2,-1),\quad (\omega,\omega^2,2\omega),\quad (\omega,\omega^2,\omega)$,
- $(\omega,\omega^2,1+\omega),\quad (\omega,\omega,-2-2\omega),\quad (\omega,\omega,-1)$,
- $(\omega,\omega,\omega^2),\quad (\omega,\omega,-\omega),\quad (\omega,1,-3-\omega)$,
- $(\omega,1,-2+\omega),\quad (\omega,1,-2),\quad (\omega,1,-1)$,
- $(1,\omega^2,1+\omega),\quad (1,\omega^2,2+3\omega),\quad (1,\omega^2,2+2\omega)$,
- $(1,\omega^2,3+2\omega),\quad (1,\omega,-\omega),\quad (1,\omega,1+\omega)$,
- $(1,\omega,1),\quad (1,\omega,2),\quad (1,1,-1)$,
- $(1,1,2\omega),\quad (1,1,\omega),\quad (1,1,1+\omega)$.

| Member | $\tau$ |
|:---|:---:|
| 411<sub>(1,16,21)</sub> | (132,000) |
| 421<sub>(1,20,21)</sub> | (312,120) |
| 581<sub>(2,16,20)</sub> | (123,110) |
| 582<sub>(2,16,21)</sub> | (132,110) |
| 592<sub>(2,20,21)</sub> | (312,200) |
| 734<sub>(3,16,20)</sub> | (123,220) |
| 735<sub>(3,16,21)</sub> | (132,220) |
| 745<sub>(3,20,21)</sub> | (312,010) |
| 990<sub>(5,16,20)</sub> | (123,020) |
| 991<sub>(5,16,21)</sub> | (132,020) |
| 1001<sub>(5,20,21)</sub> | (312,110) |
| 1095<sub>(6,16,20)</sub> | (123,100) |
| 1096<sub>(6,16,21)</sub> | (132,100) |
| 1106<sub>(6,20,21)</sub> | (312,220) |
| 1186<sub>(7,16,20)</sub> | (123,210) |
| 1187<sub>(7,16,21)</sub> | (132,210) |
| 1197<sub>(7,20,21)</sub> | (312,000) |
| 1330<sub>(9,16,20)</sub> | (123,010) |
| 1331<sub>(9,16,21)</sub> | (132,010) |
| 1341<sub>(9,20,21)</sub> | (312,100) |
| 1385<sub>(10,16,20)</sub> | (123,120) |
| 1386<sub>(10,16,21)</sub> | (132,120) |
| 1396<sub>(10,20,21)</sub> | (312,210) |
| 1430<sub>(11,16,20)</sub> | (123,200) |
| 1431<sub>(11,16,21)</sub> | (132,200) |
| 1441<sub>(11,20,21)</sub> | (312,020) |

### Group 35

**Representative** $795_{(4,8,13)}$

The admissible coefficient vectors are

- $(-1,-1,-2-2\omega),\quad (-1,-1,-1),\quad (-1,-1,\omega^2)$,
- $(-1,-1,-\omega),\quad (-2/3-1/3\omega,-1/3+1/3\omega,-4/3-5/3\omega),\quad (-2/3-1/3\omega,-1/3+1/3\omega,-1/3+1/3\omega)$,
- $(-2/3-1/3\omega,-1/3+1/3\omega,-1/3-2/3\omega),\quad (-2/3-1/3\omega,-1/3+1/3\omega,2/3-2/3\omega),\quad (-1/3+1/3\omega,-2/3-1/3\omega,-5/3-4/3\omega)$,
- $(-1/3+1/3\omega,-2/3-1/3\omega,-2/3+2/3\omega),\quad (-1/3+1/3\omega,-2/3-1/3\omega,-2/3-1/3\omega),\quad (-1/3+1/3\omega,-2/3-1/3\omega,1/3-1/3\omega)$,
- $(-1/3-2/3\omega,1/3-1/3\omega,-2/3-4/3\omega),\quad (-1/3-2/3\omega,1/3-1/3\omega,1/3+2/3\omega),\quad (-1/3-2/3\omega,1/3-1/3\omega,1/3-1/3\omega)$,
- $(-1/3-2/3\omega,1/3-1/3\omega,4/3-1/3\omega),\quad (1/3+2/3\omega,2/3+1/3\omega,-4/3-2/3\omega),\quad (1/3+2/3\omega,2/3+1/3\omega,-1/3+4/3\omega)$,
- $(1/3+2/3\omega,2/3+1/3\omega,-1/3+1/3\omega),\quad (1/3+2/3\omega,2/3+1/3\omega,2/3+1/3\omega),\quad (-\omega,-\omega,-\omega)$,
- $(-\omega,-\omega,1+\omega),\quad (-\omega,-\omega,1),\quad (-\omega,-\omega,2)$,
- $(1/3-1/3\omega,-1/3-2/3\omega,-1/3-2/3\omega),\quad (1/3-1/3\omega,-1/3-2/3\omega,2/3+4/3\omega),\quad (1/3-1/3\omega,-1/3-2/3\omega,2/3+1/3\omega)$,
- $(1/3-1/3\omega,-1/3-2/3\omega,5/3+1/3\omega),\quad (2/3+1/3\omega,1/3+2/3\omega,-2/3-1/3\omega),\quad (2/3+1/3\omega,1/3+2/3\omega,1/3+5/3\omega)$,
- $(2/3+1/3\omega,1/3+2/3\omega,1/3+2/3\omega),\quad (2/3+1/3\omega,1/3+2/3\omega,4/3+2/3\omega),\quad (1+\omega,1+\omega,-1)$,
- $(1+\omega,1+\omega,2\omega),\quad (1+\omega,1+\omega,\omega),\quad (1+\omega,1+\omega,1+\omega)$.

<details>
<summary>Show 53 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 796<sub>(4,8,14)</sub> | (123,110) |
| 797<sub>(4,8,15)</sub> | (123,220) |
| 799<sub>(4,8,17)</sub> | (213,000) |
| 800<sub>(4,8,18)</sub> | (213,110) |
| 801<sub>(4,8,19)</sub> | (213,220) |
| 837<sub>(4,12,13)</sub> | (123,010) |
| 838<sub>(4,12,14)</sub> | (123,120) |
| 839<sub>(4,12,15)</sub> | (123,200) |
| 841<sub>(4,12,17)</sub> | (213,200) |
| 842<sub>(4,12,18)</sub> | (213,010) |
| 843<sub>(4,12,19)</sub> | (213,120) |
| 846<sub>(4,13,14)</sub> | (132,000) |
| 847<sub>(4,13,15)</sub> | (132,220) |
| 854<sub>(4,14,15)</sub> | (132,110) |
| 872<sub>(4,17,18)</sub> | (312,200) |
| 873<sub>(4,17,19)</sub> | (312,120) |
| 876<sub>(4,18,19)</sub> | (312,010) |
| 1231<sub>(8,12,13)</sub> | (123,020) |
| 1232<sub>(8,12,14)</sub> | (123,100) |
| 1233<sub>(8,12,15)</sub> | (123,210) |
| 1235<sub>(8,12,17)</sub> | (213,100) |
| 1236<sub>(8,12,18)</sub> | (213,210) |
| 1237<sub>(8,12,19)</sub> | (213,020) |
| 1240<sub>(8,13,14)</sub> | (132,020) |
| 1241<sub>(8,13,15)</sub> | (132,210) |
| 1248<sub>(8,14,15)</sub> | (132,100) |
| 1266<sub>(8,17,18)</sub> | (312,000) |
| 1267<sub>(8,17,19)</sub> | (312,220) |
| 1270<sub>(8,18,19)</sub> | (312,110) |
| 1442<sub>(12,13,14)</sub> | (132,010) |
| 1443<sub>(12,13,15)</sub> | (132,200) |
| 1450<sub>(12,14,15)</sub> | (132,120) |
| 1468<sub>(12,17,18)</sub> | (312,100) |
| 1469<sub>(12,17,19)</sub> | (312,020) |
| 1472<sub>(12,18,19)</sub> | (312,210) |
| 1480<sub>(13,14,17)</sub> | (231,020) |
| 1481<sub>(13,14,18)</sub> | (231,000) |
| 1482<sub>(13,14,19)</sub> | (231,010) |
| 1486<sub>(13,15,17)</sub> | (231,220) |
| 1487<sub>(13,15,18)</sub> | (231,200) |
| 1488<sub>(13,15,19)</sub> | (231,210) |
| 1496<sub>(13,17,18)</sub> | (321,200) |
| 1497<sub>(13,17,19)</sub> | (321,220) |
| 1500<sub>(13,18,19)</sub> | (321,210) |
| 1507<sub>(14,15,17)</sub> | (231,120) |
| 1508<sub>(14,15,18)</sub> | (231,100) |
| 1509<sub>(14,15,19)</sub> | (231,110) |
| 1517<sub>(14,17,18)</sub> | (321,000) |
| 1518<sub>(14,17,19)</sub> | (321,020) |
| 1521<sub>(14,18,19)</sub> | (321,010) |
| 1532<sub>(15,17,18)</sub> | (321,100) |
| 1533<sub>(15,17,19)</sub> | (321,120) |
| 1536<sub>(15,18,19)</sub> | (321,110) |

</details>

### Group 36

**Representative** $803_{(4,8,21)}$

The admissible coefficient vectors are

- $(-1,-1,\omega^2),\quad (-1,-1,\omega),\quad (-1,-1,1)$,
- $(-2/3-1/3\omega,-1/3+1/3\omega,\omega^2),\quad (-2/3-1/3\omega,-1/3+1/3\omega,\omega),\quad (-2/3-1/3\omega,-1/3+1/3\omega,1)$,
- $(-1/3+1/3\omega,-2/3-1/3\omega,\omega^2),\quad (-1/3+1/3\omega,-2/3-1/3\omega,\omega),\quad (-1/3+1/3\omega,-2/3-1/3\omega,1)$,
- $(-1/3-2/3\omega,1/3-1/3\omega,\omega^2),\quad (-1/3-2/3\omega,1/3-1/3\omega,\omega),\quad (-1/3-2/3\omega,1/3-1/3\omega,1)$,
- $(1/3+2/3\omega,2/3+1/3\omega,\omega^2),\quad (1/3+2/3\omega,2/3+1/3\omega,\omega),\quad (1/3+2/3\omega,2/3+1/3\omega,1)$,
- $(-\omega,-\omega,\omega^2),\quad (-\omega,-\omega,\omega),\quad (-\omega,-\omega,1)$,
- $(1/3-1/3\omega,-1/3-2/3\omega,\omega^2),\quad (1/3-1/3\omega,-1/3-2/3\omega,\omega),\quad (1/3-1/3\omega,-1/3-2/3\omega,1)$,
- $(2/3+1/3\omega,1/3+2/3\omega,\omega^2),\quad (2/3+1/3\omega,1/3+2/3\omega,\omega),\quad (2/3+1/3\omega,1/3+2/3\omega,1)$,
- $(1+\omega,1+\omega,\omega^2),\quad (1+\omega,1+\omega,\omega),\quad (1+\omega,1+\omega,1)$.

| Member | $\tau$ |
|:---|:---:|
| 845<sub>(4,12,21)</sub> | (123,200) |
| 1239<sub>(8,12,21)</sub> | (123,100) |
| 1483<sub>(13,14,20)</sub> | (132,000) |
| 1489<sub>(13,15,20)</sub> | (132,200) |
| 1510<sub>(14,15,20)</sub> | (132,100) |
| 1542<sub>(16,17,18)</sub> | (312,000) |
| 1543<sub>(16,17,19)</sub> | (312,020) |
| 1546<sub>(16,18,19)</sub> | (312,010) |

### Group 37

**Representative** $848_{(4,13,16)}$

The admissible coefficient vectors are

- $(\omega^2,-1-2\omega,-1-2\omega),\quad (\omega^2,-1-2\omega,-\omega),\quad (\omega^2,-1-2\omega,1-\omega)$,
- $(\omega^2,-\omega,-1-2\omega),\quad (\omega^2,-\omega,-\omega),\quad (\omega^2,-\omega,1-\omega)$,
- $(\omega^2,1-\omega,-1-2\omega),\quad (\omega^2,1-\omega,-\omega),\quad (\omega^2,1-\omega,1-\omega)$,
- $(\omega,-2-\omega,-2-\omega),\quad (\omega,-2-\omega,-1+\omega),\quad (\omega,-2-\omega,-1)$,
- $(\omega,-1+\omega,-2-\omega),\quad (\omega,-1+\omega,-1+\omega),\quad (\omega,-1+\omega,-1)$,
- $(\omega,-1,-2-\omega),\quad (\omega,-1,-1+\omega),\quad (\omega,-1,-1)$,
- $(1,1+2\omega,1+2\omega),\quad (1,1+2\omega,1+\omega),\quad (1,1+2\omega,2+\omega)$,
- $(1,1+\omega,1+2\omega),\quad (1,1+\omega,1+\omega),\quad (1,1+\omega,2+\omega)$,
- $(1,2+\omega,1+2\omega),\quad (1,2+\omega,1+\omega),\quad (1,2+\omega,2+\omega)$.

| Member | $\tau$ |
|:---|:---:|
| 855<sub>(4,14,16)</sub> | (123,110) |
| 861<sub>(4,15,16)</sub> | (123,220) |
| 874<sub>(4,17,20)</sub> | (213,200) |
| 877<sub>(4,18,20)</sub> | (213,010) |
| 879<sub>(4,19,20)</sub> | (213,120) |
| 1242<sub>(8,13,16)</sub> | (123,020) |
| 1249<sub>(8,14,16)</sub> | (123,100) |
| 1255<sub>(8,15,16)</sub> | (123,210) |
| 1268<sub>(8,17,20)</sub> | (213,000) |
| 1271<sub>(8,18,20)</sub> | (213,110) |
| 1273<sub>(8,19,20)</sub> | (213,220) |
| 1444<sub>(12,13,16)</sub> | (123,010) |
| 1451<sub>(12,14,16)</sub> | (123,120) |
| 1457<sub>(12,15,16)</sub> | (123,200) |
| 1470<sub>(12,17,20)</sub> | (213,100) |
| 1473<sub>(12,18,20)</sub> | (213,210) |
| 1475<sub>(12,19,20)</sub> | (213,020) |
| 1499<sub>(13,17,21)</sub> | (231,220) |
| 1502<sub>(13,18,21)</sub> | (231,200) |
| 1504<sub>(13,19,21)</sub> | (231,210) |
| 1520<sub>(14,17,21)</sub> | (231,020) |
| 1523<sub>(14,18,21)</sub> | (231,000) |
| 1525<sub>(14,19,21)</sub> | (231,010) |
| 1535<sub>(15,17,21)</sub> | (231,120) |
| 1538<sub>(15,18,21)</sub> | (231,100) |
| 1540<sub>(15,19,21)</sub> | (231,110) |

### Group 38

**Representative** $849_{(4,13,17)}$

The admissible coefficient vectors are

- $(-3-\omega,-2-2\omega,-1-3\omega),\quad (-2+\omega,-3-\omega,-2-2\omega),\quad (-2,-2-\omega,-1-2\omega)$,
- $(-2-\omega,\omega^2,-1-2\omega),\quad (-2-\omega,-1-2\omega,-2\omega),\quad (-1+\omega,-2,-2-\omega)$,
- $(-1+\omega,-2-\omega,\omega^2),\quad (-2-2\omega,-1-3\omega,1-2\omega),\quad (-2-2\omega,-\omega,-\omega)$,
- $(-1,-2-2\omega,-\omega),\quad (-1,-1,-2-2\omega),\quad (-1,-1,-1)$,
- $(-1,-1,\omega^2),\quad (-1,-1,-\omega),\quad (-1,\omega^2,-\omega)$,
- $(-1,-\omega,-\omega),\quad (2\omega,-2+\omega,-3-\omega),\quad (2\omega,-1,-1)$,
- $(\omega^2,-1-2\omega,1-\omega),\quad (\omega^2,-\omega,-\omega),\quad (\omega,-1+\omega,-2-\omega)$,
- $(\omega,-1,-1),\quad (-1-2\omega,-2\omega,1-\omega),\quad (-1-2\omega,1-\omega,1)$,
- $(1+2\omega,-1+\omega,-2),\quad (1+2\omega,\omega,-1+\omega),\quad (-1-3\omega,1-2\omega,2)$,
- $(-\omega,-\omega,-\omega),\quad (-\omega,-\omega,1+\omega),\quad (-\omega,-\omega,1)$,
- $(-\omega,-\omega,2),\quad (-\omega,1+\omega,1+\omega),\quad (-\omega,1,1+\omega)$,
- $(-\omega,2,1+\omega),\quad (1+\omega,-1,-1),\quad (1+\omega,2\omega,-1)$,
- $(1+\omega,\omega,-1),\quad (1+\omega,1+\omega,-1),\quad (1+\omega,1+\omega,2\omega)$,
- $(1+\omega,1+\omega,\omega),\quad (1+\omega,1+\omega,1+\omega),\quad (2+3\omega,2\omega,-2+\omega)$,
- $(-2\omega,1-\omega,2+\omega),\quad (1,1+\omega,1+\omega),\quad (1,2+\omega,1+2\omega)$,
- $(2+2\omega,1+2\omega,-1+\omega),\quad (1-\omega,1,2+\omega),\quad (1-\omega,2+\omega,2+2\omega)$,
- $(2+\omega,1+2\omega,\omega),\quad (2+\omega,2+2\omega,1+2\omega),\quad (1-2\omega,2,3+2\omega)$,
- $(2,1+\omega,1+\omega),\quad (2,3+2\omega,2+3\omega),\quad (3+2\omega,2+3\omega,2\omega)$.

| Member | $\tau$ |
|:---|:---:|
| 850<sub>(4,13,18)</sub> | (132,000) |
| 857<sub>(4,14,18)</sub> | (123,110) |
| 858<sub>(4,14,19)</sub> | (132,110) |
| 862<sub>(4,15,17)</sub> | (132,220) |
| 864<sub>(4,15,19)</sub> | (123,220) |
| 1243<sub>(8,13,17)</sub> | (132,020) |
| 1245<sub>(8,13,19)</sub> | (123,020) |
| 1250<sub>(8,14,17)</sub> | (123,100) |
| 1251<sub>(8,14,18)</sub> | (132,100) |
| 1257<sub>(8,15,18)</sub> | (123,210) |
| 1258<sub>(8,15,19)</sub> | (132,210) |
| 1446<sub>(12,13,18)</sub> | (123,010) |
| 1447<sub>(12,13,19)</sub> | (132,010) |
| 1452<sub>(12,14,17)</sub> | (132,120) |
| 1454<sub>(12,14,19)</sub> | (123,120) |
| 1458<sub>(12,15,17)</sub> | (123,200) |
| 1459<sub>(12,15,18)</sub> | (132,200) |

### Group 39

**Representative** $851_{(4,13,19)}$

The admissible coefficient vectors are

- $(-3/2-\omega,-1/2-1/2\omega,-1/2-1/2\omega),\quad (-1,-1,-\omega),\quad (-1,-\omega,-1)$,
- $(-1/2+\omega,-1/2-1/2\omega,-1/2-1/2\omega),\quad (-1-1/2\omega,-1/2,-1/2-\omega),\quad (-1-1/2\omega,-1/2-\omega,-1/2)$,
- $(-1/2+1/2\omega,-1-1/2\omega,-1/2\omega),\quad (-1/2+1/2\omega,-1/2\omega,-1-1/2\omega),\quad (-1/2,-1/2+1/2\omega,1/2-1/2\omega)$,
- $(-1/2,-1/2-1/2\omega,-1/2-1/2\omega),\quad (-1/2,1/2-1/2\omega,-1/2+1/2\omega),\quad (-1-3/2\omega,1/2,1/2)$,
- $(-1/2-1/2\omega,-1-3/2\omega,1/2\omega),\quad (-1/2-1/2\omega,1/2\omega,-1-3/2\omega),\quad (-1/2-1/2\omega,1/2\omega,1/2\omega)$,
- $(-1/2-1/2\omega,1/2\omega,-1/2\omega),\quad (-1/2-1/2\omega,1/2\omega,1-1/2\omega),\quad (-1/2-1/2\omega,-1/2\omega,1/2\omega)$,
- $(-1/2-1/2\omega,1-1/2\omega,1/2\omega),\quad (1/2\omega,-3/2-\omega,1/2),\quad (1/2\omega,-1/2+\omega,1/2)$,
- $(1/2\omega,-1/2,1/2),\quad (1/2\omega,1/2,-3/2-\omega),\quad (1/2\omega,1/2,-1/2+\omega)$,
- $(1/2\omega,1/2,-1/2),\quad (1/2\omega,1/2,1/2),\quad (1/2+3/2\omega,1/2\omega,1/2\omega)$,
- $(-1/2-\omega,1/2+1/2\omega,1/2-1/2\omega),\quad (-1/2-\omega,1/2-1/2\omega,1/2+1/2\omega),\quad (1/2+\omega,-1/2+1/2\omega,1/2+1/2\omega)$,
- $(1/2+\omega,1/2+1/2\omega,-1/2+1/2\omega),\quad (-1/2\omega,-1/2-\omega,1/2+\omega),\quad (-1/2\omega,1/2+\omega,-1/2-\omega)$,
- $(-1/2\omega,1/2,1/2),\quad (1/2+1/2\omega,-1-1/2\omega,1+1/2\omega),\quad (1/2+1/2\omega,1/2\omega,1/2\omega)$,
- $(1/2+1/2\omega,1+1/2\omega,-1-1/2\omega),\quad (-\omega,-\omega,1+\omega),\quad (-\omega,1+\omega,-\omega)$,
- $(1/2,-1/2-1/2\omega,-1/2-1/2\omega),\quad (1/2,-1/2-1/2\omega,1/2+3/2\omega),\quad (1/2,-1/2-1/2\omega,1/2+1/2\omega)$,
- $(1/2,-1/2-1/2\omega,3/2+1/2\omega),\quad (1/2,1/2+3/2\omega,-1/2-1/2\omega),\quad (1/2,1/2+1/2\omega,-1/2-1/2\omega)$,
- $(1/2,3/2+1/2\omega,-1/2-1/2\omega),\quad (1+\omega,-1,1+\omega),\quad (1+\omega,1+\omega,-1)$,
- $(1/2-1/2\omega,-1/2\omega,1+1/2\omega),\quad (1/2-1/2\omega,1+1/2\omega,-1/2\omega),\quad (1+1/2\omega,-1/2,1/2+\omega)$,
- $(1+1/2\omega,1/2+\omega,-1/2),\quad (1-1/2\omega,1/2,1/2),\quad (3/2+1/2\omega,1/2\omega,1/2\omega)$.

| Member | $\tau$ |
|:---|:---:|
| 856<sub>(4,14,17)</sub> | (123,110) |
| 863<sub>(4,15,18)</sub> | (123,220) |
| 1244<sub>(8,13,18)</sub> | (123,020) |
| 1252<sub>(8,14,19)</sub> | (123,100) |
| 1256<sub>(8,15,17)</sub> | (123,210) |
| 1445<sub>(12,13,17)</sub> | (123,010) |
| 1453<sub>(12,14,18)</sub> | (123,120) |
| 1460<sub>(12,15,19)</sub> | (123,200) |

### Group 40

**Representative** $852_{(4,13,20)}$

The admissible coefficient vectors are

- $(-2-\omega,\omega^2,-2-3\omega),\quad (-2-\omega,\omega^2,\omega^2),\quad (-2-\omega,\omega^2,-1-2\omega)$,
- $(-2-\omega,\omega^2,-2\omega),\quad (-1+\omega,\omega^2,-3-2\omega),\quad (-1+\omega,\omega^2,-2)$,
- $(-1+\omega,\omega^2,-2-\omega),\quad (-1+\omega,\omega^2,\omega^2),\quad (-1,\omega^2,-2-2\omega)$,
- $(-1,\omega^2,-1),\quad (-1,\omega^2,\omega^2),\quad (-1,\omega^2,-\omega)$,
- $(-1-2\omega,1,-2\omega),\quad (-1-2\omega,1,1),\quad (-1-2\omega,1,1-\omega)$,
- $(-1-2\omega,1,2-\omega),\quad (1+2\omega,\omega,-2),\quad (1+2\omega,\omega,-1+2\omega)$,
- $(1+2\omega,\omega,-1+\omega),\quad (1+2\omega,\omega,\omega),\quad (-\omega,1,-\omega)$,
- $(-\omega,1,1+\omega),\quad (-\omega,1,1),\quad (-\omega,1,2)$,
- $(1+\omega,\omega,-1),\quad (1+\omega,\omega,2\omega),\quad (1+\omega,\omega,\omega)$,
- $(1+\omega,\omega,1+\omega),\quad (1-\omega,1,1),\quad (1-\omega,1,2+2\omega)$,
- $(1-\omega,1,2+\omega),\quad (1-\omega,1,3+\omega),\quad (2+\omega,\omega,\omega)$,
- $(2+\omega,\omega,1+3\omega),\quad (2+\omega,\omega,1+2\omega),\quad (2+\omega,\omega,2+2\omega)$.

<details>
<summary>Show 53 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 853<sub>(4,13,21)</sub> | (132,000) |
| 859<sub>(4,14,20)</sub> | (123,110) |
| 860<sub>(4,14,21)</sub> | (132,110) |
| 865<sub>(4,15,20)</sub> | (123,220) |
| 866<sub>(4,15,21)</sub> | (132,220) |
| 867<sub>(4,16,17)</sub> | (213,200) |
| 868<sub>(4,16,18)</sub> | (213,010) |
| 869<sub>(4,16,19)</sub> | (213,120) |
| 875<sub>(4,17,21)</sub> | (312,200) |
| 878<sub>(4,18,21)</sub> | (312,010) |
| 880<sub>(4,19,21)</sub> | (312,120) |
| 1246<sub>(8,13,20)</sub> | (123,020) |
| 1247<sub>(8,13,21)</sub> | (132,020) |
| 1253<sub>(8,14,20)</sub> | (123,100) |
| 1254<sub>(8,14,21)</sub> | (132,100) |
| 1259<sub>(8,15,20)</sub> | (123,210) |
| 1260<sub>(8,15,21)</sub> | (132,210) |
| 1261<sub>(8,16,17)</sub> | (213,000) |
| 1262<sub>(8,16,18)</sub> | (213,110) |
| 1263<sub>(8,16,19)</sub> | (213,220) |
| 1269<sub>(8,17,21)</sub> | (312,000) |
| 1272<sub>(8,18,21)</sub> | (312,110) |
| 1274<sub>(8,19,21)</sub> | (312,220) |
| 1448<sub>(12,13,20)</sub> | (123,010) |
| 1449<sub>(12,13,21)</sub> | (132,010) |
| 1455<sub>(12,14,20)</sub> | (123,120) |
| 1456<sub>(12,14,21)</sub> | (132,120) |
| 1461<sub>(12,15,20)</sub> | (123,200) |
| 1462<sub>(12,15,21)</sub> | (132,200) |
| 1463<sub>(12,16,17)</sub> | (213,100) |
| 1464<sub>(12,16,18)</sub> | (213,210) |
| 1465<sub>(12,16,19)</sub> | (213,020) |
| 1471<sub>(12,17,21)</sub> | (312,100) |
| 1474<sub>(12,18,21)</sub> | (312,210) |
| 1476<sub>(12,19,21)</sub> | (312,020) |
| 1491<sub>(13,16,17)</sub> | (231,220) |
| 1492<sub>(13,16,18)</sub> | (231,200) |
| 1493<sub>(13,16,19)</sub> | (231,210) |
| 1498<sub>(13,17,20)</sub> | (321,220) |
| 1501<sub>(13,18,20)</sub> | (321,200) |
| 1503<sub>(13,19,20)</sub> | (321,210) |
| 1512<sub>(14,16,17)</sub> | (231,020) |
| 1513<sub>(14,16,18)</sub> | (231,000) |
| 1514<sub>(14,16,19)</sub> | (231,010) |
| 1519<sub>(14,17,20)</sub> | (321,020) |
| 1522<sub>(14,18,20)</sub> | (321,000) |
| 1524<sub>(14,19,20)</sub> | (321,010) |
| 1527<sub>(15,16,17)</sub> | (231,120) |
| 1528<sub>(15,16,18)</sub> | (231,100) |
| 1529<sub>(15,16,19)</sub> | (231,110) |
| 1534<sub>(15,17,20)</sub> | (321,120) |
| 1537<sub>(15,18,20)</sub> | (321,100) |
| 1539<sub>(15,19,20)</sub> | (321,110) |

</details>

### Group 41

**Representative** $871_{(4,16,21)}$

The admissible coefficient vectors are

- $(\omega^2,-1-2\omega,\omega^2),\quad (\omega^2,-1-2\omega,\omega),\quad (\omega^2,-1-2\omega,1)$,
- $(\omega^2,-\omega,\omega^2),\quad (\omega^2,-\omega,\omega),\quad (\omega^2,-\omega,1)$,
- $(\omega^2,1-\omega,\omega^2),\quad (\omega^2,1-\omega,\omega),\quad (\omega^2,1-\omega,1)$,
- $(\omega,-2-\omega,\omega^2),\quad (\omega,-2-\omega,\omega),\quad (\omega,-2-\omega,1)$,
- $(\omega,-1+\omega,\omega^2),\quad (\omega,-1+\omega,\omega),\quad (\omega,-1+\omega,1)$,
- $(\omega,-1,\omega^2),\quad (\omega,-1,\omega),\quad (\omega,-1,1)$,
- $(1,1+2\omega,\omega^2),\quad (1,1+2\omega,\omega),\quad (1,1+2\omega,1)$,
- $(1,1+\omega,\omega^2),\quad (1,1+\omega,\omega),\quad (1,1+\omega,1)$,
- $(1,2+\omega,\omega^2),\quad (1,2+\omega,\omega),\quad (1,2+\omega,1)$.

| Member | $\tau$ |
|:---|:---:|
| 881<sub>(4,20,21)</sub> | (213,200) |
| 1265<sub>(8,16,21)</sub> | (123,100) |
| 1275<sub>(8,20,21)</sub> | (213,000) |
| 1467<sub>(12,16,21)</sub> | (123,200) |
| 1477<sub>(12,20,21)</sub> | (213,100) |
| 1494<sub>(13,16,20)</sub> | (132,000) |
| 1505<sub>(13,20,21)</sub> | (231,200) |
| 1515<sub>(14,16,20)</sub> | (132,100) |
| 1526<sub>(14,20,21)</sub> | (231,000) |
| 1530<sub>(15,16,20)</sub> | (132,200) |
| 1541<sub>(15,20,21)</sub> | (231,100) |
| 1544<sub>(16,17,20)</sub> | (312,000) |
| 1545<sub>(16,17,21)</sub> | (321,020) |
| 1547<sub>(16,18,20)</sub> | (312,010) |
| 1548<sub>(16,18,21)</sub> | (321,000) |
| 1549<sub>(16,19,20)</sub> | (312,020) |
| 1550<sub>(16,19,21)</sub> | (321,010) |

### Group 42

**Representative** $1551_{(16,20,21)}$

The admissible coefficient vectors are

- $(\omega^2,\omega^2,\omega^2),\quad (\omega^2,\omega^2,\omega),\quad (\omega^2,\omega^2,1)$,
- $(\omega^2,\omega,\omega^2),\quad (\omega^2,\omega,\omega),\quad (\omega^2,\omega,1)$,
- $(\omega^2,1,\omega^2),\quad (\omega^2,1,\omega),\quad (\omega^2,1,1)$,
- $(\omega,\omega^2,\omega^2),\quad (\omega,\omega^2,\omega),\quad (\omega,\omega^2,1)$,
- $(\omega,\omega,\omega^2),\quad (\omega,\omega,\omega),\quad (\omega,\omega,1)$,
- $(\omega,1,\omega^2),\quad (\omega,1,\omega),\quad (\omega,1,1)$,
- $(1,\omega^2,\omega^2),\quad (1,\omega^2,\omega),\quad (1,\omega^2,1)$,
- $(1,\omega,\omega^2),\quad (1,\omega,\omega),\quad (1,\omega,1)$,
- $(1,1,\omega^2),\quad (1,1,\omega),\quad (1,1,1)$.

### Group 43\*

**Representative** $1563_{(1,2,3,5)}$

The admissible coefficient vectors are

- $(-1,\omega^2,\omega^2),\quad (\omega^2,-\omega,\omega^2),\quad (-2/3-1/3\omega,-1/3-2/3\omega,\omega^2)$,
- $(\omega,-1,\omega),\quad (1/3+2/3\omega,-1/3+1/3\omega,\omega),\quad (-\omega,1,1)$,
- $(1/3-1/3\omega,2/3+1/3\omega,1),\quad (1+\omega,\omega,\omega),\quad (1,1+\omega,1)$.

<details>
<summary>Show 863 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 1564<sub>(1,2,3,6)</sub> | (123,110) |
| 1565<sub>(1,2,3,7)</sub> | (123,220) |
| 1567<sub>(1,2,3,9)</sub> | (213,200) |
| 1568<sub>(1,2,3,10)</sub> | (213,010) |
| 1569<sub>(1,2,3,11)</sub> | (213,120) |
| 1580<sub>(1,2,4,5)</sub> | (123,000) |
| 1581<sub>(1,2,4,6)</sub> | (123,110) |
| 1582<sub>(1,2,4,7)</sub> | (123,220) |
| 1584<sub>(1,2,4,9)</sub> | (213,200) |
| 1585<sub>(1,2,4,10)</sub> | (213,010) |
| 1586<sub>(1,2,4,11)</sub> | (213,120) |
| 1600<sub>(1,2,5,9)</sub> | (132,000) |
| 1604<sub>(1,2,5,13)</sub> | (132,000) |
| 1611<sub>(1,2,5,20)</sub> | (132,000) |
| 1612<sub>(1,2,5,21)</sub> | (123,000) |
| 1616<sub>(1,2,6,10)</sub> | (231,010) |
| 1617<sub>(1,2,6,11)</sub> | (312,120) |
| 1620<sub>(1,2,6,14)</sub> | (231,010) |
| 1622<sub>(1,2,6,16)</sub> | (312,120) |
| 1625<sub>(1,2,6,19)</sub> | (312,120) |
| 1626<sub>(1,2,6,20)</sub> | (231,010) |
| 1627<sub>(1,2,6,21)</sub> | (123,110) |
| 1629<sub>(1,2,7,9)</sub> | (321,220) |
| 1636<sub>(1,2,7,16)</sub> | (321,220) |
| 1637<sub>(1,2,7,17)</sub> | (321,220) |
| 1641<sub>(1,2,7,21)</sub> | (123,220) |
| 1658<sub>(1,2,9,13)</sub> | (132,000) |
| 1661<sub>(1,2,9,16)</sub> | (321,220) |
| 1662<sub>(1,2,9,17)</sub> | (321,220) |
| 1665<sub>(1,2,9,20)</sub> | (132,000) |
| 1666<sub>(1,2,9,21)</sub> | (213,200) |
| 1670<sub>(1,2,10,14)</sub> | (231,010) |
| 1676<sub>(1,2,10,20)</sub> | (231,010) |
| 1677<sub>(1,2,10,21)</sub> | (213,010) |
| 1682<sub>(1,2,11,16)</sub> | (312,120) |
| 1685<sub>(1,2,11,19)</sub> | (312,120) |
| 1687<sub>(1,2,11,21)</sub> | (213,120) |
| 1703<sub>(1,2,13,20)</sub> | (132,000) |
| 1710<sub>(1,2,14,20)</sub> | (231,010) |
| 1718<sub>(1,2,16,17)</sub> | (321,220) |
| 1720<sub>(1,2,16,19)</sub> | (312,120) |
| 1733<sub>(1,3,4,5)</sub> | (123,000) |
| 1734<sub>(1,3,4,6)</sub> | (123,110) |
| 1735<sub>(1,3,4,7)</sub> | (123,220) |
| 1737<sub>(1,3,4,9)</sub> | (213,200) |
| 1738<sub>(1,3,4,10)</sub> | (213,010) |
| 1739<sub>(1,3,4,11)</sub> | (213,120) |
| 1753<sub>(1,3,5,9)</sub> | (231,200) |
| 1754<sub>(1,3,5,10)</sub> | (312,010) |
| 1757<sub>(1,3,5,13)</sub> | (231,200) |
| 1760<sub>(1,3,5,16)</sub> | (312,010) |
| 1762<sub>(1,3,5,18)</sub> | (312,010) |
| 1764<sub>(1,3,5,20)</sub> | (231,200) |
| 1765<sub>(1,3,5,21)</sub> | (123,000) |
| 1770<sub>(1,3,6,11)</sub> | (321,110) |
| 1775<sub>(1,3,6,16)</sub> | (321,110) |
| 1778<sub>(1,3,6,19)</sub> | (321,110) |
| 1780<sub>(1,3,6,21)</sub> | (123,110) |
| 1784<sub>(1,3,7,11)</sub> | (132,220) |
| 1788<sub>(1,3,7,15)</sub> | (132,220) |
| 1793<sub>(1,3,7,20)</sub> | (132,220) |
| 1794<sub>(1,3,7,21)</sub> | (123,220) |
| 1811<sub>(1,3,9,13)</sub> | (231,200) |
| 1818<sub>(1,3,9,20)</sub> | (231,200) |
| 1819<sub>(1,3,9,21)</sub> | (213,200) |
| 1825<sub>(1,3,10,16)</sub> | (312,010) |
| 1827<sub>(1,3,10,18)</sub> | (312,010) |
| 1830<sub>(1,3,10,21)</sub> | (213,010) |
| 1834<sub>(1,3,11,15)</sub> | (132,220) |
| 1835<sub>(1,3,11,16)</sub> | (321,110) |
| 1838<sub>(1,3,11,19)</sub> | (321,110) |
| 1839<sub>(1,3,11,20)</sub> | (132,220) |
| 1840<sub>(1,3,11,21)</sub> | (213,120) |
| 1856<sub>(1,3,13,20)</sub> | (231,200) |
| 1869<sub>(1,3,15,20)</sub> | (132,220) |
| 1872<sub>(1,3,16,18)</sub> | (312,010) |
| 1873<sub>(1,3,16,19)</sub> | (321,110) |
| 1901<sub>(1,4,5,21)</sub> | (123,000) |
| 1916<sub>(1,4,6,21)</sub> | (123,110) |
| 1930<sub>(1,4,7,21)</sub> | (123,220) |
| 1955<sub>(1,4,9,21)</sub> | (213,200) |
| 1966<sub>(1,4,10,21)</sub> | (213,010) |
| 1976<sub>(1,4,11,21)</sub> | (213,120) |
| 2022<sub>(1,5,6,7)</sub> | (213,220) |
| 2023<sub>(1,5,6,8)</sub> | (213,220) |
| 2024<sub>(1,5,6,9)</sub> | (132,020) |
| 2026<sub>(1,5,6,11)</sub> | (321,210) |
| 2028<sub>(1,5,6,13)</sub> | (132,020) |
| 2031<sub>(1,5,6,16)</sub> | (321,210) |
| 2034<sub>(1,5,6,19)</sub> | (321,210) |
| 2035<sub>(1,5,6,20)</sub> | (132,020) |
| 2036<sub>(1,5,6,21)</sub> | (213,220) |
| 2037<sub>(1,5,7,8)</sub> | (213,220) |
| 2038<sub>(1,5,7,9)</sub> | (231,220) |
| 2042<sub>(1,5,7,13)</sub> | (231,220) |
| 2049<sub>(1,5,7,20)</sub> | (231,220) |
| 2050<sub>(1,5,7,21)</sub> | (213,220) |
| 2063<sub>(1,5,8,21)</sub> | (213,220) |
| 2064<sub>(1,5,9,10)</sub> | (132,010) |
| 2065<sub>(1,5,9,11)</sub> | (231,210) |
| 2078<sub>(1,5,10,13)</sub> | (132,010) |
| 2081<sub>(1,5,10,16)</sub> | (312,010) |
| 2083<sub>(1,5,10,18)</sub> | (312,010) |
| 2085<sub>(1,5,10,20)</sub> | (132,010) |
| 2088<sub>(1,5,11,13)</sub> | (231,210) |
| 2091<sub>(1,5,11,16)</sub> | (321,210) |
| 2094<sub>(1,5,11,19)</sub> | (321,210) |
| 2095<sub>(1,5,11,20)</sub> | (231,210) |
| 2128<sub>(1,5,16,18)</sub> | (312,010) |
| 2129<sub>(1,5,16,19)</sub> | (321,210) |
| 2142<sub>(1,6,7,8)</sub> | (213,220) |
| 2145<sub>(1,6,7,11)</sub> | (312,220) |
| 2150<sub>(1,6,7,16)</sub> | (312,220) |
| 2153<sub>(1,6,7,19)</sub> | (312,220) |
| 2155<sub>(1,6,7,21)</sub> | (213,220) |
| 2168<sub>(1,6,8,21)</sub> | (213,220) |
| 2170<sub>(1,6,9,11)</sub> | (312,020) |
| 2172<sub>(1,6,9,13)</sub> | (132,020) |
| 2175<sub>(1,6,9,16)</sub> | (312,020) |
| 2178<sub>(1,6,9,19)</sub> | (312,020) |
| 2179<sub>(1,6,9,20)</sub> | (132,020) |
| 2181<sub>(1,6,10,11)</sub> | (321,010) |
| 2184<sub>(1,6,10,14)</sub> | (231,010) |
| 2186<sub>(1,6,10,16)</sub> | (321,010) |
| 2189<sub>(1,6,10,19)</sub> | (321,010) |
| 2190<sub>(1,6,10,20)</sub> | (231,010) |
| 2217<sub>(1,6,13,20)</sub> | (132,020) |
| 2224<sub>(1,6,14,20)</sub> | (231,010) |
| 2259<sub>(1,7,8,21)</sub> | (213,220) |
| 2263<sub>(1,7,9,13)</sub> | (231,220) |
| 2266<sub>(1,7,9,16)</sub> | (321,220) |
| 2267<sub>(1,7,9,17)</sub> | (321,220) |
| 2270<sub>(1,7,9,20)</sub> | (231,220) |
| 2286<sub>(1,7,11,15)</sub> | (132,220) |
| 2287<sub>(1,7,11,16)</sub> | (312,220) |
| 2290<sub>(1,7,11,19)</sub> | (312,220) |
| 2291<sub>(1,7,11,20)</sub> | (132,220) |
| 2308<sub>(1,7,13,20)</sub> | (231,220) |
| 2321<sub>(1,7,15,20)</sub> | (132,220) |
| 2323<sub>(1,7,16,17)</sub> | (321,220) |
| 2325<sub>(1,7,16,19)</sub> | (312,220) |
| 2416<sub>(1,9,10,11)</sub> | (123,010) |
| 2417<sub>(1,9,10,12)</sub> | (123,010) |
| 2418<sub>(1,9,10,13)</sub> | (132,010) |
| 2425<sub>(1,9,10,20)</sub> | (132,010) |
| 2426<sub>(1,9,10,21)</sub> | (123,010) |
| 2427<sub>(1,9,11,12)</sub> | (123,010) |
| 2428<sub>(1,9,11,13)</sub> | (231,210) |
| 2431<sub>(1,9,11,16)</sub> | (312,020) |
| 2434<sub>(1,9,11,19)</sub> | (312,020) |
| 2435<sub>(1,9,11,20)</sub> | (231,210) |
| 2436<sub>(1,9,11,21)</sub> | (123,010) |
| 2445<sub>(1,9,12,21)</sub> | (123,010) |
| 2467<sub>(1,9,16,17)</sub> | (321,220) |
| 2469<sub>(1,9,16,19)</sub> | (312,020) |
| 2482<sub>(1,10,11,12)</sub> | (123,010) |
| 2486<sub>(1,10,11,16)</sub> | (321,010) |
| 2489<sub>(1,10,11,19)</sub> | (321,010) |
| 2491<sub>(1,10,11,21)</sub> | (123,010) |
| 2500<sub>(1,10,12,21)</sub> | (123,010) |
| 2507<sub>(1,10,13,20)</sub> | (132,010) |
| 2514<sub>(1,10,14,20)</sub> | (231,010) |
| 2523<sub>(1,10,16,18)</sub> | (312,010) |
| 2524<sub>(1,10,16,19)</sub> | (321,010) |
| 2545<sub>(1,11,12,21)</sub> | (123,010) |
| 2552<sub>(1,11,13,20)</sub> | (231,210) |
| 2565<sub>(1,11,15,20)</sub> | (132,220) |
| 2702<sub>(2,3,4,5)</sub> | (123,000) |
| 2703<sub>(2,3,4,6)</sub> | (123,110) |
| 2704<sub>(2,3,4,7)</sub> | (123,220) |
| 2706<sub>(2,3,4,9)</sub> | (213,200) |
| 2707<sub>(2,3,4,10)</sub> | (213,010) |
| 2708<sub>(2,3,4,11)</sub> | (213,120) |
| 2723<sub>(2,3,5,10)</sub> | (321,000) |
| 2729<sub>(2,3,5,16)</sub> | (321,000) |
| 2731<sub>(2,3,5,18)</sub> | (321,000) |
| 2734<sub>(2,3,5,21)</sub> | (123,000) |
| 2738<sub>(2,3,6,10)</sub> | (132,110) |
| 2742<sub>(2,3,6,14)</sub> | (132,110) |
| 2748<sub>(2,3,6,20)</sub> | (132,110) |
| 2749<sub>(2,3,6,21)</sub> | (123,110) |
| 2751<sub>(2,3,7,9)</sub> | (312,200) |
| 2753<sub>(2,3,7,11)</sub> | (231,120) |
| 2757<sub>(2,3,7,15)</sub> | (231,120) |
| 2758<sub>(2,3,7,16)</sub> | (312,200) |
| 2759<sub>(2,3,7,17)</sub> | (312,200) |
| 2762<sub>(2,3,7,20)</sub> | (231,120) |
| 2763<sub>(2,3,7,21)</sub> | (123,220) |
| 2783<sub>(2,3,9,16)</sub> | (312,200) |
| 2784<sub>(2,3,9,17)</sub> | (312,200) |
| 2788<sub>(2,3,9,21)</sub> | (213,200) |
| 2792<sub>(2,3,10,14)</sub> | (132,110) |
| 2794<sub>(2,3,10,16)</sub> | (321,000) |
| 2796<sub>(2,3,10,18)</sub> | (321,000) |
| 2798<sub>(2,3,10,20)</sub> | (132,110) |
| 2799<sub>(2,3,10,21)</sub> | (213,010) |
| 2803<sub>(2,3,11,15)</sub> | (231,120) |
| 2808<sub>(2,3,11,20)</sub> | (231,120) |
| 2809<sub>(2,3,11,21)</sub> | (213,120) |
| 2832<sub>(2,3,14,20)</sub> | (132,110) |
| 2838<sub>(2,3,15,20)</sub> | (231,120) |
| 2840<sub>(2,3,16,17)</sub> | (312,200) |
| 2841<sub>(2,3,16,18)</sub> | (321,000) |
| 2870<sub>(2,4,5,21)</sub> | (123,000) |
| 2885<sub>(2,4,6,21)</sub> | (123,110) |
| 2899<sub>(2,4,7,21)</sub> | (123,220) |
| 2924<sub>(2,4,9,21)</sub> | (213,200) |
| 2935<sub>(2,4,10,21)</sub> | (213,010) |
| 2945<sub>(2,4,11,21)</sub> | (213,120) |
| 2991<sub>(2,5,6,7)</sub> | (213,000) |
| 2992<sub>(2,5,6,8)</sub> | (213,000) |
| 2994<sub>(2,5,6,10)</sub> | (231,000) |
| 2998<sub>(2,5,6,14)</sub> | (231,000) |
| 3004<sub>(2,5,6,20)</sub> | (231,000) |
| 3005<sub>(2,5,6,21)</sub> | (213,000) |
| 3006<sub>(2,5,7,8)</sub> | (213,000) |
| 3007<sub>(2,5,7,9)</sub> | (312,000) |
| 3014<sub>(2,5,7,16)</sub> | (312,000) |
| 3015<sub>(2,5,7,17)</sub> | (312,000) |
| 3019<sub>(2,5,7,21)</sub> | (213,000) |
| 3032<sub>(2,5,8,21)</sub> | (213,000) |
| 3036<sub>(2,5,9,13)</sub> | (132,000) |
| 3039<sub>(2,5,9,16)</sub> | (312,000) |
| 3040<sub>(2,5,9,17)</sub> | (312,000) |
| 3043<sub>(2,5,9,20)</sub> | (132,000) |
| 3048<sub>(2,5,10,14)</sub> | (231,000) |
| 3050<sub>(2,5,10,16)</sub> | (321,000) |
| 3052<sub>(2,5,10,18)</sub> | (321,000) |
| 3054<sub>(2,5,10,20)</sub> | (231,000) |
| 3081<sub>(2,5,13,20)</sub> | (132,000) |
| 3088<sub>(2,5,14,20)</sub> | (231,000) |
| 3096<sub>(2,5,16,17)</sub> | (312,000) |
| 3097<sub>(2,5,16,18)</sub> | (321,000) |
| 3111<sub>(2,6,7,8)</sub> | (213,000) |
| 3112<sub>(2,6,7,9)</sub> | (321,020) |
| 3113<sub>(2,6,7,10)</sub> | (132,100) |
| 3117<sub>(2,6,7,14)</sub> | (132,100) |
| 3119<sub>(2,6,7,16)</sub> | (321,020) |
| 3120<sub>(2,6,7,17)</sub> | (321,020) |
| 3123<sub>(2,6,7,20)</sub> | (132,100) |
| 3124<sub>(2,6,7,21)</sub> | (213,000) |
| 3137<sub>(2,6,8,21)</sub> | (213,000) |
| 3138<sub>(2,6,9,10)</sub> | (231,020) |
| 3142<sub>(2,6,9,14)</sub> | (231,020) |
| 3144<sub>(2,6,9,16)</sub> | (321,020) |
| 3145<sub>(2,6,9,17)</sub> | (321,020) |
| 3148<sub>(2,6,9,20)</sub> | (231,020) |
| 3150<sub>(2,6,10,11)</sub> | (132,120) |
| 3163<sub>(2,6,11,14)</sub> | (132,120) |
| 3165<sub>(2,6,11,16)</sub> | (312,120) |
| 3168<sub>(2,6,11,19)</sub> | (312,120) |
| 3169<sub>(2,6,11,20)</sub> | (132,120) |
| 3201<sub>(2,6,16,17)</sub> | (321,020) |
| 3203<sub>(2,6,16,19)</sub> | (312,120) |
| 3228<sub>(2,7,8,21)</sub> | (213,000) |
| 3229<sub>(2,7,9,10)</sub> | (312,100) |
| 3230<sub>(2,7,9,11)</sub> | (321,120) |
| 3244<sub>(2,7,10,14)</sub> | (132,100) |
| 3246<sub>(2,7,10,16)</sub> | (312,100) |
| 3247<sub>(2,7,10,17)</sub> | (312,100) |
| 3250<sub>(2,7,10,20)</sub> | (132,100) |
| 3255<sub>(2,7,11,15)</sub> | (231,120) |
| 3256<sub>(2,7,11,16)</sub> | (321,120) |
| 3257<sub>(2,7,11,17)</sub> | (321,120) |
| 3260<sub>(2,7,11,20)</sub> | (231,120) |
| 3284<sub>(2,7,14,20)</sub> | (132,100) |
| 3290<sub>(2,7,15,20)</sub> | (231,120) |
| 3385<sub>(2,9,10,11)</sub> | (123,120) |
| 3386<sub>(2,9,10,12)</sub> | (123,120) |
| 3388<sub>(2,9,10,14)</sub> | (231,020) |
| 3390<sub>(2,9,10,16)</sub> | (312,100) |
| 3391<sub>(2,9,10,17)</sub> | (312,100) |
| 3394<sub>(2,9,10,20)</sub> | (231,020) |
| 3395<sub>(2,9,10,21)</sub> | (123,120) |
| 3396<sub>(2,9,11,12)</sub> | (123,120) |
| 3400<sub>(2,9,11,16)</sub> | (321,120) |
| 3401<sub>(2,9,11,17)</sub> | (321,120) |
| 3405<sub>(2,9,11,21)</sub> | (123,120) |
| 3414<sub>(2,9,12,21)</sub> | (123,120) |
| 3421<sub>(2,9,13,20)</sub> | (132,000) |
| 3428<sub>(2,9,14,20)</sub> | (231,020) |
| 3451<sub>(2,10,11,12)</sub> | (123,120) |
| 3453<sub>(2,10,11,14)</sub> | (132,120) |
| 3459<sub>(2,10,11,20)</sub> | (132,120) |
| 3460<sub>(2,10,11,21)</sub> | (123,120) |
| 3469<sub>(2,10,12,21)</sub> | (123,120) |
| 3491<sub>(2,10,16,17)</sub> | (312,100) |
| 3492<sub>(2,10,16,18)</sub> | (321,000) |
| 3514<sub>(2,11,12,21)</sub> | (123,120) |
| 3528<sub>(2,11,14,20)</sub> | (132,120) |
| 3534<sub>(2,11,15,20)</sub> | (231,120) |
| 3536<sub>(2,11,16,17)</sub> | (321,120) |
| 3538<sub>(2,11,16,19)</sub> | (312,120) |
| 3686<sub>(3,4,5,21)</sub> | (123,000) |
| 3701<sub>(3,4,6,21)</sub> | (123,110) |
| 3715<sub>(3,4,7,21)</sub> | (123,220) |
| 3740<sub>(3,4,9,21)</sub> | (213,200) |
| 3751<sub>(3,4,10,21)</sub> | (213,010) |
| 3761<sub>(3,4,11,21)</sub> | (213,120) |
| 3807<sub>(3,5,6,7)</sub> | (213,110) |
| 3808<sub>(3,5,6,8)</sub> | (213,110) |
| 3810<sub>(3,5,6,10)</sub> | (312,110) |
| 3816<sub>(3,5,6,16)</sub> | (312,110) |
| 3818<sub>(3,5,6,18)</sub> | (312,110) |
| 3821<sub>(3,5,6,21)</sub> | (213,110) |
| 3822<sub>(3,5,7,8)</sub> | (213,110) |
| 3824<sub>(3,5,7,10)</sub> | (321,100) |
| 3825<sub>(3,5,7,11)</sub> | (132,210) |
| 3829<sub>(3,5,7,15)</sub> | (132,210) |
| 3830<sub>(3,5,7,16)</sub> | (321,100) |
| 3832<sub>(3,5,7,18)</sub> | (321,100) |
| 3834<sub>(3,5,7,20)</sub> | (132,210) |
| 3835<sub>(3,5,7,21)</sub> | (213,110) |
| 3848<sub>(3,5,8,21)</sub> | (213,110) |
| 3849<sub>(3,5,9,10)</sub> | (321,200) |
| 3852<sub>(3,5,9,13)</sub> | (231,200) |
| 3855<sub>(3,5,9,16)</sub> | (321,200) |
| 3857<sub>(3,5,9,18)</sub> | (321,200) |
| 3859<sub>(3,5,9,20)</sub> | (231,200) |
| 3861<sub>(3,5,10,11)</sub> | (312,210) |
| 3875<sub>(3,5,11,15)</sub> | (132,210) |
| 3876<sub>(3,5,11,16)</sub> | (312,210) |
| 3878<sub>(3,5,11,18)</sub> | (312,210) |
| 3880<sub>(3,5,11,20)</sub> | (132,210) |
| 3897<sub>(3,5,13,20)</sub> | (231,200) |
| 3910<sub>(3,5,15,20)</sub> | (132,210) |
| 3927<sub>(3,6,7,8)</sub> | (213,110) |
| 3930<sub>(3,6,7,11)</sub> | (231,110) |
| 3934<sub>(3,6,7,15)</sub> | (231,110) |
| 3939<sub>(3,6,7,20)</sub> | (231,110) |
| 3940<sub>(3,6,7,21)</sub> | (213,110) |
| 3953<sub>(3,6,8,21)</sub> | (213,110) |
| 3969<sub>(3,6,10,14)</sub> | (132,110) |
| 3971<sub>(3,6,10,16)</sub> | (312,110) |
| 3973<sub>(3,6,10,18)</sub> | (312,110) |
| 3975<sub>(3,6,10,20)</sub> | (132,110) |
| 3980<sub>(3,6,11,15)</sub> | (231,110) |
| 3981<sub>(3,6,11,16)</sub> | (321,110) |
| 3984<sub>(3,6,11,19)</sub> | (321,110) |
| 3985<sub>(3,6,11,20)</sub> | (231,110) |
| 4009<sub>(3,6,14,20)</sub> | (132,110) |
| 4015<sub>(3,6,15,20)</sub> | (231,110) |
| 4018<sub>(3,6,16,18)</sub> | (312,110) |
| 4019<sub>(3,6,16,19)</sub> | (321,110) |
| 4044<sub>(3,7,8,21)</sub> | (213,110) |
| 4046<sub>(3,7,9,11)</sub> | (132,200) |
| 4050<sub>(3,7,9,15)</sub> | (132,200) |
| 4051<sub>(3,7,9,16)</sub> | (312,200) |
| 4052<sub>(3,7,9,17)</sub> | (312,200) |
| 4055<sub>(3,7,9,20)</sub> | (132,200) |
| 4057<sub>(3,7,10,11)</sub> | (231,100) |
| 4061<sub>(3,7,10,15)</sub> | (231,100) |
| 4062<sub>(3,7,10,16)</sub> | (321,100) |
| 4064<sub>(3,7,10,18)</sub> | (321,100) |
| 4066<sub>(3,7,10,20)</sub> | (231,100) |
| 4108<sub>(3,7,16,17)</sub> | (312,200) |
| 4109<sub>(3,7,16,18)</sub> | (321,100) |
| 4201<sub>(3,9,10,11)</sub> | (123,200) |
| 4202<sub>(3,9,10,12)</sub> | (123,200) |
| 4206<sub>(3,9,10,16)</sub> | (321,200) |
| 4208<sub>(3,9,10,18)</sub> | (321,200) |
| 4211<sub>(3,9,10,21)</sub> | (123,200) |
| 4212<sub>(3,9,11,12)</sub> | (123,200) |
| 4215<sub>(3,9,11,15)</sub> | (132,200) |
| 4220<sub>(3,9,11,20)</sub> | (132,200) |
| 4221<sub>(3,9,11,21)</sub> | (123,200) |
| 4230<sub>(3,9,12,21)</sub> | (123,200) |
| 4237<sub>(3,9,13,20)</sub> | (231,200) |
| 4250<sub>(3,9,15,20)</sub> | (132,200) |
| 4252<sub>(3,9,16,17)</sub> | (312,200) |
| 4253<sub>(3,9,16,18)</sub> | (321,200) |
| 4267<sub>(3,10,11,12)</sub> | (123,200) |
| 4270<sub>(3,10,11,15)</sub> | (231,100) |
| 4271<sub>(3,10,11,16)</sub> | (312,210) |
| 4273<sub>(3,10,11,18)</sub> | (312,210) |
| 4275<sub>(3,10,11,20)</sub> | (231,100) |
| 4276<sub>(3,10,11,21)</sub> | (123,200) |
| 4285<sub>(3,10,12,21)</sub> | (123,200) |
| 4299<sub>(3,10,14,20)</sub> | (132,110) |
| 4305<sub>(3,10,15,20)</sub> | (231,100) |
| 4330<sub>(3,11,12,21)</sub> | (123,200) |
| 4353<sub>(3,11,16,18)</sub> | (312,210) |
| 4354<sub>(3,11,16,19)</sub> | (321,110) |
| 5168<sub>(5,6,7,9)</sub> | (123,020) |
| 5169<sub>(5,6,7,10)</sub> | (123,100) |
| 5170<sub>(5,6,7,11)</sub> | (123,210) |
| 5181<sub>(5,6,8,9)</sub> | (123,020) |
| 5182<sub>(5,6,8,10)</sub> | (123,100) |
| 5183<sub>(5,6,8,11)</sub> | (123,210) |
| 5197<sub>(5,6,9,13)</sub> | (132,020) |
| 5204<sub>(5,6,9,20)</sub> | (132,020) |
| 5205<sub>(5,6,9,21)</sub> | (123,020) |
| 5209<sub>(5,6,10,14)</sub> | (231,000) |
| 5211<sub>(5,6,10,16)</sub> | (312,110) |
| 5213<sub>(5,6,10,18)</sub> | (312,110) |
| 5215<sub>(5,6,10,20)</sub> | (231,000) |
| 5216<sub>(5,6,10,21)</sub> | (123,100) |
| 5221<sub>(5,6,11,16)</sub> | (321,210) |
| 5224<sub>(5,6,11,19)</sub> | (321,210) |
| 5226<sub>(5,6,11,21)</sub> | (123,210) |
| 5242<sub>(5,6,13,20)</sub> | (132,020) |
| 5249<sub>(5,6,14,20)</sub> | (231,000) |
| 5258<sub>(5,6,16,18)</sub> | (312,110) |
| 5259<sub>(5,6,16,19)</sub> | (321,210) |
| 5272<sub>(5,7,8,9)</sub> | (123,020) |
| 5273<sub>(5,7,8,10)</sub> | (123,100) |
| 5274<sub>(5,7,8,11)</sub> | (123,210) |
| 5288<sub>(5,7,9,13)</sub> | (231,220) |
| 5291<sub>(5,7,9,16)</sub> | (312,000) |
| 5292<sub>(5,7,9,17)</sub> | (312,000) |
| 5295<sub>(5,7,9,20)</sub> | (231,220) |
| 5296<sub>(5,7,9,21)</sub> | (123,020) |
| 5302<sub>(5,7,10,16)</sub> | (321,100) |
| 5304<sub>(5,7,10,18)</sub> | (321,100) |
| 5307<sub>(5,7,10,21)</sub> | (123,100) |
| 5311<sub>(5,7,11,15)</sub> | (132,210) |
| 5316<sub>(5,7,11,20)</sub> | (132,210) |
| 5317<sub>(5,7,11,21)</sub> | (123,210) |
| 5333<sub>(5,7,13,20)</sub> | (231,220) |
| 5346<sub>(5,7,15,20)</sub> | (132,210) |
| 5348<sub>(5,7,16,17)</sub> | (312,000) |
| 5349<sub>(5,7,16,18)</sub> | (321,100) |
| 5374<sub>(5,8,9,21)</sub> | (123,020) |
| 5385<sub>(5,8,10,21)</sub> | (123,100) |
| 5395<sub>(5,8,11,21)</sub> | (123,210) |
| 5441<sub>(5,9,10,11)</sub> | (213,210) |
| 5442<sub>(5,9,10,12)</sub> | (213,210) |
| 5443<sub>(5,9,10,13)</sub> | (132,010) |
| 5446<sub>(5,9,10,16)</sub> | (321,200) |
| 5448<sub>(5,9,10,18)</sub> | (321,200) |
| 5450<sub>(5,9,10,20)</sub> | (132,010) |
| 5451<sub>(5,9,10,21)</sub> | (213,210) |
| 5452<sub>(5,9,11,12)</sub> | (213,210) |
| 5453<sub>(5,9,11,13)</sub> | (231,210) |
| 5460<sub>(5,9,11,20)</sub> | (231,210) |
| 5461<sub>(5,9,11,21)</sub> | (213,210) |
| 5470<sub>(5,9,12,21)</sub> | (213,210) |
| 5492<sub>(5,9,16,17)</sub> | (312,000) |
| 5493<sub>(5,9,16,18)</sub> | (321,200) |
| 5507<sub>(5,10,11,12)</sub> | (213,210) |
| 5511<sub>(5,10,11,16)</sub> | (312,210) |
| 5513<sub>(5,10,11,18)</sub> | (312,210) |
| 5516<sub>(5,10,11,21)</sub> | (213,210) |
| 5525<sub>(5,10,12,21)</sub> | (213,210) |
| 5532<sub>(5,10,13,20)</sub> | (132,010) |
| 5539<sub>(5,10,14,20)</sub> | (231,000) |
| 5570<sub>(5,11,12,21)</sub> | (213,210) |
| 5577<sub>(5,11,13,20)</sub> | (231,210) |
| 5590<sub>(5,11,15,20)</sub> | (132,210) |
| 5593<sub>(5,11,16,18)</sub> | (312,210) |
| 5594<sub>(5,11,16,19)</sub> | (321,210) |
| 5727<sub>(6,7,8,9)</sub> | (123,020) |
| 5728<sub>(6,7,8,10)</sub> | (123,100) |
| 5729<sub>(6,7,8,11)</sub> | (123,210) |
| 5746<sub>(6,7,9,16)</sub> | (321,020) |
| 5747<sub>(6,7,9,17)</sub> | (321,020) |
| 5751<sub>(6,7,9,21)</sub> | (123,020) |
| 5755<sub>(6,7,10,14)</sub> | (132,100) |
| 5761<sub>(6,7,10,20)</sub> | (132,100) |
| 5762<sub>(6,7,10,21)</sub> | (123,100) |
| 5766<sub>(6,7,11,15)</sub> | (231,110) |
| 5767<sub>(6,7,11,16)</sub> | (312,220) |
| 5770<sub>(6,7,11,19)</sub> | (312,220) |
| 5771<sub>(6,7,11,20)</sub> | (231,110) |
| 5772<sub>(6,7,11,21)</sub> | (123,210) |
| 5795<sub>(6,7,14,20)</sub> | (132,100) |
| 5801<sub>(6,7,15,20)</sub> | (231,110) |
| 5803<sub>(6,7,16,17)</sub> | (321,020) |
| 5805<sub>(6,7,16,19)</sub> | (312,220) |
| 5829<sub>(6,8,9,21)</sub> | (123,020) |
| 5840<sub>(6,8,10,21)</sub> | (123,100) |
| 5850<sub>(6,8,11,21)</sub> | (123,210) |
| 5896<sub>(6,9,10,11)</sub> | (213,020) |
| 5897<sub>(6,9,10,12)</sub> | (213,020) |
| 5899<sub>(6,9,10,14)</sub> | (231,020) |
| 5905<sub>(6,9,10,20)</sub> | (231,020) |
| 5906<sub>(6,9,10,21)</sub> | (213,020) |
| 5907<sub>(6,9,11,12)</sub> | (213,020) |
| 5911<sub>(6,9,11,16)</sub> | (312,020) |
| 5914<sub>(6,9,11,19)</sub> | (312,020) |
| 5916<sub>(6,9,11,21)</sub> | (213,020) |
| 5925<sub>(6,9,12,21)</sub> | (213,020) |
| 5932<sub>(6,9,13,20)</sub> | (132,020) |
| 5939<sub>(6,9,14,20)</sub> | (231,020) |
| 5947<sub>(6,9,16,17)</sub> | (321,020) |
| 5949<sub>(6,9,16,19)</sub> | (312,020) |
| 5962<sub>(6,10,11,12)</sub> | (213,020) |
| 5964<sub>(6,10,11,14)</sub> | (132,120) |
| 5966<sub>(6,10,11,16)</sub> | (321,010) |
| 5969<sub>(6,10,11,19)</sub> | (321,010) |
| 5970<sub>(6,10,11,20)</sub> | (132,120) |
| 5971<sub>(6,10,11,21)</sub> | (213,020) |
| 5980<sub>(6,10,12,21)</sub> | (213,020) |
| 6003<sub>(6,10,16,18)</sub> | (312,110) |
| 6004<sub>(6,10,16,19)</sub> | (321,010) |
| 6025<sub>(6,11,12,21)</sub> | (213,020) |
| 6039<sub>(6,11,14,20)</sub> | (132,120) |
| 6045<sub>(6,11,15,20)</sub> | (231,110) |
| 6193<sub>(7,8,9,21)</sub> | (123,020) |
| 6204<sub>(7,8,10,21)</sub> | (123,100) |
| 6214<sub>(7,8,11,21)</sub> | (123,210) |
| 6260<sub>(7,9,10,11)</sub> | (213,100) |
| 6261<sub>(7,9,10,12)</sub> | (213,100) |
| 6265<sub>(7,9,10,16)</sub> | (312,100) |
| 6266<sub>(7,9,10,17)</sub> | (312,100) |
| 6270<sub>(7,9,10,21)</sub> | (213,100) |
| 6271<sub>(7,9,11,12)</sub> | (213,100) |
| 6274<sub>(7,9,11,15)</sub> | (132,200) |
| 6275<sub>(7,9,11,16)</sub> | (321,120) |
| 6276<sub>(7,9,11,17)</sub> | (321,120) |
| 6279<sub>(7,9,11,20)</sub> | (132,200) |
| 6280<sub>(7,9,11,21)</sub> | (213,100) |
| 6289<sub>(7,9,12,21)</sub> | (213,100) |
| 6296<sub>(7,9,13,20)</sub> | (231,220) |
| 6309<sub>(7,9,15,20)</sub> | (132,200) |
| 6326<sub>(7,10,11,12)</sub> | (213,100) |
| 6329<sub>(7,10,11,15)</sub> | (231,100) |
| 6334<sub>(7,10,11,20)</sub> | (231,100) |
| 6335<sub>(7,10,11,21)</sub> | (213,100) |
| 6344<sub>(7,10,12,21)</sub> | (213,100) |
| 6358<sub>(7,10,14,20)</sub> | (132,100) |
| 6364<sub>(7,10,15,20)</sub> | (231,100) |
| 6366<sub>(7,10,16,17)</sub> | (312,100) |
| 6367<sub>(7,10,16,18)</sub> | (321,100) |
| 6389<sub>(7,11,12,21)</sub> | (213,100) |
| 6411<sub>(7,11,16,17)</sub> | (321,120) |
| 6413<sub>(7,11,16,19)</sub> | (312,220) |
| 6857<sub>(9,10,13,20)</sub> | (132,010) |
| 6864<sub>(9,10,14,20)</sub> | (231,020) |
| 6872<sub>(9,10,16,17)</sub> | (312,100) |
| 6873<sub>(9,10,16,18)</sub> | (321,200) |
| 6902<sub>(9,11,13,20)</sub> | (231,210) |
| 6915<sub>(9,11,15,20)</sub> | (132,200) |
| 6917<sub>(9,11,16,17)</sub> | (321,120) |
| 6919<sub>(9,11,16,19)</sub> | (312,020) |
| 7074<sub>(10,11,14,20)</sub> | (132,120) |
| 7080<sub>(10,11,15,20)</sub> | (231,100) |
| 7083<sub>(10,11,16,18)</sub> | (312,210) |
| 7084<sub>(10,11,16,19)</sub> | (321,010) |
| 7547<sub>(1,2,3,4,5)</sub> | (123,000) |
| 7548<sub>(1,2,3,4,6)</sub> | (123,110) |
| 7549<sub>(1,2,3,4,7)</sub> | (123,220) |
| 7551<sub>(1,2,3,4,9)</sub> | (213,200) |
| 7552<sub>(1,2,3,4,10)</sub> | (213,010) |
| 7553<sub>(1,2,3,4,11)</sub> | (213,120) |
| 7579<sub>(1,2,3,5,21)</sub> | (123,000) |
| 7594<sub>(1,2,3,6,21)</sub> | (123,110) |
| 7608<sub>(1,2,3,7,21)</sub> | (123,220) |
| 7633<sub>(1,2,3,9,21)</sub> | (213,200) |
| 7644<sub>(1,2,3,10,21)</sub> | (213,010) |
| 7654<sub>(1,2,3,11,21)</sub> | (213,120) |
| 7715<sub>(1,2,4,5,21)</sub> | (123,000) |
| 7730<sub>(1,2,4,6,21)</sub> | (123,110) |
| 7744<sub>(1,2,4,7,21)</sub> | (123,220) |
| 7769<sub>(1,2,4,9,21)</sub> | (213,200) |
| 7780<sub>(1,2,4,10,21)</sub> | (213,010) |
| 7790<sub>(1,2,4,11,21)</sub> | (213,120) |
| 7881<sub>(1,2,5,9,13)</sub> | (132,000) |
| 7888<sub>(1,2,5,9,20)</sub> | (132,000) |
| 7926<sub>(1,2,5,13,20)</sub> | (132,000) |
| 7998<sub>(1,2,6,10,14)</sub> | (231,010) |
| 8004<sub>(1,2,6,10,20)</sub> | (231,010) |
| 8010<sub>(1,2,6,11,16)</sub> | (312,120) |
| 8013<sub>(1,2,6,11,19)</sub> | (312,120) |
| 8038<sub>(1,2,6,14,20)</sub> | (231,010) |
| 8048<sub>(1,2,6,16,19)</sub> | (312,120) |
| 8080<sub>(1,2,7,9,16)</sub> | (321,220) |
| 8081<sub>(1,2,7,9,17)</sub> | (321,220) |
| 8137<sub>(1,2,7,16,17)</sub> | (321,220) |
| 8266<sub>(1,2,9,13,20)</sub> | (132,000) |
| 8281<sub>(1,2,9,16,17)</sub> | (321,220) |
| 8328<sub>(1,2,10,14,20)</sub> | (231,010) |
| 8383<sub>(1,2,11,16,19)</sub> | (312,120) |
| 8531<sub>(1,3,4,5,21)</sub> | (123,000) |
| 8546<sub>(1,3,4,6,21)</sub> | (123,110) |
| 8560<sub>(1,3,4,7,21)</sub> | (123,220) |
| 8585<sub>(1,3,4,9,21)</sub> | (213,200) |
| 8596<sub>(1,3,4,10,21)</sub> | (213,010) |
| 8606<sub>(1,3,4,11,21)</sub> | (213,120) |
| 8697<sub>(1,3,5,9,13)</sub> | (231,200) |
| 8704<sub>(1,3,5,9,20)</sub> | (231,200) |
| 8711<sub>(1,3,5,10,16)</sub> | (312,010) |
| 8713<sub>(1,3,5,10,18)</sub> | (312,010) |
| 8742<sub>(1,3,5,13,20)</sub> | (231,200) |
| 8758<sub>(1,3,5,16,18)</sub> | (312,010) |
| 8826<sub>(1,3,6,11,16)</sub> | (321,110) |
| 8829<sub>(1,3,6,11,19)</sub> | (321,110) |
| 8864<sub>(1,3,6,16,19)</sub> | (321,110) |
| 8916<sub>(1,3,7,11,15)</sub> | (132,220) |
| 8921<sub>(1,3,7,11,20)</sub> | (132,220) |
| 8951<sub>(1,3,7,15,20)</sub> | (132,220) |
| 9082<sub>(1,3,9,13,20)</sub> | (231,200) |
| 9153<sub>(1,3,10,16,18)</sub> | (312,010) |
| 9195<sub>(1,3,11,15,20)</sub> | (132,220) |
| 9199<sub>(1,3,11,16,19)</sub> | (321,110) |
| 10012<sub>(1,5,6,7,8)</sub> | (213,220) |
| 10025<sub>(1,5,6,7,21)</sub> | (213,220) |
| 10038<sub>(1,5,6,8,21)</sub> | (213,220) |
| 10042<sub>(1,5,6,9,13)</sub> | (132,020) |
| 10049<sub>(1,5,6,9,20)</sub> | (132,020) |
| 10066<sub>(1,5,6,11,16)</sub> | (321,210) |
| 10069<sub>(1,5,6,11,19)</sub> | (321,210) |
| 10087<sub>(1,5,6,13,20)</sub> | (132,020) |
| 10104<sub>(1,5,6,16,19)</sub> | (321,210) |
| 10129<sub>(1,5,7,8,21)</sub> | (213,220) |
| 10133<sub>(1,5,7,9,13)</sub> | (231,220) |
| 10140<sub>(1,5,7,9,20)</sub> | (231,220) |
| 10178<sub>(1,5,7,13,20)</sub> | (231,220) |
| 10288<sub>(1,5,9,10,13)</sub> | (132,010) |
| 10295<sub>(1,5,9,10,20)</sub> | (132,010) |
| 10298<sub>(1,5,9,11,13)</sub> | (231,210) |
| 10305<sub>(1,5,9,11,20)</sub> | (231,210) |
| 10377<sub>(1,5,10,13,20)</sub> | (132,010) |
| 10393<sub>(1,5,10,16,18)</sub> | (312,010) |
| 10422<sub>(1,5,11,13,20)</sub> | (231,210) |
| 10439<sub>(1,5,11,16,19)</sub> | (321,210) |
| 10584<sub>(1,6,7,8,21)</sub> | (213,220) |
| 10612<sub>(1,6,7,11,16)</sub> | (312,220) |
| 10615<sub>(1,6,7,11,19)</sub> | (312,220) |
| 10650<sub>(1,6,7,16,19)</sub> | (312,220) |
| 10756<sub>(1,6,9,11,16)</sub> | (312,020) |
| 10759<sub>(1,6,9,11,19)</sub> | (312,020) |
| 10777<sub>(1,6,9,13,20)</sub> | (132,020) |
| 10794<sub>(1,6,9,16,19)</sub> | (312,020) |
| 10811<sub>(1,6,10,11,16)</sub> | (321,010) |
| 10814<sub>(1,6,10,11,19)</sub> | (321,010) |
| 10839<sub>(1,6,10,14,20)</sub> | (231,010) |
| 10849<sub>(1,6,10,16,19)</sub> | (321,010) |
| 11141<sub>(1,7,9,13,20)</sub> | (231,220) |
| 11156<sub>(1,7,9,16,17)</sub> | (321,220) |
| 11254<sub>(1,7,11,15,20)</sub> | (132,220) |
| 11258<sub>(1,7,11,16,19)</sub> | (312,220) |
| 11677<sub>(1,9,10,11,12)</sub> | (123,010) |
| 11686<sub>(1,9,10,11,21)</sub> | (123,010) |
| 11695<sub>(1,9,10,12,21)</sub> | (123,010) |
| 11702<sub>(1,9,10,13,20)</sub> | (132,010) |
| 11740<sub>(1,9,11,12,21)</sub> | (123,010) |
| 11747<sub>(1,9,11,13,20)</sub> | (231,210) |
| 11764<sub>(1,9,11,16,19)</sub> | (312,020) |
| 11905<sub>(1,10,11,12,21)</sub> | (123,010) |
| 11929<sub>(1,10,11,16,19)</sub> | (321,010) |
| 12407<sub>(2,3,4,5,21)</sub> | (123,000) |
| 12422<sub>(2,3,4,6,21)</sub> | (123,110) |
| 12436<sub>(2,3,4,7,21)</sub> | (123,220) |
| 12461<sub>(2,3,4,9,21)</sub> | (213,200) |
| 12472<sub>(2,3,4,10,21)</sub> | (213,010) |
| 12482<sub>(2,3,4,11,21)</sub> | (213,120) |
| 12587<sub>(2,3,5,10,16)</sub> | (321,000) |
| 12589<sub>(2,3,5,10,18)</sub> | (321,000) |
| 12634<sub>(2,3,5,16,18)</sub> | (321,000) |
| 12690<sub>(2,3,6,10,14)</sub> | (132,110) |
| 12696<sub>(2,3,6,10,20)</sub> | (132,110) |
| 12730<sub>(2,3,6,14,20)</sub> | (132,110) |
| 12772<sub>(2,3,7,9,16)</sub> | (312,200) |
| 12773<sub>(2,3,7,9,17)</sub> | (312,200) |
| 12792<sub>(2,3,7,11,15)</sub> | (231,120) |
| 12797<sub>(2,3,7,11,20)</sub> | (231,120) |
| 12827<sub>(2,3,7,15,20)</sub> | (231,120) |
| 12829<sub>(2,3,7,16,17)</sub> | (312,200) |
| 12973<sub>(2,3,9,16,17)</sub> | (312,200) |
| 13020<sub>(2,3,10,14,20)</sub> | (132,110) |
| 13029<sub>(2,3,10,16,18)</sub> | (321,000) |
| 13071<sub>(2,3,11,15,20)</sub> | (231,120) |
| 13888<sub>(2,5,6,7,8)</sub> | (213,000) |
| 13901<sub>(2,5,6,7,21)</sub> | (213,000) |
| 13914<sub>(2,5,6,8,21)</sub> | (213,000) |
| 13930<sub>(2,5,6,10,14)</sub> | (231,000) |
| 13936<sub>(2,5,6,10,20)</sub> | (231,000) |
| 13970<sub>(2,5,6,14,20)</sub> | (231,000) |
| 14005<sub>(2,5,7,8,21)</sub> | (213,000) |
| 14012<sub>(2,5,7,9,16)</sub> | (312,000) |
| 14013<sub>(2,5,7,9,17)</sub> | (312,000) |
| 14069<sub>(2,5,7,16,17)</sub> | (312,000) |
| 14198<sub>(2,5,9,13,20)</sub> | (132,000) |
| 14213<sub>(2,5,9,16,17)</sub> | (312,000) |
| 14260<sub>(2,5,10,14,20)</sub> | (231,000) |
| 14269<sub>(2,5,10,16,18)</sub> | (321,000) |
| 14460<sub>(2,6,7,8,21)</sub> | (213,000) |
| 14467<sub>(2,6,7,9,16)</sub> | (321,020) |
| 14468<sub>(2,6,7,9,17)</sub> | (321,020) |
| 14476<sub>(2,6,7,10,14)</sub> | (132,100) |
| 14482<sub>(2,6,7,10,20)</sub> | (132,100) |
| 14516<sub>(2,6,7,14,20)</sub> | (132,100) |
| 14524<sub>(2,6,7,16,17)</sub> | (321,020) |
| 14620<sub>(2,6,9,10,14)</sub> | (231,020) |
| 14626<sub>(2,6,9,10,20)</sub> | (231,020) |
| 14660<sub>(2,6,9,14,20)</sub> | (231,020) |
| 14668<sub>(2,6,9,16,17)</sub> | (321,020) |
| 14685<sub>(2,6,10,11,14)</sub> | (132,120) |
| 14691<sub>(2,6,10,11,20)</sub> | (132,120) |
| 14760<sub>(2,6,11,14,20)</sub> | (132,120) |
| 14770<sub>(2,6,11,16,19)</sub> | (312,120) |
| 14986<sub>(2,7,9,10,16)</sub> | (312,100) |
| 14987<sub>(2,7,9,10,17)</sub> | (312,100) |
| 14996<sub>(2,7,9,11,16)</sub> | (321,120) |
| 14997<sub>(2,7,9,11,17)</sub> | (321,120) |
| 15079<sub>(2,7,10,14,20)</sub> | (132,100) |
| 15087<sub>(2,7,10,16,17)</sub> | (312,100) |
| 15130<sub>(2,7,11,15,20)</sub> | (231,120) |
| 15132<sub>(2,7,11,16,17)</sub> | (321,120) |
| 15553<sub>(2,9,10,11,12)</sub> | (123,120) |
| 15562<sub>(2,9,10,11,21)</sub> | (123,120) |
| 15571<sub>(2,9,10,12,21)</sub> | (123,120) |
| 15585<sub>(2,9,10,14,20)</sub> | (231,020) |
| 15593<sub>(2,9,10,16,17)</sub> | (312,100) |
| 15616<sub>(2,9,11,12,21)</sub> | (123,120) |
| 15638<sub>(2,9,11,16,17)</sub> | (321,120) |
| 15781<sub>(2,10,11,12,21)</sub> | (123,120) |
| 15795<sub>(2,10,11,14,20)</sub> | (132,120) |
| 16948<sub>(3,5,6,7,8)</sub> | (213,110) |
| 16961<sub>(3,5,6,7,21)</sub> | (213,110) |
| 16974<sub>(3,5,6,8,21)</sub> | (213,110) |
| 16992<sub>(3,5,6,10,16)</sub> | (312,110) |
| 16994<sub>(3,5,6,10,18)</sub> | (312,110) |
| 17039<sub>(3,5,6,16,18)</sub> | (312,110) |
| 17065<sub>(3,5,7,8,21)</sub> | (213,110) |
| 17083<sub>(3,5,7,10,16)</sub> | (321,100) |
| 17085<sub>(3,5,7,10,18)</sub> | (321,100) |
| 17092<sub>(3,5,7,11,15)</sub> | (132,210) |
| 17097<sub>(3,5,7,11,20)</sub> | (132,210) |
| 17127<sub>(3,5,7,15,20)</sub> | (132,210) |
| 17130<sub>(3,5,7,16,18)</sub> | (321,100) |
| 17227<sub>(3,5,9,10,16)</sub> | (321,200) |
| 17229<sub>(3,5,9,10,18)</sub> | (321,200) |
| 17258<sub>(3,5,9,13,20)</sub> | (231,200) |
| 17274<sub>(3,5,9,16,18)</sub> | (321,200) |
| 17292<sub>(3,5,10,11,16)</sub> | (312,210) |
| 17294<sub>(3,5,10,11,18)</sub> | (312,210) |
| 17371<sub>(3,5,11,15,20)</sub> | (132,210) |
| 17374<sub>(3,5,11,16,18)</sub> | (312,210) |
| 17520<sub>(3,6,7,8,21)</sub> | (213,110) |
| 17547<sub>(3,6,7,11,15)</sub> | (231,110) |
| 17552<sub>(3,6,7,11,20)</sub> | (231,110) |
| 17582<sub>(3,6,7,15,20)</sub> | (231,110) |
| 17775<sub>(3,6,10,14,20)</sub> | (132,110) |
| 17784<sub>(3,6,10,16,18)</sub> | (312,110) |
| 17826<sub>(3,6,11,15,20)</sub> | (231,110) |
| 17830<sub>(3,6,11,16,19)</sub> | (321,110) |
| 18055<sub>(3,7,9,11,15)</sub> | (132,200) |
| 18060<sub>(3,7,9,11,20)</sub> | (132,200) |
| 18090<sub>(3,7,9,15,20)</sub> | (132,200) |
| 18092<sub>(3,7,9,16,17)</sub> | (312,200) |
| 18110<sub>(3,7,10,11,15)</sub> | (231,100) |
| 18115<sub>(3,7,10,11,20)</sub> | (231,100) |
| 18145<sub>(3,7,10,15,20)</sub> | (231,100) |
| 18148<sub>(3,7,10,16,18)</sub> | (321,100) |
| 18613<sub>(3,9,10,11,12)</sub> | (123,200) |
| 18622<sub>(3,9,10,11,21)</sub> | (123,200) |
| 18631<sub>(3,9,10,12,21)</sub> | (123,200) |
| 18654<sub>(3,9,10,16,18)</sub> | (321,200) |
| 18676<sub>(3,9,11,12,21)</sub> | (123,200) |
| 18696<sub>(3,9,11,15,20)</sub> | (132,200) |
| 18841<sub>(3,10,11,12,21)</sub> | (123,200) |
| 18861<sub>(3,10,11,15,20)</sub> | (231,100) |
| 18864<sub>(3,10,11,16,18)</sub> | (312,210) |
| 21708<sub>(5,6,7,8,9)</sub> | (123,020) |
| 21709<sub>(5,6,7,8,10)</sub> | (123,100) |
| 21710<sub>(5,6,7,8,11)</sub> | (123,210) |
| 21732<sub>(5,6,7,9,21)</sub> | (123,020) |
| 21743<sub>(5,6,7,10,21)</sub> | (123,100) |
| 21753<sub>(5,6,7,11,21)</sub> | (123,210) |
| 21810<sub>(5,6,8,9,21)</sub> | (123,020) |
| 21821<sub>(5,6,8,10,21)</sub> | (123,100) |
| 21831<sub>(5,6,8,11,21)</sub> | (123,210) |
| 21913<sub>(5,6,9,13,20)</sub> | (132,020) |
| 21975<sub>(5,6,10,14,20)</sub> | (231,000) |
| 21984<sub>(5,6,10,16,18)</sub> | (312,110) |
| 22030<sub>(5,6,11,16,19)</sub> | (321,210) |
| 22174<sub>(5,7,8,9,21)</sub> | (123,020) |
| 22185<sub>(5,7,8,10,21)</sub> | (123,100) |
| 22195<sub>(5,7,8,11,21)</sub> | (123,210) |
| 22277<sub>(5,7,9,13,20)</sub> | (231,220) |
| 22292<sub>(5,7,9,16,17)</sub> | (312,000) |
| 22348<sub>(5,7,10,16,18)</sub> | (321,100) |
| 22390<sub>(5,7,11,15,20)</sub> | (132,210) |
| 22813<sub>(5,9,10,11,12)</sub> | (213,210) |
| 22822<sub>(5,9,10,11,21)</sub> | (213,210) |
| 22831<sub>(5,9,10,12,21)</sub> | (213,210) |
| 22838<sub>(5,9,10,13,20)</sub> | (132,010) |
| 22854<sub>(5,9,10,16,18)</sub> | (321,200) |
| 22876<sub>(5,9,11,12,21)</sub> | (213,210) |
| 22883<sub>(5,9,11,13,20)</sub> | (231,210) |
| 23041<sub>(5,10,11,12,21)</sub> | (213,210) |
| 23064<sub>(5,10,11,16,18)</sub> | (312,210) |
| 23539<sub>(6,7,8,9,21)</sub> | (123,020) |
| 23550<sub>(6,7,8,10,21)</sub> | (123,100) |
| 23560<sub>(6,7,8,11,21)</sub> | (123,210) |
| 23657<sub>(6,7,9,16,17)</sub> | (321,020) |
| 23704<sub>(6,7,10,14,20)</sub> | (132,100) |
| 23755<sub>(6,7,11,15,20)</sub> | (231,110) |
| 23759<sub>(6,7,11,16,19)</sub> | (312,220) |
| 24178<sub>(6,9,10,11,12)</sub> | (213,020) |
| 24187<sub>(6,9,10,11,21)</sub> | (213,020) |
| 24196<sub>(6,9,10,12,21)</sub> | (213,020) |
| 24210<sub>(6,9,10,14,20)</sub> | (231,020) |
| 24241<sub>(6,9,11,12,21)</sub> | (213,020) |
| 24265<sub>(6,9,11,16,19)</sub> | (312,020) |
| 24406<sub>(6,10,11,12,21)</sub> | (213,020) |
| 24420<sub>(6,10,11,14,20)</sub> | (132,120) |
| 24430<sub>(6,10,11,16,19)</sub> | (321,010) |
| 25179<sub>(7,9,10,11,12)</sub> | (213,100) |
| 25188<sub>(7,9,10,11,21)</sub> | (213,100) |
| 25197<sub>(7,9,10,12,21)</sub> | (213,100) |
| 25219<sub>(7,9,10,16,17)</sub> | (312,100) |
| 25242<sub>(7,9,11,12,21)</sub> | (213,100) |
| 25262<sub>(7,9,11,15,20)</sub> | (132,200) |
| 25264<sub>(7,9,11,16,17)</sub> | (321,120) |
| 25407<sub>(7,10,11,12,21)</sub> | (213,100) |
| 25427<sub>(7,10,11,15,20)</sub> | (231,100) |
| 27911<sub>(1,2,3,4,5,21)</sub> | (123,000) |
| 27926<sub>(1,2,3,4,6,21)</sub> | (123,110) |
| 27940<sub>(1,2,3,4,7,21)</sub> | (123,220) |
| 27965<sub>(1,2,3,4,9,21)</sub> | (213,200) |
| 27976<sub>(1,2,3,4,10,21)</sub> | (213,010) |
| 27986<sub>(1,2,3,4,11,21)</sub> | (213,120) |
| 29702<sub>(1,2,5,9,13,20)</sub> | (132,000) |
| 30219<sub>(1,2,6,10,14,20)</sub> | (231,010) |
| 30274<sub>(1,2,6,11,16,19)</sub> | (312,120) |
| 30536<sub>(1,2,7,9,16,17)</sub> | (321,220) |
| 32762<sub>(1,3,5,9,13,20)</sub> | (231,200) |
| 32833<sub>(1,3,5,10,16,18)</sub> | (312,010) |
| 33334<sub>(1,3,6,11,16,19)</sub> | (321,110) |
| 33694<sub>(1,3,7,11,15,20)</sub> | (132,220) |
| 37224<sub>(1,5,6,7,8,21)</sub> | (213,220) |
| 37417<sub>(1,5,6,9,13,20)</sub> | (132,020) |
| 37534<sub>(1,5,6,11,16,19)</sub> | (321,210) |
| 37781<sub>(1,5,7,9,13,20)</sub> | (231,220) |
| 38342<sub>(1,5,9,10,13,20)</sub> | (132,010) |
| 38387<sub>(1,5,9,11,13,20)</sub> | (231,210) |
| 39263<sub>(1,6,7,11,16,19)</sub> | (312,220) |
| 39769<sub>(1,6,9,11,16,19)</sub> | (312,020) |
| 39934<sub>(1,6,10,11,16,19)</sub> | (321,010) |
| 42121<sub>(1,9,10,11,12,21)</sub> | (123,010) |
| 44461<sub>(2,3,5,10,16,18)</sub> | (321,000) |
| 44907<sub>(2,3,6,10,14,20)</sub> | (132,110) |
| 45224<sub>(2,3,7,9,16,17)</sub> | (312,200) |
| 45322<sub>(2,3,7,11,15,20)</sub> | (231,120) |
| 48852<sub>(2,5,6,7,8,21)</sub> | (213,000) |
| 49107<sub>(2,5,6,10,14,20)</sub> | (231,000) |
| 49424<sub>(2,5,7,9,16,17)</sub> | (312,000) |
| 50789<sub>(2,6,7,9,16,17)</sub> | (321,020) |
| 50836<sub>(2,6,7,10,14,20)</sub> | (132,100) |
| 51342<sub>(2,6,9,10,14,20)</sub> | (231,020) |
| 51552<sub>(2,6,10,11,14,20)</sub> | (132,120) |
| 52351<sub>(2,7,9,10,16,17)</sub> | (312,100) |
| 52396<sub>(2,7,9,11,16,17)</sub> | (321,120) |
| 53749<sub>(2,9,10,11,12,21)</sub> | (123,120) |
| 57420<sub>(3,5,6,7,8,21)</sub> | (213,110) |
| 57684<sub>(3,5,6,10,16,18)</sub> | (312,110) |
| 58048<sub>(3,5,7,10,16,18)</sub> | (321,100) |
| 58090<sub>(3,5,7,11,15,20)</sub> | (132,210) |
| 58554<sub>(3,5,9,10,16,18)</sub> | (321,200) |
| 58764<sub>(3,5,10,11,16,18)</sub> | (312,210) |
| 59455<sub>(3,6,7,11,15,20)</sub> | (231,110) |
| 60962<sub>(3,7,9,11,15,20)</sub> | (132,200) |
| 61127<sub>(3,7,10,11,15,20)</sub> | (231,100) |
| 62317<sub>(3,9,10,11,12,21)</sub> | (123,200) |
| 69795<sub>(5,6,7,8,9,21)</sub> | (123,020) |
| 69806<sub>(5,6,7,8,10,21)</sub> | (123,100) |
| 69816<sub>(5,6,7,8,11,21)</sub> | (123,210) |
| 72873<sub>(5,9,10,11,12,21)</sub> | (213,210) |
| 75876<sub>(6,9,10,11,12,21)</sub> | (213,020) |
| 77878<sub>(7,9,10,11,12,21)</sub> | (213,100) |

</details>

### Group 44\*

**Representative** $1566_{(1,2,3,8)}$

The admissible coefficient vectors are

- $(-1/3+1/3\omega,-2/3-1/3\omega,\omega^2),\quad (-1/3+1/3\omega,-2/3-1/3\omega,\omega),\quad (-1/3+1/3\omega,-2/3-1/3\omega,1)$,
- $(-1/3-2/3\omega,1/3-1/3\omega,\omega^2),\quad (-1/3-2/3\omega,1/3-1/3\omega,\omega),\quad (-1/3-2/3\omega,1/3-1/3\omega,1)$,
- $(2/3+1/3\omega,1/3+2/3\omega,\omega^2),\quad (2/3+1/3\omega,1/3+2/3\omega,\omega),\quad (2/3+1/3\omega,1/3+2/3\omega,1)$.

<details>
<summary>Show 287 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 1570<sub>(1,2,3,12)</sub> | (213,200) |
| 1583<sub>(1,2,4,8)</sub> | (123,000) |
| 1587<sub>(1,2,4,12)</sub> | (213,200) |
| 1654<sub>(1,2,8,21)</sub> | (123,000) |
| 1696<sub>(1,2,12,21)</sub> | (213,200) |
| 1736<sub>(1,3,4,8)</sub> | (123,000) |
| 1740<sub>(1,3,4,12)</sub> | (213,200) |
| 1807<sub>(1,3,8,21)</sub> | (123,000) |
| 1849<sub>(1,3,12,21)</sub> | (213,200) |
| 1943<sub>(1,4,8,21)</sub> | (123,000) |
| 1985<sub>(1,4,12,21)</sub> | (213,200) |
| 2068<sub>(1,5,9,14)</sub> | (132,000) |
| 2069<sub>(1,5,9,15)</sub> | (231,200) |
| 2106<sub>(1,5,13,14)</sub> | (132,000) |
| 2107<sub>(1,5,13,15)</sub> | (231,200) |
| 2119<sub>(1,5,14,20)</sub> | (132,000) |
| 2125<sub>(1,5,15,20)</sub> | (231,200) |
| 2197<sub>(1,6,11,17)</sub> | (312,020) |
| 2198<sub>(1,6,11,18)</sub> | (321,010) |
| 2232<sub>(1,6,16,17)</sub> | (312,020) |
| 2233<sub>(1,6,16,18)</sub> | (321,010) |
| 2238<sub>(1,6,17,19)</sub> | (312,020) |
| 2241<sub>(1,6,18,19)</sub> | (321,010) |
| 2446<sub>(1,9,13,14)</sub> | (132,000) |
| 2447<sub>(1,9,13,15)</sub> | (231,200) |
| 2459<sub>(1,9,14,20)</sub> | (132,000) |
| 2465<sub>(1,9,15,20)</sub> | (231,200) |
| 2567<sub>(1,11,16,17)</sub> | (312,020) |
| 2568<sub>(1,11,16,18)</sub> | (321,010) |
| 2573<sub>(1,11,17,19)</sub> | (312,020) |
| 2576<sub>(1,11,18,19)</sub> | (321,010) |
| 2623<sub>(1,13,14,20)</sub> | (132,000) |
| 2629<sub>(1,13,15,20)</sub> | (231,200) |
| 2683<sub>(1,16,17,19)</sub> | (312,020) |
| 2686<sub>(1,16,18,19)</sub> | (321,010) |
| 2705<sub>(2,3,4,8)</sub> | (123,000) |
| 2709<sub>(2,3,4,12)</sub> | (213,200) |
| 2776<sub>(2,3,8,21)</sub> | (123,000) |
| 2818<sub>(2,3,12,21)</sub> | (213,200) |
| 2912<sub>(2,4,8,21)</sub> | (123,000) |
| 2954<sub>(2,4,12,21)</sub> | (213,200) |
| 3152<sub>(2,6,10,13)</sub> | (231,000) |
| 3154<sub>(2,6,10,15)</sub> | (132,100) |
| 3180<sub>(2,6,13,14)</sub> | (231,000) |
| 3186<sub>(2,6,13,20)</sub> | (231,000) |
| 3188<sub>(2,6,14,15)</sub> | (132,100) |
| 3199<sub>(2,6,15,20)</sub> | (132,100) |
| 3237<sub>(2,7,9,18)</sub> | (312,000) |
| 3238<sub>(2,7,9,19)</sub> | (321,020) |
| 3293<sub>(2,7,16,18)</sub> | (312,000) |
| 3294<sub>(2,7,16,19)</sub> | (321,020) |
| 3297<sub>(2,7,17,18)</sub> | (312,000) |
| 3298<sub>(2,7,17,19)</sub> | (321,020) |
| 3437<sub>(2,9,16,18)</sub> | (312,000) |
| 3438<sub>(2,9,16,19)</sub> | (321,020) |
| 3441<sub>(2,9,17,18)</sub> | (312,000) |
| 3442<sub>(2,9,17,19)</sub> | (321,020) |
| 3470<sub>(2,10,13,14)</sub> | (231,000) |
| 3476<sub>(2,10,13,20)</sub> | (231,000) |
| 3478<sub>(2,10,14,15)</sub> | (132,100) |
| 3489<sub>(2,10,15,20)</sub> | (132,100) |
| 3592<sub>(2,13,14,20)</sub> | (231,000) |
| 3619<sub>(2,14,15,20)</sub> | (132,100) |
| 3651<sub>(2,16,17,18)</sub> | (312,000) |
| 3652<sub>(2,16,17,19)</sub> | (321,020) |
| 3728<sub>(3,4,8,21)</sub> | (123,000) |
| 3770<sub>(3,4,12,21)</sub> | (213,200) |
| 3867<sub>(3,5,10,17)</sub> | (321,000) |
| 3869<sub>(3,5,10,19)</sub> | (312,010) |
| 3912<sub>(3,5,16,17)</sub> | (321,000) |
| 3914<sub>(3,5,16,19)</sub> | (312,010) |
| 3917<sub>(3,5,17,18)</sub> | (321,000) |
| 3921<sub>(3,5,18,19)</sub> | (312,010) |
| 4069<sub>(3,7,11,13)</sub> | (132,200) |
| 4070<sub>(3,7,11,14)</sub> | (231,100) |
| 4088<sub>(3,7,13,15)</sub> | (132,200) |
| 4093<sub>(3,7,13,20)</sub> | (132,200) |
| 4095<sub>(3,7,14,15)</sub> | (231,100) |
| 4100<sub>(3,7,14,20)</sub> | (231,100) |
| 4307<sub>(3,10,16,17)</sub> | (321,000) |
| 4309<sub>(3,10,16,19)</sub> | (312,010) |
| 4312<sub>(3,10,17,18)</sub> | (321,000) |
| 4316<sub>(3,10,18,19)</sub> | (312,010) |
| 4332<sub>(3,11,13,15)</sub> | (132,200) |
| 4337<sub>(3,11,13,20)</sub> | (132,200) |
| 4339<sub>(3,11,14,15)</sub> | (231,100) |
| 4344<sub>(3,11,14,20)</sub> | (231,100) |
| 4414<sub>(3,13,15,20)</sub> | (132,200) |
| 4435<sub>(3,14,15,20)</sub> | (231,100) |
| 4467<sub>(3,16,17,18)</sub> | (321,000) |
| 4471<sub>(3,16,18,19)</sub> | (312,010) |
| 4487<sub>(4,5,6,7)</sub> | (213,000) |
| 4488<sub>(4,5,6,8)</sub> | (213,000) |
| 4501<sub>(4,5,6,21)</sub> | (213,000) |
| 4502<sub>(4,5,7,8)</sub> | (213,000) |
| 4515<sub>(4,5,7,21)</sub> | (213,000) |
| 4528<sub>(4,5,8,21)</sub> | (213,000) |
| 4607<sub>(4,6,7,8)</sub> | (213,000) |
| 4620<sub>(4,6,7,21)</sub> | (213,000) |
| 4633<sub>(4,6,8,21)</sub> | (213,000) |
| 4724<sub>(4,7,8,21)</sub> | (213,000) |
| 4881<sub>(4,9,10,11)</sub> | (123,200) |
| 4882<sub>(4,9,10,12)</sub> | (123,200) |
| 4891<sub>(4,9,10,21)</sub> | (123,200) |
| 4892<sub>(4,9,11,12)</sub> | (123,200) |
| 4901<sub>(4,9,11,21)</sub> | (123,200) |
| 4910<sub>(4,9,12,21)</sub> | (123,200) |
| 4947<sub>(4,10,11,12)</sub> | (123,200) |
| 4956<sub>(4,10,11,21)</sub> | (123,200) |
| 4965<sub>(4,10,12,21)</sub> | (123,200) |
| 5010<sub>(4,11,12,21)</sub> | (123,200) |
| 5171<sub>(5,6,7,12)</sub> | (123,100) |
| 5184<sub>(5,6,8,12)</sub> | (123,100) |
| 5235<sub>(5,6,12,21)</sub> | (123,100) |
| 5275<sub>(5,7,8,12)</sub> | (123,100) |
| 5326<sub>(5,7,12,21)</sub> | (123,100) |
| 5404<sub>(5,8,12,21)</sub> | (123,100) |
| 5471<sub>(5,9,13,14)</sub> | (132,000) |
| 5472<sub>(5,9,13,15)</sub> | (231,200) |
| 5484<sub>(5,9,14,20)</sub> | (132,000) |
| 5490<sub>(5,9,15,20)</sub> | (231,200) |
| 5547<sub>(5,10,16,17)</sub> | (321,000) |
| 5549<sub>(5,10,16,19)</sub> | (312,010) |
| 5552<sub>(5,10,17,18)</sub> | (321,000) |
| 5556<sub>(5,10,18,19)</sub> | (312,010) |
| 5648<sub>(5,13,14,20)</sub> | (132,000) |
| 5654<sub>(5,13,15,20)</sub> | (231,200) |
| 5707<sub>(5,16,17,18)</sub> | (321,000) |
| 5711<sub>(5,16,18,19)</sub> | (312,010) |
| 5730<sub>(6,7,8,12)</sub> | (123,100) |
| 5781<sub>(6,7,12,21)</sub> | (123,100) |
| 5859<sub>(6,8,12,21)</sub> | (123,100) |
| 5981<sub>(6,10,13,14)</sub> | (231,000) |
| 5987<sub>(6,10,13,20)</sub> | (231,000) |
| 5989<sub>(6,10,14,15)</sub> | (132,100) |
| 6000<sub>(6,10,15,20)</sub> | (132,100) |
| 6047<sub>(6,11,16,17)</sub> | (312,020) |
| 6048<sub>(6,11,16,18)</sub> | (321,010) |
| 6053<sub>(6,11,17,19)</sub> | (312,020) |
| 6056<sub>(6,11,18,19)</sub> | (321,010) |
| 6103<sub>(6,13,14,20)</sub> | (231,000) |
| 6130<sub>(6,14,15,20)</sub> | (132,100) |
| 6163<sub>(6,16,17,19)</sub> | (312,020) |
| 6166<sub>(6,16,18,19)</sub> | (321,010) |
| 6223<sub>(7,8,12,21)</sub> | (123,100) |
| 6312<sub>(7,9,16,18)</sub> | (312,000) |
| 6313<sub>(7,9,16,19)</sub> | (321,020) |
| 6316<sub>(7,9,17,18)</sub> | (312,000) |
| 6317<sub>(7,9,17,19)</sub> | (321,020) |
| 6391<sub>(7,11,13,15)</sub> | (132,200) |
| 6396<sub>(7,11,13,20)</sub> | (132,200) |
| 6398<sub>(7,11,14,15)</sub> | (231,100) |
| 6403<sub>(7,11,14,20)</sub> | (231,100) |
| 6473<sub>(7,13,15,20)</sub> | (132,200) |
| 6494<sub>(7,14,15,20)</sub> | (231,100) |
| 6526<sub>(7,16,17,18)</sub> | (312,000) |
| 6527<sub>(7,16,17,19)</sub> | (321,020) |
| 6546<sub>(8,9,10,11)</sub> | (213,100) |
| 6547<sub>(8,9,10,12)</sub> | (213,100) |
| 6556<sub>(8,9,10,21)</sub> | (213,100) |
| 6557<sub>(8,9,11,12)</sub> | (213,100) |
| 6566<sub>(8,9,11,21)</sub> | (213,100) |
| 6575<sub>(8,9,12,21)</sub> | (213,100) |
| 6612<sub>(8,10,11,12)</sub> | (213,100) |
| 6621<sub>(8,10,11,21)</sub> | (213,100) |
| 6630<sub>(8,10,12,21)</sub> | (213,100) |
| 6675<sub>(8,11,12,21)</sub> | (213,100) |
| 6973<sub>(9,13,14,20)</sub> | (132,000) |
| 6979<sub>(9,13,15,20)</sub> | (231,200) |
| 7032<sub>(9,16,17,18)</sub> | (312,000) |
| 7033<sub>(9,16,17,19)</sub> | (321,020) |
| 7138<sub>(10,13,14,20)</sub> | (231,000) |
| 7165<sub>(10,14,15,20)</sub> | (132,100) |
| 7197<sub>(10,16,17,18)</sub> | (321,000) |
| 7201<sub>(10,16,18,19)</sub> | (312,010) |
| 7264<sub>(11,13,15,20)</sub> | (132,200) |
| 7285<sub>(11,14,15,20)</sub> | (231,100) |
| 7318<sub>(11,16,17,19)</sub> | (312,020) |
| 7321<sub>(11,16,18,19)</sub> | (321,010) |
| 7550<sub>(1,2,3,4,8)</sub> | (123,000) |
| 7554<sub>(1,2,3,4,12)</sub> | (213,200) |
| 7621<sub>(1,2,3,8,21)</sub> | (123,000) |
| 7663<sub>(1,2,3,12,21)</sub> | (213,200) |
| 7757<sub>(1,2,4,8,21)</sub> | (123,000) |
| 7799<sub>(1,2,4,12,21)</sub> | (213,200) |
| 8573<sub>(1,3,4,8,21)</sub> | (123,000) |
| 8615<sub>(1,3,4,12,21)</sub> | (213,200) |
| 10316<sub>(1,5,9,13,14)</sub> | (132,000) |
| 10317<sub>(1,5,9,13,15)</sub> | (231,200) |
| 10329<sub>(1,5,9,14,20)</sub> | (132,000) |
| 10335<sub>(1,5,9,15,20)</sub> | (231,200) |
| 10493<sub>(1,5,13,14,20)</sub> | (132,000) |
| 10499<sub>(1,5,13,15,20)</sub> | (231,200) |
| 10892<sub>(1,6,11,16,17)</sub> | (312,020) |
| 10893<sub>(1,6,11,16,18)</sub> | (321,010) |
| 10898<sub>(1,6,11,17,19)</sub> | (312,020) |
| 10901<sub>(1,6,11,18,19)</sub> | (321,010) |
| 11008<sub>(1,6,16,17,19)</sub> | (312,020) |
| 11011<sub>(1,6,16,18,19)</sub> | (321,010) |
| 11818<sub>(1,9,13,14,20)</sub> | (132,000) |
| 11824<sub>(1,9,13,15,20)</sub> | (231,200) |
| 12163<sub>(1,11,16,17,19)</sub> | (312,020) |
| 12166<sub>(1,11,16,18,19)</sub> | (321,010) |
| 12449<sub>(2,3,4,8,21)</sub> | (123,000) |
| 12491<sub>(2,3,4,12,21)</sub> | (213,200) |
| 14702<sub>(2,6,10,13,14)</sub> | (231,000) |
| 14708<sub>(2,6,10,13,20)</sub> | (231,000) |
| 14710<sub>(2,6,10,14,15)</sub> | (132,100) |
| 14721<sub>(2,6,10,15,20)</sub> | (132,100) |
| 14824<sub>(2,6,13,14,20)</sub> | (231,000) |
| 14851<sub>(2,6,14,15,20)</sub> | (132,100) |
| 15033<sub>(2,7,9,16,18)</sub> | (312,000) |
| 15034<sub>(2,7,9,16,19)</sub> | (321,020) |
| 15037<sub>(2,7,9,17,18)</sub> | (312,000) |
| 15038<sub>(2,7,9,17,19)</sub> | (321,020) |
| 15247<sub>(2,7,16,17,18)</sub> | (312,000) |
| 15248<sub>(2,7,16,17,19)</sub> | (321,020) |
| 15753<sub>(2,9,16,17,18)</sub> | (312,000) |
| 15754<sub>(2,9,16,17,19)</sub> | (321,020) |
| 15859<sub>(2,10,13,14,20)</sub> | (231,000) |
| 15886<sub>(2,10,14,15,20)</sub> | (132,100) |
| 17328<sub>(3,5,10,16,17)</sub> | (321,000) |
| 17330<sub>(3,5,10,16,19)</sub> | (312,010) |
| 17333<sub>(3,5,10,17,18)</sub> | (321,000) |
| 17337<sub>(3,5,10,18,19)</sub> | (312,010) |
| 17488<sub>(3,5,16,17,18)</sub> | (321,000) |
| 17492<sub>(3,5,16,18,19)</sub> | (312,010) |
| 18172<sub>(3,7,11,13,15)</sub> | (132,200) |
| 18177<sub>(3,7,11,13,20)</sub> | (132,200) |
| 18179<sub>(3,7,11,14,15)</sub> | (231,100) |
| 18184<sub>(3,7,11,14,20)</sub> | (231,100) |
| 18254<sub>(3,7,13,15,20)</sub> | (132,200) |
| 18275<sub>(3,7,14,15,20)</sub> | (231,100) |
| 18978<sub>(3,10,16,17,18)</sub> | (321,000) |
| 18982<sub>(3,10,16,18,19)</sub> | (312,010) |
| 19045<sub>(3,11,13,15,20)</sub> | (132,200) |
| 19066<sub>(3,11,14,15,20)</sub> | (231,100) |
| 19328<sub>(4,5,6,7,8)</sub> | (213,000) |
| 19341<sub>(4,5,6,7,21)</sub> | (213,000) |
| 19354<sub>(4,5,6,8,21)</sub> | (213,000) |
| 19445<sub>(4,5,7,8,21)</sub> | (213,000) |
| 19900<sub>(4,6,7,8,21)</sub> | (213,000) |
| 20993<sub>(4,9,10,11,12)</sub> | (123,200) |
| 21002<sub>(4,9,10,11,21)</sub> | (123,200) |
| 21011<sub>(4,9,10,12,21)</sub> | (123,200) |
| 21056<sub>(4,9,11,12,21)</sub> | (123,200) |
| 21221<sub>(4,10,11,12,21)</sub> | (123,200) |
| 21711<sub>(5,6,7,8,12)</sub> | (123,100) |
| 21762<sub>(5,6,7,12,21)</sub> | (123,100) |
| 21840<sub>(5,6,8,12,21)</sub> | (123,100) |
| 22204<sub>(5,7,8,12,21)</sub> | (123,100) |
| 22954<sub>(5,9,13,14,20)</sub> | (132,000) |
| 22960<sub>(5,9,13,15,20)</sub> | (231,200) |
| 23178<sub>(5,10,16,17,18)</sub> | (321,000) |
| 23182<sub>(5,10,16,18,19)</sub> | (312,010) |
| 23569<sub>(6,7,8,12,21)</sub> | (123,100) |
| 24484<sub>(6,10,13,14,20)</sub> | (231,000) |
| 24511<sub>(6,10,14,15,20)</sub> | (132,100) |
| 24664<sub>(6,11,16,17,19)</sub> | (312,020) |
| 24667<sub>(6,11,16,18,19)</sub> | (321,010) |
| 25379<sub>(7,9,16,17,18)</sub> | (312,000) |
| 25380<sub>(7,9,16,17,19)</sub> | (321,020) |
| 25611<sub>(7,11,13,15,20)</sub> | (132,200) |
| 25632<sub>(7,11,14,15,20)</sub> | (231,100) |
| 25894<sub>(8,9,10,11,12)</sub> | (213,100) |
| 25903<sub>(8,9,10,11,21)</sub> | (213,100) |
| 25912<sub>(8,9,10,12,21)</sub> | (213,100) |
| 25957<sub>(8,9,11,12,21)</sub> | (213,100) |
| 26122<sub>(8,10,11,12,21)</sub> | (213,100) |
| 27953<sub>(1,2,3,4,8,21)</sub> | (123,000) |
| 27995<sub>(1,2,3,4,12,21)</sub> | (213,200) |
| 38458<sub>(1,5,9,13,14,20)</sub> | (132,000) |
| 38464<sub>(1,5,9,13,15,20)</sub> | (231,200) |
| 40168<sub>(1,6,11,16,17,19)</sub> | (312,020) |
| 40171<sub>(1,6,11,16,18,19)</sub> | (321,010) |
| 51616<sub>(2,6,10,13,14,20)</sub> | (231,000) |
| 51643<sub>(2,6,10,14,15,20)</sub> | (132,100) |
| 52511<sub>(2,7,9,16,17,18)</sub> | (312,000) |
| 52512<sub>(2,7,9,16,17,19)</sub> | (321,020) |
| 58878<sub>(3,5,10,16,17,18)</sub> | (321,000) |
| 58882<sub>(3,5,10,16,18,19)</sub> | (312,010) |
| 61311<sub>(3,7,11,13,15,20)</sub> | (132,200) |
| 61332<sub>(3,7,11,14,15,20)</sub> | (231,100) |
| 63608<sub>(4,5,6,7,8,21)</sub> | (213,000) |
| 68505<sub>(4,9,10,11,12,21)</sub> | (123,200) |
| 69825<sub>(5,6,7,8,12,21)</sub> | (123,100) |
| 79165<sub>(8,9,10,11,12,21)</sub> | (213,100) |

</details>

### Group 45\*

**Representative** $1571_{(1,2,3,13)}$

The admissible coefficient vectors are

- $(-2-\omega,-1-2\omega,\omega^2),\quad (-1+\omega,-2-\omega,\omega^2),\quad (-1,\omega^2,\omega^2)$,
- $(-1-2\omega,1-\omega,1),\quad (1+2\omega,-1+\omega,\omega),\quad (-\omega,1,1)$,
- $(1+\omega,\omega,\omega),\quad (1-\omega,2+\omega,1),\quad (2+\omega,1+2\omega,\omega)$.

<details>
<summary>Show 863 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 1572<sub>(1,2,3,14)</sub> | (123,110) |
| 1573<sub>(1,2,3,15)</sub> | (123,220) |
| 1575<sub>(1,2,3,17)</sub> | (213,200) |
| 1576<sub>(1,2,3,18)</sub> | (213,010) |
| 1577<sub>(1,2,3,19)</sub> | (213,120) |
| 1588<sub>(1,2,4,13)</sub> | (123,000) |
| 1589<sub>(1,2,4,14)</sub> | (123,110) |
| 1590<sub>(1,2,4,15)</sub> | (123,220) |
| 1592<sub>(1,2,4,17)</sub> | (213,200) |
| 1593<sub>(1,2,4,18)</sub> | (213,010) |
| 1594<sub>(1,2,4,19)</sub> | (213,120) |
| 1704<sub>(1,2,13,21)</sub> | (123,000) |
| 1711<sub>(1,2,14,21)</sub> | (123,110) |
| 1717<sub>(1,2,15,21)</sub> | (123,220) |
| 1726<sub>(1,2,17,21)</sub> | (213,200) |
| 1729<sub>(1,2,18,21)</sub> | (213,010) |
| 1731<sub>(1,2,19,21)</sub> | (213,120) |
| 1741<sub>(1,3,4,13)</sub> | (123,000) |
| 1742<sub>(1,3,4,14)</sub> | (123,110) |
| 1743<sub>(1,3,4,15)</sub> | (123,220) |
| 1745<sub>(1,3,4,17)</sub> | (213,200) |
| 1746<sub>(1,3,4,18)</sub> | (213,010) |
| 1747<sub>(1,3,4,19)</sub> | (213,120) |
| 1857<sub>(1,3,13,21)</sub> | (123,000) |
| 1864<sub>(1,3,14,21)</sub> | (123,110) |
| 1870<sub>(1,3,15,21)</sub> | (123,220) |
| 1879<sub>(1,3,17,21)</sub> | (213,200) |
| 1882<sub>(1,3,18,21)</sub> | (213,010) |
| 1884<sub>(1,3,19,21)</sub> | (213,120) |
| 1889<sub>(1,4,5,9)</sub> | (132,000) |
| 1893<sub>(1,4,5,13)</sub> | (132,000) |
| 1900<sub>(1,4,5,20)</sub> | (132,000) |
| 1906<sub>(1,4,6,11)</sub> | (312,120) |
| 1911<sub>(1,4,6,16)</sub> | (312,120) |
| 1914<sub>(1,4,6,19)</sub> | (312,120) |
| 1947<sub>(1,4,9,13)</sub> | (132,000) |
| 1954<sub>(1,4,9,20)</sub> | (132,000) |
| 1971<sub>(1,4,11,16)</sub> | (312,120) |
| 1974<sub>(1,4,11,19)</sub> | (312,120) |
| 1992<sub>(1,4,13,20)</sub> | (132,000) |
| 1993<sub>(1,4,13,21)</sub> | (123,000) |
| 2000<sub>(1,4,14,21)</sub> | (123,110) |
| 2006<sub>(1,4,15,21)</sub> | (123,220) |
| 2009<sub>(1,4,16,19)</sub> | (312,120) |
| 2015<sub>(1,4,17,21)</sub> | (213,200) |
| 2018<sub>(1,4,18,21)</sub> | (213,010) |
| 2020<sub>(1,4,19,21)</sub> | (213,120) |
| 2051<sub>(1,5,8,9)</sub> | (132,020) |
| 2055<sub>(1,5,8,13)</sub> | (132,020) |
| 2062<sub>(1,5,8,20)</sub> | (132,020) |
| 2066<sub>(1,5,9,12)</sub> | (132,010) |
| 2071<sub>(1,5,9,17)</sub> | (231,220) |
| 2072<sub>(1,5,9,18)</sub> | (231,200) |
| 2073<sub>(1,5,9,19)</sub> | (231,210) |
| 2097<sub>(1,5,12,13)</sub> | (132,010) |
| 2104<sub>(1,5,12,20)</sub> | (132,010) |
| 2109<sub>(1,5,13,17)</sub> | (231,220) |
| 2110<sub>(1,5,13,18)</sub> | (231,200) |
| 2111<sub>(1,5,13,19)</sub> | (231,210) |
| 2134<sub>(1,5,17,20)</sub> | (231,220) |
| 2137<sub>(1,5,18,20)</sub> | (231,200) |
| 2139<sub>(1,5,19,20)</sub> | (231,210) |
| 2158<sub>(1,6,8,11)</sub> | (312,220) |
| 2163<sub>(1,6,8,16)</sub> | (312,220) |
| 2166<sub>(1,6,8,19)</sub> | (312,220) |
| 2192<sub>(1,6,11,12)</sub> | (312,020) |
| 2193<sub>(1,6,11,13)</sub> | (321,210) |
| 2194<sub>(1,6,11,14)</sub> | (321,010) |
| 2195<sub>(1,6,11,15)</sub> | (321,110) |
| 2205<sub>(1,6,12,16)</sub> | (312,020) |
| 2208<sub>(1,6,12,19)</sub> | (312,020) |
| 2213<sub>(1,6,13,16)</sub> | (321,210) |
| 2216<sub>(1,6,13,19)</sub> | (321,210) |
| 2220<sub>(1,6,14,16)</sub> | (321,010) |
| 2223<sub>(1,6,14,19)</sub> | (321,010) |
| 2226<sub>(1,6,15,16)</sub> | (321,110) |
| 2229<sub>(1,6,15,19)</sub> | (321,110) |
| 2341<sub>(1,8,9,13)</sub> | (132,020) |
| 2348<sub>(1,8,9,20)</sub> | (132,020) |
| 2365<sub>(1,8,11,16)</sub> | (312,220) |
| 2368<sub>(1,8,11,19)</sub> | (312,220) |
| 2386<sub>(1,8,13,20)</sub> | (132,020) |
| 2403<sub>(1,8,16,19)</sub> | (312,220) |
| 2437<sub>(1,9,12,13)</sub> | (132,010) |
| 2444<sub>(1,9,12,20)</sub> | (132,010) |
| 2449<sub>(1,9,13,17)</sub> | (231,220) |
| 2450<sub>(1,9,13,18)</sub> | (231,200) |
| 2451<sub>(1,9,13,19)</sub> | (231,210) |
| 2474<sub>(1,9,17,20)</sub> | (231,220) |
| 2477<sub>(1,9,18,20)</sub> | (231,200) |
| 2479<sub>(1,9,19,20)</sub> | (231,210) |
| 2540<sub>(1,11,12,16)</sub> | (312,020) |
| 2543<sub>(1,11,12,19)</sub> | (312,020) |
| 2548<sub>(1,11,13,16)</sub> | (321,210) |
| 2551<sub>(1,11,13,19)</sub> | (321,210) |
| 2555<sub>(1,11,14,16)</sub> | (321,010) |
| 2558<sub>(1,11,14,19)</sub> | (321,010) |
| 2561<sub>(1,11,15,16)</sub> | (321,110) |
| 2564<sub>(1,11,15,19)</sub> | (321,110) |
| 2588<sub>(1,12,13,20)</sub> | (132,010) |
| 2605<sub>(1,12,16,19)</sub> | (312,020) |
| 2633<sub>(1,13,16,19)</sub> | (321,210) |
| 2638<sub>(1,13,17,20)</sub> | (231,220) |
| 2641<sub>(1,13,18,20)</sub> | (231,200) |
| 2643<sub>(1,13,19,20)</sub> | (231,210) |
| 2654<sub>(1,14,16,19)</sub> | (321,010) |
| 2669<sub>(1,15,16,19)</sub> | (321,110) |
| 2710<sub>(2,3,4,13)</sub> | (123,000) |
| 2711<sub>(2,3,4,14)</sub> | (123,110) |
| 2712<sub>(2,3,4,15)</sub> | (123,220) |
| 2714<sub>(2,3,4,17)</sub> | (213,200) |
| 2715<sub>(2,3,4,18)</sub> | (213,010) |
| 2716<sub>(2,3,4,19)</sub> | (213,120) |
| 2826<sub>(2,3,13,21)</sub> | (123,000) |
| 2833<sub>(2,3,14,21)</sub> | (123,110) |
| 2839<sub>(2,3,15,21)</sub> | (123,220) |
| 2848<sub>(2,3,17,21)</sub> | (213,200) |
| 2851<sub>(2,3,18,21)</sub> | (213,010) |
| 2853<sub>(2,3,19,21)</sub> | (213,120) |
| 2874<sub>(2,4,6,10)</sub> | (132,110) |
| 2878<sub>(2,4,6,14)</sub> | (132,110) |
| 2884<sub>(2,4,6,20)</sub> | (132,110) |
| 2887<sub>(2,4,7,9)</sub> | (312,200) |
| 2894<sub>(2,4,7,16)</sub> | (312,200) |
| 2895<sub>(2,4,7,17)</sub> | (312,200) |
| 2919<sub>(2,4,9,16)</sub> | (312,200) |
| 2920<sub>(2,4,9,17)</sub> | (312,200) |
| 2928<sub>(2,4,10,14)</sub> | (132,110) |
| 2934<sub>(2,4,10,20)</sub> | (132,110) |
| 2962<sub>(2,4,13,21)</sub> | (123,000) |
| 2968<sub>(2,4,14,20)</sub> | (132,110) |
| 2969<sub>(2,4,14,21)</sub> | (123,110) |
| 2975<sub>(2,4,15,21)</sub> | (123,220) |
| 2976<sub>(2,4,16,17)</sub> | (312,200) |
| 2984<sub>(2,4,17,21)</sub> | (213,200) |
| 2987<sub>(2,4,18,21)</sub> | (213,010) |
| 2989<sub>(2,4,19,21)</sub> | (213,120) |
| 3126<sub>(2,6,8,10)</sub> | (132,100) |
| 3130<sub>(2,6,8,14)</sub> | (132,100) |
| 3136<sub>(2,6,8,20)</sub> | (132,100) |
| 3151<sub>(2,6,10,12)</sub> | (132,120) |
| 3156<sub>(2,6,10,17)</sub> | (231,020) |
| 3157<sub>(2,6,10,18)</sub> | (231,000) |
| 3158<sub>(2,6,10,19)</sub> | (231,010) |
| 3172<sub>(2,6,12,14)</sub> | (132,120) |
| 3178<sub>(2,6,12,20)</sub> | (132,120) |
| 3190<sub>(2,6,14,17)</sub> | (231,020) |
| 3191<sub>(2,6,14,18)</sub> | (231,000) |
| 3192<sub>(2,6,14,19)</sub> | (231,010) |
| 3208<sub>(2,6,17,20)</sub> | (231,020) |
| 3211<sub>(2,6,18,20)</sub> | (231,000) |
| 3213<sub>(2,6,19,20)</sub> | (231,010) |
| 3216<sub>(2,7,8,9)</sub> | (312,000) |
| 3223<sub>(2,7,8,16)</sub> | (312,000) |
| 3224<sub>(2,7,8,17)</sub> | (312,000) |
| 3231<sub>(2,7,9,12)</sub> | (312,100) |
| 3232<sub>(2,7,9,13)</sub> | (321,220) |
| 3233<sub>(2,7,9,14)</sub> | (321,020) |
| 3234<sub>(2,7,9,15)</sub> | (321,120) |
| 3265<sub>(2,7,12,16)</sub> | (312,100) |
| 3266<sub>(2,7,12,17)</sub> | (312,100) |
| 3273<sub>(2,7,13,16)</sub> | (321,220) |
| 3274<sub>(2,7,13,17)</sub> | (321,220) |
| 3280<sub>(2,7,14,16)</sub> | (321,020) |
| 3281<sub>(2,7,14,17)</sub> | (321,020) |
| 3286<sub>(2,7,15,16)</sub> | (321,120) |
| 3287<sub>(2,7,15,17)</sub> | (321,120) |
| 3313<sub>(2,8,9,16)</sub> | (312,000) |
| 3314<sub>(2,8,9,17)</sub> | (312,000) |
| 3322<sub>(2,8,10,14)</sub> | (132,100) |
| 3328<sub>(2,8,10,20)</sub> | (132,100) |
| 3362<sub>(2,8,14,20)</sub> | (132,100) |
| 3370<sub>(2,8,16,17)</sub> | (312,000) |
| 3409<sub>(2,9,12,16)</sub> | (312,100) |
| 3410<sub>(2,9,12,17)</sub> | (312,100) |
| 3417<sub>(2,9,13,16)</sub> | (321,220) |
| 3418<sub>(2,9,13,17)</sub> | (321,220) |
| 3424<sub>(2,9,14,16)</sub> | (321,020) |
| 3425<sub>(2,9,14,17)</sub> | (321,020) |
| 3430<sub>(2,9,15,16)</sub> | (321,120) |
| 3431<sub>(2,9,15,17)</sub> | (321,120) |
| 3462<sub>(2,10,12,14)</sub> | (132,120) |
| 3468<sub>(2,10,12,20)</sub> | (132,120) |
| 3480<sub>(2,10,14,17)</sub> | (231,020) |
| 3481<sub>(2,10,14,18)</sub> | (231,000) |
| 3482<sub>(2,10,14,19)</sub> | (231,010) |
| 3498<sub>(2,10,17,20)</sub> | (231,020) |
| 3501<sub>(2,10,18,20)</sub> | (231,000) |
| 3503<sub>(2,10,19,20)</sub> | (231,010) |
| 3564<sub>(2,12,14,20)</sub> | (132,120) |
| 3572<sub>(2,12,16,17)</sub> | (312,100) |
| 3600<sub>(2,13,16,17)</sub> | (321,220) |
| 3621<sub>(2,14,16,17)</sub> | (321,020) |
| 3628<sub>(2,14,17,20)</sub> | (231,020) |
| 3631<sub>(2,14,18,20)</sub> | (231,000) |
| 3633<sub>(2,14,19,20)</sub> | (231,010) |
| 3636<sub>(2,15,16,17)</sub> | (321,120) |
| 3675<sub>(3,4,5,10)</sub> | (312,010) |
| 3681<sub>(3,4,5,16)</sub> | (312,010) |
| 3683<sub>(3,4,5,18)</sub> | (312,010) |
| 3705<sub>(3,4,7,11)</sub> | (132,220) |
| 3709<sub>(3,4,7,15)</sub> | (132,220) |
| 3714<sub>(3,4,7,20)</sub> | (132,220) |
| 3746<sub>(3,4,10,16)</sub> | (312,010) |
| 3748<sub>(3,4,10,18)</sub> | (312,010) |
| 3755<sub>(3,4,11,15)</sub> | (132,220) |
| 3760<sub>(3,4,11,20)</sub> | (132,220) |
| 3778<sub>(3,4,13,21)</sub> | (123,000) |
| 3785<sub>(3,4,14,21)</sub> | (123,110) |
| 3790<sub>(3,4,15,20)</sub> | (132,220) |
| 3791<sub>(3,4,15,21)</sub> | (123,220) |
| 3793<sub>(3,4,16,18)</sub> | (312,010) |
| 3800<sub>(3,4,17,21)</sub> | (213,200) |
| 3803<sub>(3,4,18,21)</sub> | (213,010) |
| 3805<sub>(3,4,19,21)</sub> | (213,120) |
| 3837<sub>(3,5,8,10)</sub> | (312,110) |
| 3843<sub>(3,5,8,16)</sub> | (312,110) |
| 3845<sub>(3,5,8,18)</sub> | (312,110) |
| 3862<sub>(3,5,10,12)</sub> | (312,210) |
| 3863<sub>(3,5,10,13)</sub> | (321,200) |
| 3864<sub>(3,5,10,14)</sub> | (321,000) |
| 3865<sub>(3,5,10,15)</sub> | (321,100) |
| 3885<sub>(3,5,12,16)</sub> | (312,210) |
| 3887<sub>(3,5,12,18)</sub> | (312,210) |
| 3893<sub>(3,5,13,16)</sub> | (321,200) |
| 3895<sub>(3,5,13,18)</sub> | (321,200) |
| 3900<sub>(3,5,14,16)</sub> | (321,000) |
| 3902<sub>(3,5,14,18)</sub> | (321,000) |
| 3906<sub>(3,5,15,16)</sub> | (321,100) |
| 3908<sub>(3,5,15,18)</sub> | (321,100) |
| 4034<sub>(3,7,8,11)</sub> | (132,210) |
| 4038<sub>(3,7,8,15)</sub> | (132,210) |
| 4043<sub>(3,7,8,20)</sub> | (132,210) |
| 4068<sub>(3,7,11,12)</sub> | (132,200) |
| 4073<sub>(3,7,11,17)</sub> | (231,120) |
| 4074<sub>(3,7,11,18)</sub> | (231,100) |
| 4075<sub>(3,7,11,19)</sub> | (231,110) |
| 4080<sub>(3,7,12,15)</sub> | (132,200) |
| 4085<sub>(3,7,12,20)</sub> | (132,200) |
| 4103<sub>(3,7,15,17)</sub> | (231,120) |
| 4104<sub>(3,7,15,18)</sub> | (231,100) |
| 4105<sub>(3,7,15,19)</sub> | (231,110) |
| 4115<sub>(3,7,17,20)</sub> | (231,120) |
| 4118<sub>(3,7,18,20)</sub> | (231,100) |
| 4120<sub>(3,7,19,20)</sub> | (231,110) |
| 4140<sub>(3,8,10,16)</sub> | (312,110) |
| 4142<sub>(3,8,10,18)</sub> | (312,110) |
| 4149<sub>(3,8,11,15)</sub> | (132,210) |
| 4154<sub>(3,8,11,20)</sub> | (132,210) |
| 4184<sub>(3,8,15,20)</sub> | (132,210) |
| 4187<sub>(3,8,16,18)</sub> | (312,110) |
| 4280<sub>(3,10,12,16)</sub> | (312,210) |
| 4282<sub>(3,10,12,18)</sub> | (312,210) |
| 4288<sub>(3,10,13,16)</sub> | (321,200) |
| 4290<sub>(3,10,13,18)</sub> | (321,200) |
| 4295<sub>(3,10,14,16)</sub> | (321,000) |
| 4297<sub>(3,10,14,18)</sub> | (321,000) |
| 4301<sub>(3,10,15,16)</sub> | (321,100) |
| 4303<sub>(3,10,15,18)</sub> | (321,100) |
| 4324<sub>(3,11,12,15)</sub> | (132,200) |
| 4329<sub>(3,11,12,20)</sub> | (132,200) |
| 4347<sub>(3,11,15,17)</sub> | (231,120) |
| 4348<sub>(3,11,15,18)</sub> | (231,100) |
| 4349<sub>(3,11,15,19)</sub> | (231,110) |
| 4359<sub>(3,11,17,20)</sub> | (231,120) |
| 4362<sub>(3,11,18,20)</sub> | (231,100) |
| 4364<sub>(3,11,19,20)</sub> | (231,110) |
| 4386<sub>(3,12,15,20)</sub> | (132,200) |
| 4389<sub>(3,12,16,18)</sub> | (312,210) |
| 4417<sub>(3,13,16,18)</sub> | (321,200) |
| 4438<sub>(3,14,16,18)</sub> | (321,000) |
| 4453<sub>(3,15,16,18)</sub> | (321,100) |
| 4459<sub>(3,15,17,20)</sub> | (231,120) |
| 4462<sub>(3,15,18,20)</sub> | (231,100) |
| 4464<sub>(3,15,19,20)</sub> | (231,110) |
| 4532<sub>(4,5,9,13)</sub> | (132,000) |
| 4539<sub>(4,5,9,20)</sub> | (132,000) |
| 4546<sub>(4,5,10,16)</sub> | (312,010) |
| 4548<sub>(4,5,10,18)</sub> | (312,010) |
| 4577<sub>(4,5,13,20)</sub> | (132,000) |
| 4593<sub>(4,5,16,18)</sub> | (312,010) |
| 4649<sub>(4,6,10,14)</sub> | (132,110) |
| 4655<sub>(4,6,10,20)</sub> | (132,110) |
| 4661<sub>(4,6,11,16)</sub> | (312,120) |
| 4664<sub>(4,6,11,19)</sub> | (312,120) |
| 4689<sub>(4,6,14,20)</sub> | (132,110) |
| 4699<sub>(4,6,16,19)</sub> | (312,120) |
| 4731<sub>(4,7,9,16)</sub> | (312,200) |
| 4732<sub>(4,7,9,17)</sub> | (312,200) |
| 4751<sub>(4,7,11,15)</sub> | (132,220) |
| 4756<sub>(4,7,11,20)</sub> | (132,220) |
| 4786<sub>(4,7,15,20)</sub> | (132,220) |
| 4788<sub>(4,7,16,17)</sub> | (312,200) |
| 4917<sub>(4,9,13,20)</sub> | (132,000) |
| 4932<sub>(4,9,16,17)</sub> | (312,200) |
| 4979<sub>(4,10,14,20)</sub> | (132,110) |
| 4988<sub>(4,10,16,18)</sub> | (312,010) |
| 5030<sub>(4,11,15,20)</sub> | (132,220) |
| 5034<sub>(4,11,16,19)</sub> | (312,120) |
| 5172<sub>(5,6,7,13)</sub> | (123,020) |
| 5173<sub>(5,6,7,14)</sub> | (123,100) |
| 5174<sub>(5,6,7,15)</sub> | (123,210) |
| 5176<sub>(5,6,7,17)</sub> | (213,000) |
| 5177<sub>(5,6,7,18)</sub> | (213,110) |
| 5178<sub>(5,6,7,19)</sub> | (213,220) |
| 5185<sub>(5,6,8,13)</sub> | (123,020) |
| 5186<sub>(5,6,8,14)</sub> | (123,100) |
| 5187<sub>(5,6,8,15)</sub> | (123,210) |
| 5189<sub>(5,6,8,17)</sub> | (213,000) |
| 5190<sub>(5,6,8,18)</sub> | (213,110) |
| 5191<sub>(5,6,8,19)</sub> | (213,220) |
| 5243<sub>(5,6,13,21)</sub> | (123,020) |
| 5250<sub>(5,6,14,21)</sub> | (123,100) |
| 5256<sub>(5,6,15,21)</sub> | (123,210) |
| 5265<sub>(5,6,17,21)</sub> | (213,000) |
| 5268<sub>(5,6,18,21)</sub> | (213,110) |
| 5270<sub>(5,6,19,21)</sub> | (213,220) |
| 5276<sub>(5,7,8,13)</sub> | (123,020) |
| 5277<sub>(5,7,8,14)</sub> | (123,100) |
| 5278<sub>(5,7,8,15)</sub> | (123,210) |
| 5280<sub>(5,7,8,17)</sub> | (213,000) |
| 5281<sub>(5,7,8,18)</sub> | (213,110) |
| 5282<sub>(5,7,8,19)</sub> | (213,220) |
| 5334<sub>(5,7,13,21)</sub> | (123,020) |
| 5341<sub>(5,7,14,21)</sub> | (123,100) |
| 5347<sub>(5,7,15,21)</sub> | (123,210) |
| 5356<sub>(5,7,17,21)</sub> | (213,000) |
| 5359<sub>(5,7,18,21)</sub> | (213,110) |
| 5361<sub>(5,7,19,21)</sub> | (213,220) |
| 5366<sub>(5,8,9,13)</sub> | (132,020) |
| 5373<sub>(5,8,9,20)</sub> | (132,020) |
| 5380<sub>(5,8,10,16)</sub> | (312,110) |
| 5382<sub>(5,8,10,18)</sub> | (312,110) |
| 5411<sub>(5,8,13,20)</sub> | (132,020) |
| 5412<sub>(5,8,13,21)</sub> | (123,020) |
| 5419<sub>(5,8,14,21)</sub> | (123,100) |
| 5425<sub>(5,8,15,21)</sub> | (123,210) |
| 5427<sub>(5,8,16,18)</sub> | (312,110) |
| 5434<sub>(5,8,17,21)</sub> | (213,000) |
| 5437<sub>(5,8,18,21)</sub> | (213,110) |
| 5439<sub>(5,8,19,21)</sub> | (213,220) |
| 5462<sub>(5,9,12,13)</sub> | (132,010) |
| 5469<sub>(5,9,12,20)</sub> | (132,010) |
| 5474<sub>(5,9,13,17)</sub> | (231,220) |
| 5475<sub>(5,9,13,18)</sub> | (231,200) |
| 5476<sub>(5,9,13,19)</sub> | (231,210) |
| 5499<sub>(5,9,17,20)</sub> | (231,220) |
| 5502<sub>(5,9,18,20)</sub> | (231,200) |
| 5504<sub>(5,9,19,20)</sub> | (231,210) |
| 5520<sub>(5,10,12,16)</sub> | (312,210) |
| 5522<sub>(5,10,12,18)</sub> | (312,210) |
| 5528<sub>(5,10,13,16)</sub> | (321,200) |
| 5530<sub>(5,10,13,18)</sub> | (321,200) |
| 5535<sub>(5,10,14,16)</sub> | (321,000) |
| 5537<sub>(5,10,14,18)</sub> | (321,000) |
| 5541<sub>(5,10,15,16)</sub> | (321,100) |
| 5543<sub>(5,10,15,18)</sub> | (321,100) |
| 5613<sub>(5,12,13,20)</sub> | (132,010) |
| 5629<sub>(5,12,16,18)</sub> | (312,210) |
| 5657<sub>(5,13,16,18)</sub> | (321,200) |
| 5663<sub>(5,13,17,20)</sub> | (231,220) |
| 5666<sub>(5,13,18,20)</sub> | (231,200) |
| 5668<sub>(5,13,19,20)</sub> | (231,210) |
| 5678<sub>(5,14,16,18)</sub> | (321,000) |
| 5693<sub>(5,15,16,18)</sub> | (321,100) |
| 5731<sub>(6,7,8,13)</sub> | (123,020) |
| 5732<sub>(6,7,8,14)</sub> | (123,100) |
| 5733<sub>(6,7,8,15)</sub> | (123,210) |
| 5735<sub>(6,7,8,17)</sub> | (213,000) |
| 5736<sub>(6,7,8,18)</sub> | (213,110) |
| 5737<sub>(6,7,8,19)</sub> | (213,220) |
| 5789<sub>(6,7,13,21)</sub> | (123,020) |
| 5796<sub>(6,7,14,21)</sub> | (123,100) |
| 5802<sub>(6,7,15,21)</sub> | (123,210) |
| 5811<sub>(6,7,17,21)</sub> | (213,000) |
| 5814<sub>(6,7,18,21)</sub> | (213,110) |
| 5816<sub>(6,7,19,21)</sub> | (213,220) |
| 5833<sub>(6,8,10,14)</sub> | (132,100) |
| 5839<sub>(6,8,10,20)</sub> | (132,100) |
| 5845<sub>(6,8,11,16)</sub> | (312,220) |
| 5848<sub>(6,8,11,19)</sub> | (312,220) |
| 5867<sub>(6,8,13,21)</sub> | (123,020) |
| 5873<sub>(6,8,14,20)</sub> | (132,100) |
| 5874<sub>(6,8,14,21)</sub> | (123,100) |
| 5880<sub>(6,8,15,21)</sub> | (123,210) |
| 5883<sub>(6,8,16,19)</sub> | (312,220) |
| 5889<sub>(6,8,17,21)</sub> | (213,000) |
| 5892<sub>(6,8,18,21)</sub> | (213,110) |
| 5894<sub>(6,8,19,21)</sub> | (213,220) |
| 5973<sub>(6,10,12,14)</sub> | (132,120) |
| 5979<sub>(6,10,12,20)</sub> | (132,120) |
| 5991<sub>(6,10,14,17)</sub> | (231,020) |
| 5992<sub>(6,10,14,18)</sub> | (231,000) |
| 5993<sub>(6,10,14,19)</sub> | (231,010) |
| 6009<sub>(6,10,17,20)</sub> | (231,020) |
| 6012<sub>(6,10,18,20)</sub> | (231,000) |
| 6014<sub>(6,10,19,20)</sub> | (231,010) |
| 6020<sub>(6,11,12,16)</sub> | (312,020) |
| 6023<sub>(6,11,12,19)</sub> | (312,020) |
| 6028<sub>(6,11,13,16)</sub> | (321,210) |
| 6031<sub>(6,11,13,19)</sub> | (321,210) |
| 6035<sub>(6,11,14,16)</sub> | (321,010) |
| 6038<sub>(6,11,14,19)</sub> | (321,010) |
| 6041<sub>(6,11,15,16)</sub> | (321,110) |
| 6044<sub>(6,11,15,19)</sub> | (321,110) |
| 6075<sub>(6,12,14,20)</sub> | (132,120) |
| 6085<sub>(6,12,16,19)</sub> | (312,020) |
| 6113<sub>(6,13,16,19)</sub> | (321,210) |
| 6134<sub>(6,14,16,19)</sub> | (321,010) |
| 6139<sub>(6,14,17,20)</sub> | (231,020) |
| 6142<sub>(6,14,18,20)</sub> | (231,000) |
| 6144<sub>(6,14,19,20)</sub> | (231,010) |
| 6149<sub>(6,15,16,19)</sub> | (321,110) |
| 6188<sub>(7,8,9,16)</sub> | (312,000) |
| 6189<sub>(7,8,9,17)</sub> | (312,000) |
| 6208<sub>(7,8,11,15)</sub> | (132,210) |
| 6213<sub>(7,8,11,20)</sub> | (132,210) |
| 6231<sub>(7,8,13,21)</sub> | (123,020) |
| 6238<sub>(7,8,14,21)</sub> | (123,100) |
| 6243<sub>(7,8,15,20)</sub> | (132,210) |
| 6244<sub>(7,8,15,21)</sub> | (123,210) |
| 6245<sub>(7,8,16,17)</sub> | (312,000) |
| 6253<sub>(7,8,17,21)</sub> | (213,000) |
| 6256<sub>(7,8,18,21)</sub> | (213,110) |
| 6258<sub>(7,8,19,21)</sub> | (213,220) |
| 6284<sub>(7,9,12,16)</sub> | (312,100) |
| 6285<sub>(7,9,12,17)</sub> | (312,100) |
| 6292<sub>(7,9,13,16)</sub> | (321,220) |
| 6293<sub>(7,9,13,17)</sub> | (321,220) |
| 6299<sub>(7,9,14,16)</sub> | (321,020) |
| 6300<sub>(7,9,14,17)</sub> | (321,020) |
| 6305<sub>(7,9,15,16)</sub> | (321,120) |
| 6306<sub>(7,9,15,17)</sub> | (321,120) |
| 6383<sub>(7,11,12,15)</sub> | (132,200) |
| 6388<sub>(7,11,12,20)</sub> | (132,200) |
| 6406<sub>(7,11,15,17)</sub> | (231,120) |
| 6407<sub>(7,11,15,18)</sub> | (231,100) |
| 6408<sub>(7,11,15,19)</sub> | (231,110) |
| 6418<sub>(7,11,17,20)</sub> | (231,120) |
| 6421<sub>(7,11,18,20)</sub> | (231,100) |
| 6423<sub>(7,11,19,20)</sub> | (231,110) |
| 6445<sub>(7,12,15,20)</sub> | (132,200) |
| 6447<sub>(7,12,16,17)</sub> | (312,100) |
| 6475<sub>(7,13,16,17)</sub> | (321,220) |
| 6496<sub>(7,14,16,17)</sub> | (321,020) |
| 6511<sub>(7,15,16,17)</sub> | (321,120) |
| 6518<sub>(7,15,17,20)</sub> | (231,120) |
| 6521<sub>(7,15,18,20)</sub> | (231,100) |
| 6523<sub>(7,15,19,20)</sub> | (231,110) |
| 6582<sub>(8,9,13,20)</sub> | (132,020) |
| 6597<sub>(8,9,16,17)</sub> | (312,000) |
| 6644<sub>(8,10,14,20)</sub> | (132,100) |
| 6653<sub>(8,10,16,18)</sub> | (312,110) |
| 6695<sub>(8,11,15,20)</sub> | (132,210) |
| 6699<sub>(8,11,16,19)</sub> | (312,220) |
| 6833<sub>(9,10,11,13)</sub> | (123,010) |
| 6834<sub>(9,10,11,14)</sub> | (123,120) |
| 6835<sub>(9,10,11,15)</sub> | (123,200) |
| 6837<sub>(9,10,11,17)</sub> | (213,100) |
| 6838<sub>(9,10,11,18)</sub> | (213,210) |
| 6839<sub>(9,10,11,19)</sub> | (213,020) |
| 6842<sub>(9,10,12,13)</sub> | (123,010) |
| 6843<sub>(9,10,12,14)</sub> | (123,120) |
| 6844<sub>(9,10,12,15)</sub> | (123,200) |
| 6846<sub>(9,10,12,17)</sub> | (213,100) |
| 6847<sub>(9,10,12,18)</sub> | (213,210) |
| 6848<sub>(9,10,12,19)</sub> | (213,020) |
| 6858<sub>(9,10,13,21)</sub> | (123,010) |
| 6865<sub>(9,10,14,21)</sub> | (123,120) |
| 6871<sub>(9,10,15,21)</sub> | (123,200) |
| 6880<sub>(9,10,17,21)</sub> | (213,100) |
| 6883<sub>(9,10,18,21)</sub> | (213,210) |
| 6885<sub>(9,10,19,21)</sub> | (213,020) |
| 6887<sub>(9,11,12,13)</sub> | (123,010) |
| 6888<sub>(9,11,12,14)</sub> | (123,120) |
| 6889<sub>(9,11,12,15)</sub> | (123,200) |
| 6891<sub>(9,11,12,17)</sub> | (213,100) |
| 6892<sub>(9,11,12,18)</sub> | (213,210) |
| 6893<sub>(9,11,12,19)</sub> | (213,020) |
| 6903<sub>(9,11,13,21)</sub> | (123,010) |
| 6910<sub>(9,11,14,21)</sub> | (123,120) |
| 6916<sub>(9,11,15,21)</sub> | (123,200) |
| 6925<sub>(9,11,17,21)</sub> | (213,100) |
| 6928<sub>(9,11,18,21)</sub> | (213,210) |
| 6930<sub>(9,11,19,21)</sub> | (213,020) |
| 6938<sub>(9,12,13,20)</sub> | (132,010) |
| 6939<sub>(9,12,13,21)</sub> | (123,010) |
| 6946<sub>(9,12,14,21)</sub> | (123,120) |
| 6952<sub>(9,12,15,21)</sub> | (123,200) |
| 6953<sub>(9,12,16,17)</sub> | (312,100) |
| 6961<sub>(9,12,17,21)</sub> | (213,100) |
| 6964<sub>(9,12,18,21)</sub> | (213,210) |
| 6966<sub>(9,12,19,21)</sub> | (213,020) |
| 6981<sub>(9,13,16,17)</sub> | (321,220) |
| 6988<sub>(9,13,17,20)</sub> | (231,220) |
| 6991<sub>(9,13,18,20)</sub> | (231,200) |
| 6993<sub>(9,13,19,20)</sub> | (231,210) |
| 7002<sub>(9,14,16,17)</sub> | (321,020) |
| 7017<sub>(9,15,16,17)</sub> | (321,120) |
| 7052<sub>(10,11,12,13)</sub> | (123,010) |
| 7053<sub>(10,11,12,14)</sub> | (123,120) |
| 7054<sub>(10,11,12,15)</sub> | (123,200) |
| 7056<sub>(10,11,12,17)</sub> | (213,100) |
| 7057<sub>(10,11,12,18)</sub> | (213,210) |
| 7058<sub>(10,11,12,19)</sub> | (213,020) |
| 7068<sub>(10,11,13,21)</sub> | (123,010) |
| 7075<sub>(10,11,14,21)</sub> | (123,120) |
| 7081<sub>(10,11,15,21)</sub> | (123,200) |
| 7090<sub>(10,11,17,21)</sub> | (213,100) |
| 7093<sub>(10,11,18,21)</sub> | (213,210) |
| 7095<sub>(10,11,19,21)</sub> | (213,020) |
| 7104<sub>(10,12,13,21)</sub> | (123,010) |
| 7110<sub>(10,12,14,20)</sub> | (132,120) |
| 7111<sub>(10,12,14,21)</sub> | (123,120) |
| 7117<sub>(10,12,15,21)</sub> | (123,200) |
| 7119<sub>(10,12,16,18)</sub> | (312,210) |
| 7126<sub>(10,12,17,21)</sub> | (213,100) |
| 7129<sub>(10,12,18,21)</sub> | (213,210) |
| 7131<sub>(10,12,19,21)</sub> | (213,020) |
| 7147<sub>(10,13,16,18)</sub> | (321,200) |
| 7168<sub>(10,14,16,18)</sub> | (321,000) |
| 7174<sub>(10,14,17,20)</sub> | (231,020) |
| 7177<sub>(10,14,18,20)</sub> | (231,000) |
| 7179<sub>(10,14,19,20)</sub> | (231,010) |
| 7183<sub>(10,15,16,18)</sub> | (321,100) |
| 7224<sub>(11,12,13,21)</sub> | (123,010) |
| 7231<sub>(11,12,14,21)</sub> | (123,120) |
| 7236<sub>(11,12,15,20)</sub> | (132,200) |
| 7237<sub>(11,12,15,21)</sub> | (123,200) |
| 7240<sub>(11,12,16,19)</sub> | (312,020) |
| 7246<sub>(11,12,17,21)</sub> | (213,100) |
| 7249<sub>(11,12,18,21)</sub> | (213,210) |
| 7251<sub>(11,12,19,21)</sub> | (213,020) |
| 7268<sub>(11,13,16,19)</sub> | (321,210) |
| 7289<sub>(11,14,16,19)</sub> | (321,010) |
| 7304<sub>(11,15,16,19)</sub> | (321,110) |
| 7309<sub>(11,15,17,20)</sub> | (231,120) |
| 7312<sub>(11,15,18,20)</sub> | (231,100) |
| 7314<sub>(11,15,19,20)</sub> | (231,110) |
| 7555<sub>(1,2,3,4,13)</sub> | (123,000) |
| 7556<sub>(1,2,3,4,14)</sub> | (123,110) |
| 7557<sub>(1,2,3,4,15)</sub> | (123,220) |
| 7559<sub>(1,2,3,4,17)</sub> | (213,200) |
| 7560<sub>(1,2,3,4,18)</sub> | (213,010) |
| 7561<sub>(1,2,3,4,19)</sub> | (213,120) |
| 7671<sub>(1,2,3,13,21)</sub> | (123,000) |
| 7678<sub>(1,2,3,14,21)</sub> | (123,110) |
| 7684<sub>(1,2,3,15,21)</sub> | (123,220) |
| 7693<sub>(1,2,3,17,21)</sub> | (213,200) |
| 7696<sub>(1,2,3,18,21)</sub> | (213,010) |
| 7698<sub>(1,2,3,19,21)</sub> | (213,120) |
| 7807<sub>(1,2,4,13,21)</sub> | (123,000) |
| 7814<sub>(1,2,4,14,21)</sub> | (123,110) |
| 7820<sub>(1,2,4,15,21)</sub> | (123,220) |
| 7829<sub>(1,2,4,17,21)</sub> | (213,200) |
| 7832<sub>(1,2,4,18,21)</sub> | (213,010) |
| 7834<sub>(1,2,4,19,21)</sub> | (213,120) |
| 8623<sub>(1,3,4,13,21)</sub> | (123,000) |
| 8630<sub>(1,3,4,14,21)</sub> | (123,110) |
| 8636<sub>(1,3,4,15,21)</sub> | (123,220) |
| 8645<sub>(1,3,4,17,21)</sub> | (213,200) |
| 8648<sub>(1,3,4,18,21)</sub> | (213,010) |
| 8650<sub>(1,3,4,19,21)</sub> | (213,120) |
| 9377<sub>(1,4,5,9,13)</sub> | (132,000) |
| 9384<sub>(1,4,5,9,20)</sub> | (132,000) |
| 9422<sub>(1,4,5,13,20)</sub> | (132,000) |
| 9506<sub>(1,4,6,11,16)</sub> | (312,120) |
| 9509<sub>(1,4,6,11,19)</sub> | (312,120) |
| 9544<sub>(1,4,6,16,19)</sub> | (312,120) |
| 9762<sub>(1,4,9,13,20)</sub> | (132,000) |
| 9879<sub>(1,4,11,16,19)</sub> | (312,120) |
| 10211<sub>(1,5,8,9,13)</sub> | (132,020) |
| 10218<sub>(1,5,8,9,20)</sub> | (132,020) |
| 10256<sub>(1,5,8,13,20)</sub> | (132,020) |
| 10307<sub>(1,5,9,12,13)</sub> | (132,010) |
| 10314<sub>(1,5,9,12,20)</sub> | (132,010) |
| 10319<sub>(1,5,9,13,17)</sub> | (231,220) |
| 10320<sub>(1,5,9,13,18)</sub> | (231,200) |
| 10321<sub>(1,5,9,13,19)</sub> | (231,210) |
| 10344<sub>(1,5,9,17,20)</sub> | (231,220) |
| 10347<sub>(1,5,9,18,20)</sub> | (231,200) |
| 10349<sub>(1,5,9,19,20)</sub> | (231,210) |
| 10458<sub>(1,5,12,13,20)</sub> | (132,010) |
| 10508<sub>(1,5,13,17,20)</sub> | (231,220) |
| 10511<sub>(1,5,13,18,20)</sub> | (231,200) |
| 10513<sub>(1,5,13,19,20)</sub> | (231,210) |
| 10690<sub>(1,6,8,11,16)</sub> | (312,220) |
| 10693<sub>(1,6,8,11,19)</sub> | (312,220) |
| 10728<sub>(1,6,8,16,19)</sub> | (312,220) |
| 10865<sub>(1,6,11,12,16)</sub> | (312,020) |
| 10868<sub>(1,6,11,12,19)</sub> | (312,020) |
| 10873<sub>(1,6,11,13,16)</sub> | (321,210) |
| 10876<sub>(1,6,11,13,19)</sub> | (321,210) |
| 10880<sub>(1,6,11,14,16)</sub> | (321,010) |
| 10883<sub>(1,6,11,14,19)</sub> | (321,010) |
| 10886<sub>(1,6,11,15,16)</sub> | (321,110) |
| 10889<sub>(1,6,11,15,19)</sub> | (321,110) |
| 10930<sub>(1,6,12,16,19)</sub> | (312,020) |
| 10958<sub>(1,6,13,16,19)</sub> | (321,210) |
| 10979<sub>(1,6,14,16,19)</sub> | (321,010) |
| 10994<sub>(1,6,15,16,19)</sub> | (321,110) |
| 11427<sub>(1,8,9,13,20)</sub> | (132,020) |
| 11544<sub>(1,8,11,16,19)</sub> | (312,220) |
| 11783<sub>(1,9,12,13,20)</sub> | (132,010) |
| 11833<sub>(1,9,13,17,20)</sub> | (231,220) |
| 11836<sub>(1,9,13,18,20)</sub> | (231,200) |
| 11838<sub>(1,9,13,19,20)</sub> | (231,210) |
| 12085<sub>(1,11,12,16,19)</sub> | (312,020) |
| 12113<sub>(1,11,13,16,19)</sub> | (321,210) |
| 12134<sub>(1,11,14,16,19)</sub> | (321,010) |
| 12149<sub>(1,11,15,16,19)</sub> | (321,110) |
| 12499<sub>(2,3,4,13,21)</sub> | (123,000) |
| 12506<sub>(2,3,4,14,21)</sub> | (123,110) |
| 12512<sub>(2,3,4,15,21)</sub> | (123,220) |
| 12521<sub>(2,3,4,17,21)</sub> | (213,200) |
| 12524<sub>(2,3,4,18,21)</sub> | (213,010) |
| 12526<sub>(2,3,4,19,21)</sub> | (213,120) |
| 13370<sub>(2,4,6,10,14)</sub> | (132,110) |
| 13376<sub>(2,4,6,10,20)</sub> | (132,110) |
| 13410<sub>(2,4,6,14,20)</sub> | (132,110) |
| 13452<sub>(2,4,7,9,16)</sub> | (312,200) |
| 13453<sub>(2,4,7,9,17)</sub> | (312,200) |
| 13509<sub>(2,4,7,16,17)</sub> | (312,200) |
| 13653<sub>(2,4,9,16,17)</sub> | (312,200) |
| 13700<sub>(2,4,10,14,20)</sub> | (132,110) |
| 14554<sub>(2,6,8,10,14)</sub> | (132,100) |
| 14560<sub>(2,6,8,10,20)</sub> | (132,100) |
| 14594<sub>(2,6,8,14,20)</sub> | (132,100) |
| 14694<sub>(2,6,10,12,14)</sub> | (132,120) |
| 14700<sub>(2,6,10,12,20)</sub> | (132,120) |
| 14712<sub>(2,6,10,14,17)</sub> | (231,020) |
| 14713<sub>(2,6,10,14,18)</sub> | (231,000) |
| 14714<sub>(2,6,10,14,19)</sub> | (231,010) |
| 14730<sub>(2,6,10,17,20)</sub> | (231,020) |
| 14733<sub>(2,6,10,18,20)</sub> | (231,000) |
| 14735<sub>(2,6,10,19,20)</sub> | (231,010) |
| 14796<sub>(2,6,12,14,20)</sub> | (132,120) |
| 14860<sub>(2,6,14,17,20)</sub> | (231,020) |
| 14863<sub>(2,6,14,18,20)</sub> | (231,000) |
| 14865<sub>(2,6,14,19,20)</sub> | (231,010) |
| 14909<sub>(2,7,8,9,16)</sub> | (312,000) |
| 14910<sub>(2,7,8,9,17)</sub> | (312,000) |
| 14966<sub>(2,7,8,16,17)</sub> | (312,000) |
| 15005<sub>(2,7,9,12,16)</sub> | (312,100) |
| 15006<sub>(2,7,9,12,17)</sub> | (312,100) |
| 15013<sub>(2,7,9,13,16)</sub> | (321,220) |
| 15014<sub>(2,7,9,13,17)</sub> | (321,220) |
| 15020<sub>(2,7,9,14,16)</sub> | (321,020) |
| 15021<sub>(2,7,9,14,17)</sub> | (321,020) |
| 15026<sub>(2,7,9,15,16)</sub> | (321,120) |
| 15027<sub>(2,7,9,15,17)</sub> | (321,120) |
| 15168<sub>(2,7,12,16,17)</sub> | (312,100) |
| 15196<sub>(2,7,13,16,17)</sub> | (321,220) |
| 15217<sub>(2,7,14,16,17)</sub> | (321,020) |
| 15232<sub>(2,7,15,16,17)</sub> | (321,120) |
| 15318<sub>(2,8,9,16,17)</sub> | (312,000) |
| 15365<sub>(2,8,10,14,20)</sub> | (132,100) |
| 15674<sub>(2,9,12,16,17)</sub> | (312,100) |
| 15702<sub>(2,9,13,16,17)</sub> | (321,220) |
| 15723<sub>(2,9,14,16,17)</sub> | (321,020) |
| 15738<sub>(2,9,15,16,17)</sub> | (321,120) |
| 15831<sub>(2,10,12,14,20)</sub> | (132,120) |
| 15895<sub>(2,10,14,17,20)</sub> | (231,020) |
| 15898<sub>(2,10,14,18,20)</sub> | (231,000) |
| 15900<sub>(2,10,14,19,20)</sub> | (231,010) |
| 16327<sub>(3,4,5,10,16)</sub> | (312,010) |
| 16329<sub>(3,4,5,10,18)</sub> | (312,010) |
| 16374<sub>(3,4,5,16,18)</sub> | (312,010) |
| 16532<sub>(3,4,7,11,15)</sub> | (132,220) |
| 16537<sub>(3,4,7,11,20)</sub> | (132,220) |
| 16567<sub>(3,4,7,15,20)</sub> | (132,220) |
| 16769<sub>(3,4,10,16,18)</sub> | (312,010) |
| 16811<sub>(3,4,11,15,20)</sub> | (132,220) |
| 17161<sub>(3,5,8,10,16)</sub> | (312,110) |
| 17163<sub>(3,5,8,10,18)</sub> | (312,110) |
| 17208<sub>(3,5,8,16,18)</sub> | (312,110) |
| 17301<sub>(3,5,10,12,16)</sub> | (312,210) |
| 17303<sub>(3,5,10,12,18)</sub> | (312,210) |
| 17309<sub>(3,5,10,13,16)</sub> | (321,200) |
| 17311<sub>(3,5,10,13,18)</sub> | (321,200) |
| 17316<sub>(3,5,10,14,16)</sub> | (321,000) |
| 17318<sub>(3,5,10,14,18)</sub> | (321,000) |
| 17322<sub>(3,5,10,15,16)</sub> | (321,100) |
| 17324<sub>(3,5,10,15,18)</sub> | (321,100) |
| 17410<sub>(3,5,12,16,18)</sub> | (312,210) |
| 17438<sub>(3,5,13,16,18)</sub> | (321,200) |
| 17459<sub>(3,5,14,16,18)</sub> | (321,000) |
| 17474<sub>(3,5,15,16,18)</sub> | (321,100) |
| 17989<sub>(3,7,8,11,15)</sub> | (132,210) |
| 17994<sub>(3,7,8,11,20)</sub> | (132,210) |
| 18024<sub>(3,7,8,15,20)</sub> | (132,210) |
| 18164<sub>(3,7,11,12,15)</sub> | (132,200) |
| 18169<sub>(3,7,11,12,20)</sub> | (132,200) |
| 18187<sub>(3,7,11,15,17)</sub> | (231,120) |
| 18188<sub>(3,7,11,15,18)</sub> | (231,100) |
| 18189<sub>(3,7,11,15,19)</sub> | (231,110) |
| 18199<sub>(3,7,11,17,20)</sub> | (231,120) |
| 18202<sub>(3,7,11,18,20)</sub> | (231,100) |
| 18204<sub>(3,7,11,19,20)</sub> | (231,110) |
| 18226<sub>(3,7,12,15,20)</sub> | (132,200) |
| 18299<sub>(3,7,15,17,20)</sub> | (231,120) |
| 18302<sub>(3,7,15,18,20)</sub> | (231,100) |
| 18304<sub>(3,7,15,19,20)</sub> | (231,110) |
| 18434<sub>(3,8,10,16,18)</sub> | (312,110) |
| 18476<sub>(3,8,11,15,20)</sub> | (132,210) |
| 18900<sub>(3,10,12,16,18)</sub> | (312,210) |
| 18928<sub>(3,10,13,16,18)</sub> | (321,200) |
| 18949<sub>(3,10,14,16,18)</sub> | (321,000) |
| 18964<sub>(3,10,15,16,18)</sub> | (321,100) |
| 19017<sub>(3,11,12,15,20)</sub> | (132,200) |
| 19090<sub>(3,11,15,17,20)</sub> | (231,120) |
| 19093<sub>(3,11,15,18,20)</sub> | (231,100) |
| 19095<sub>(3,11,15,19,20)</sub> | (231,110) |
| 19638<sub>(4,5,9,13,20)</sub> | (132,000) |
| 19709<sub>(4,5,10,16,18)</sub> | (312,010) |
| 20155<sub>(4,6,10,14,20)</sub> | (132,110) |
| 20210<sub>(4,6,11,16,19)</sub> | (312,120) |
| 20472<sub>(4,7,9,16,17)</sub> | (312,200) |
| 20570<sub>(4,7,11,15,20)</sub> | (132,220) |
| 21712<sub>(5,6,7,8,13)</sub> | (123,020) |
| 21713<sub>(5,6,7,8,14)</sub> | (123,100) |
| 21714<sub>(5,6,7,8,15)</sub> | (123,210) |
| 21716<sub>(5,6,7,8,17)</sub> | (213,000) |
| 21717<sub>(5,6,7,8,18)</sub> | (213,110) |
| 21718<sub>(5,6,7,8,19)</sub> | (213,220) |
| 21770<sub>(5,6,7,13,21)</sub> | (123,020) |
| 21777<sub>(5,6,7,14,21)</sub> | (123,100) |
| 21783<sub>(5,6,7,15,21)</sub> | (123,210) |
| 21792<sub>(5,6,7,17,21)</sub> | (213,000) |
| 21795<sub>(5,6,7,18,21)</sub> | (213,110) |
| 21797<sub>(5,6,7,19,21)</sub> | (213,220) |
| 21848<sub>(5,6,8,13,21)</sub> | (123,020) |
| 21855<sub>(5,6,8,14,21)</sub> | (123,100) |
| 21861<sub>(5,6,8,15,21)</sub> | (123,210) |
| 21870<sub>(5,6,8,17,21)</sub> | (213,000) |
| 21873<sub>(5,6,8,18,21)</sub> | (213,110) |
| 21875<sub>(5,6,8,19,21)</sub> | (213,220) |
| 22212<sub>(5,7,8,13,21)</sub> | (123,020) |
| 22219<sub>(5,7,8,14,21)</sub> | (123,100) |
| 22225<sub>(5,7,8,15,21)</sub> | (123,210) |
| 22234<sub>(5,7,8,17,21)</sub> | (213,000) |
| 22237<sub>(5,7,8,18,21)</sub> | (213,110) |
| 22239<sub>(5,7,8,19,21)</sub> | (213,220) |
| 22563<sub>(5,8,9,13,20)</sub> | (132,020) |
| 22634<sub>(5,8,10,16,18)</sub> | (312,110) |
| 22919<sub>(5,9,12,13,20)</sub> | (132,010) |
| 22969<sub>(5,9,13,17,20)</sub> | (231,220) |
| 22972<sub>(5,9,13,18,20)</sub> | (231,200) |
| 22974<sub>(5,9,13,19,20)</sub> | (231,210) |
| 23100<sub>(5,10,12,16,18)</sub> | (312,210) |
| 23128<sub>(5,10,13,16,18)</sub> | (321,200) |
| 23149<sub>(5,10,14,16,18)</sub> | (321,000) |
| 23164<sub>(5,10,15,16,18)</sub> | (321,100) |
| 23577<sub>(6,7,8,13,21)</sub> | (123,020) |
| 23584<sub>(6,7,8,14,21)</sub> | (123,100) |
| 23590<sub>(6,7,8,15,21)</sub> | (123,210) |
| 23599<sub>(6,7,8,17,21)</sub> | (213,000) |
| 23602<sub>(6,7,8,18,21)</sub> | (213,110) |
| 23604<sub>(6,7,8,19,21)</sub> | (213,220) |
| 23990<sub>(6,8,10,14,20)</sub> | (132,100) |
| 24045<sub>(6,8,11,16,19)</sub> | (312,220) |
| 24456<sub>(6,10,12,14,20)</sub> | (132,120) |
| 24520<sub>(6,10,14,17,20)</sub> | (231,020) |
| 24523<sub>(6,10,14,18,20)</sub> | (231,000) |
| 24525<sub>(6,10,14,19,20)</sub> | (231,010) |
| 24586<sub>(6,11,12,16,19)</sub> | (312,020) |
| 24614<sub>(6,11,13,16,19)</sub> | (321,210) |
| 24635<sub>(6,11,14,16,19)</sub> | (321,010) |
| 24650<sub>(6,11,15,16,19)</sub> | (321,110) |
| 24944<sub>(7,8,9,16,17)</sub> | (312,000) |
| 25042<sub>(7,8,11,15,20)</sub> | (132,210) |
| 25300<sub>(7,9,12,16,17)</sub> | (312,100) |
| 25328<sub>(7,9,13,16,17)</sub> | (321,220) |
| 25349<sub>(7,9,14,16,17)</sub> | (321,020) |
| 25364<sub>(7,9,15,16,17)</sub> | (321,120) |
| 25583<sub>(7,11,12,15,20)</sub> | (132,200) |
| 25656<sub>(7,11,15,17,20)</sub> | (231,120) |
| 25659<sub>(7,11,15,18,20)</sub> | (231,100) |
| 25661<sub>(7,11,15,19,20)</sub> | (231,110) |
| 26609<sub>(9,10,11,12,13)</sub> | (123,010) |
| 26610<sub>(9,10,11,12,14)</sub> | (123,120) |
| 26611<sub>(9,10,11,12,15)</sub> | (123,200) |
| 26613<sub>(9,10,11,12,17)</sub> | (213,100) |
| 26614<sub>(9,10,11,12,18)</sub> | (213,210) |
| 26615<sub>(9,10,11,12,19)</sub> | (213,020) |
| 26625<sub>(9,10,11,13,21)</sub> | (123,010) |
| 26632<sub>(9,10,11,14,21)</sub> | (123,120) |
| 26638<sub>(9,10,11,15,21)</sub> | (123,200) |
| 26647<sub>(9,10,11,17,21)</sub> | (213,100) |
| 26650<sub>(9,10,11,18,21)</sub> | (213,210) |
| 26652<sub>(9,10,11,19,21)</sub> | (213,020) |
| 26661<sub>(9,10,12,13,21)</sub> | (123,010) |
| 26668<sub>(9,10,12,14,21)</sub> | (123,120) |
| 26674<sub>(9,10,12,15,21)</sub> | (123,200) |
| 26683<sub>(9,10,12,17,21)</sub> | (213,100) |
| 26686<sub>(9,10,12,18,21)</sub> | (213,210) |
| 26688<sub>(9,10,12,19,21)</sub> | (213,020) |
| 26781<sub>(9,11,12,13,21)</sub> | (123,010) |
| 26788<sub>(9,11,12,14,21)</sub> | (123,120) |
| 26794<sub>(9,11,12,15,21)</sub> | (123,200) |
| 26803<sub>(9,11,12,17,21)</sub> | (213,100) |
| 26806<sub>(9,11,12,18,21)</sub> | (213,210) |
| 26808<sub>(9,11,12,19,21)</sub> | (213,020) |
| 27111<sub>(10,11,12,13,21)</sub> | (123,010) |
| 27118<sub>(10,11,12,14,21)</sub> | (123,120) |
| 27124<sub>(10,11,12,15,21)</sub> | (123,200) |
| 27133<sub>(10,11,12,17,21)</sub> | (213,100) |
| 27136<sub>(10,11,12,18,21)</sub> | (213,210) |
| 27138<sub>(10,11,12,19,21)</sub> | (213,020) |
| 28003<sub>(1,2,3,4,13,21)</sub> | (123,000) |
| 28010<sub>(1,2,3,4,14,21)</sub> | (123,110) |
| 28016<sub>(1,2,3,4,15,21)</sub> | (123,220) |
| 28025<sub>(1,2,3,4,17,21)</sub> | (213,200) |
| 28028<sub>(1,2,3,4,18,21)</sub> | (213,010) |
| 28030<sub>(1,2,3,4,19,21)</sub> | (213,120) |
| 35142<sub>(1,4,5,9,13,20)</sub> | (132,000) |
| 35714<sub>(1,4,6,11,16,19)</sub> | (312,120) |
| 38067<sub>(1,5,8,9,13,20)</sub> | (132,020) |
| 38423<sub>(1,5,9,12,13,20)</sub> | (132,010) |
| 38473<sub>(1,5,9,13,17,20)</sub> | (231,220) |
| 38476<sub>(1,5,9,13,18,20)</sub> | (231,200) |
| 38478<sub>(1,5,9,13,19,20)</sub> | (231,210) |
| 39549<sub>(1,6,8,11,16,19)</sub> | (312,220) |
| 40090<sub>(1,6,11,12,16,19)</sub> | (312,020) |
| 40118<sub>(1,6,11,13,16,19)</sub> | (321,210) |
| 40139<sub>(1,6,11,14,16,19)</sub> | (321,010) |
| 40154<sub>(1,6,11,15,16,19)</sub> | (321,110) |
| 47287<sub>(2,4,6,10,14,20)</sub> | (132,110) |
| 47604<sub>(2,4,7,9,16,17)</sub> | (312,200) |
| 51122<sub>(2,6,8,10,14,20)</sub> | (132,100) |
| 51588<sub>(2,6,10,12,14,20)</sub> | (132,120) |
| 51652<sub>(2,6,10,14,17,20)</sub> | (231,020) |
| 51655<sub>(2,6,10,14,18,20)</sub> | (231,000) |
| 51657<sub>(2,6,10,14,19,20)</sub> | (231,010) |
| 52076<sub>(2,7,8,9,16,17)</sub> | (312,000) |
| 52432<sub>(2,7,9,12,16,17)</sub> | (312,100) |
| 52460<sub>(2,7,9,13,16,17)</sub> | (321,220) |
| 52481<sub>(2,7,9,14,16,17)</sub> | (321,020) |
| 52496<sub>(2,7,9,15,16,17)</sub> | (321,120) |
| 55409<sub>(3,4,5,10,16,18)</sub> | (312,010) |
| 56270<sub>(3,4,7,11,15,20)</sub> | (132,220) |
| 58334<sub>(3,5,8,10,16,18)</sub> | (312,110) |
| 58800<sub>(3,5,10,12,16,18)</sub> | (312,210) |
| 58828<sub>(3,5,10,13,16,18)</sub> | (321,200) |
| 58849<sub>(3,5,10,14,16,18)</sub> | (321,000) |
| 58864<sub>(3,5,10,15,16,18)</sub> | (321,100) |
| 60742<sub>(3,7,8,11,15,20)</sub> | (132,210) |
| 61283<sub>(3,7,11,12,15,20)</sub> | (132,200) |
| 61356<sub>(3,7,11,15,17,20)</sub> | (231,120) |
| 61359<sub>(3,7,11,15,18,20)</sub> | (231,100) |
| 61361<sub>(3,7,11,15,19,20)</sub> | (231,110) |
| 69833<sub>(5,6,7,8,13,21)</sub> | (123,020) |
| 69840<sub>(5,6,7,8,14,21)</sub> | (123,100) |
| 69846<sub>(5,6,7,8,15,21)</sub> | (123,210) |
| 69855<sub>(5,6,7,8,17,21)</sub> | (213,000) |
| 69858<sub>(5,6,7,8,18,21)</sub> | (213,110) |
| 69860<sub>(5,6,7,8,19,21)</sub> | (213,220) |
| 80451<sub>(9,10,11,12,13,21)</sub> | (123,010) |
| 80458<sub>(9,10,11,12,14,21)</sub> | (123,120) |
| 80464<sub>(9,10,11,12,15,21)</sub> | (123,200) |
| 80473<sub>(9,10,11,12,17,21)</sub> | (213,100) |
| 80476<sub>(9,10,11,12,18,21)</sub> | (213,210) |
| 80478<sub>(9,10,11,12,19,21)</sub> | (213,020) |

</details>

### Group 46\*

**Representative** $1574_{(1,2,3,16)}$

The admissible coefficient vectors are

- $(\omega^2,-\omega,\omega^2),\quad (\omega^2,-\omega,\omega),\quad (\omega^2,-\omega,1)$,
- $(\omega,-1,\omega^2),\quad (\omega,-1,\omega),\quad (\omega,-1,1)$,
- $(1,1+\omega,\omega^2),\quad (1,1+\omega,\omega),\quad (1,1+\omega,1)$.

<details>
<summary>Show 287 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 1578<sub>(1,2,3,20)</sub> | (213,200) |
| 1591<sub>(1,2,4,16)</sub> | (123,000) |
| 1595<sub>(1,2,4,20)</sub> | (213,200) |
| 1722<sub>(1,2,16,21)</sub> | (123,000) |
| 1732<sub>(1,2,20,21)</sub> | (213,200) |
| 1744<sub>(1,3,4,16)</sub> | (123,000) |
| 1748<sub>(1,3,4,20)</sub> | (213,200) |
| 1875<sub>(1,3,16,21)</sub> | (123,000) |
| 1885<sub>(1,3,20,21)</sub> | (213,200) |
| 2011<sub>(1,4,16,21)</sub> | (123,000) |
| 2021<sub>(1,4,20,21)</sub> | (213,200) |
| 2070<sub>(1,5,9,16)</sub> | (132,000) |
| 2075<sub>(1,5,9,21)</sub> | (231,200) |
| 2108<sub>(1,5,13,16)</sub> | (132,000) |
| 2113<sub>(1,5,13,21)</sub> | (231,200) |
| 2130<sub>(1,5,16,20)</sub> | (132,000) |
| 2141<sub>(1,5,20,21)</sub> | (231,200) |
| 2200<sub>(1,6,11,20)</sub> | (312,020) |
| 2201<sub>(1,6,11,21)</sub> | (321,010) |
| 2235<sub>(1,6,16,20)</sub> | (312,020) |
| 2236<sub>(1,6,16,21)</sub> | (321,010) |
| 2244<sub>(1,6,19,20)</sub> | (312,020) |
| 2245<sub>(1,6,19,21)</sub> | (321,010) |
| 2448<sub>(1,9,13,16)</sub> | (132,000) |
| 2453<sub>(1,9,13,21)</sub> | (231,200) |
| 2470<sub>(1,9,16,20)</sub> | (132,000) |
| 2481<sub>(1,9,20,21)</sub> | (231,200) |
| 2570<sub>(1,11,16,20)</sub> | (312,020) |
| 2571<sub>(1,11,16,21)</sub> | (321,010) |
| 2579<sub>(1,11,19,20)</sub> | (312,020) |
| 2580<sub>(1,11,19,21)</sub> | (321,010) |
| 2634<sub>(1,13,16,20)</sub> | (132,000) |
| 2645<sub>(1,13,20,21)</sub> | (231,200) |
| 2689<sub>(1,16,19,20)</sub> | (312,020) |
| 2690<sub>(1,16,19,21)</sub> | (321,010) |
| 2713<sub>(2,3,4,16)</sub> | (123,000) |
| 2717<sub>(2,3,4,20)</sub> | (213,200) |
| 2844<sub>(2,3,16,21)</sub> | (123,000) |
| 2854<sub>(2,3,20,21)</sub> | (213,200) |
| 2980<sub>(2,4,16,21)</sub> | (123,000) |
| 2990<sub>(2,4,20,21)</sub> | (213,200) |
| 3155<sub>(2,6,10,16)</sub> | (132,100) |
| 3160<sub>(2,6,10,21)</sub> | (231,000) |
| 3189<sub>(2,6,14,16)</sub> | (132,100) |
| 3194<sub>(2,6,14,21)</sub> | (231,000) |
| 3204<sub>(2,6,16,20)</sub> | (132,100) |
| 3215<sub>(2,6,20,21)</sub> | (231,000) |
| 3239<sub>(2,7,9,20)</sub> | (312,000) |
| 3240<sub>(2,7,9,21)</sub> | (321,020) |
| 3295<sub>(2,7,16,20)</sub> | (312,000) |
| 3296<sub>(2,7,16,21)</sub> | (321,020) |
| 3299<sub>(2,7,17,20)</sub> | (312,000) |
| 3300<sub>(2,7,17,21)</sub> | (321,020) |
| 3439<sub>(2,9,16,20)</sub> | (312,000) |
| 3440<sub>(2,9,16,21)</sub> | (321,020) |
| 3443<sub>(2,9,17,20)</sub> | (312,000) |
| 3444<sub>(2,9,17,21)</sub> | (321,020) |
| 3479<sub>(2,10,14,16)</sub> | (132,100) |
| 3484<sub>(2,10,14,21)</sub> | (231,000) |
| 3494<sub>(2,10,16,20)</sub> | (132,100) |
| 3505<sub>(2,10,20,21)</sub> | (231,000) |
| 3624<sub>(2,14,16,20)</sub> | (132,100) |
| 3635<sub>(2,14,20,21)</sub> | (231,000) |
| 3653<sub>(2,16,17,20)</sub> | (312,000) |
| 3654<sub>(2,16,17,21)</sub> | (321,020) |
| 3796<sub>(3,4,16,21)</sub> | (123,000) |
| 3806<sub>(3,4,20,21)</sub> | (213,200) |
| 3870<sub>(3,5,10,20)</sub> | (312,010) |
| 3871<sub>(3,5,10,21)</sub> | (321,000) |
| 3915<sub>(3,5,16,20)</sub> | (312,010) |
| 3916<sub>(3,5,16,21)</sub> | (321,000) |
| 3922<sub>(3,5,18,20)</sub> | (312,010) |
| 3923<sub>(3,5,18,21)</sub> | (321,000) |
| 4072<sub>(3,7,11,16)</sub> | (132,200) |
| 4077<sub>(3,7,11,21)</sub> | (231,100) |
| 4102<sub>(3,7,15,16)</sub> | (132,200) |
| 4107<sub>(3,7,15,21)</sub> | (231,100) |
| 4111<sub>(3,7,16,20)</sub> | (132,200) |
| 4122<sub>(3,7,20,21)</sub> | (231,100) |
| 4310<sub>(3,10,16,20)</sub> | (312,010) |
| 4311<sub>(3,10,16,21)</sub> | (321,000) |
| 4317<sub>(3,10,18,20)</sub> | (312,010) |
| 4318<sub>(3,10,18,21)</sub> | (321,000) |
| 4346<sub>(3,11,15,16)</sub> | (132,200) |
| 4351<sub>(3,11,15,21)</sub> | (231,100) |
| 4355<sub>(3,11,16,20)</sub> | (132,200) |
| 4366<sub>(3,11,20,21)</sub> | (231,100) |
| 4455<sub>(3,15,16,20)</sub> | (132,200) |
| 4466<sub>(3,15,20,21)</sub> | (231,100) |
| 4472<sub>(3,16,18,20)</sub> | (312,010) |
| 4473<sub>(3,16,18,21)</sub> | (321,000) |
| 5175<sub>(5,6,7,16)</sub> | (123,100) |
| 5179<sub>(5,6,7,20)</sub> | (213,000) |
| 5188<sub>(5,6,8,16)</sub> | (123,100) |
| 5192<sub>(5,6,8,20)</sub> | (213,000) |
| 5261<sub>(5,6,16,21)</sub> | (123,100) |
| 5271<sub>(5,6,20,21)</sub> | (213,000) |
| 5279<sub>(5,7,8,16)</sub> | (123,100) |
| 5283<sub>(5,7,8,20)</sub> | (213,000) |
| 5352<sub>(5,7,16,21)</sub> | (123,100) |
| 5362<sub>(5,7,20,21)</sub> | (213,000) |
| 5430<sub>(5,8,16,21)</sub> | (123,100) |
| 5440<sub>(5,8,20,21)</sub> | (213,000) |
| 5473<sub>(5,9,13,16)</sub> | (132,000) |
| 5478<sub>(5,9,13,21)</sub> | (231,200) |
| 5495<sub>(5,9,16,20)</sub> | (132,000) |
| 5506<sub>(5,9,20,21)</sub> | (231,200) |
| 5550<sub>(5,10,16,20)</sub> | (312,010) |
| 5551<sub>(5,10,16,21)</sub> | (321,000) |
| 5557<sub>(5,10,18,20)</sub> | (312,010) |
| 5558<sub>(5,10,18,21)</sub> | (321,000) |
| 5659<sub>(5,13,16,20)</sub> | (132,000) |
| 5670<sub>(5,13,20,21)</sub> | (231,200) |
| 5712<sub>(5,16,18,20)</sub> | (312,010) |
| 5713<sub>(5,16,18,21)</sub> | (321,000) |
| 5734<sub>(6,7,8,16)</sub> | (123,100) |
| 5738<sub>(6,7,8,20)</sub> | (213,000) |
| 5807<sub>(6,7,16,21)</sub> | (123,100) |
| 5817<sub>(6,7,20,21)</sub> | (213,000) |
| 5885<sub>(6,8,16,21)</sub> | (123,100) |
| 5895<sub>(6,8,20,21)</sub> | (213,000) |
| 5990<sub>(6,10,14,16)</sub> | (132,100) |
| 5995<sub>(6,10,14,21)</sub> | (231,000) |
| 6005<sub>(6,10,16,20)</sub> | (132,100) |
| 6016<sub>(6,10,20,21)</sub> | (231,000) |
| 6050<sub>(6,11,16,20)</sub> | (312,020) |
| 6051<sub>(6,11,16,21)</sub> | (321,010) |
| 6059<sub>(6,11,19,20)</sub> | (312,020) |
| 6060<sub>(6,11,19,21)</sub> | (321,010) |
| 6135<sub>(6,14,16,20)</sub> | (132,100) |
| 6146<sub>(6,14,20,21)</sub> | (231,000) |
| 6169<sub>(6,16,19,20)</sub> | (312,020) |
| 6170<sub>(6,16,19,21)</sub> | (321,010) |
| 6249<sub>(7,8,16,21)</sub> | (123,100) |
| 6259<sub>(7,8,20,21)</sub> | (213,000) |
| 6314<sub>(7,9,16,20)</sub> | (312,000) |
| 6315<sub>(7,9,16,21)</sub> | (321,020) |
| 6318<sub>(7,9,17,20)</sub> | (312,000) |
| 6319<sub>(7,9,17,21)</sub> | (321,020) |
| 6405<sub>(7,11,15,16)</sub> | (132,200) |
| 6410<sub>(7,11,15,21)</sub> | (231,100) |
| 6414<sub>(7,11,16,20)</sub> | (132,200) |
| 6425<sub>(7,11,20,21)</sub> | (231,100) |
| 6514<sub>(7,15,16,20)</sub> | (132,200) |
| 6525<sub>(7,15,20,21)</sub> | (231,100) |
| 6528<sub>(7,16,17,20)</sub> | (312,000) |
| 6529<sub>(7,16,17,21)</sub> | (321,020) |
| 6836<sub>(9,10,11,16)</sub> | (123,200) |
| 6840<sub>(9,10,11,20)</sub> | (213,100) |
| 6845<sub>(9,10,12,16)</sub> | (123,200) |
| 6849<sub>(9,10,12,20)</sub> | (213,100) |
| 6876<sub>(9,10,16,21)</sub> | (123,200) |
| 6886<sub>(9,10,20,21)</sub> | (213,100) |
| 6890<sub>(9,11,12,16)</sub> | (123,200) |
| 6894<sub>(9,11,12,20)</sub> | (213,100) |
| 6921<sub>(9,11,16,21)</sub> | (123,200) |
| 6931<sub>(9,11,20,21)</sub> | (213,100) |
| 6957<sub>(9,12,16,21)</sub> | (123,200) |
| 6967<sub>(9,12,20,21)</sub> | (213,100) |
| 6984<sub>(9,13,16,20)</sub> | (132,000) |
| 6995<sub>(9,13,20,21)</sub> | (231,200) |
| 7034<sub>(9,16,17,20)</sub> | (312,000) |
| 7035<sub>(9,16,17,21)</sub> | (321,020) |
| 7055<sub>(10,11,12,16)</sub> | (123,200) |
| 7059<sub>(10,11,12,20)</sub> | (213,100) |
| 7086<sub>(10,11,16,21)</sub> | (123,200) |
| 7096<sub>(10,11,20,21)</sub> | (213,100) |
| 7122<sub>(10,12,16,21)</sub> | (123,200) |
| 7132<sub>(10,12,20,21)</sub> | (213,100) |
| 7170<sub>(10,14,16,20)</sub> | (132,100) |
| 7181<sub>(10,14,20,21)</sub> | (231,000) |
| 7202<sub>(10,16,18,20)</sub> | (312,010) |
| 7203<sub>(10,16,18,21)</sub> | (321,000) |
| 7242<sub>(11,12,16,21)</sub> | (123,200) |
| 7252<sub>(11,12,20,21)</sub> | (213,100) |
| 7305<sub>(11,15,16,20)</sub> | (132,200) |
| 7316<sub>(11,15,20,21)</sub> | (231,100) |
| 7324<sub>(11,16,19,20)</sub> | (312,020) |
| 7325<sub>(11,16,19,21)</sub> | (321,010) |
| 7558<sub>(1,2,3,4,16)</sub> | (123,000) |
| 7562<sub>(1,2,3,4,20)</sub> | (213,200) |
| 7689<sub>(1,2,3,16,21)</sub> | (123,000) |
| 7699<sub>(1,2,3,20,21)</sub> | (213,200) |
| 7825<sub>(1,2,4,16,21)</sub> | (123,000) |
| 7835<sub>(1,2,4,20,21)</sub> | (213,200) |
| 8641<sub>(1,3,4,16,21)</sub> | (123,000) |
| 8651<sub>(1,3,4,20,21)</sub> | (213,200) |
| 10318<sub>(1,5,9,13,16)</sub> | (132,000) |
| 10323<sub>(1,5,9,13,21)</sub> | (231,200) |
| 10340<sub>(1,5,9,16,20)</sub> | (132,000) |
| 10351<sub>(1,5,9,20,21)</sub> | (231,200) |
| 10504<sub>(1,5,13,16,20)</sub> | (132,000) |
| 10515<sub>(1,5,13,20,21)</sub> | (231,200) |
| 10895<sub>(1,6,11,16,20)</sub> | (312,020) |
| 10896<sub>(1,6,11,16,21)</sub> | (321,010) |
| 10904<sub>(1,6,11,19,20)</sub> | (312,020) |
| 10905<sub>(1,6,11,19,21)</sub> | (321,010) |
| 11014<sub>(1,6,16,19,20)</sub> | (312,020) |
| 11015<sub>(1,6,16,19,21)</sub> | (321,010) |
| 11829<sub>(1,9,13,16,20)</sub> | (132,000) |
| 11840<sub>(1,9,13,20,21)</sub> | (231,200) |
| 12169<sub>(1,11,16,19,20)</sub> | (312,020) |
| 12170<sub>(1,11,16,19,21)</sub> | (321,010) |
| 12517<sub>(2,3,4,16,21)</sub> | (123,000) |
| 12527<sub>(2,3,4,20,21)</sub> | (213,200) |
| 14711<sub>(2,6,10,14,16)</sub> | (132,100) |
| 14716<sub>(2,6,10,14,21)</sub> | (231,000) |
| 14726<sub>(2,6,10,16,20)</sub> | (132,100) |
| 14737<sub>(2,6,10,20,21)</sub> | (231,000) |
| 14856<sub>(2,6,14,16,20)</sub> | (132,100) |
| 14867<sub>(2,6,14,20,21)</sub> | (231,000) |
| 15035<sub>(2,7,9,16,20)</sub> | (312,000) |
| 15036<sub>(2,7,9,16,21)</sub> | (321,020) |
| 15039<sub>(2,7,9,17,20)</sub> | (312,000) |
| 15040<sub>(2,7,9,17,21)</sub> | (321,020) |
| 15249<sub>(2,7,16,17,20)</sub> | (312,000) |
| 15250<sub>(2,7,16,17,21)</sub> | (321,020) |
| 15755<sub>(2,9,16,17,20)</sub> | (312,000) |
| 15756<sub>(2,9,16,17,21)</sub> | (321,020) |
| 15891<sub>(2,10,14,16,20)</sub> | (132,100) |
| 15902<sub>(2,10,14,20,21)</sub> | (231,000) |
| 17331<sub>(3,5,10,16,20)</sub> | (312,010) |
| 17332<sub>(3,5,10,16,21)</sub> | (321,000) |
| 17338<sub>(3,5,10,18,20)</sub> | (312,010) |
| 17339<sub>(3,5,10,18,21)</sub> | (321,000) |
| 17493<sub>(3,5,16,18,20)</sub> | (312,010) |
| 17494<sub>(3,5,16,18,21)</sub> | (321,000) |
| 18186<sub>(3,7,11,15,16)</sub> | (132,200) |
| 18191<sub>(3,7,11,15,21)</sub> | (231,100) |
| 18195<sub>(3,7,11,16,20)</sub> | (132,200) |
| 18206<sub>(3,7,11,20,21)</sub> | (231,100) |
| 18295<sub>(3,7,15,16,20)</sub> | (132,200) |
| 18306<sub>(3,7,15,20,21)</sub> | (231,100) |
| 18983<sub>(3,10,16,18,20)</sub> | (312,010) |
| 18984<sub>(3,10,16,18,21)</sub> | (321,000) |
| 19086<sub>(3,11,15,16,20)</sub> | (132,200) |
| 19097<sub>(3,11,15,20,21)</sub> | (231,100) |
| 21715<sub>(5,6,7,8,16)</sub> | (123,100) |
| 21719<sub>(5,6,7,8,20)</sub> | (213,000) |
| 21788<sub>(5,6,7,16,21)</sub> | (123,100) |
| 21798<sub>(5,6,7,20,21)</sub> | (213,000) |
| 21866<sub>(5,6,8,16,21)</sub> | (123,100) |
| 21876<sub>(5,6,8,20,21)</sub> | (213,000) |
| 22230<sub>(5,7,8,16,21)</sub> | (123,100) |
| 22240<sub>(5,7,8,20,21)</sub> | (213,000) |
| 22965<sub>(5,9,13,16,20)</sub> | (132,000) |
| 22976<sub>(5,9,13,20,21)</sub> | (231,200) |
| 23183<sub>(5,10,16,18,20)</sub> | (312,010) |
| 23184<sub>(5,10,16,18,21)</sub> | (321,000) |
| 23595<sub>(6,7,8,16,21)</sub> | (123,100) |
| 23605<sub>(6,7,8,20,21)</sub> | (213,000) |
| 24516<sub>(6,10,14,16,20)</sub> | (132,100) |
| 24527<sub>(6,10,14,20,21)</sub> | (231,000) |
| 24670<sub>(6,11,16,19,20)</sub> | (312,020) |
| 24671<sub>(6,11,16,19,21)</sub> | (321,010) |
| 25381<sub>(7,9,16,17,20)</sub> | (312,000) |
| 25382<sub>(7,9,16,17,21)</sub> | (321,020) |
| 25652<sub>(7,11,15,16,20)</sub> | (132,200) |
| 25663<sub>(7,11,15,20,21)</sub> | (231,100) |
| 26612<sub>(9,10,11,12,16)</sub> | (123,200) |
| 26616<sub>(9,10,11,12,20)</sub> | (213,100) |
| 26643<sub>(9,10,11,16,21)</sub> | (123,200) |
| 26653<sub>(9,10,11,20,21)</sub> | (213,100) |
| 26679<sub>(9,10,12,16,21)</sub> | (123,200) |
| 26689<sub>(9,10,12,20,21)</sub> | (213,100) |
| 26799<sub>(9,11,12,16,21)</sub> | (123,200) |
| 26809<sub>(9,11,12,20,21)</sub> | (213,100) |
| 27129<sub>(10,11,12,16,21)</sub> | (123,200) |
| 27139<sub>(10,11,12,20,21)</sub> | (213,100) |
| 28021<sub>(1,2,3,4,16,21)</sub> | (123,000) |
| 28031<sub>(1,2,3,4,20,21)</sub> | (213,200) |
| 38469<sub>(1,5,9,13,16,20)</sub> | (132,000) |
| 38480<sub>(1,5,9,13,20,21)</sub> | (231,200) |
| 40174<sub>(1,6,11,16,19,20)</sub> | (312,020) |
| 40175<sub>(1,6,11,16,19,21)</sub> | (321,010) |
| 51648<sub>(2,6,10,14,16,20)</sub> | (132,100) |
| 51659<sub>(2,6,10,14,20,21)</sub> | (231,000) |
| 52513<sub>(2,7,9,16,17,20)</sub> | (312,000) |
| 52514<sub>(2,7,9,16,17,21)</sub> | (321,020) |
| 58883<sub>(3,5,10,16,18,20)</sub> | (312,010) |
| 58884<sub>(3,5,10,16,18,21)</sub> | (321,000) |
| 61352<sub>(3,7,11,15,16,20)</sub> | (132,200) |
| 61363<sub>(3,7,11,15,20,21)</sub> | (231,100) |
| 69851<sub>(5,6,7,8,16,21)</sub> | (123,100) |
| 69861<sub>(5,6,7,8,20,21)</sub> | (213,000) |
| 80469<sub>(9,10,11,12,16,21)</sub> | (123,200) |
| 80479<sub>(9,10,11,12,20,21)</sub> | (213,100) |

</details>

### Group 47\*

**Representative** $1598_{(1,2,5,7)}$

The admissible coefficient vectors are

- $(\omega^2,\omega^2,-\omega),\quad (-2/3-1/3\omega,-2/3-1/3\omega,1/3-1/3\omega),\quad (-1/3+1/3\omega,-1/3+1/3\omega,-1/3+1/3\omega)$,
- $(\omega,\omega,-1),\quad (-1/3-2/3\omega,-1/3-2/3\omega,-1/3-2/3\omega),\quad (1/3+2/3\omega,1/3+2/3\omega,-2/3-1/3\omega)$,
- $(1/3-1/3\omega,1/3-1/3\omega,1/3+2/3\omega),\quad (2/3+1/3\omega,2/3+1/3\omega,2/3+1/3\omega),\quad (1,1,1+\omega)$.

| Member | $\tau$ |
|:---|:---:|
| 1601<sub>(1,2,5,10)</sub> | (132,000) |
| 1631<sub>(1,2,7,11)</sub> | (312,120) |
| 1667<sub>(1,2,10,11)</sub> | (123,120) |
| 1766<sub>(1,3,6,7)</sub> | (123,220) |
| 1769<sub>(1,3,6,10)</sub> | (312,010) |
| 1782<sub>(1,3,7,9)</sub> | (132,220) |
| 1808<sub>(1,3,9,10)</sub> | (123,010) |
| 2040<sub>(1,5,7,11)</sub> | (132,210) |
| 2076<sub>(1,5,10,11)</sub> | (312,210) |
| 2143<sub>(1,6,7,9)</sub> | (312,220) |
| 2169<sub>(1,6,9,10)</sub> | (132,010) |
| 2719<sub>(2,3,5,6)</sub> | (123,110) |
| 2722<sub>(2,3,5,9)</sub> | (312,200) |
| 2739<sub>(2,3,6,11)</sub> | (132,110) |
| 2778<sub>(2,3,9,11)</sub> | (123,200) |
| 2993<sub>(2,5,6,9)</sub> | (132,020) |
| 3008<sub>(2,5,7,10)</sub> | (312,000) |
| 3139<sub>(2,6,9,11)</sub> | (312,020) |
| 3241<sub>(2,7,10,11)</sub> | (132,120) |
| 3811<sub>(3,5,6,11)</sub> | (312,110) |
| 3850<sub>(3,5,9,11)</sub> | (132,200) |
| 3929<sub>(3,6,7,10)</sub> | (132,100) |
| 4045<sub>(3,7,9,10)</sub> | (312,100) |
| 5195<sub>(5,6,9,11)</sub> | (123,020) |
| 5297<sub>(5,7,10,11)</sub> | (123,210) |
| 5740<sub>(6,7,9,10)</sub> | (123,100) |

### Group 48\*

**Representative** $1599_{(1,2,5,8)}$

```math
F(\{1,2,5,8\})=\{(-2/3+2/3\omega,-1/3+1/3\omega,-1),\,(-2/3-4/3\omega,-1/3-2/3\omega,-\omega),\,(4/3+2/3\omega,2/3+1/3\omega,1+\omega)\}.
```

<details>
<summary>Show 53 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 1605<sub>(1,2,5,14)</sub> | (132,000) |
| 1678<sub>(1,2,11,12)</sub> | (213,120) |
| 1683<sub>(1,2,11,17)</sub> | (312,120) |
| 1781<sub>(1,3,7,8)</sub> | (123,220) |
| 1786<sub>(1,3,7,13)</sub> | (132,220) |
| 1821<sub>(1,3,10,12)</sub> | (213,010) |
| 1828<sub>(1,3,10,19)</sub> | (312,010) |
| 1902<sub>(1,4,6,7)</sub> | (213,220) |
| 1944<sub>(1,4,9,10)</sub> | (123,010) |
| 2090<sub>(1,5,11,15)</sub> | (231,210) |
| 2093<sub>(1,5,11,18)</sub> | (321,210) |
| 2151<sub>(1,6,7,17)</sub> | (312,220) |
| 2183<sub>(1,6,10,13)</sub> | (231,010) |
| 2188<sub>(1,6,10,18)</sub> | (321,010) |
| 2265<sub>(1,7,9,15)</sub> | (231,220) |
| 2269<sub>(1,7,9,19)</sub> | (321,220) |
| 2419<sub>(1,9,10,14)</sub> | (132,010) |
| 2736<sub>(2,3,6,8)</sub> | (123,110) |
| 2743<sub>(2,3,6,15)</sub> | (132,110) |
| 2779<sub>(2,3,9,12)</sub> | (213,200) |
| 2785<sub>(2,3,9,18)</sub> | (312,200) |
| 2856<sub>(2,4,5,7)</sub> | (213,000) |
| 2925<sub>(2,4,10,11)</sub> | (123,120) |
| 3016<sub>(2,5,7,18)</sub> | (312,000) |
| 3047<sub>(2,5,10,13)</sub> | (231,000) |
| 3051<sub>(2,5,10,17)</sub> | (321,000) |
| 3141<sub>(2,6,9,13)</sub> | (231,020) |
| 3147<sub>(2,6,9,19)</sub> | (321,020) |
| 3254<sub>(2,7,11,14)</sub> | (231,120) |
| 3259<sub>(2,7,11,19)</sub> | (321,120) |
| 3454<sub>(2,10,11,15)</sub> | (132,120) |
| 3671<sub>(3,4,5,6)</sub> | (213,110) |
| 3730<sub>(3,4,9,11)</sub> | (123,200) |
| 3819<sub>(3,5,6,19)</sub> | (312,110) |
| 3854<sub>(3,5,9,15)</sub> | (231,200) |
| 3856<sub>(3,5,9,17)</sub> | (321,200) |
| 3979<sub>(3,6,11,14)</sub> | (231,110) |
| 3983<sub>(3,6,11,18)</sub> | (321,110) |
| 4060<sub>(3,7,10,14)</sub> | (231,100) |
| 4063<sub>(3,7,10,17)</sub> | (321,100) |
| 4213<sub>(3,9,11,13)</sub> | (132,200) |
| 5196<sub>(5,6,9,12)</sub> | (123,020) |
| 5198<sub>(5,6,9,14)</sub> | (132,020) |
| 5308<sub>(5,7,11,12)</sub> | (123,210) |
| 5309<sub>(5,7,11,13)</sub> | (132,210) |
| 5375<sub>(5,8,10,11)</sub> | (213,210) |
| 5514<sub>(5,10,11,19)</sub> | (312,210) |
| 5753<sub>(6,7,10,12)</sub> | (123,100) |
| 5756<sub>(6,7,10,15)</sub> | (132,100) |
| 5819<sub>(6,8,9,11)</sub> | (213,020) |
| 5912<sub>(6,9,11,17)</sub> | (312,020) |
| 6182<sub>(7,8,9,10)</sub> | (213,100) |
| 6267<sub>(7,9,10,18)</sub> | (312,100) |

</details>

### Group 49\*

**Representative** $1602_{(1,2,5,11)}$

The admissible coefficient vectors are

- $(-2/3-1/3\omega,-2/3-1/3\omega,1/3-1/3\omega),\quad (-2/3-1/3\omega,1/3-1/3\omega,-2/3-1/3\omega),\quad (1/3+2/3\omega,-2/3-1/3\omega,1/3+2/3\omega)$,
- $(1/3+2/3\omega,1/3+2/3\omega,-2/3-1/3\omega),\quad (1/3-1/3\omega,1/3+2/3\omega,1/3-1/3\omega),\quad (1/3-1/3\omega,1/3-1/3\omega,1/3+2/3\omega)$.

| Member | $\tau$ |
|:---|:---:|
| 1783<sub>(1,3,7,10)</sub> | (123,220) |
| 2144<sub>(1,6,7,10)</sub> | (123,100) |
| 2260<sub>(1,7,9,10)</sub> | (123,010) |
| 2737<sub>(2,3,6,9)</sub> | (123,110) |
| 3009<sub>(2,5,7,11)</sub> | (123,210) |
| 3045<sub>(2,5,10,11)</sub> | (123,120) |
| 3809<sub>(3,5,6,9)</sub> | (123,020) |
| 3955<sub>(3,6,9,11)</sub> | (123,200) |

### Group 50\*

**Representative** $1603_{(1,2,5,12)}$

```math
F(\{1,2,5,12\})=\{(-2/3-1/3\omega,-1/3-2/3\omega,\omega^2),\,(1/3+2/3\omega,-1/3+1/3\omega,\omega),\,(1/3-1/3\omega,2/3+1/3\omega,1)\}.
```

<details>
<summary>Show 1,025 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 1606<sub>(1,2,5,15)</sub> | (132,000) |
| 1632<sub>(1,2,7,12)</sub> | (123,220) |
| 1638<sub>(1,2,7,18)</sub> | (321,220) |
| 1643<sub>(1,2,8,10)</sub> | (213,010) |
| 1644<sub>(1,2,8,11)</sub> | (213,120) |
| 1671<sub>(1,2,10,15)</sub> | (231,010) |
| 1684<sub>(1,2,11,18)</sub> | (312,120) |
| 1771<sub>(1,3,6,12)</sub> | (123,110) |
| 1776<sub>(1,3,6,17)</sub> | (321,110) |
| 1785<sub>(1,3,7,12)</sub> | (123,220) |
| 1787<sub>(1,3,7,14)</sub> | (132,220) |
| 1795<sub>(1,3,8,9)</sub> | (213,200) |
| 1796<sub>(1,3,8,10)</sub> | (213,010) |
| 1812<sub>(1,3,9,14)</sub> | (231,200) |
| 1826<sub>(1,3,10,17)</sub> | (312,010) |
| 1921<sub>(1,4,7,12)</sub> | (123,220) |
| 1932<sub>(1,4,8,10)</sub> | (213,010) |
| 2041<sub>(1,5,7,12)</sub> | (213,220) |
| 2043<sub>(1,5,7,14)</sub> | (231,220) |
| 2080<sub>(1,5,10,15)</sub> | (132,010) |
| 2082<sub>(1,5,10,17)</sub> | (312,010) |
| 2089<sub>(1,5,11,14)</sub> | (231,210) |
| 2092<sub>(1,5,11,17)</sub> | (321,210) |
| 2146<sub>(1,6,7,12)</sub> | (213,220) |
| 2152<sub>(1,6,7,18)</sub> | (312,220) |
| 2174<sub>(1,6,9,15)</sub> | (132,020) |
| 2177<sub>(1,6,9,18)</sub> | (312,020) |
| 2185<sub>(1,6,10,15)</sub> | (231,010) |
| 2187<sub>(1,6,10,17)</sub> | (321,010) |
| 2250<sub>(1,7,8,12)</sub> | (213,220) |
| 2264<sub>(1,7,9,14)</sub> | (231,220) |
| 2268<sub>(1,7,9,18)</sub> | (321,220) |
| 2285<sub>(1,7,11,14)</sub> | (132,220) |
| 2289<sub>(1,7,11,18)</sub> | (312,220) |
| 2302<sub>(1,7,13,14)</sub> | (231,220) |
| 2310<sub>(1,7,14,15)</sub> | (132,220) |
| 2328<sub>(1,7,17,18)</sub> | (321,220) |
| 2332<sub>(1,7,18,19)</sub> | (312,220) |
| 2338<sub>(1,8,9,10)</sub> | (123,010) |
| 2350<sub>(1,8,10,11)</sub> | (123,010) |
| 2351<sub>(1,8,10,12)</sub> | (123,010) |
| 2420<sub>(1,9,10,15)</sub> | (132,010) |
| 2487<sub>(1,10,11,17)</sub> | (321,010) |
| 2502<sub>(1,10,13,15)</sub> | (132,010) |
| 2509<sub>(1,10,14,15)</sub> | (231,010) |
| 2527<sub>(1,10,17,18)</sub> | (312,010) |
| 2528<sub>(1,10,17,19)</sub> | (321,010) |
| 2725<sub>(2,3,5,12)</sub> | (123,000) |
| 2732<sub>(2,3,5,19)</sub> | (321,000) |
| 2740<sub>(2,3,6,12)</sub> | (123,110) |
| 2741<sub>(2,3,6,13)</sub> | (132,110) |
| 2764<sub>(2,3,8,9)</sub> | (213,200) |
| 2766<sub>(2,3,8,11)</sub> | (213,120) |
| 2786<sub>(2,3,9,19)</sub> | (312,200) |
| 2801<sub>(2,3,11,13)</sub> | (231,120) |
| 2861<sub>(2,4,5,12)</sub> | (123,000) |
| 2902<sub>(2,4,8,11)</sub> | (213,120) |
| 2996<sub>(2,5,6,12)</sub> | (213,000) |
| 2999<sub>(2,5,6,15)</sub> | (231,000) |
| 3010<sub>(2,5,7,12)</sub> | (213,000) |
| 3017<sub>(2,5,7,19)</sub> | (312,000) |
| 3023<sub>(2,5,8,12)</sub> | (213,000) |
| 3038<sub>(2,5,9,15)</sub> | (132,000) |
| 3042<sub>(2,5,9,19)</sub> | (312,000) |
| 3049<sub>(2,5,10,15)</sub> | (231,000) |
| 3053<sub>(2,5,10,19)</sub> | (321,000) |
| 3076<sub>(2,5,13,15)</sub> | (132,000) |
| 3083<sub>(2,5,14,15)</sub> | (231,000) |
| 3102<sub>(2,5,17,19)</sub> | (312,000) |
| 3105<sub>(2,5,18,19)</sub> | (321,000) |
| 3143<sub>(2,6,9,15)</sub> | (231,020) |
| 3146<sub>(2,6,9,18)</sub> | (321,020) |
| 3162<sub>(2,6,11,13)</sub> | (132,120) |
| 3167<sub>(2,6,11,18)</sub> | (312,120) |
| 3243<sub>(2,7,10,13)</sub> | (132,100) |
| 3249<sub>(2,7,10,19)</sub> | (312,100) |
| 3253<sub>(2,7,11,13)</sub> | (231,120) |
| 3258<sub>(2,7,11,18)</sub> | (321,120) |
| 3308<sub>(2,8,9,11)</sub> | (123,120) |
| 3319<sub>(2,8,10,11)</sub> | (123,120) |
| 3330<sub>(2,8,11,12)</sub> | (123,120) |
| 3402<sub>(2,9,11,18)</sub> | (321,120) |
| 3452<sub>(2,10,11,13)</sub> | (132,120) |
| 3515<sub>(2,11,13,14)</sub> | (132,120) |
| 3516<sub>(2,11,13,15)</sub> | (231,120) |
| 3541<sub>(2,11,17,18)</sub> | (321,120) |
| 3545<sub>(2,11,18,19)</sub> | (312,120) |
| 3692<sub>(3,4,6,12)</sub> | (123,110) |
| 3716<sub>(3,4,8,9)</sub> | (213,200) |
| 3812<sub>(3,5,6,12)</sub> | (213,110) |
| 3817<sub>(3,5,6,17)</sub> | (312,110) |
| 3853<sub>(3,5,9,14)</sub> | (231,200) |
| 3858<sub>(3,5,9,19)</sub> | (321,200) |
| 3874<sub>(3,5,11,14)</sub> | (132,210) |
| 3877<sub>(3,5,11,17)</sub> | (312,210) |
| 3931<sub>(3,6,7,12)</sub> | (213,110) |
| 3932<sub>(3,6,7,13)</sub> | (231,110) |
| 3944<sub>(3,6,8,12)</sub> | (213,110) |
| 3968<sub>(3,6,10,13)</sub> | (132,110) |
| 3972<sub>(3,6,10,17)</sub> | (312,110) |
| 3978<sub>(3,6,11,13)</sub> | (231,110) |
| 3982<sub>(3,6,11,17)</sub> | (321,110) |
| 3996<sub>(3,6,13,14)</sub> | (132,110) |
| 3997<sub>(3,6,13,15)</sub> | (231,110) |
| 4022<sub>(3,6,17,18)</sub> | (312,110) |
| 4023<sub>(3,6,17,19)</sub> | (321,110) |
| 4049<sub>(3,7,9,14)</sub> | (132,200) |
| 4054<sub>(3,7,9,19)</sub> | (312,200) |
| 4059<sub>(3,7,10,13)</sub> | (231,100) |
| 4065<sub>(3,7,10,19)</sub> | (321,100) |
| 4123<sub>(3,8,9,10)</sub> | (123,200) |
| 4124<sub>(3,8,9,11)</sub> | (123,200) |
| 4125<sub>(3,8,9,12)</sub> | (123,200) |
| 4209<sub>(3,9,10,19)</sub> | (321,200) |
| 4214<sub>(3,9,11,14)</sub> | (132,200) |
| 4231<sub>(3,9,13,14)</sub> | (231,200) |
| 4239<sub>(3,9,14,15)</sub> | (132,200) |
| 4258<sub>(3,9,17,19)</sub> | (312,200) |
| 4261<sub>(3,9,18,19)</sub> | (321,200) |
| 4489<sub>(4,5,6,9)</sub> | (123,020) |
| 4491<sub>(4,5,6,11)</sub> | (123,210) |
| 4504<sub>(4,5,7,10)</sub> | (123,100) |
| 4505<sub>(4,5,7,11)</sub> | (123,210) |
| 4518<sub>(4,5,8,11)</sub> | (123,210) |
| 4530<sub>(4,5,9,11)</sub> | (213,210) |
| 4541<sub>(4,5,10,11)</sub> | (213,210) |
| 4552<sub>(4,5,11,12)</sub> | (213,210) |
| 4608<sub>(4,6,7,9)</sub> | (123,020) |
| 4609<sub>(4,6,7,10)</sub> | (123,100) |
| 4621<sub>(4,6,8,9)</sub> | (123,020) |
| 4634<sub>(4,6,9,10)</sub> | (213,020) |
| 4635<sub>(4,6,9,11)</sub> | (213,020) |
| 4636<sub>(4,6,9,12)</sub> | (213,020) |
| 4713<sub>(4,7,8,10)</sub> | (123,100) |
| 4725<sub>(4,7,9,10)</sub> | (213,100) |
| 4737<sub>(4,7,10,11)</sub> | (213,100) |
| 4738<sub>(4,7,10,12)</sub> | (213,100) |
| 5199<sub>(5,6,9,15)</sub> | (132,020) |
| 5222<sub>(5,6,11,17)</sub> | (321,210) |
| 5305<sub>(5,7,10,19)</sub> | (321,100) |
| 5310<sub>(5,7,11,14)</sub> | (132,210) |
| 5454<sub>(5,9,11,14)</sub> | (231,210) |
| 5512<sub>(5,10,11,17)</sub> | (312,210) |
| 5571<sub>(5,11,13,14)</sub> | (231,210) |
| 5579<sub>(5,11,14,15)</sub> | (132,210) |
| 5597<sub>(5,11,17,18)</sub> | (312,210) |
| 5598<sub>(5,11,17,19)</sub> | (321,210) |
| 5748<sub>(6,7,9,18)</sub> | (321,020) |
| 5754<sub>(6,7,10,13)</sub> | (132,100) |
| 5900<sub>(6,9,10,15)</sub> | (231,020) |
| 5913<sub>(6,9,11,18)</sub> | (312,020) |
| 5927<sub>(6,9,13,15)</sub> | (132,020) |
| 5934<sub>(6,9,14,15)</sub> | (231,020) |
| 5952<sub>(6,9,17,18)</sub> | (321,020) |
| 5956<sub>(6,9,18,19)</sub> | (312,020) |
| 6268<sub>(7,9,10,19)</sub> | (312,100) |
| 6327<sub>(7,10,11,13)</sub> | (231,100) |
| 6345<sub>(7,10,13,14)</sub> | (132,100) |
| 6346<sub>(7,10,13,15)</sub> | (231,100) |
| 6372<sub>(7,10,17,19)</sub> | (312,100) |
| 6375<sub>(7,10,18,19)</sub> | (321,100) |
| 7570<sub>(1,2,3,5,12)</sub> | (123,000) |
| 7585<sub>(1,2,3,6,12)</sub> | (123,110) |
| 7599<sub>(1,2,3,7,12)</sub> | (123,220) |
| 7609<sub>(1,2,3,8,9)</sub> | (213,200) |
| 7610<sub>(1,2,3,8,10)</sub> | (213,010) |
| 7611<sub>(1,2,3,8,11)</sub> | (213,120) |
| 7706<sub>(1,2,4,5,12)</sub> | (123,000) |
| 7721<sub>(1,2,4,6,12)</sub> | (123,110) |
| 7735<sub>(1,2,4,7,12)</sub> | (123,220) |
| 7745<sub>(1,2,4,8,9)</sub> | (213,200) |
| 7746<sub>(1,2,4,8,10)</sub> | (213,010) |
| 7747<sub>(1,2,4,8,11)</sub> | (213,120) |
| 7883<sub>(1,2,5,9,15)</sub> | (132,000) |
| 7919<sub>(1,2,5,12,21)</sub> | (123,000) |
| 7921<sub>(1,2,5,13,15)</sub> | (132,000) |
| 7939<sub>(1,2,5,15,20)</sub> | (132,000) |
| 7999<sub>(1,2,6,10,15)</sub> | (231,010) |
| 8012<sub>(1,2,6,11,18)</sub> | (312,120) |
| 8024<sub>(1,2,6,12,21)</sub> | (123,110) |
| 8033<sub>(1,2,6,14,15)</sub> | (231,010) |
| 8044<sub>(1,2,6,15,20)</sub> | (231,010) |
| 8047<sub>(1,2,6,16,18)</sub> | (312,120) |
| 8055<sub>(1,2,6,18,19)</sub> | (312,120) |
| 8082<sub>(1,2,7,9,18)</sub> | (321,220) |
| 8115<sub>(1,2,7,12,21)</sub> | (123,220) |
| 8138<sub>(1,2,7,16,18)</sub> | (321,220) |
| 8142<sub>(1,2,7,17,18)</sub> | (321,220) |
| 8163<sub>(1,2,8,9,21)</sub> | (213,200) |
| 8174<sub>(1,2,8,10,21)</sub> | (213,010) |
| 8184<sub>(1,2,8,11,21)</sub> | (213,120) |
| 8261<sub>(1,2,9,13,15)</sub> | (132,000) |
| 8279<sub>(1,2,9,15,20)</sub> | (132,000) |
| 8282<sub>(1,2,9,16,18)</sub> | (321,220) |
| 8286<sub>(1,2,9,17,18)</sub> | (321,220) |
| 8323<sub>(1,2,10,14,15)</sub> | (231,010) |
| 8334<sub>(1,2,10,15,20)</sub> | (231,010) |
| 8382<sub>(1,2,11,16,18)</sub> | (312,120) |
| 8390<sub>(1,2,11,18,19)</sub> | (312,120) |
| 8443<sub>(1,2,13,15,20)</sub> | (132,000) |
| 8464<sub>(1,2,14,15,20)</sub> | (231,010) |
| 8496<sub>(1,2,16,17,18)</sub> | (321,220) |
| 8500<sub>(1,2,16,18,19)</sub> | (312,120) |
| 8522<sub>(1,3,4,5,12)</sub> | (123,000) |
| 8537<sub>(1,3,4,6,12)</sub> | (123,110) |
| 8551<sub>(1,3,4,7,12)</sub> | (123,220) |
| 8561<sub>(1,3,4,8,9)</sub> | (213,200) |
| 8562<sub>(1,3,4,8,10)</sub> | (213,010) |
| 8563<sub>(1,3,4,8,11)</sub> | (213,120) |
| 8698<sub>(1,3,5,9,14)</sub> | (231,200) |
| 8712<sub>(1,3,5,10,17)</sub> | (312,010) |
| 8735<sub>(1,3,5,12,21)</sub> | (123,000) |
| 8736<sub>(1,3,5,13,14)</sub> | (231,200) |
| 8749<sub>(1,3,5,14,20)</sub> | (231,200) |
| 8757<sub>(1,3,5,16,17)</sub> | (312,010) |
| 8762<sub>(1,3,5,17,18)</sub> | (312,010) |
| 8827<sub>(1,3,6,11,17)</sub> | (321,110) |
| 8840<sub>(1,3,6,12,21)</sub> | (123,110) |
| 8862<sub>(1,3,6,16,17)</sub> | (321,110) |
| 8868<sub>(1,3,6,17,19)</sub> | (321,110) |
| 8915<sub>(1,3,7,11,14)</sub> | (132,220) |
| 8931<sub>(1,3,7,12,21)</sub> | (123,220) |
| 8940<sub>(1,3,7,14,15)</sub> | (132,220) |
| 8945<sub>(1,3,7,14,20)</sub> | (132,220) |
| 8979<sub>(1,3,8,9,21)</sub> | (213,200) |
| 8990<sub>(1,3,8,10,21)</sub> | (213,010) |
| 9000<sub>(1,3,8,11,21)</sub> | (213,120) |
| 9076<sub>(1,3,9,13,14)</sub> | (231,200) |
| 9089<sub>(1,3,9,14,20)</sub> | (231,200) |
| 9152<sub>(1,3,10,16,17)</sub> | (312,010) |
| 9157<sub>(1,3,10,17,18)</sub> | (312,010) |
| 9184<sub>(1,3,11,14,15)</sub> | (132,220) |
| 9189<sub>(1,3,11,14,20)</sub> | (132,220) |
| 9197<sub>(1,3,11,16,17)</sub> | (321,110) |
| 9203<sub>(1,3,11,17,19)</sub> | (321,110) |
| 9253<sub>(1,3,13,14,20)</sub> | (231,200) |
| 9280<sub>(1,3,14,15,20)</sub> | (132,220) |
| 9312<sub>(1,3,16,17,18)</sub> | (312,010) |
| 9313<sub>(1,3,16,17,19)</sub> | (321,110) |
| 9415<sub>(1,4,5,12,21)</sub> | (123,000) |
| 9520<sub>(1,4,6,12,21)</sub> | (123,110) |
| 9611<sub>(1,4,7,12,21)</sub> | (123,220) |
| 9659<sub>(1,4,8,9,21)</sub> | (213,200) |
| 9670<sub>(1,4,8,10,21)</sub> | (213,010) |
| 9680<sub>(1,4,8,11,21)</sub> | (213,120) |
| 10016<sub>(1,5,6,7,12)</sub> | (213,220) |
| 10029<sub>(1,5,6,8,12)</sub> | (213,220) |
| 10044<sub>(1,5,6,9,15)</sub> | (132,020) |
| 10067<sub>(1,5,6,11,17)</sub> | (321,210) |
| 10080<sub>(1,5,6,12,21)</sub> | (213,220) |
| 10082<sub>(1,5,6,13,15)</sub> | (132,020) |
| 10100<sub>(1,5,6,15,20)</sub> | (132,020) |
| 10102<sub>(1,5,6,16,17)</sub> | (321,210) |
| 10108<sub>(1,5,6,17,19)</sub> | (321,210) |
| 10120<sub>(1,5,7,8,12)</sub> | (213,220) |
| 10134<sub>(1,5,7,9,14)</sub> | (231,220) |
| 10171<sub>(1,5,7,12,21)</sub> | (213,220) |
| 10172<sub>(1,5,7,13,14)</sub> | (231,220) |
| 10185<sub>(1,5,7,14,20)</sub> | (231,220) |
| 10249<sub>(1,5,8,12,21)</sub> | (213,220) |
| 10290<sub>(1,5,9,10,15)</sub> | (132,010) |
| 10299<sub>(1,5,9,11,14)</sub> | (231,210) |
| 10372<sub>(1,5,10,13,15)</sub> | (132,010) |
| 10390<sub>(1,5,10,15,20)</sub> | (132,010) |
| 10392<sub>(1,5,10,16,17)</sub> | (312,010) |
| 10397<sub>(1,5,10,17,18)</sub> | (312,010) |
| 10416<sub>(1,5,11,13,14)</sub> | (231,210) |
| 10429<sub>(1,5,11,14,20)</sub> | (231,210) |
| 10437<sub>(1,5,11,16,17)</sub> | (321,210) |
| 10443<sub>(1,5,11,17,19)</sub> | (321,210) |
| 10552<sub>(1,5,16,17,18)</sub> | (312,010) |
| 10553<sub>(1,5,16,17,19)</sub> | (321,210) |
| 10575<sub>(1,6,7,8,12)</sub> | (213,220) |
| 10614<sub>(1,6,7,11,18)</sub> | (312,220) |
| 10626<sub>(1,6,7,12,21)</sub> | (213,220) |
| 10649<sub>(1,6,7,16,18)</sub> | (312,220) |
| 10657<sub>(1,6,7,18,19)</sub> | (312,220) |
| 10704<sub>(1,6,8,12,21)</sub> | (213,220) |
| 10758<sub>(1,6,9,11,18)</sub> | (312,020) |
| 10772<sub>(1,6,9,13,15)</sub> | (132,020) |
| 10790<sub>(1,6,9,15,20)</sub> | (132,020) |
| 10793<sub>(1,6,9,16,18)</sub> | (312,020) |
| 10801<sub>(1,6,9,18,19)</sub> | (312,020) |
| 10812<sub>(1,6,10,11,17)</sub> | (321,010) |
| 10834<sub>(1,6,10,14,15)</sub> | (231,010) |
| 10845<sub>(1,6,10,15,20)</sub> | (231,010) |
| 10847<sub>(1,6,10,16,17)</sub> | (321,010) |
| 10853<sub>(1,6,10,17,19)</sub> | (321,010) |
| 10954<sub>(1,6,13,15,20)</sub> | (132,020) |
| 10975<sub>(1,6,14,15,20)</sub> | (231,010) |
| 11068<sub>(1,7,8,12,21)</sub> | (213,220) |
| 11135<sub>(1,7,9,13,14)</sub> | (231,220) |
| 11148<sub>(1,7,9,14,20)</sub> | (231,220) |
| 11157<sub>(1,7,9,16,18)</sub> | (321,220) |
| 11161<sub>(1,7,9,17,18)</sub> | (321,220) |
| 11243<sub>(1,7,11,14,15)</sub> | (132,220) |
| 11248<sub>(1,7,11,14,20)</sub> | (132,220) |
| 11257<sub>(1,7,11,16,18)</sub> | (312,220) |
| 11265<sub>(1,7,11,18,19)</sub> | (312,220) |
| 11312<sub>(1,7,13,14,20)</sub> | (231,220) |
| 11339<sub>(1,7,14,15,20)</sub> | (132,220) |
| 11371<sub>(1,7,16,17,18)</sub> | (321,220) |
| 11375<sub>(1,7,16,18,19)</sub> | (312,220) |
| 11391<sub>(1,8,9,10,11)</sub> | (123,010) |
| 11392<sub>(1,8,9,10,12)</sub> | (123,010) |
| 11401<sub>(1,8,9,10,21)</sub> | (123,010) |
| 11402<sub>(1,8,9,11,12)</sub> | (123,010) |
| 11411<sub>(1,8,9,11,21)</sub> | (123,010) |
| 11420<sub>(1,8,9,12,21)</sub> | (123,010) |
| 11457<sub>(1,8,10,11,12)</sub> | (123,010) |
| 11466<sub>(1,8,10,11,21)</sub> | (123,010) |
| 11475<sub>(1,8,10,12,21)</sub> | (123,010) |
| 11520<sub>(1,8,11,12,21)</sub> | (123,010) |
| 11697<sub>(1,9,10,13,15)</sub> | (132,010) |
| 11715<sub>(1,9,10,15,20)</sub> | (132,010) |
| 11741<sub>(1,9,11,13,14)</sub> | (231,210) |
| 11754<sub>(1,9,11,14,20)</sub> | (231,210) |
| 11763<sub>(1,9,11,16,18)</sub> | (312,020) |
| 11771<sub>(1,9,11,18,19)</sub> | (312,020) |
| 11877<sub>(1,9,16,17,18)</sub> | (321,220) |
| 11881<sub>(1,9,16,18,19)</sub> | (312,020) |
| 11927<sub>(1,10,11,16,17)</sub> | (321,010) |
| 11933<sub>(1,10,11,17,19)</sub> | (321,010) |
| 11989<sub>(1,10,13,15,20)</sub> | (132,010) |
| 12010<sub>(1,10,14,15,20)</sub> | (231,010) |
| 12042<sub>(1,10,16,17,18)</sub> | (312,010) |
| 12043<sub>(1,10,16,17,19)</sub> | (321,010) |
| 12103<sub>(1,11,13,14,20)</sub> | (231,210) |
| 12130<sub>(1,11,14,15,20)</sub> | (132,220) |
| 12398<sub>(2,3,4,5,12)</sub> | (123,000) |
| 12413<sub>(2,3,4,6,12)</sub> | (123,110) |
| 12427<sub>(2,3,4,7,12)</sub> | (123,220) |
| 12437<sub>(2,3,4,8,9)</sub> | (213,200) |
| 12438<sub>(2,3,4,8,10)</sub> | (213,010) |
| 12439<sub>(2,3,4,8,11)</sub> | (213,120) |
| 12590<sub>(2,3,5,10,19)</sub> | (321,000) |
| 12611<sub>(2,3,5,12,21)</sub> | (123,000) |
| 12635<sub>(2,3,5,16,19)</sub> | (321,000) |
| 12642<sub>(2,3,5,18,19)</sub> | (321,000) |
| 12689<sub>(2,3,6,10,13)</sub> | (132,110) |
| 12716<sub>(2,3,6,12,21)</sub> | (123,110) |
| 12717<sub>(2,3,6,13,14)</sub> | (132,110) |
| 12723<sub>(2,3,6,13,20)</sub> | (132,110) |
| 12775<sub>(2,3,7,9,19)</sub> | (312,200) |
| 12790<sub>(2,3,7,11,13)</sub> | (231,120) |
| 12807<sub>(2,3,7,12,21)</sub> | (123,220) |
| 12809<sub>(2,3,7,13,15)</sub> | (231,120) |
| 12814<sub>(2,3,7,13,20)</sub> | (231,120) |
| 12831<sub>(2,3,7,16,19)</sub> | (312,200) |
| 12835<sub>(2,3,7,17,19)</sub> | (312,200) |
| 12855<sub>(2,3,8,9,21)</sub> | (213,200) |
| 12866<sub>(2,3,8,10,21)</sub> | (213,010) |
| 12876<sub>(2,3,8,11,21)</sub> | (213,120) |
| 12975<sub>(2,3,9,16,19)</sub> | (312,200) |
| 12979<sub>(2,3,9,17,19)</sub> | (312,200) |
| 13007<sub>(2,3,10,13,14)</sub> | (132,110) |
| 13013<sub>(2,3,10,13,20)</sub> | (132,110) |
| 13030<sub>(2,3,10,16,19)</sub> | (321,000) |
| 13037<sub>(2,3,10,18,19)</sub> | (321,000) |
| 13053<sub>(2,3,11,13,15)</sub> | (231,120) |
| 13058<sub>(2,3,11,13,20)</sub> | (231,120) |
| 13129<sub>(2,3,13,14,20)</sub> | (132,110) |
| 13135<sub>(2,3,13,15,20)</sub> | (231,120) |
| 13189<sub>(2,3,16,17,19)</sub> | (312,200) |
| 13192<sub>(2,3,16,18,19)</sub> | (321,000) |
| 13291<sub>(2,4,5,12,21)</sub> | (123,000) |
| 13396<sub>(2,4,6,12,21)</sub> | (123,110) |
| 13487<sub>(2,4,7,12,21)</sub> | (123,220) |
| 13535<sub>(2,4,8,9,21)</sub> | (213,200) |
| 13546<sub>(2,4,8,10,21)</sub> | (213,010) |
| 13556<sub>(2,4,8,11,21)</sub> | (213,120) |
| 13892<sub>(2,5,6,7,12)</sub> | (213,000) |
| 13905<sub>(2,5,6,8,12)</sub> | (213,000) |
| 13931<sub>(2,5,6,10,15)</sub> | (231,000) |
| 13956<sub>(2,5,6,12,21)</sub> | (213,000) |
| 13965<sub>(2,5,6,14,15)</sub> | (231,000) |
| 13976<sub>(2,5,6,15,20)</sub> | (231,000) |
| 13996<sub>(2,5,7,8,12)</sub> | (213,000) |
| 14015<sub>(2,5,7,9,19)</sub> | (312,000) |
| 14047<sub>(2,5,7,12,21)</sub> | (213,000) |
| 14071<sub>(2,5,7,16,19)</sub> | (312,000) |
| 14075<sub>(2,5,7,17,19)</sub> | (312,000) |
| 14125<sub>(2,5,8,12,21)</sub> | (213,000) |
| 14193<sub>(2,5,9,13,15)</sub> | (132,000) |
| 14211<sub>(2,5,9,15,20)</sub> | (132,000) |
| 14215<sub>(2,5,9,16,19)</sub> | (312,000) |
| 14219<sub>(2,5,9,17,19)</sub> | (312,000) |
| 14255<sub>(2,5,10,14,15)</sub> | (231,000) |
| 14266<sub>(2,5,10,15,20)</sub> | (231,000) |
| 14270<sub>(2,5,10,16,19)</sub> | (321,000) |
| 14277<sub>(2,5,10,18,19)</sub> | (321,000) |
| 14375<sub>(2,5,13,15,20)</sub> | (132,000) |
| 14396<sub>(2,5,14,15,20)</sub> | (231,000) |
| 14429<sub>(2,5,16,17,19)</sub> | (312,000) |
| 14432<sub>(2,5,16,18,19)</sub> | (321,000) |
| 14451<sub>(2,6,7,8,12)</sub> | (213,000) |
| 14469<sub>(2,6,7,9,18)</sub> | (321,020) |
| 14475<sub>(2,6,7,10,13)</sub> | (132,100) |
| 14502<sub>(2,6,7,12,21)</sub> | (213,000) |
| 14503<sub>(2,6,7,13,14)</sub> | (132,100) |
| 14509<sub>(2,6,7,13,20)</sub> | (132,100) |
| 14525<sub>(2,6,7,16,18)</sub> | (321,020) |
| 14529<sub>(2,6,7,17,18)</sub> | (321,020) |
| 14580<sub>(2,6,8,12,21)</sub> | (213,000) |
| 14621<sub>(2,6,9,10,15)</sub> | (231,020) |
| 14655<sub>(2,6,9,14,15)</sub> | (231,020) |
| 14666<sub>(2,6,9,15,20)</sub> | (231,020) |
| 14669<sub>(2,6,9,16,18)</sub> | (321,020) |
| 14673<sub>(2,6,9,17,18)</sub> | (321,020) |
| 14684<sub>(2,6,10,11,13)</sub> | (132,120) |
| 14747<sub>(2,6,11,13,14)</sub> | (132,120) |
| 14753<sub>(2,6,11,13,20)</sub> | (132,120) |
| 14769<sub>(2,6,11,16,18)</sub> | (312,120) |
| 14777<sub>(2,6,11,18,19)</sub> | (312,120) |
| 14883<sub>(2,6,16,17,18)</sub> | (321,020) |
| 14887<sub>(2,6,16,18,19)</sub> | (312,120) |
| 14944<sub>(2,7,8,12,21)</sub> | (213,000) |
| 14989<sub>(2,7,9,10,19)</sub> | (312,100) |
| 14998<sub>(2,7,9,11,18)</sub> | (321,120) |
| 15066<sub>(2,7,10,13,14)</sub> | (132,100) |
| 15072<sub>(2,7,10,13,20)</sub> | (132,100) |
| 15089<sub>(2,7,10,16,19)</sub> | (312,100) |
| 15093<sub>(2,7,10,17,19)</sub> | (312,100) |
| 15112<sub>(2,7,11,13,15)</sub> | (231,120) |
| 15117<sub>(2,7,11,13,20)</sub> | (231,120) |
| 15133<sub>(2,7,11,16,18)</sub> | (321,120) |
| 15137<sub>(2,7,11,17,18)</sub> | (321,120) |
| 15188<sub>(2,7,13,14,20)</sub> | (132,100) |
| 15194<sub>(2,7,13,15,20)</sub> | (231,120) |
| 15267<sub>(2,8,9,10,11)</sub> | (123,120) |
| 15268<sub>(2,8,9,10,12)</sub> | (123,120) |
| 15277<sub>(2,8,9,10,21)</sub> | (123,120) |
| 15278<sub>(2,8,9,11,12)</sub> | (123,120) |
| 15287<sub>(2,8,9,11,21)</sub> | (123,120) |
| 15296<sub>(2,8,9,12,21)</sub> | (123,120) |
| 15333<sub>(2,8,10,11,12)</sub> | (123,120) |
| 15342<sub>(2,8,10,11,21)</sub> | (123,120) |
| 15351<sub>(2,8,10,12,21)</sub> | (123,120) |
| 15396<sub>(2,8,11,12,21)</sub> | (123,120) |
| 15580<sub>(2,9,10,14,15)</sub> | (231,020) |
| 15591<sub>(2,9,10,15,20)</sub> | (231,020) |
| 15595<sub>(2,9,10,16,19)</sub> | (312,100) |
| 15599<sub>(2,9,10,17,19)</sub> | (312,100) |
| 15639<sub>(2,9,11,16,18)</sub> | (321,120) |
| 15643<sub>(2,9,11,17,18)</sub> | (321,120) |
| 15700<sub>(2,9,13,15,20)</sub> | (132,000) |
| 15721<sub>(2,9,14,15,20)</sub> | (231,020) |
| 15782<sub>(2,10,11,13,14)</sub> | (132,120) |
| 15788<sub>(2,10,11,13,20)</sub> | (132,120) |
| 15919<sub>(2,10,16,17,19)</sub> | (312,100) |
| 15922<sub>(2,10,16,18,19)</sub> | (321,000) |
| 15979<sub>(2,11,13,14,20)</sub> | (132,120) |
| 15985<sub>(2,11,13,15,20)</sub> | (231,120) |
| 16038<sub>(2,11,16,17,18)</sub> | (321,120) |
| 16042<sub>(2,11,16,18,19)</sub> | (312,120) |
| 16351<sub>(3,4,5,12,21)</sub> | (123,000) |
| 16456<sub>(3,4,6,12,21)</sub> | (123,110) |
| 16547<sub>(3,4,7,12,21)</sub> | (123,220) |
| 16595<sub>(3,4,8,9,21)</sub> | (213,200) |
| 16606<sub>(3,4,8,10,21)</sub> | (213,010) |
| 16616<sub>(3,4,8,11,21)</sub> | (213,120) |
| 16952<sub>(3,5,6,7,12)</sub> | (213,110) |
| 16965<sub>(3,5,6,8,12)</sub> | (213,110) |
| 16993<sub>(3,5,6,10,17)</sub> | (312,110) |
| 17016<sub>(3,5,6,12,21)</sub> | (213,110) |
| 17038<sub>(3,5,6,16,17)</sub> | (312,110) |
| 17043<sub>(3,5,6,17,18)</sub> | (312,110) |
| 17056<sub>(3,5,7,8,12)</sub> | (213,110) |
| 17086<sub>(3,5,7,10,19)</sub> | (321,100) |
| 17091<sub>(3,5,7,11,14)</sub> | (132,210) |
| 17107<sub>(3,5,7,12,21)</sub> | (213,110) |
| 17116<sub>(3,5,7,14,15)</sub> | (132,210) |
| 17121<sub>(3,5,7,14,20)</sub> | (132,210) |
| 17131<sub>(3,5,7,16,19)</sub> | (321,100) |
| 17138<sub>(3,5,7,18,19)</sub> | (321,100) |
| 17185<sub>(3,5,8,12,21)</sub> | (213,110) |
| 17230<sub>(3,5,9,10,19)</sub> | (321,200) |
| 17252<sub>(3,5,9,13,14)</sub> | (231,200) |
| 17265<sub>(3,5,9,14,20)</sub> | (231,200) |
| 17275<sub>(3,5,9,16,19)</sub> | (321,200) |
| 17282<sub>(3,5,9,18,19)</sub> | (321,200) |
| 17293<sub>(3,5,10,11,17)</sub> | (312,210) |
| 17360<sub>(3,5,11,14,15)</sub> | (132,210) |
| 17365<sub>(3,5,11,14,20)</sub> | (132,210) |
| 17373<sub>(3,5,11,16,17)</sub> | (312,210) |
| 17378<sub>(3,5,11,17,18)</sub> | (312,210) |
| 17429<sub>(3,5,13,14,20)</sub> | (231,200) |
| 17456<sub>(3,5,14,15,20)</sub> | (132,210) |
| 17511<sub>(3,6,7,8,12)</sub> | (213,110) |
| 17545<sub>(3,6,7,11,13)</sub> | (231,110) |
| 17562<sub>(3,6,7,12,21)</sub> | (213,110) |
| 17564<sub>(3,6,7,13,15)</sub> | (231,110) |
| 17569<sub>(3,6,7,13,20)</sub> | (231,110) |
| 17640<sub>(3,6,8,12,21)</sub> | (213,110) |
| 17762<sub>(3,6,10,13,14)</sub> | (132,110) |
| 17768<sub>(3,6,10,13,20)</sub> | (132,110) |
| 17783<sub>(3,6,10,16,17)</sub> | (312,110) |
| 17788<sub>(3,6,10,17,18)</sub> | (312,110) |
| 17808<sub>(3,6,11,13,15)</sub> | (231,110) |
| 17813<sub>(3,6,11,13,20)</sub> | (231,110) |
| 17828<sub>(3,6,11,16,17)</sub> | (321,110) |
| 17834<sub>(3,6,11,17,19)</sub> | (321,110) |
| 17884<sub>(3,6,13,14,20)</sub> | (132,110) |
| 17890<sub>(3,6,13,15,20)</sub> | (231,110) |
| 17943<sub>(3,6,16,17,18)</sub> | (312,110) |
| 17944<sub>(3,6,16,17,19)</sub> | (321,110) |
| 18004<sub>(3,7,8,12,21)</sub> | (213,110) |
| 18054<sub>(3,7,9,11,14)</sub> | (132,200) |
| 18079<sub>(3,7,9,14,15)</sub> | (132,200) |
| 18084<sub>(3,7,9,14,20)</sub> | (132,200) |
| 18094<sub>(3,7,9,16,19)</sub> | (312,200) |
| 18098<sub>(3,7,9,17,19)</sub> | (312,200) |
| 18108<sub>(3,7,10,11,13)</sub> | (231,100) |
| 18127<sub>(3,7,10,13,15)</sub> | (231,100) |
| 18132<sub>(3,7,10,13,20)</sub> | (231,100) |
| 18149<sub>(3,7,10,16,19)</sub> | (321,100) |
| 18156<sub>(3,7,10,18,19)</sub> | (321,100) |
| 18308<sub>(3,7,16,17,19)</sub> | (312,200) |
| 18311<sub>(3,7,16,18,19)</sub> | (321,100) |
| 18327<sub>(3,8,9,10,11)</sub> | (123,200) |
| 18328<sub>(3,8,9,10,12)</sub> | (123,200) |
| 18337<sub>(3,8,9,10,21)</sub> | (123,200) |
| 18338<sub>(3,8,9,11,12)</sub> | (123,200) |
| 18347<sub>(3,8,9,11,21)</sub> | (123,200) |
| 18356<sub>(3,8,9,12,21)</sub> | (123,200) |
| 18393<sub>(3,8,10,11,12)</sub> | (123,200) |
| 18402<sub>(3,8,10,11,21)</sub> | (123,200) |
| 18411<sub>(3,8,10,12,21)</sub> | (123,200) |
| 18456<sub>(3,8,11,12,21)</sub> | (123,200) |
| 18655<sub>(3,9,10,16,19)</sub> | (321,200) |
| 18662<sub>(3,9,10,18,19)</sub> | (321,200) |
| 18685<sub>(3,9,11,14,15)</sub> | (132,200) |
| 18690<sub>(3,9,11,14,20)</sub> | (132,200) |
| 18754<sub>(3,9,13,14,20)</sub> | (231,200) |
| 18781<sub>(3,9,14,15,20)</sub> | (132,200) |
| 18814<sub>(3,9,16,17,19)</sub> | (312,200) |
| 18817<sub>(3,9,16,18,19)</sub> | (321,200) |
| 18843<sub>(3,10,11,13,15)</sub> | (231,100) |
| 18848<sub>(3,10,11,13,20)</sub> | (231,100) |
| 18863<sub>(3,10,11,16,17)</sub> | (312,210) |
| 18868<sub>(3,10,11,17,18)</sub> | (312,210) |
| 18919<sub>(3,10,13,14,20)</sub> | (132,110) |
| 18925<sub>(3,10,13,15,20)</sub> | (231,100) |
| 19098<sub>(3,11,16,17,18)</sub> | (312,210) |
| 19099<sub>(3,11,16,17,19)</sub> | (321,110) |
| 19329<sub>(4,5,6,7,9)</sub> | (123,020) |
| 19330<sub>(4,5,6,7,10)</sub> | (123,100) |
| 19331<sub>(4,5,6,7,11)</sub> | (123,210) |
| 19342<sub>(4,5,6,8,9)</sub> | (123,020) |
| 19343<sub>(4,5,6,8,10)</sub> | (123,100) |
| 19344<sub>(4,5,6,8,11)</sub> | (123,210) |
| 19366<sub>(4,5,6,9,21)</sub> | (123,020) |
| 19377<sub>(4,5,6,10,21)</sub> | (123,100) |
| 19387<sub>(4,5,6,11,21)</sub> | (123,210) |
| 19433<sub>(4,5,7,8,9)</sub> | (123,020) |
| 19434<sub>(4,5,7,8,10)</sub> | (123,100) |
| 19435<sub>(4,5,7,8,11)</sub> | (123,210) |
| 19457<sub>(4,5,7,9,21)</sub> | (123,020) |
| 19468<sub>(4,5,7,10,21)</sub> | (123,100) |
| 19478<sub>(4,5,7,11,21)</sub> | (123,210) |
| 19535<sub>(4,5,8,9,21)</sub> | (123,020) |
| 19546<sub>(4,5,8,10,21)</sub> | (123,100) |
| 19556<sub>(4,5,8,11,21)</sub> | (123,210) |
| 19602<sub>(4,5,9,10,11)</sub> | (213,210) |
| 19603<sub>(4,5,9,10,12)</sub> | (213,210) |
| 19612<sub>(4,5,9,10,21)</sub> | (213,210) |
| 19613<sub>(4,5,9,11,12)</sub> | (213,210) |
| 19622<sub>(4,5,9,11,21)</sub> | (213,210) |
| 19631<sub>(4,5,9,12,21)</sub> | (213,210) |
| 19668<sub>(4,5,10,11,12)</sub> | (213,210) |
| 19677<sub>(4,5,10,11,21)</sub> | (213,210) |
| 19686<sub>(4,5,10,12,21)</sub> | (213,210) |
| 19731<sub>(4,5,11,12,21)</sub> | (213,210) |
| 19888<sub>(4,6,7,8,9)</sub> | (123,020) |
| 19889<sub>(4,6,7,8,10)</sub> | (123,100) |
| 19890<sub>(4,6,7,8,11)</sub> | (123,210) |
| 19912<sub>(4,6,7,9,21)</sub> | (123,020) |
| 19923<sub>(4,6,7,10,21)</sub> | (123,100) |
| 19933<sub>(4,6,7,11,21)</sub> | (123,210) |
| 19990<sub>(4,6,8,9,21)</sub> | (123,020) |
| 20001<sub>(4,6,8,10,21)</sub> | (123,100) |
| 20011<sub>(4,6,8,11,21)</sub> | (123,210) |
| 20057<sub>(4,6,9,10,11)</sub> | (213,020) |
| 20058<sub>(4,6,9,10,12)</sub> | (213,020) |
| 20067<sub>(4,6,9,10,21)</sub> | (213,020) |
| 20068<sub>(4,6,9,11,12)</sub> | (213,020) |
| 20077<sub>(4,6,9,11,21)</sub> | (213,020) |
| 20086<sub>(4,6,9,12,21)</sub> | (213,020) |
| 20123<sub>(4,6,10,11,12)</sub> | (213,020) |
| 20132<sub>(4,6,10,11,21)</sub> | (213,020) |
| 20141<sub>(4,6,10,12,21)</sub> | (213,020) |
| 20186<sub>(4,6,11,12,21)</sub> | (213,020) |
| 20354<sub>(4,7,8,9,21)</sub> | (123,020) |
| 20365<sub>(4,7,8,10,21)</sub> | (123,100) |
| 20375<sub>(4,7,8,11,21)</sub> | (123,210) |
| 20421<sub>(4,7,9,10,11)</sub> | (213,100) |
| 20422<sub>(4,7,9,10,12)</sub> | (213,100) |
| 20431<sub>(4,7,9,10,21)</sub> | (213,100) |
| 20432<sub>(4,7,9,11,12)</sub> | (213,100) |
| 20441<sub>(4,7,9,11,21)</sub> | (213,100) |
| 20450<sub>(4,7,9,12,21)</sub> | (213,100) |
| 20487<sub>(4,7,10,11,12)</sub> | (213,100) |
| 20496<sub>(4,7,10,11,21)</sub> | (213,100) |
| 20505<sub>(4,7,10,12,21)</sub> | (213,100) |
| 20550<sub>(4,7,11,12,21)</sub> | (213,100) |
| 21908<sub>(5,6,9,13,15)</sub> | (132,020) |
| 21926<sub>(5,6,9,15,20)</sub> | (132,020) |
| 21970<sub>(5,6,10,14,15)</sub> | (231,000) |
| 21981<sub>(5,6,10,15,20)</sub> | (231,000) |
| 21983<sub>(5,6,10,16,17)</sub> | (312,110) |
| 21988<sub>(5,6,10,17,18)</sub> | (312,110) |
| 22028<sub>(5,6,11,16,17)</sub> | (321,210) |
| 22034<sub>(5,6,11,17,19)</sub> | (321,210) |
| 22090<sub>(5,6,13,15,20)</sub> | (132,020) |
| 22111<sub>(5,6,14,15,20)</sub> | (231,000) |
| 22143<sub>(5,6,16,17,18)</sub> | (312,110) |
| 22144<sub>(5,6,16,17,19)</sub> | (321,210) |
| 22271<sub>(5,7,9,13,14)</sub> | (231,220) |
| 22284<sub>(5,7,9,14,20)</sub> | (231,220) |
| 22294<sub>(5,7,9,16,19)</sub> | (312,000) |
| 22298<sub>(5,7,9,17,19)</sub> | (312,000) |
| 22349<sub>(5,7,10,16,19)</sub> | (321,100) |
| 22356<sub>(5,7,10,18,19)</sub> | (321,100) |
| 22379<sub>(5,7,11,14,15)</sub> | (132,210) |
| 22384<sub>(5,7,11,14,20)</sub> | (132,210) |
| 22448<sub>(5,7,13,14,20)</sub> | (231,220) |
| 22475<sub>(5,7,14,15,20)</sub> | (132,210) |
| 22508<sub>(5,7,16,17,19)</sub> | (312,000) |
| 22511<sub>(5,7,16,18,19)</sub> | (321,100) |
| 22833<sub>(5,9,10,13,15)</sub> | (132,010) |
| 22851<sub>(5,9,10,15,20)</sub> | (132,010) |
| 22855<sub>(5,9,10,16,19)</sub> | (321,200) |
| 22862<sub>(5,9,10,18,19)</sub> | (321,200) |
| 22877<sub>(5,9,11,13,14)</sub> | (231,210) |
| 22890<sub>(5,9,11,14,20)</sub> | (231,210) |
| 23014<sub>(5,9,16,17,19)</sub> | (312,000) |
| 23017<sub>(5,9,16,18,19)</sub> | (321,200) |
| 23063<sub>(5,10,11,16,17)</sub> | (312,210) |
| 23068<sub>(5,10,11,17,18)</sub> | (312,210) |
| 23125<sub>(5,10,13,15,20)</sub> | (132,010) |
| 23146<sub>(5,10,14,15,20)</sub> | (231,000) |
| 23239<sub>(5,11,13,14,20)</sub> | (231,210) |
| 23266<sub>(5,11,14,15,20)</sub> | (132,210) |
| 23298<sub>(5,11,16,17,18)</sub> | (312,210) |
| 23299<sub>(5,11,16,17,19)</sub> | (321,210) |
| 23658<sub>(6,7,9,16,18)</sub> | (321,020) |
| 23662<sub>(6,7,9,17,18)</sub> | (321,020) |
| 23691<sub>(6,7,10,13,14)</sub> | (132,100) |
| 23697<sub>(6,7,10,13,20)</sub> | (132,100) |
| 23737<sub>(6,7,11,13,15)</sub> | (231,110) |
| 23742<sub>(6,7,11,13,20)</sub> | (231,110) |
| 23758<sub>(6,7,11,16,18)</sub> | (312,220) |
| 23766<sub>(6,7,11,18,19)</sub> | (312,220) |
| 23813<sub>(6,7,13,14,20)</sub> | (132,100) |
| 23819<sub>(6,7,13,15,20)</sub> | (231,110) |
| 23872<sub>(6,7,16,17,18)</sub> | (321,020) |
| 23876<sub>(6,7,16,18,19)</sub> | (312,220) |
| 24205<sub>(6,9,10,14,15)</sub> | (231,020) |
| 24216<sub>(6,9,10,15,20)</sub> | (231,020) |
| 24264<sub>(6,9,11,16,18)</sub> | (312,020) |
| 24272<sub>(6,9,11,18,19)</sub> | (312,020) |
| 24325<sub>(6,9,13,15,20)</sub> | (132,020) |
| 24346<sub>(6,9,14,15,20)</sub> | (231,020) |
| 24378<sub>(6,9,16,17,18)</sub> | (321,020) |
| 24382<sub>(6,9,16,18,19)</sub> | (312,020) |
| 24407<sub>(6,10,11,13,14)</sub> | (132,120) |
| 24413<sub>(6,10,11,13,20)</sub> | (132,120) |
| 24428<sub>(6,10,11,16,17)</sub> | (321,010) |
| 24434<sub>(6,10,11,17,19)</sub> | (321,010) |
| 24543<sub>(6,10,16,17,18)</sub> | (312,110) |
| 24544<sub>(6,10,16,17,19)</sub> | (321,010) |
| 24604<sub>(6,11,13,14,20)</sub> | (132,120) |
| 24610<sub>(6,11,13,15,20)</sub> | (231,110) |
| 25221<sub>(7,9,10,16,19)</sub> | (312,100) |
| 25225<sub>(7,9,10,17,19)</sub> | (312,100) |
| 25251<sub>(7,9,11,14,15)</sub> | (132,200) |
| 25256<sub>(7,9,11,14,20)</sub> | (132,200) |
| 25265<sub>(7,9,11,16,18)</sub> | (321,120) |
| 25269<sub>(7,9,11,17,18)</sub> | (321,120) |
| 25320<sub>(7,9,13,14,20)</sub> | (231,220) |
| 25347<sub>(7,9,14,15,20)</sub> | (132,200) |
| 25409<sub>(7,10,11,13,15)</sub> | (231,100) |
| 25414<sub>(7,10,11,13,20)</sub> | (231,100) |
| 25485<sub>(7,10,13,14,20)</sub> | (132,100) |
| 25491<sub>(7,10,13,15,20)</sub> | (231,100) |
| 25545<sub>(7,10,16,17,19)</sub> | (312,100) |
| 25548<sub>(7,10,16,18,19)</sub> | (321,100) |
| 25664<sub>(7,11,16,17,18)</sub> | (321,120) |
| 25668<sub>(7,11,16,18,19)</sub> | (312,220) |
| 26701<sub>(9,10,13,15,20)</sub> | (132,010) |
| 26722<sub>(9,10,14,15,20)</sub> | (231,020) |
| 26755<sub>(9,10,16,17,19)</sub> | (312,100) |
| 26758<sub>(9,10,16,18,19)</sub> | (321,200) |
| 26815<sub>(9,11,13,14,20)</sub> | (231,210) |
| 26842<sub>(9,11,14,15,20)</sub> | (132,200) |
| 26874<sub>(9,11,16,17,18)</sub> | (321,120) |
| 26878<sub>(9,11,16,18,19)</sub> | (312,020) |
| 27145<sub>(10,11,13,14,20)</sub> | (132,120) |
| 27151<sub>(10,11,13,15,20)</sub> | (231,100) |
| 27204<sub>(10,11,16,17,18)</sub> | (312,210) |
| 27205<sub>(10,11,16,17,19)</sub> | (321,010) |
| 27902<sub>(1,2,3,4,5,12)</sub> | (123,000) |
| 27917<sub>(1,2,3,4,6,12)</sub> | (123,110) |
| 27931<sub>(1,2,3,4,7,12)</sub> | (123,220) |
| 27941<sub>(1,2,3,4,8,9)</sub> | (213,200) |
| 27942<sub>(1,2,3,4,8,10)</sub> | (213,010) |
| 27943<sub>(1,2,3,4,8,11)</sub> | (213,120) |
| 28115<sub>(1,2,3,5,12,21)</sub> | (123,000) |
| 28220<sub>(1,2,3,6,12,21)</sub> | (123,110) |
| 28311<sub>(1,2,3,7,12,21)</sub> | (123,220) |
| 28359<sub>(1,2,3,8,9,21)</sub> | (213,200) |
| 28370<sub>(1,2,3,8,10,21)</sub> | (213,010) |
| 28380<sub>(1,2,3,8,11,21)</sub> | (213,120) |
| 28795<sub>(1,2,4,5,12,21)</sub> | (123,000) |
| 28900<sub>(1,2,4,6,12,21)</sub> | (123,110) |
| 28991<sub>(1,2,4,7,12,21)</sub> | (123,220) |
| 29039<sub>(1,2,4,8,9,21)</sub> | (213,200) |
| 29050<sub>(1,2,4,8,10,21)</sub> | (213,010) |
| 29060<sub>(1,2,4,8,11,21)</sub> | (213,120) |
| 29697<sub>(1,2,5,9,13,15)</sub> | (132,000) |
| 29715<sub>(1,2,5,9,15,20)</sub> | (132,000) |
| 29879<sub>(1,2,5,13,15,20)</sub> | (132,000) |
| 30214<sub>(1,2,6,10,14,15)</sub> | (231,010) |
| 30225<sub>(1,2,6,10,15,20)</sub> | (231,010) |
| 30273<sub>(1,2,6,11,16,18)</sub> | (312,120) |
| 30281<sub>(1,2,6,11,18,19)</sub> | (312,120) |
| 30355<sub>(1,2,6,14,15,20)</sub> | (231,010) |
| 30391<sub>(1,2,6,16,18,19)</sub> | (312,120) |
| 30537<sub>(1,2,7,9,16,18)</sub> | (321,220) |
| 30541<sub>(1,2,7,9,17,18)</sub> | (321,220) |
| 30751<sub>(1,2,7,16,17,18)</sub> | (321,220) |
| 31204<sub>(1,2,9,13,15,20)</sub> | (132,000) |
| 31257<sub>(1,2,9,16,17,18)</sub> | (321,220) |
| 31390<sub>(1,2,10,14,15,20)</sub> | (231,010) |
| 31546<sub>(1,2,11,16,18,19)</sub> | (312,120) |
| 31855<sub>(1,3,4,5,12,21)</sub> | (123,000) |
| 31960<sub>(1,3,4,6,12,21)</sub> | (123,110) |
| 32051<sub>(1,3,4,7,12,21)</sub> | (123,220) |
| 32099<sub>(1,3,4,8,9,21)</sub> | (213,200) |
| 32110<sub>(1,3,4,8,10,21)</sub> | (213,010) |
| 32120<sub>(1,3,4,8,11,21)</sub> | (213,120) |
| 32756<sub>(1,3,5,9,13,14)</sub> | (231,200) |
| 32769<sub>(1,3,5,9,14,20)</sub> | (231,200) |
| 32832<sub>(1,3,5,10,16,17)</sub> | (312,010) |
| 32837<sub>(1,3,5,10,17,18)</sub> | (312,010) |
| 32933<sub>(1,3,5,13,14,20)</sub> | (231,200) |
| 32992<sub>(1,3,5,16,17,18)</sub> | (312,010) |
| 33332<sub>(1,3,6,11,16,17)</sub> | (321,110) |
| 33338<sub>(1,3,6,11,17,19)</sub> | (321,110) |
| 33448<sub>(1,3,6,16,17,19)</sub> | (321,110) |
| 33683<sub>(1,3,7,11,14,15)</sub> | (132,220) |
| 33688<sub>(1,3,7,11,14,20)</sub> | (132,220) |
| 33779<sub>(1,3,7,14,15,20)</sub> | (132,220) |
| 34258<sub>(1,3,9,13,14,20)</sub> | (231,200) |
| 34482<sub>(1,3,10,16,17,18)</sub> | (312,010) |
| 34570<sub>(1,3,11,14,15,20)</sub> | (132,220) |
| 34603<sub>(1,3,11,16,17,19)</sub> | (321,110) |
| 37215<sub>(1,5,6,7,8,12)</sub> | (213,220) |
| 37266<sub>(1,5,6,7,12,21)</sub> | (213,220) |
| 37344<sub>(1,5,6,8,12,21)</sub> | (213,220) |
| 37412<sub>(1,5,6,9,13,15)</sub> | (132,020) |
| 37430<sub>(1,5,6,9,15,20)</sub> | (132,020) |
| 37532<sub>(1,5,6,11,16,17)</sub> | (321,210) |
| 37538<sub>(1,5,6,11,17,19)</sub> | (321,210) |
| 37594<sub>(1,5,6,13,15,20)</sub> | (132,020) |
| 37648<sub>(1,5,6,16,17,19)</sub> | (321,210) |
| 37708<sub>(1,5,7,8,12,21)</sub> | (213,220) |
| 37775<sub>(1,5,7,9,13,14)</sub> | (231,220) |
| 37788<sub>(1,5,7,9,14,20)</sub> | (231,220) |
| 37952<sub>(1,5,7,13,14,20)</sub> | (231,220) |
| 38337<sub>(1,5,9,10,13,15)</sub> | (132,010) |
| 38355<sub>(1,5,9,10,15,20)</sub> | (132,010) |
| 38381<sub>(1,5,9,11,13,14)</sub> | (231,210) |
| 38394<sub>(1,5,9,11,14,20)</sub> | (231,210) |
| 38629<sub>(1,5,10,13,15,20)</sub> | (132,010) |
| 38682<sub>(1,5,10,16,17,18)</sub> | (312,010) |
| 38743<sub>(1,5,11,13,14,20)</sub> | (231,210) |
| 38803<sub>(1,5,11,16,17,19)</sub> | (321,210) |
| 39073<sub>(1,6,7,8,12,21)</sub> | (213,220) |
| 39262<sub>(1,6,7,11,16,18)</sub> | (312,220) |
| 39270<sub>(1,6,7,11,18,19)</sub> | (312,220) |
| 39380<sub>(1,6,7,16,18,19)</sub> | (312,220) |
| 39768<sub>(1,6,9,11,16,18)</sub> | (312,020) |
| 39776<sub>(1,6,9,11,18,19)</sub> | (312,020) |
| 39829<sub>(1,6,9,13,15,20)</sub> | (132,020) |
| 39886<sub>(1,6,9,16,18,19)</sub> | (312,020) |
| 39932<sub>(1,6,10,11,16,17)</sub> | (321,010) |
| 39938<sub>(1,6,10,11,17,19)</sub> | (321,010) |
| 40015<sub>(1,6,10,14,15,20)</sub> | (231,010) |
| 40048<sub>(1,6,10,16,17,19)</sub> | (321,010) |
| 40824<sub>(1,7,9,13,14,20)</sub> | (231,220) |
| 40883<sub>(1,7,9,16,17,18)</sub> | (321,220) |
| 41136<sub>(1,7,11,14,15,20)</sub> | (132,220) |
| 41172<sub>(1,7,11,16,18,19)</sub> | (312,220) |
| 41398<sub>(1,8,9,10,11,12)</sub> | (123,010) |
| 41407<sub>(1,8,9,10,11,21)</sub> | (123,010) |
| 41416<sub>(1,8,9,10,12,21)</sub> | (123,010) |
| 41461<sub>(1,8,9,11,12,21)</sub> | (123,010) |
| 41626<sub>(1,8,10,11,12,21)</sub> | (123,010) |
| 42205<sub>(1,9,10,13,15,20)</sub> | (132,010) |
| 42319<sub>(1,9,11,13,14,20)</sub> | (231,210) |
| 42382<sub>(1,9,11,16,18,19)</sub> | (312,020) |
| 42709<sub>(1,10,11,16,17,19)</sub> | (321,010) |
| 43483<sub>(2,3,4,5,12,21)</sub> | (123,000) |
| 43588<sub>(2,3,4,6,12,21)</sub> | (123,110) |
| 43679<sub>(2,3,4,7,12,21)</sub> | (123,220) |
| 43727<sub>(2,3,4,8,9,21)</sub> | (213,200) |
| 43738<sub>(2,3,4,8,10,21)</sub> | (213,010) |
| 43748<sub>(2,3,4,8,11,21)</sub> | (213,120) |
| 44462<sub>(2,3,5,10,16,19)</sub> | (321,000) |
| 44469<sub>(2,3,5,10,18,19)</sub> | (321,000) |
| 44624<sub>(2,3,5,16,18,19)</sub> | (321,000) |
| 44894<sub>(2,3,6,10,13,14)</sub> | (132,110) |
| 44900<sub>(2,3,6,10,13,20)</sub> | (132,110) |
| 45016<sub>(2,3,6,13,14,20)</sub> | (132,110) |
| 45226<sub>(2,3,7,9,16,19)</sub> | (312,200) |
| 45230<sub>(2,3,7,9,17,19)</sub> | (312,200) |
| 45304<sub>(2,3,7,11,13,15)</sub> | (231,120) |
| 45309<sub>(2,3,7,11,13,20)</sub> | (231,120) |
| 45386<sub>(2,3,7,13,15,20)</sub> | (231,120) |
| 45440<sub>(2,3,7,16,17,19)</sub> | (312,200) |
| 45946<sub>(2,3,9,16,17,19)</sub> | (312,200) |
| 46051<sub>(2,3,10,13,14,20)</sub> | (132,110) |
| 46114<sub>(2,3,10,16,18,19)</sub> | (321,000) |
| 46177<sub>(2,3,11,13,15,20)</sub> | (231,120) |
| 48843<sub>(2,5,6,7,8,12)</sub> | (213,000) |
| 48894<sub>(2,5,6,7,12,21)</sub> | (213,000) |
| 48972<sub>(2,5,6,8,12,21)</sub> | (213,000) |
| 49102<sub>(2,5,6,10,14,15)</sub> | (231,000) |
| 49113<sub>(2,5,6,10,15,20)</sub> | (231,000) |
| 49243<sub>(2,5,6,14,15,20)</sub> | (231,000) |
| 49336<sub>(2,5,7,8,12,21)</sub> | (213,000) |
| 49426<sub>(2,5,7,9,16,19)</sub> | (312,000) |
| 49430<sub>(2,5,7,9,17,19)</sub> | (312,000) |
| 49640<sub>(2,5,7,16,17,19)</sub> | (312,000) |
| 50092<sub>(2,5,9,13,15,20)</sub> | (132,000) |
| 50146<sub>(2,5,9,16,17,19)</sub> | (312,000) |
| 50278<sub>(2,5,10,14,15,20)</sub> | (231,000) |
| 50314<sub>(2,5,10,16,18,19)</sub> | (321,000) |
| 50701<sub>(2,6,7,8,12,21)</sub> | (213,000) |
| 50790<sub>(2,6,7,9,16,18)</sub> | (321,020) |
| 50794<sub>(2,6,7,9,17,18)</sub> | (321,020) |
| 50823<sub>(2,6,7,10,13,14)</sub> | (132,100) |
| 50829<sub>(2,6,7,10,13,20)</sub> | (132,100) |
| 50945<sub>(2,6,7,13,14,20)</sub> | (132,100) |
| 51004<sub>(2,6,7,16,17,18)</sub> | (321,020) |
| 51337<sub>(2,6,9,10,14,15)</sub> | (231,020) |
| 51348<sub>(2,6,9,10,15,20)</sub> | (231,020) |
| 51478<sub>(2,6,9,14,15,20)</sub> | (231,020) |
| 51510<sub>(2,6,9,16,17,18)</sub> | (321,020) |
| 51539<sub>(2,6,10,11,13,14)</sub> | (132,120) |
| 51545<sub>(2,6,10,11,13,20)</sub> | (132,120) |
| 51736<sub>(2,6,11,13,14,20)</sub> | (132,120) |
| 51799<sub>(2,6,11,16,18,19)</sub> | (312,120) |
| 52353<sub>(2,7,9,10,16,19)</sub> | (312,100) |
| 52357<sub>(2,7,9,10,17,19)</sub> | (312,100) |
| 52397<sub>(2,7,9,11,16,18)</sub> | (321,120) |
| 52401<sub>(2,7,9,11,17,18)</sub> | (321,120) |
| 52617<sub>(2,7,10,13,14,20)</sub> | (132,100) |
| 52677<sub>(2,7,10,16,17,19)</sub> | (312,100) |
| 52743<sub>(2,7,11,13,15,20)</sub> | (231,120) |
| 52796<sub>(2,7,11,16,17,18)</sub> | (321,120) |
| 53026<sub>(2,8,9,10,11,12)</sub> | (123,120) |
| 53035<sub>(2,8,9,10,11,21)</sub> | (123,120) |
| 53044<sub>(2,8,9,10,12,21)</sub> | (123,120) |
| 53089<sub>(2,8,9,11,12,21)</sub> | (123,120) |
| 53254<sub>(2,8,10,11,12,21)</sub> | (123,120) |
| 53854<sub>(2,9,10,14,15,20)</sub> | (231,020) |
| 53887<sub>(2,9,10,16,17,19)</sub> | (312,100) |
| 54006<sub>(2,9,11,16,17,18)</sub> | (321,120) |
| 54277<sub>(2,10,11,13,14,20)</sub> | (132,120) |
| 57411<sub>(3,5,6,7,8,12)</sub> | (213,110) |
| 57462<sub>(3,5,6,7,12,21)</sub> | (213,110) |
| 57540<sub>(3,5,6,8,12,21)</sub> | (213,110) |
| 57683<sub>(3,5,6,10,16,17)</sub> | (312,110) |
| 57688<sub>(3,5,6,10,17,18)</sub> | (312,110) |
| 57843<sub>(3,5,6,16,17,18)</sub> | (312,110) |
| 57904<sub>(3,5,7,8,12,21)</sub> | (213,110) |
| 58049<sub>(3,5,7,10,16,19)</sub> | (321,100) |
| 58056<sub>(3,5,7,10,18,19)</sub> | (321,100) |
| 58079<sub>(3,5,7,11,14,15)</sub> | (132,210) |
| 58084<sub>(3,5,7,11,14,20)</sub> | (132,210) |
| 58175<sub>(3,5,7,14,15,20)</sub> | (132,210) |
| 58211<sub>(3,5,7,16,18,19)</sub> | (321,100) |
| 58555<sub>(3,5,9,10,16,19)</sub> | (321,200) |
| 58562<sub>(3,5,9,10,18,19)</sub> | (321,200) |
| 58654<sub>(3,5,9,13,14,20)</sub> | (231,200) |
| 58717<sub>(3,5,9,16,18,19)</sub> | (321,200) |
| 58763<sub>(3,5,10,11,16,17)</sub> | (312,210) |
| 58768<sub>(3,5,10,11,17,18)</sub> | (312,210) |
| 58966<sub>(3,5,11,14,15,20)</sub> | (132,210) |
| 58998<sub>(3,5,11,16,17,18)</sub> | (312,210) |
| 59269<sub>(3,6,7,8,12,21)</sub> | (213,110) |
| 59437<sub>(3,6,7,11,13,15)</sub> | (231,110) |
| 59442<sub>(3,6,7,11,13,20)</sub> | (231,110) |
| 59519<sub>(3,6,7,13,15,20)</sub> | (231,110) |
| 60184<sub>(3,6,10,13,14,20)</sub> | (132,110) |
| 60243<sub>(3,6,10,16,17,18)</sub> | (312,110) |
| 60310<sub>(3,6,11,13,15,20)</sub> | (231,110) |
| 60364<sub>(3,6,11,16,17,19)</sub> | (321,110) |
| 60951<sub>(3,7,9,11,14,15)</sub> | (132,200) |
| 60956<sub>(3,7,9,11,14,20)</sub> | (132,200) |
| 61047<sub>(3,7,9,14,15,20)</sub> | (132,200) |
| 61080<sub>(3,7,9,16,17,19)</sub> | (312,200) |
| 61109<sub>(3,7,10,11,13,15)</sub> | (231,100) |
| 61114<sub>(3,7,10,11,13,20)</sub> | (231,100) |
| 61191<sub>(3,7,10,13,15,20)</sub> | (231,100) |
| 61248<sub>(3,7,10,16,18,19)</sub> | (321,100) |
| 61594<sub>(3,8,9,10,11,12)</sub> | (123,200) |
| 61603<sub>(3,8,9,10,11,21)</sub> | (123,200) |
| 61612<sub>(3,8,9,10,12,21)</sub> | (123,200) |
| 61657<sub>(3,8,9,11,12,21)</sub> | (123,200) |
| 61822<sub>(3,8,10,11,12,21)</sub> | (123,200) |
| 62458<sub>(3,9,10,16,18,19)</sub> | (321,200) |
| 62542<sub>(3,9,11,14,15,20)</sub> | (132,200) |
| 62851<sub>(3,10,11,13,15,20)</sub> | (231,100) |
| 62904<sub>(3,10,11,16,17,18)</sub> | (312,210) |
| 63596<sub>(4,5,6,7,8,9)</sub> | (123,020) |
| 63597<sub>(4,5,6,7,8,10)</sub> | (123,100) |
| 63598<sub>(4,5,6,7,8,11)</sub> | (123,210) |
| 63620<sub>(4,5,6,7,9,21)</sub> | (123,020) |
| 63631<sub>(4,5,6,7,10,21)</sub> | (123,100) |
| 63641<sub>(4,5,6,7,11,21)</sub> | (123,210) |
| 63698<sub>(4,5,6,8,9,21)</sub> | (123,020) |
| 63709<sub>(4,5,6,8,10,21)</sub> | (123,100) |
| 63719<sub>(4,5,6,8,11,21)</sub> | (123,210) |
| 64062<sub>(4,5,7,8,9,21)</sub> | (123,020) |
| 64073<sub>(4,5,7,8,10,21)</sub> | (123,100) |
| 64083<sub>(4,5,7,8,11,21)</sub> | (123,210) |
| 64701<sub>(4,5,9,10,11,12)</sub> | (213,210) |
| 64710<sub>(4,5,9,10,11,21)</sub> | (213,210) |
| 64719<sub>(4,5,9,10,12,21)</sub> | (213,210) |
| 64764<sub>(4,5,9,11,12,21)</sub> | (213,210) |
| 64929<sub>(4,5,10,11,12,21)</sub> | (213,210) |
| 65427<sub>(4,6,7,8,9,21)</sub> | (123,020) |
| 65438<sub>(4,6,7,8,10,21)</sub> | (123,100) |
| 65448<sub>(4,6,7,8,11,21)</sub> | (123,210) |
| 66066<sub>(4,6,9,10,11,12)</sub> | (213,020) |
| 66075<sub>(4,6,9,10,11,21)</sub> | (213,020) |
| 66084<sub>(4,6,9,10,12,21)</sub> | (213,020) |
| 66129<sub>(4,6,9,11,12,21)</sub> | (213,020) |
| 66294<sub>(4,6,10,11,12,21)</sub> | (213,020) |
| 67067<sub>(4,7,9,10,11,12)</sub> | (213,100) |
| 67076<sub>(4,7,9,10,11,21)</sub> | (213,100) |
| 67085<sub>(4,7,9,10,12,21)</sub> | (213,100) |
| 67130<sub>(4,7,9,11,12,21)</sub> | (213,100) |
| 67295<sub>(4,7,10,11,12,21)</sub> | (213,100) |
| 70581<sub>(5,6,9,13,15,20)</sub> | (132,020) |
| 70767<sub>(5,6,10,14,15,20)</sub> | (231,000) |
| 70799<sub>(5,6,10,16,17,18)</sub> | (312,110) |
| 70920<sub>(5,6,11,16,17,19)</sub> | (321,210) |
| 71576<sub>(5,7,9,13,14,20)</sub> | (231,220) |
| 71636<sub>(5,7,9,16,17,19)</sub> | (312,000) |
| 71804<sub>(5,7,10,16,18,19)</sub> | (321,100) |
| 71888<sub>(5,7,11,14,15,20)</sub> | (132,210) |
| 72957<sub>(5,9,10,13,15,20)</sub> | (132,010) |
| 73014<sub>(5,9,10,16,18,19)</sub> | (321,200) |
| 73071<sub>(5,9,11,13,14,20)</sub> | (231,210) |
| 73460<sub>(5,10,11,16,17,18)</sub> | (312,210) |
| 74638<sub>(6,7,9,16,17,18)</sub> | (321,020) |
| 74744<sub>(6,7,10,13,14,20)</sub> | (132,100) |
| 74870<sub>(6,7,11,13,15,20)</sub> | (231,110) |
| 74927<sub>(6,7,11,16,18,19)</sub> | (312,220) |
| 75981<sub>(6,9,10,14,15,20)</sub> | (231,020) |
| 76137<sub>(6,9,11,16,18,19)</sub> | (312,020) |
| 76404<sub>(6,10,11,13,14,20)</sub> | (132,120) |
| 76464<sub>(6,10,11,16,17,19)</sub> | (321,010) |
| 78016<sub>(7,9,10,16,17,19)</sub> | (312,100) |
| 78103<sub>(7,9,11,14,15,20)</sub> | (132,200) |
| 78135<sub>(7,9,11,16,17,18)</sub> | (321,120) |
| 78412<sub>(7,10,11,13,15,20)</sub> | (231,100) |
| 82243<sub>(1,2,3,4,5,12,21)</sub> | (123,000) |
| 82348<sub>(1,2,3,4,6,12,21)</sub> | (123,110) |
| 82439<sub>(1,2,3,4,7,12,21)</sub> | (123,220) |
| 82487<sub>(1,2,3,4,8,9,21)</sub> | (213,200) |
| 82498<sub>(1,2,3,4,8,10,21)</sub> | (213,010) |
| 82508<sub>(1,2,3,4,8,11,21)</sub> | (213,120) |
| 88852<sub>(1,2,5,9,13,15,20)</sub> | (132,000) |
| 90403<sub>(1,2,6,10,14,15,20)</sub> | (231,010) |
| 90559<sub>(1,2,6,11,16,18,19)</sub> | (312,120) |
| 91271<sub>(1,2,7,9,16,17,18)</sub> | (321,220) |
| 97414<sub>(1,3,5,9,13,14,20)</sub> | (231,200) |
| 97638<sub>(1,3,5,10,16,17,18)</sub> | (312,010) |
| 99124<sub>(1,3,6,11,16,17,19)</sub> | (321,110) |
| 100092<sub>(1,3,7,11,14,15,20)</sub> | (132,220) |
| 108585<sub>(1,5,6,7,8,12,21)</sub> | (213,220) |
| 109341<sub>(1,5,6,9,13,15,20)</sub> | (132,020) |
| 109680<sub>(1,5,6,11,16,17,19)</sub> | (321,210) |
| 110336<sub>(1,5,7,9,13,14,20)</sub> | (231,220) |
| 111717<sub>(1,5,9,10,13,15,20)</sub> | (132,010) |
| 111831<sub>(1,5,9,11,13,14,20)</sub> | (231,210) |
| 113687<sub>(1,6,7,11,16,18,19)</sub> | (312,220) |
| 114897<sub>(1,6,9,11,16,18,19)</sub> | (312,020) |
| 115224<sub>(1,6,10,11,16,17,19)</sub> | (321,010) |
| 117925<sub>(1,8,9,10,11,12,21)</sub> | (123,010) |
| 124774<sub>(2,3,5,10,16,18,19)</sub> | (321,000) |
| 126076<sub>(2,3,6,10,13,14,20)</sub> | (132,110) |
| 126972<sub>(2,3,7,9,16,17,19)</sub> | (312,200) |
| 127203<sub>(2,3,7,11,13,15,20)</sub> | (231,120) |
| 135717<sub>(2,5,6,7,8,12,21)</sub> | (213,000) |
| 136659<sub>(2,5,6,10,14,15,20)</sub> | (231,000) |
| 137528<sub>(2,5,7,9,16,17,19)</sub> | (312,000) |
| 140530<sub>(2,6,7,9,16,17,18)</sub> | (321,020) |
| 140636<sub>(2,6,7,10,13,14,20)</sub> | (132,100) |
| 141873<sub>(2,6,9,10,14,15,20)</sub> | (231,020) |
| 142296<sub>(2,6,10,11,13,14,20)</sub> | (132,120) |
| 143908<sub>(2,7,9,10,16,17,19)</sub> | (312,100) |
| 144027<sub>(2,7,9,11,16,17,18)</sub> | (321,120) |
| 145057<sub>(2,8,9,10,11,12,21)</sub> | (123,120) |
| 154281<sub>(3,5,6,7,8,12,21)</sub> | (213,110) |
| 155255<sub>(3,5,6,10,16,17,18)</sub> | (312,110) |
| 156260<sub>(3,5,7,10,16,18,19)</sub> | (321,100) |
| 156344<sub>(3,5,7,11,14,15,20)</sub> | (132,210) |
| 157470<sub>(3,5,9,10,16,18,19)</sub> | (321,200) |
| 157916<sub>(3,5,10,11,16,17,18)</sub> | (312,210) |
| 159326<sub>(3,6,7,11,13,15,20)</sub> | (231,110) |
| 162559<sub>(3,7,9,11,14,15,20)</sub> | (132,200) |
| 162868<sub>(3,7,10,11,13,15,20)</sub> | (231,100) |
| 163621<sub>(3,8,9,10,11,12,21)</sub> | (123,200) |
| 166627<sub>(4,5,6,7,8,9,21)</sub> | (123,020) |
| 166638<sub>(4,5,6,7,8,10,21)</sub> | (123,100) |
| 166648<sub>(4,5,6,7,8,11,21)</sub> | (123,210) |
| 169705<sub>(4,5,9,10,11,12,21)</sub> | (213,210) |
| 172708<sub>(4,6,9,10,11,12,21)</sub> | (213,020) |
| 174710<sub>(4,7,9,10,11,12,21)</sub> | (213,100) |

</details>

### Group 51\*

**Representative** $1607_{(1,2,5,16)}$

The admissible coefficient vectors are

- $(\omega^2,\omega^2,-\omega),\quad (\omega^2,-\omega,\omega^2),\quad (\omega,-1,\omega)$,
- $(\omega,\omega,-1),\quad (1,1+\omega,1),\quad (1,1,1+\omega)$.

| Member | $\tau$ |
|:---|:---:|
| 1686<sub>(1,2,11,20)</sub> | (213,120) |
| 1789<sub>(1,3,7,16)</sub> | (123,220) |
| 1829<sub>(1,3,10,20)</sub> | (213,010) |
| 2096<sub>(1,5,11,21)</sub> | (231,210) |
| 2154<sub>(1,6,7,20)</sub> | (213,220) |
| 2191<sub>(1,6,10,21)</sub> | (231,010) |
| 2271<sub>(1,7,9,21)</sub> | (231,220) |
| 2421<sub>(1,9,10,16)</sub> | (123,010) |
| 2744<sub>(2,3,6,16)</sub> | (123,110) |
| 2787<sub>(2,3,9,20)</sub> | (213,200) |
| 3018<sub>(2,5,7,20)</sub> | (213,000) |
| 3055<sub>(2,5,10,21)</sub> | (231,000) |
| 3149<sub>(2,6,9,21)</sub> | (231,020) |
| 3261<sub>(2,7,11,21)</sub> | (231,120) |
| 3455<sub>(2,10,11,16)</sub> | (123,120) |
| 3820<sub>(3,5,6,20)</sub> | (213,110) |
| 3860<sub>(3,5,9,21)</sub> | (231,200) |
| 3986<sub>(3,6,11,21)</sub> | (231,110) |
| 4067<sub>(3,7,10,21)</sub> | (231,100) |
| 4216<sub>(3,9,11,16)</sub> | (123,200) |
| 5200<sub>(5,6,9,16)</sub> | (123,020) |
| 5312<sub>(5,7,11,16)</sub> | (123,210) |
| 5515<sub>(5,10,11,20)</sub> | (213,210) |
| 5757<sub>(6,7,10,16)</sub> | (123,100) |
| 5915<sub>(6,9,11,20)</sub> | (213,020) |
| 6269<sub>(7,9,10,20)</sub> | (213,100) |

### Group 52\*

**Representative** $1608_{(1,2,5,17)}$

The admissible coefficient vectors are

- $(-1+\omega,-1,-1),\quad (\omega^2,\omega^2,-\omega),\quad (\omega,\omega,-1)$,
- $(-1-2\omega,-\omega,-\omega),\quad (1,1,1+\omega),\quad (2+\omega,1+\omega,1+\omega)$.

<details>
<summary>Show 53 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 1609<sub>(1,2,5,18)</sub> | (132,000) |
| 1680<sub>(1,2,11,14)</sub> | (213,120) |
| 1681<sub>(1,2,11,15)</sub> | (312,120) |
| 1790<sub>(1,3,7,17)</sub> | (132,220) |
| 1792<sub>(1,3,7,19)</sub> | (123,220) |
| 1822<sub>(1,3,10,13)</sub> | (213,010) |
| 1823<sub>(1,3,10,14)</sub> | (312,010) |
| 1905<sub>(1,4,6,10)</sub> | (321,010) |
| 1918<sub>(1,4,7,9)</sub> | (231,220) |
| 2053<sub>(1,5,8,11)</sub> | (231,210) |
| 2087<sub>(1,5,11,12)</sub> | (321,210) |
| 2147<sub>(1,6,7,13)</sub> | (312,220) |
| 2149<sub>(1,6,7,15)</sub> | (213,220) |
| 2182<sub>(1,6,10,12)</sub> | (231,010) |
| 2247<sub>(1,7,8,9)</sub> | (321,220) |
| 2423<sub>(1,9,10,18)</sub> | (123,010) |
| 2424<sub>(1,9,10,19)</sub> | (132,010) |
| 2746<sub>(2,3,6,18)</sub> | (123,110) |
| 2747<sub>(2,3,6,19)</sub> | (132,110) |
| 2780<sub>(2,3,9,13)</sub> | (312,200) |
| 2782<sub>(2,3,9,15)</sub> | (213,200) |
| 2859<sub>(2,4,5,10)</sub> | (231,000) |
| 2889<sub>(2,4,7,11)</sub> | (321,120) |
| 3011<sub>(2,5,7,13)</sub> | (213,000) |
| 3012<sub>(2,5,7,14)</sub> | (312,000) |
| 3021<sub>(2,5,8,10)</sub> | (321,000) |
| 3125<sub>(2,6,8,9)</sub> | (231,020) |
| 3140<sub>(2,6,9,12)</sub> | (321,020) |
| 3252<sub>(2,7,11,12)</sub> | (231,120) |
| 3456<sub>(2,10,11,17)</sub> | (132,120) |
| 3458<sub>(2,10,11,19)</sub> | (123,120) |
| 3674<sub>(3,4,5,9)</sub> | (321,200) |
| 3691<sub>(3,4,6,11)</sub> | (231,110) |
| 3814<sub>(3,5,6,14)</sub> | (213,110) |
| 3815<sub>(3,5,6,15)</sub> | (312,110) |
| 3851<sub>(3,5,9,12)</sub> | (231,200) |
| 3943<sub>(3,6,8,11)</sub> | (321,110) |
| 4033<sub>(3,7,8,10)</sub> | (231,100) |
| 4058<sub>(3,7,10,12)</sub> | (321,100) |
| 4217<sub>(3,9,11,17)</sub> | (123,200) |
| 4218<sub>(3,9,11,18)</sub> | (132,200) |
| 5201<sub>(5,6,9,17)</sub> | (132,020) |
| 5203<sub>(5,6,9,19)</sub> | (123,020) |
| 5314<sub>(5,7,11,18)</sub> | (123,210) |
| 5315<sub>(5,7,11,19)</sub> | (132,210) |
| 5508<sub>(5,10,11,13)</sub> | (312,210) |
| 5510<sub>(5,10,11,15)</sub> | (213,210) |
| 5758<sub>(6,7,10,17)</sub> | (123,100) |
| 5759<sub>(6,7,10,18)</sub> | (132,100) |
| 5908<sub>(6,9,11,13)</sub> | (213,020) |
| 5909<sub>(6,9,11,14)</sub> | (312,020) |
| 6263<sub>(7,9,10,14)</sub> | (213,100) |
| 6264<sub>(7,9,10,15)</sub> | (312,100) |

</details>

### Group 53\*

**Representative** $1614_{(1,2,6,8)}$

```math
F(\{1,2,6,8\})=\{(-2/3-1/3\omega,2/3+1/3\omega,-1),\,(1/3+2/3\omega,-1/3-2/3\omega,1+\omega),\,(1/3-1/3\omega,-1/3+1/3\omega,-\omega)\}.
```

<details>
<summary>Show 107 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 1619<sub>(1,2,6,13)</sub> | (231,020) |
| 1623<sub>(1,2,6,17)</sub> | (312,220) |
| 1657<sub>(1,2,9,12)</sub> | (213,120) |
| 1659<sub>(1,2,9,14)</sub> | (132,010) |
| 1664<sub>(1,2,9,19)</sub> | (321,020) |
| 1752<sub>(1,3,5,8)</sub> | (123,220) |
| 1759<sub>(1,3,5,15)</sub> | (231,210) |
| 1763<sub>(1,3,5,19)</sub> | (312,110) |
| 1831<sub>(1,3,11,12)</sub> | (213,010) |
| 1832<sub>(1,3,11,13)</sub> | (132,200) |
| 1837<sub>(1,3,11,18)</sub> | (321,210) |
| 1886<sub>(1,4,5,6)</sub> | (213,110) |
| 1945<sub>(1,4,9,11)</sub> | (123,200) |
| 2029<sub>(1,5,6,14)</sub> | (132,000) |
| 2033<sub>(1,5,6,18)</sub> | (321,010) |
| 2430<sub>(1,9,11,15)</sub> | (231,220) |
| 2432<sub>(1,9,11,17)</sub> | (312,120) |
| 2750<sub>(2,3,7,8)</sub> | (123,110) |
| 2756<sub>(2,3,7,14)</sub> | (231,100) |
| 2760<sub>(2,3,7,18)</sub> | (312,000) |
| 2790<sub>(2,3,10,12)</sub> | (213,200) |
| 2793<sub>(2,3,10,15)</sub> | (132,120) |
| 2795<sub>(2,3,10,17)</sub> | (321,100) |
| 2871<sub>(2,4,6,7)</sub> | (213,220) |
| 2913<sub>(2,4,9,10)</sub> | (123,010) |
| 3118<sub>(2,6,7,15)</sub> | (132,110) |
| 3122<sub>(2,6,7,19)</sub> | (321,120) |
| 3387<sub>(2,9,10,13)</sub> | (231,000) |
| 3392<sub>(2,9,10,18)</sub> | (312,200) |
| 3672<sub>(3,4,5,7)</sub> | (213,000) |
| 3741<sub>(3,4,10,11)</sub> | (123,120) |
| 3827<sub>(3,5,7,13)</sub> | (132,220) |
| 3831<sub>(3,5,7,17)</sub> | (321,200) |
| 4269<sub>(3,10,11,14)</sub> | (231,110) |
| 4274<sub>(3,10,11,19)</sub> | (312,010) |
| 5207<sub>(5,6,10,12)</sub> | (123,020) |
| 5208<sub>(5,6,10,13)</sub> | (231,010) |
| 5214<sub>(5,6,10,19)</sub> | (312,210) |
| 5287<sub>(5,7,9,12)</sub> | (123,210) |
| 5290<sub>(5,7,9,15)</sub> | (231,200) |
| 5293<sub>(5,7,9,18)</sub> | (312,100) |
| 5363<sub>(5,8,9,10)</sub> | (213,100) |
| 5444<sub>(5,9,10,14)</sub> | (132,020) |
| 5447<sub>(5,9,10,17)</sub> | (321,000) |
| 5763<sub>(6,7,11,12)</sub> | (123,100) |
| 5765<sub>(6,7,11,14)</sub> | (231,120) |
| 5768<sub>(6,7,11,17)</sub> | (312,020) |
| 5830<sub>(6,8,10,11)</sub> | (213,210) |
| 5965<sub>(6,10,11,15)</sub> | (132,100) |
| 5968<sub>(6,10,11,18)</sub> | (321,110) |
| 6183<sub>(7,8,9,11)</sub> | (213,020) |
| 6272<sub>(7,9,11,13)</sub> | (132,210) |
| 6278<sub>(7,9,11,19)</sub> | (321,220) |
| 7973<sub>(1,2,6,8,12)</sub> | (123,000) |
| 8026<sub>(1,2,6,13,15)</sub> | (231,020) |
| 8051<sub>(1,2,6,17,18)</sub> | (312,220) |
| 8154<sub>(1,2,8,9,12)</sub> | (213,120) |
| 8268<sub>(1,2,9,14,15)</sub> | (132,010) |
| 8290<sub>(1,2,9,18,19)</sub> | (321,020) |
| 8684<sub>(1,3,5,8,12)</sub> | (123,220) |
| 8744<sub>(1,3,5,14,15)</sub> | (231,210) |
| 8763<sub>(1,3,5,17,19)</sub> | (312,110) |
| 8991<sub>(1,3,8,11,12)</sub> | (213,010) |
| 9176<sub>(1,3,11,13,14)</sub> | (132,200) |
| 9202<sub>(1,3,11,17,18)</sub> | (321,210) |
| 9337<sub>(1,4,5,6,12)</sub> | (213,110) |
| 9649<sub>(1,4,8,9,11)</sub> | (123,200) |
| 10089<sub>(1,5,6,14,15)</sub> | (132,000) |
| 10107<sub>(1,5,6,17,18)</sub> | (321,010) |
| 11749<sub>(1,9,11,14,15)</sub> | (231,220) |
| 11767<sub>(1,9,11,17,18)</sub> | (312,120) |
| 12756<sub>(2,3,7,8,12)</sub> | (123,110) |
| 12808<sub>(2,3,7,13,14)</sub> | (231,100) |
| 12838<sub>(2,3,7,18,19)</sub> | (312,000) |
| 12857<sub>(2,3,8,10,12)</sub> | (213,200) |
| 13008<sub>(2,3,10,13,15)</sub> | (132,120) |
| 13034<sub>(2,3,10,17,19)</sub> | (321,100) |
| 13332<sub>(2,4,6,7,12)</sub> | (213,220) |
| 13524<sub>(2,4,8,9,10)</sub> | (123,010) |
| 14504<sub>(2,6,7,13,15)</sub> | (132,110) |
| 14533<sub>(2,6,7,18,19)</sub> | (321,120) |
| 15573<sub>(2,9,10,13,15)</sub> | (231,000) |
| 15602<sub>(2,9,10,18,19)</sub> | (312,200) |
| 16287<sub>(3,4,5,7,12)</sub> | (213,000) |
| 16596<sub>(3,4,8,10,11)</sub> | (123,120) |
| 17108<sub>(3,5,7,13,14)</sub> | (132,220) |
| 17135<sub>(3,5,7,17,19)</sub> | (321,200) |
| 18842<sub>(3,10,11,13,14)</sub> | (231,110) |
| 18869<sub>(3,10,11,17,19)</sub> | (312,010) |
| 19368<sub>(4,5,6,10,12)</sub> | (123,020) |
| 19448<sub>(4,5,7,9,12)</sub> | (123,210) |
| 19524<sub>(4,5,8,9,10)</sub> | (213,100) |
| 19924<sub>(4,6,7,11,12)</sub> | (123,100) |
| 19991<sub>(4,6,8,10,11)</sub> | (213,210) |
| 20344<sub>(4,7,8,9,11)</sub> | (213,020) |
| 21963<sub>(5,6,10,13,15)</sub> | (231,010) |
| 21989<sub>(5,6,10,17,19)</sub> | (312,210) |
| 22279<sub>(5,7,9,14,15)</sub> | (231,200) |
| 22301<sub>(5,7,9,18,19)</sub> | (312,100) |
| 22840<sub>(5,9,10,14,15)</sub> | (132,020) |
| 22859<sub>(5,9,10,17,19)</sub> | (321,000) |
| 23736<sub>(6,7,11,13,14)</sub> | (231,120) |
| 23762<sub>(6,7,11,17,18)</sub> | (312,020) |
| 24408<sub>(6,10,11,13,15)</sub> | (132,100) |
| 24433<sub>(6,10,11,17,18)</sub> | (321,110) |
| 25243<sub>(7,9,11,13,14)</sub> | (132,210) |
| 25273<sub>(7,9,11,18,19)</sub> | (321,220) |

</details>

### Group 54\*

**Representative** $1618_{(1,2,6,12)}$

The admissible coefficient vectors are

- $(-2/3-1/3\omega,-1/3-2/3\omega,\omega),\quad (-2/3-1/3\omega,2/3+1/3\omega,-1),\quad (1/3+2/3\omega,-1/3+1/3\omega,1)$,
- $(1/3+2/3\omega,-1/3-2/3\omega,1+\omega),\quad (1/3-1/3\omega,-1/3+1/3\omega,-\omega),\quad (1/3-1/3\omega,2/3+1/3\omega,\omega^2)$.

<details>
<summary>Show 53 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 1621<sub>(1,2,6,15)</sub> | (231,020) |
| 1624<sub>(1,2,6,18)</sub> | (312,220) |
| 1642<sub>(1,2,8,9)</sub> | (213,120) |
| 1660<sub>(1,2,9,15)</sub> | (132,010) |
| 1663<sub>(1,2,9,18)</sub> | (321,020) |
| 1756<sub>(1,3,5,12)</sub> | (123,220) |
| 1758<sub>(1,3,5,14)</sub> | (231,210) |
| 1761<sub>(1,3,5,17)</sub> | (312,110) |
| 1797<sub>(1,3,8,11)</sub> | (213,010) |
| 1833<sub>(1,3,11,14)</sub> | (132,200) |
| 1836<sub>(1,3,11,17)</sub> | (321,210) |
| 2027<sub>(1,5,6,12)</sub> | (213,110) |
| 2030<sub>(1,5,6,15)</sub> | (132,000) |
| 2032<sub>(1,5,6,17)</sub> | (321,010) |
| 2339<sub>(1,8,9,11)</sub> | (123,200) |
| 2429<sub>(1,9,11,14)</sub> | (231,220) |
| 2433<sub>(1,9,11,18)</sub> | (312,120) |
| 2754<sub>(2,3,7,12)</sub> | (123,110) |
| 2755<sub>(2,3,7,13)</sub> | (231,100) |
| 2761<sub>(2,3,7,19)</sub> | (312,000) |
| 2765<sub>(2,3,8,10)</sub> | (213,200) |
| 2791<sub>(2,3,10,13)</sub> | (132,120) |
| 2797<sub>(2,3,10,19)</sub> | (321,100) |
| 3115<sub>(2,6,7,12)</sub> | (213,220) |
| 3116<sub>(2,6,7,13)</sub> | (132,110) |
| 3121<sub>(2,6,7,18)</sub> | (321,120) |
| 3307<sub>(2,8,9,10)</sub> | (123,010) |
| 3389<sub>(2,9,10,15)</sub> | (231,000) |
| 3393<sub>(2,9,10,19)</sub> | (312,200) |
| 3826<sub>(3,5,7,12)</sub> | (213,000) |
| 3828<sub>(3,5,7,14)</sub> | (132,220) |
| 3833<sub>(3,5,7,19)</sub> | (321,200) |
| 4135<sub>(3,8,10,11)</sub> | (123,120) |
| 4268<sub>(3,10,11,13)</sub> | (231,110) |
| 4272<sub>(3,10,11,17)</sub> | (312,010) |
| 4490<sub>(4,5,6,10)</sub> | (123,020) |
| 4503<sub>(4,5,7,9)</sub> | (123,210) |
| 4529<sub>(4,5,9,10)</sub> | (213,100) |
| 4610<sub>(4,6,7,11)</sub> | (123,100) |
| 4646<sub>(4,6,10,11)</sub> | (213,210) |
| 4726<sub>(4,7,9,11)</sub> | (213,020) |
| 5210<sub>(5,6,10,15)</sub> | (231,010) |
| 5212<sub>(5,6,10,17)</sub> | (312,210) |
| 5289<sub>(5,7,9,14)</sub> | (231,200) |
| 5294<sub>(5,7,9,19)</sub> | (312,100) |
| 5445<sub>(5,9,10,15)</sub> | (132,020) |
| 5449<sub>(5,9,10,19)</sub> | (321,000) |
| 5764<sub>(6,7,11,13)</sub> | (231,120) |
| 5769<sub>(6,7,11,18)</sub> | (312,020) |
| 5963<sub>(6,10,11,13)</sub> | (132,100) |
| 5967<sub>(6,10,11,17)</sub> | (321,110) |
| 6273<sub>(7,9,11,14)</sub> | (132,210) |
| 6277<sub>(7,9,11,18)</sub> | (321,220) |

</details>

### Group 55\*

**Representative** $1628_{(1,2,7,8)}$

```math
F(\{1,2,7,8\})=\{(-2/3-1/3\omega,-4/3-2/3\omega,-\omega),\,(1/3+2/3\omega,2/3+4/3\omega,-1),\,(1/3-1/3\omega,2/3-2/3\omega,1+\omega)\}.
```

<details>
<summary>Show 53 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 1639<sub>(1,2,7,19)</sub> | (321,120) |
| 1668<sub>(1,2,10,12)</sub> | (213,120) |
| 1669<sub>(1,2,10,13)</sub> | (231,000) |
| 1767<sub>(1,3,6,8)</sub> | (123,220) |
| 1777<sub>(1,3,6,18)</sub> | (321,010) |
| 1810<sub>(1,3,9,12)</sub> | (213,010) |
| 1813<sub>(1,3,9,15)</sub> | (231,220) |
| 1887<sub>(1,4,5,7)</sub> | (213,000) |
| 1956<sub>(1,4,10,11)</sub> | (123,120) |
| 2044<sub>(1,5,7,15)</sub> | (231,210) |
| 2079<sub>(1,5,10,14)</sub> | (132,000) |
| 2084<sub>(1,5,10,19)</sub> | (312,210) |
| 2173<sub>(1,6,9,14)</sub> | (132,010) |
| 2176<sub>(1,6,9,17)</sub> | (312,220) |
| 2284<sub>(1,7,11,13)</sub> | (132,210) |
| 2288<sub>(1,7,11,17)</sub> | (312,120) |
| 2488<sub>(1,10,11,18)</sub> | (321,210) |
| 2721<sub>(2,3,5,8)</sub> | (123,110) |
| 2730<sub>(2,3,5,17)</sub> | (321,200) |
| 2800<sub>(2,3,11,12)</sub> | (213,200) |
| 2802<sub>(2,3,11,14)</sub> | (231,110) |
| 2855<sub>(2,4,5,6)</sub> | (213,110) |
| 2914<sub>(2,4,9,11)</sub> | (123,200) |
| 2997<sub>(2,5,6,13)</sub> | (231,020) |
| 3037<sub>(2,5,9,14)</sub> | (132,020) |
| 3041<sub>(2,5,9,18)</sub> | (312,200) |
| 3164<sub>(2,6,11,15)</sub> | (132,110) |
| 3166<sub>(2,6,11,17)</sub> | (312,020) |
| 3245<sub>(2,7,10,15)</sub> | (132,120) |
| 3248<sub>(2,7,10,18)</sub> | (312,000) |
| 3403<sub>(2,9,11,19)</sub> | (321,020) |
| 3687<sub>(3,4,6,7)</sub> | (213,220) |
| 3729<sub>(3,4,9,10)</sub> | (123,010) |
| 3873<sub>(3,5,11,13)</sub> | (132,200) |
| 3879<sub>(3,5,11,19)</sub> | (312,110) |
| 3933<sub>(3,6,7,14)</sub> | (231,100) |
| 3970<sub>(3,6,10,15)</sub> | (132,100) |
| 3974<sub>(3,6,10,19)</sub> | (312,010) |
| 4048<sub>(3,7,9,13)</sub> | (132,220) |
| 4053<sub>(3,7,9,18)</sub> | (312,100) |
| 4207<sub>(3,9,10,17)</sub> | (321,100) |
| 5217<sub>(5,6,11,12)</sub> | (123,020) |
| 5223<sub>(5,6,11,18)</sub> | (321,110) |
| 5298<sub>(5,7,10,12)</sub> | (123,210) |
| 5303<sub>(5,7,10,17)</sub> | (321,000) |
| 5364<sub>(5,8,9,11)</sub> | (213,020) |
| 5455<sub>(5,9,11,15)</sub> | (231,200) |
| 5742<sub>(6,7,9,12)</sub> | (123,100) |
| 5749<sub>(6,7,9,19)</sub> | (321,220) |
| 5818<sub>(6,8,9,10)</sub> | (213,100) |
| 5898<sub>(6,9,10,13)</sub> | (231,010) |
| 6194<sub>(7,8,10,11)</sub> | (213,210) |
| 6328<sub>(7,10,11,14)</sub> | (231,120) |

</details>

### Group 56\*

**Representative** $1630_{(1,2,7,10)}$

The admissible coefficient vectors are

- $(-1/3+1/3\omega,-1/3+1/3\omega,-1/3+1/3\omega),\quad (-1/3+1/3\omega,-1/3-2/3\omega,2/3+1/3\omega),\quad (-1/3-2/3\omega,-1/3-2/3\omega,-1/3-2/3\omega)$,
- $(-1/3-2/3\omega,2/3+1/3\omega,-1/3+1/3\omega),\quad (2/3+1/3\omega,-1/3+1/3\omega,-1/3-2/3\omega),\quad (2/3+1/3\omega,2/3+1/3\omega,2/3+1/3\omega)$.

| Member | $\tau$ |
|:---|:---:|
| 1768<sub>(1,3,6,9)</sub> | (123,220) |
| 2039<sub>(1,5,7,10)</sub> | (123,210) |
| 2272<sub>(1,7,10,11)</sub> | (123,120) |
| 2724<sub>(2,3,5,11)</sub> | (123,110) |
| 2995<sub>(2,5,6,11)</sub> | (123,020) |
| 3034<sub>(2,5,9,11)</sub> | (123,200) |
| 3928<sub>(3,6,7,9)</sub> | (123,100) |
| 3954<sub>(3,6,9,10)</sub> | (123,010) |

### Group 57\*

**Representative** $1633_{(1,2,7,13)}$

The admissible coefficient vectors are

- $(-1,-2-\omega,-\omega),\quad (\omega^2,\omega^2,-\omega),\quad (\omega,\omega,-1)$,
- $(-\omega,1-\omega,1+\omega),\quad (1+\omega,1+2\omega,-1),\quad (1,1,1+\omega)$.

<details>
<summary>Show 53 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 1635<sub>(1,2,7,15)</sub> | (321,120) |
| 1674<sub>(1,2,10,18)</sub> | (231,000) |
| 1675<sub>(1,2,10,19)</sub> | (213,120) |
| 1773<sub>(1,3,6,14)</sub> | (321,010) |
| 1774<sub>(1,3,6,15)</sub> | (123,220) |
| 1815<sub>(1,3,9,17)</sub> | (231,220) |
| 1816<sub>(1,3,9,18)</sub> | (213,010) |
| 1890<sub>(1,4,5,10)</sub> | (132,000) |
| 1920<sub>(1,4,7,11)</sub> | (312,120) |
| 2046<sub>(1,5,7,17)</sub> | (213,000) |
| 2048<sub>(1,5,7,19)</sub> | (231,210) |
| 2077<sub>(1,5,10,12)</sub> | (312,210) |
| 2156<sub>(1,6,8,9)</sub> | (312,220) |
| 2171<sub>(1,6,9,12)</sub> | (132,010) |
| 2249<sub>(1,7,8,11)</sub> | (132,210) |
| 2483<sub>(1,10,11,13)</sub> | (321,210) |
| 2484<sub>(1,10,11,14)</sub> | (123,120) |
| 2726<sub>(2,3,5,13)</sub> | (321,200) |
| 2727<sub>(2,3,5,14)</sub> | (123,110) |
| 2805<sub>(2,3,11,17)</sub> | (213,200) |
| 2807<sub>(2,3,11,19)</sub> | (231,110) |
| 2858<sub>(2,4,5,9)</sub> | (312,200) |
| 2875<sub>(2,4,6,11)</sub> | (132,110) |
| 3001<sub>(2,5,6,17)</sub> | (231,020) |
| 3002<sub>(2,5,6,18)</sub> | (213,110) |
| 3020<sub>(2,5,8,9)</sub> | (132,020) |
| 3161<sub>(2,6,11,12)</sub> | (312,020) |
| 3217<sub>(2,7,8,10)</sub> | (312,000) |
| 3242<sub>(2,7,10,12)</sub> | (132,120) |
| 3398<sub>(2,9,11,14)</sub> | (321,020) |
| 3399<sub>(2,9,11,15)</sub> | (123,200) |
| 3690<sub>(3,4,6,10)</sub> | (312,010) |
| 3703<sub>(3,4,7,9)</sub> | (132,220) |
| 3838<sub>(3,5,8,11)</sub> | (312,110) |
| 3872<sub>(3,5,11,12)</sub> | (132,200) |
| 3937<sub>(3,6,7,18)</sub> | (231,100) |
| 3938<sub>(3,6,7,19)</sub> | (213,220) |
| 3942<sub>(3,6,8,10)</sub> | (132,100) |
| 4047<sub>(3,7,9,12)</sub> | (312,100) |
| 4203<sub>(3,9,10,13)</sub> | (123,010) |
| 4205<sub>(3,9,10,15)</sub> | (321,100) |
| 5218<sub>(5,6,11,13)</sub> | (123,020) |
| 5220<sub>(5,6,11,15)</sub> | (321,110) |
| 5300<sub>(5,7,10,14)</sub> | (321,000) |
| 5301<sub>(5,7,10,15)</sub> | (123,210) |
| 5458<sub>(5,9,11,18)</sub> | (231,200) |
| 5459<sub>(5,9,11,19)</sub> | (213,020) |
| 5743<sub>(6,7,9,13)</sub> | (321,220) |
| 5744<sub>(6,7,9,14)</sub> | (123,100) |
| 5902<sub>(6,9,10,17)</sub> | (213,100) |
| 5904<sub>(6,9,10,19)</sub> | (231,010) |
| 6331<sub>(7,10,11,17)</sub> | (231,120) |
| 6332<sub>(7,10,11,18)</sub> | (213,210) |

</details>

### Group 58\*

**Representative** $1640_{(1,2,7,20)}$

The admissible coefficient vectors are

- $(-1,\omega^2,1),\quad (\omega^2,\omega^2,-\omega),\quad (\omega,\omega,-1)$,
- $(-\omega,1,\omega),\quad (1+\omega,\omega,\omega^2),\quad (1,1,1+\omega)$.

| Member | $\tau$ |
|:---|:---:|
| 1672<sub>(1,2,10,16)</sub> | (213,120) |
| 1779<sub>(1,3,6,20)</sub> | (123,220) |
| 1814<sub>(1,3,9,16)</sub> | (213,010) |
| 2045<sub>(1,5,7,16)</sub> | (213,000) |
| 2086<sub>(1,5,10,21)</sub> | (132,000) |
| 2180<sub>(1,6,9,21)</sub> | (132,010) |
| 2292<sub>(1,7,11,21)</sub> | (132,210) |
| 2490<sub>(1,10,11,20)</sub> | (123,120) |
| 2733<sub>(2,3,5,20)</sub> | (123,110) |
| 2804<sub>(2,3,11,16)</sub> | (213,200) |
| 3000<sub>(2,5,6,16)</sub> | (213,110) |
| 3044<sub>(2,5,9,21)</sub> | (132,020) |
| 3170<sub>(2,6,11,21)</sub> | (132,110) |
| 3251<sub>(2,7,10,21)</sub> | (132,120) |
| 3404<sub>(2,9,11,20)</sub> | (123,200) |
| 3881<sub>(3,5,11,21)</sub> | (132,200) |
| 3935<sub>(3,6,7,16)</sub> | (213,220) |
| 3976<sub>(3,6,10,21)</sub> | (132,100) |
| 4056<sub>(3,7,9,21)</sub> | (132,220) |
| 4210<sub>(3,9,10,20)</sub> | (123,010) |
| 5225<sub>(5,6,11,20)</sub> | (123,020) |
| 5306<sub>(5,7,10,20)</sub> | (123,210) |
| 5456<sub>(5,9,11,16)</sub> | (213,020) |
| 5750<sub>(6,7,9,20)</sub> | (123,100) |
| 5901<sub>(6,9,10,16)</sub> | (213,100) |
| 6330<sub>(7,10,11,16)</sub> | (213,210) |

### Group 59\*

**Representative** $1645_{(1,2,8,12)}$

The admissible coefficient vectors are

- $(-2/3-1/3\omega,2/3+1/3\omega,-1),\quad (-1/3+1/3\omega,1/3+2/3\omega,-1),\quad (-1/3-2/3\omega,-2/3-1/3\omega,-\omega)$,
- $(1/3+2/3\omega,-1/3-2/3\omega,1+\omega),\quad (1/3-1/3\omega,-1/3+1/3\omega,-\omega),\quad (2/3+1/3\omega,1/3-1/3\omega,1+\omega)$.

| Member | $\tau$ |
|:---|:---:|
| 1798<sub>(1,3,8,12)</sub> | (123,220) |
| 2114<sub>(1,5,14,15)</sub> | (132,000) |
| 2237<sub>(1,6,17,18)</sub> | (312,220) |
| 2454<sub>(1,9,14,15)</sub> | (132,010) |
| 2572<sub>(1,11,17,18)</sub> | (312,120) |
| 2767<sub>(2,3,8,12)</sub> | (123,110) |
| 3181<sub>(2,6,13,15)</sub> | (132,110) |
| 3301<sub>(2,7,18,19)</sub> | (312,000) |
| 3445<sub>(2,9,18,19)</sub> | (312,200) |
| 3471<sub>(2,10,13,15)</sub> | (132,120) |
| 3918<sub>(3,5,17,19)</sub> | (312,110) |
| 4087<sub>(3,7,13,14)</sub> | (132,220) |
| 4313<sub>(3,10,17,19)</sub> | (312,010) |
| 4331<sub>(3,11,13,14)</sub> | (132,200) |
| 4492<sub>(4,5,6,12)</sub> | (123,020) |
| 4506<sub>(4,5,7,12)</sub> | (123,210) |
| 4611<sub>(4,6,7,12)</sub> | (123,100) |
| 4803<sub>(4,8,9,10)</sub> | (123,010) |
| 4804<sub>(4,8,9,11)</sub> | (123,200) |
| 4815<sub>(4,8,10,11)</sub> | (123,120) |
| 5479<sub>(5,9,14,15)</sub> | (132,020) |
| 5553<sub>(5,10,17,19)</sub> | (312,210) |
| 5982<sub>(6,10,13,15)</sub> | (132,100) |
| 6052<sub>(6,11,17,18)</sub> | (312,020) |
| 6320<sub>(7,9,18,19)</sub> | (312,100) |
| 6390<sub>(7,11,13,14)</sub> | (132,210) |

### Group 60\*

**Representative** $1698_{(1,2,13,15)}$

The admissible coefficient vectors are

- $(-1,-2-\omega,-\omega),\quad (-2/3-1/3\omega,\omega^2,-1/3-2/3\omega),\quad (-1/3+1/3\omega,-1,1/3-1/3\omega)$,
- $(-1/3-2/3\omega,-\omega,1/3+2/3\omega),\quad (1/3+2/3\omega,\omega,-1/3+1/3\omega),\quad (-\omega,1-\omega,1+\omega)$,
- $(1/3-1/3\omega,1,2/3+1/3\omega),\quad (2/3+1/3\omega,1+\omega,-2/3-1/3\omega),\quad (1+\omega,1+2\omega,-1)$.

<details>
<summary>Show 53 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 1727<sub>(1,2,18,19)</sub> | (213,120) |
| 1858<sub>(1,3,14,15)</sub> | (123,220) |
| 1876<sub>(1,3,17,18)</sub> | (213,010) |
| 1892<sub>(1,4,5,12)</sub> | (132,000) |
| 1933<sub>(1,4,8,11)</sub> | (312,120) |
| 2133<sub>(1,5,17,19)</sub> | (231,210) |
| 2159<sub>(1,6,8,12)</sub> | (312,220) |
| 2219<sub>(1,6,14,15)</sub> | (321,010) |
| 2340<sub>(1,8,9,12)</sub> | (132,010) |
| 2472<sub>(1,9,17,18)</sub> | (231,220) |
| 2546<sub>(1,11,13,14)</sub> | (321,210) |
| 2819<sub>(2,3,13,14)</sub> | (123,110) |
| 2846<sub>(2,3,17,19)</sub> | (213,200) |
| 2876<sub>(2,4,6,12)</sub> | (132,110) |
| 2900<sub>(2,4,8,9)</sub> | (312,200) |
| 3206<sub>(2,6,17,18)</sub> | (231,020) |
| 3219<sub>(2,7,8,12)</sub> | (312,000) |
| 3272<sub>(2,7,13,15)</sub> | (321,120) |
| 3320<sub>(2,8,10,12)</sub> | (132,120) |
| 3423<sub>(2,9,14,15)</sub> | (321,020) |
| 3500<sub>(2,10,18,19)</sub> | (231,000) |
| 3706<sub>(3,4,7,12)</sub> | (132,220) |
| 3717<sub>(3,4,8,10)</sub> | (312,010) |
| 3839<sub>(3,5,8,12)</sub> | (312,110) |
| 3891<sub>(3,5,13,14)</sub> | (321,200) |
| 4117<sub>(3,7,18,19)</sub> | (231,100) |
| 4146<sub>(3,8,11,12)</sub> | (132,200) |
| 4287<sub>(3,10,13,15)</sub> | (321,100) |
| 4358<sub>(3,11,17,19)</sub> | (231,110) |
| 4516<sub>(4,5,8,9)</sub> | (132,020) |
| 4542<sub>(4,5,10,12)</sub> | (312,210) |
| 4622<sub>(4,6,8,10)</sub> | (132,100) |
| 4657<sub>(4,6,11,12)</sub> | (312,020) |
| 4714<sub>(4,7,8,11)</sub> | (132,210) |
| 4727<sub>(4,7,9,12)</sub> | (312,100) |
| 5237<sub>(5,6,13,15)</sub> | (123,020) |
| 5262<sub>(5,6,17,18)</sub> | (213,110) |
| 5335<sub>(5,7,14,15)</sub> | (123,210) |
| 5354<sub>(5,7,17,19)</sub> | (213,000) |
| 5501<sub>(5,9,18,19)</sub> | (231,200) |
| 5534<sub>(5,10,14,15)</sub> | (321,000) |
| 5782<sub>(6,7,13,14)</sub> | (123,100) |
| 5812<sub>(6,7,18,19)</sub> | (213,220) |
| 6008<sub>(6,10,17,19)</sub> | (231,010) |
| 6027<sub>(6,11,13,15)</sub> | (321,110) |
| 6290<sub>(7,9,13,14)</sub> | (321,220) |
| 6416<sub>(7,11,17,18)</sub> | (231,120) |
| 6852<sub>(9,10,13,15)</sub> | (123,010) |
| 6878<sub>(9,10,17,19)</sub> | (213,100) |
| 6904<sub>(9,11,14,15)</sub> | (123,200) |
| 6926<sub>(9,11,18,19)</sub> | (213,020) |
| 7061<sub>(10,11,13,14)</sub> | (123,120) |
| 7087<sub>(10,11,17,18)</sub> | (213,210) |

</details>

### Group 61\*

**Representative** $1699_{(1,2,13,16)}$

```math
F(\{1,2,13,16\})=\{(\omega^2,\omega^2,-\omega),\,(\omega,\omega,-1),\,(1,1,1+\omega)\}.
```

<details>
<summary>Show 5,885 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 1706<sub>(1,2,14,16)</sub> | (123,120) |
| 1725<sub>(1,2,17,20)</sub> | (123,000) |
| 1730<sub>(1,2,19,20)</sub> | (123,120) |
| 1852<sub>(1,3,13,16)</sub> | (123,010) |
| 1865<sub>(1,3,15,16)</sub> | (123,220) |
| 1881<sub>(1,3,18,20)</sub> | (123,010) |
| 1883<sub>(1,3,19,20)</sub> | (123,220) |
| 1896<sub>(1,4,5,16)</sub> | (132,000) |
| 1915<sub>(1,4,6,20)</sub> | (312,010) |
| 1950<sub>(1,4,9,16)</sub> | (132,220) |
| 1975<sub>(1,4,11,20)</sub> | (312,120) |
| 1999<sub>(1,4,14,20)</sub> | (312,010) |
| 2005<sub>(1,4,15,20)</sub> | (312,120) |
| 2007<sub>(1,4,16,17)</sub> | (132,220) |
| 2008<sub>(1,4,16,18)</sub> | (132,000) |
| 2058<sub>(1,5,8,16)</sub> | (132,210) |
| 2138<sub>(1,5,18,21)</sub> | (132,000) |
| 2140<sub>(1,5,19,21)</sub> | (132,210) |
| 2167<sub>(1,6,8,20)</sub> | (312,220) |
| 2218<sub>(1,6,13,21)</sub> | (312,220) |
| 2225<sub>(1,6,14,21)</sub> | (312,010) |
| 2387<sub>(1,8,13,21)</sub> | (312,220) |
| 2405<sub>(1,8,16,21)</sub> | (132,210) |
| 2414<sub>(1,8,19,21)</sub> | (132,210) |
| 2415<sub>(1,8,20,21)</sub> | (312,220) |
| 2440<sub>(1,9,12,16)</sub> | (132,010) |
| 2475<sub>(1,9,17,21)</sub> | (132,220) |
| 2480<sub>(1,9,19,21)</sub> | (132,010) |
| 2544<sub>(1,11,12,20)</sub> | (312,210) |
| 2553<sub>(1,11,13,21)</sub> | (312,210) |
| 2566<sub>(1,11,15,21)</sub> | (312,120) |
| 2589<sub>(1,12,13,21)</sub> | (312,210) |
| 2607<sub>(1,12,16,21)</sub> | (132,010) |
| 2616<sub>(1,12,19,21)</sub> | (132,010) |
| 2617<sub>(1,12,20,21)</sub> | (312,210) |
| 2631<sub>(1,13,16,17)</sub> | (123,000) |
| 2632<sub>(1,13,16,18)</sub> | (123,010) |
| 2655<sub>(1,14,16,20)</sub> | (123,120) |
| 2664<sub>(1,14,19,20)</sub> | (123,120) |
| 2666<sub>(1,14,20,21)</sub> | (312,010) |
| 2670<sub>(1,15,16,20)</sub> | (123,220) |
| 2679<sub>(1,15,19,20)</sub> | (123,220) |
| 2681<sub>(1,15,20,21)</sub> | (312,120) |
| 2684<sub>(1,16,17,20)</sub> | (123,000) |
| 2685<sub>(1,16,17,21)</sub> | (132,220) |
| 2687<sub>(1,16,18,20)</sub> | (123,010) |
| 2688<sub>(1,16,18,21)</sub> | (132,000) |
| 2828<sub>(2,3,14,16)</sub> | (123,110) |
| 2834<sub>(2,3,15,16)</sub> | (123,200) |
| 2847<sub>(2,3,17,20)</sub> | (123,200) |
| 2850<sub>(2,3,18,20)</sub> | (123,110) |
| 2880<sub>(2,4,6,16)</sub> | (132,110) |
| 2898<sub>(2,4,7,20)</sub> | (312,120) |
| 2923<sub>(2,4,9,20)</sub> | (312,200) |
| 2930<sub>(2,4,10,16)</sub> | (132,000) |
| 2961<sub>(2,4,13,20)</sub> | (312,200) |
| 2974<sub>(2,4,15,20)</sub> | (312,120) |
| 2977<sub>(2,4,16,18)</sub> | (132,000) |
| 2978<sub>(2,4,16,19)</sub> | (132,110) |
| 3132<sub>(2,6,8,16)</sub> | (132,020) |
| 3209<sub>(2,6,17,21)</sub> | (132,020) |
| 3214<sub>(2,6,19,21)</sub> | (132,110) |
| 3227<sub>(2,7,8,20)</sub> | (312,000) |
| 3285<sub>(2,7,14,21)</sub> | (312,000) |
| 3291<sub>(2,7,15,21)</sub> | (312,120) |
| 3363<sub>(2,8,14,21)</sub> | (312,000) |
| 3374<sub>(2,8,16,21)</sub> | (132,020) |
| 3378<sub>(2,8,17,21)</sub> | (132,020) |
| 3384<sub>(2,8,20,21)</sub> | (312,000) |
| 3413<sub>(2,9,12,20)</sub> | (312,020) |
| 3422<sub>(2,9,13,21)</sub> | (312,200) |
| 3429<sub>(2,9,14,21)</sub> | (312,020) |
| 3464<sub>(2,10,12,16)</sub> | (132,120) |
| 3499<sub>(2,10,17,21)</sub> | (132,120) |
| 3502<sub>(2,10,18,21)</sub> | (132,000) |
| 3565<sub>(2,12,14,21)</sub> | (312,020) |
| 3576<sub>(2,12,16,21)</sub> | (132,120) |
| 3580<sub>(2,12,17,21)</sub> | (132,120) |
| 3586<sub>(2,12,20,21)</sub> | (312,020) |
| 3603<sub>(2,13,16,20)</sub> | (123,000) |
| 3607<sub>(2,13,17,20)</sub> | (123,000) |
| 3614<sub>(2,13,20,21)</sub> | (312,200) |
| 3622<sub>(2,14,16,18)</sub> | (123,110) |
| 3623<sub>(2,14,16,19)</sub> | (123,120) |
| 3639<sub>(2,15,16,20)</sub> | (123,200) |
| 3643<sub>(2,15,17,20)</sub> | (123,200) |
| 3650<sub>(2,15,20,21)</sub> | (312,120) |
| 3656<sub>(2,16,18,20)</sub> | (123,110) |
| 3657<sub>(2,16,18,21)</sub> | (132,000) |
| 3658<sub>(2,16,19,20)</sub> | (123,120) |
| 3659<sub>(2,16,19,21)</sub> | (132,110) |
| 3685<sub>(3,4,5,20)</sub> | (312,200) |
| 3710<sub>(3,4,7,16)</sub> | (132,220) |
| 3750<sub>(3,4,10,20)</sub> | (312,010) |
| 3756<sub>(3,4,11,16)</sub> | (132,110) |
| 3777<sub>(3,4,13,20)</sub> | (312,200) |
| 3784<sub>(3,4,14,20)</sub> | (312,010) |
| 3792<sub>(3,4,16,17)</sub> | (132,220) |
| 3794<sub>(3,4,16,19)</sub> | (132,110) |
| 3847<sub>(3,5,8,20)</sub> | (312,110) |
| 3898<sub>(3,5,13,21)</sub> | (312,200) |
| 3911<sub>(3,5,15,21)</sub> | (312,110) |
| 4039<sub>(3,7,8,16)</sub> | (132,100) |
| 4116<sub>(3,7,17,21)</sub> | (132,220) |
| 4119<sub>(3,7,18,21)</sub> | (132,100) |
| 4185<sub>(3,8,15,21)</sub> | (312,110) |
| 4190<sub>(3,8,16,21)</sub> | (132,100) |
| 4197<sub>(3,8,18,21)</sub> | (132,100) |
| 4200<sub>(3,8,20,21)</sub> | (312,110) |
| 4284<sub>(3,10,12,20)</sub> | (312,100) |
| 4300<sub>(3,10,14,21)</sub> | (312,010) |
| 4306<sub>(3,10,15,21)</sub> | (312,100) |
| 4325<sub>(3,11,12,16)</sub> | (132,200) |
| 4363<sub>(3,11,18,21)</sub> | (132,200) |
| 4365<sub>(3,11,19,21)</sub> | (132,110) |
| 4387<sub>(3,12,15,21)</sub> | (312,100) |
| 4392<sub>(3,12,16,21)</sub> | (132,200) |
| 4399<sub>(3,12,18,21)</sub> | (132,200) |
| 4402<sub>(3,12,20,21)</sub> | (312,100) |
| 4419<sub>(3,13,16,20)</sub> | (123,010) |
| 4426<sub>(3,13,18,20)</sub> | (123,010) |
| 4430<sub>(3,13,20,21)</sub> | (312,200) |
| 4440<sub>(3,14,16,20)</sub> | (123,110) |
| 4447<sub>(3,14,18,20)</sub> | (123,110) |
| 4451<sub>(3,14,20,21)</sub> | (312,010) |
| 4452<sub>(3,15,16,17)</sub> | (123,200) |
| 4454<sub>(3,15,16,19)</sub> | (123,220) |
| 4469<sub>(3,16,17,20)</sub> | (123,200) |
| 4470<sub>(3,16,17,21)</sub> | (132,220) |
| 4474<sub>(3,16,19,20)</sub> | (123,220) |
| 4475<sub>(3,16,19,21)</sub> | (132,110) |
| 4578<sub>(4,5,13,21)</sub> | (312,200) |
| 4596<sub>(4,5,16,21)</sub> | (132,000) |
| 4603<sub>(4,5,18,21)</sub> | (132,000) |
| 4606<sub>(4,5,20,21)</sub> | (312,200) |
| 4690<sub>(4,6,14,21)</sub> | (312,010) |
| 4701<sub>(4,6,16,21)</sub> | (132,110) |
| 4710<sub>(4,6,19,21)</sub> | (132,110) |
| 4711<sub>(4,6,20,21)</sub> | (312,010) |
| 4787<sub>(4,7,15,21)</sub> | (312,120) |
| 4792<sub>(4,7,16,21)</sub> | (132,220) |
| 4796<sub>(4,7,17,21)</sub> | (132,220) |
| 4802<sub>(4,7,20,21)</sub> | (312,120) |
| 4918<sub>(4,9,13,21)</sub> | (312,200) |
| 4936<sub>(4,9,16,21)</sub> | (132,220) |
| 4940<sub>(4,9,17,21)</sub> | (132,220) |
| 4946<sub>(4,9,20,21)</sub> | (312,200) |
| 4980<sub>(4,10,14,21)</sub> | (312,010) |
| 4991<sub>(4,10,16,21)</sub> | (132,000) |
| 4998<sub>(4,10,18,21)</sub> | (132,000) |
| 5001<sub>(4,10,20,21)</sub> | (312,010) |
| 5031<sub>(4,11,15,21)</sub> | (312,120) |
| 5036<sub>(4,11,16,21)</sub> | (132,110) |
| 5045<sub>(4,11,19,21)</sub> | (132,110) |
| 5046<sub>(4,11,20,21)</sub> | (312,120) |
| 5238<sub>(5,6,13,16)</sub> | (123,020) |
| 5245<sub>(5,6,14,16)</sub> | (123,110) |
| 5267<sub>(5,6,18,20)</sub> | (123,110) |
| 5269<sub>(5,6,19,20)</sub> | (123,020) |
| 5329<sub>(5,7,13,16)</sub> | (123,000) |
| 5342<sub>(5,7,15,16)</sub> | (123,210) |
| 5355<sub>(5,7,17,20)</sub> | (123,000) |
| 5358<sub>(5,7,18,20)</sub> | (123,210) |
| 5369<sub>(5,8,9,16)</sub> | (132,020) |
| 5384<sub>(5,8,10,20)</sub> | (312,000) |
| 5418<sub>(5,8,14,20)</sub> | (312,000) |
| 5424<sub>(5,8,15,20)</sub> | (312,110) |
| 5426<sub>(5,8,16,17)</sub> | (132,020) |
| 5428<sub>(5,8,16,19)</sub> | (132,210) |
| 5465<sub>(5,9,12,16)</sub> | (132,200) |
| 5500<sub>(5,9,17,21)</sub> | (132,020) |
| 5503<sub>(5,9,18,21)</sub> | (132,200) |
| 5524<sub>(5,10,12,20)</sub> | (312,210) |
| 5533<sub>(5,10,13,21)</sub> | (312,210) |
| 5540<sub>(5,10,14,21)</sub> | (312,000) |
| 5614<sub>(5,12,13,21)</sub> | (312,210) |
| 5632<sub>(5,12,16,21)</sub> | (132,200) |
| 5639<sub>(5,12,18,21)</sub> | (132,200) |
| 5642<sub>(5,12,20,21)</sub> | (312,210) |
| 5656<sub>(5,13,16,17)</sub> | (123,000) |
| 5658<sub>(5,13,16,19)</sub> | (123,020) |
| 5680<sub>(5,14,16,20)</sub> | (123,110) |
| 5687<sub>(5,14,18,20)</sub> | (123,110) |
| 5691<sub>(5,14,20,21)</sub> | (312,000) |
| 5695<sub>(5,15,16,20)</sub> | (123,210) |
| 5702<sub>(5,15,18,20)</sub> | (123,210) |
| 5706<sub>(5,15,20,21)</sub> | (312,110) |
| 5709<sub>(5,16,17,20)</sub> | (123,000) |
| 5710<sub>(5,16,17,21)</sub> | (132,020) |
| 5714<sub>(5,16,19,20)</sub> | (123,020) |
| 5715<sub>(5,16,19,21)</sub> | (132,210) |
| 5791<sub>(6,7,14,16)</sub> | (123,100) |
| 5797<sub>(6,7,15,16)</sub> | (123,220) |
| 5810<sub>(6,7,17,20)</sub> | (123,100) |
| 5815<sub>(6,7,19,20)</sub> | (123,220) |
| 5835<sub>(6,8,10,16)</sub> | (132,100) |
| 5849<sub>(6,8,11,20)</sub> | (312,110) |
| 5866<sub>(6,8,13,20)</sub> | (312,220) |
| 5879<sub>(6,8,15,20)</sub> | (312,110) |
| 5881<sub>(6,8,16,17)</sub> | (132,020) |
| 5882<sub>(6,8,16,18)</sub> | (132,100) |
| 5975<sub>(6,10,12,16)</sub> | (132,010) |
| 6013<sub>(6,10,18,21)</sub> | (132,100) |
| 6015<sub>(6,10,19,21)</sub> | (132,010) |
| 6024<sub>(6,11,12,20)</sub> | (312,020) |
| 6040<sub>(6,11,14,21)</sub> | (312,020) |
| 6046<sub>(6,11,15,21)</sub> | (312,110) |
| 6076<sub>(6,12,14,21)</sub> | (312,020) |
| 6087<sub>(6,12,16,21)</sub> | (132,010) |
| 6096<sub>(6,12,19,21)</sub> | (132,010) |
| 6097<sub>(6,12,20,21)</sub> | (312,020) |
| 6114<sub>(6,13,16,20)</sub> | (123,020) |
| 6123<sub>(6,13,19,20)</sub> | (123,020) |
| 6125<sub>(6,13,20,21)</sub> | (312,220) |
| 6132<sub>(6,14,16,17)</sub> | (123,100) |
| 6133<sub>(6,14,16,18)</sub> | (123,110) |
| 6150<sub>(6,15,16,20)</sub> | (123,220) |
| 6159<sub>(6,15,19,20)</sub> | (123,220) |
| 6161<sub>(6,15,20,21)</sub> | (312,110) |
| 6164<sub>(6,16,17,20)</sub> | (123,100) |
| 6165<sub>(6,16,17,21)</sub> | (132,020) |
| 6167<sub>(6,16,18,20)</sub> | (123,110) |
| 6168<sub>(6,16,18,21)</sub> | (132,100) |
| 6192<sub>(7,8,9,20)</sub> | (312,220) |
| 6209<sub>(7,8,11,16)</sub> | (132,210) |
| 6230<sub>(7,8,13,20)</sub> | (312,220) |
| 6237<sub>(7,8,14,20)</sub> | (312,000) |
| 6246<sub>(7,8,16,18)</sub> | (132,100) |
| 6247<sub>(7,8,16,19)</sub> | (132,210) |
| 6288<sub>(7,9,12,20)</sub> | (312,100) |
| 6297<sub>(7,9,13,21)</sub> | (312,220) |
| 6310<sub>(7,9,15,21)</sub> | (312,100) |
| 6384<sub>(7,11,12,16)</sub> | (132,120) |
| 6419<sub>(7,11,17,21)</sub> | (132,120) |
| 6424<sub>(7,11,19,21)</sub> | (132,210) |
| 6446<sub>(7,12,15,21)</sub> | (312,100) |
| 6451<sub>(7,12,16,21)</sub> | (132,120) |
| 6455<sub>(7,12,17,21)</sub> | (132,120) |
| 6461<sub>(7,12,20,21)</sub> | (312,100) |
| 6478<sub>(7,13,16,20)</sub> | (123,000) |
| 6482<sub>(7,13,17,20)</sub> | (123,000) |
| 6489<sub>(7,13,20,21)</sub> | (312,220) |
| 6499<sub>(7,14,16,20)</sub> | (123,100) |
| 6503<sub>(7,14,17,20)</sub> | (123,100) |
| 6510<sub>(7,14,20,21)</sub> | (312,000) |
| 6512<sub>(7,15,16,18)</sub> | (123,210) |
| 6513<sub>(7,15,16,19)</sub> | (123,220) |
| 6531<sub>(7,16,18,20)</sub> | (123,210) |
| 6532<sub>(7,16,18,21)</sub> | (132,100) |
| 6533<sub>(7,16,19,20)</sub> | (123,220) |
| 6534<sub>(7,16,19,21)</sub> | (132,210) |
| 6583<sub>(8,9,13,21)</sub> | (312,220) |
| 6601<sub>(8,9,16,21)</sub> | (132,020) |
| 6605<sub>(8,9,17,21)</sub> | (132,020) |
| 6611<sub>(8,9,20,21)</sub> | (312,220) |
| 6645<sub>(8,10,14,21)</sub> | (312,000) |
| 6656<sub>(8,10,16,21)</sub> | (132,100) |
| 6663<sub>(8,10,18,21)</sub> | (132,100) |
| 6666<sub>(8,10,20,21)</sub> | (312,000) |
| 6696<sub>(8,11,15,21)</sub> | (312,110) |
| 6701<sub>(8,11,16,21)</sub> | (132,210) |
| 6710<sub>(8,11,19,21)</sub> | (132,210) |
| 6711<sub>(8,11,20,21)</sub> | (312,110) |
| 6853<sub>(9,10,13,16)</sub> | (123,010) |
| 6860<sub>(9,10,14,16)</sub> | (123,100) |
| 6879<sub>(9,10,17,20)</sub> | (123,100) |
| 6882<sub>(9,10,18,20)</sub> | (123,010) |
| 6898<sub>(9,11,13,16)</sub> | (123,020) |
| 6911<sub>(9,11,15,16)</sub> | (123,200) |
| 6924<sub>(9,11,17,20)</sub> | (123,200) |
| 6929<sub>(9,11,19,20)</sub> | (123,020) |
| 6945<sub>(9,12,14,20)</sub> | (312,020) |
| 6951<sub>(9,12,15,20)</sub> | (312,100) |
| 6954<sub>(9,12,16,18)</sub> | (132,200) |
| 6955<sub>(9,12,16,19)</sub> | (132,010) |
| 6982<sub>(9,13,16,18)</sub> | (123,010) |
| 6983<sub>(9,13,16,19)</sub> | (123,020) |
| 7005<sub>(9,14,16,20)</sub> | (123,100) |
| 7009<sub>(9,14,17,20)</sub> | (123,100) |
| 7016<sub>(9,14,20,21)</sub> | (312,020) |
| 7020<sub>(9,15,16,20)</sub> | (123,200) |
| 7024<sub>(9,15,17,20)</sub> | (123,200) |
| 7031<sub>(9,15,20,21)</sub> | (312,100) |
| 7037<sub>(9,16,18,20)</sub> | (123,010) |
| 7038<sub>(9,16,18,21)</sub> | (132,200) |
| 7039<sub>(9,16,19,20)</sub> | (123,020) |
| 7040<sub>(9,16,19,21)</sub> | (132,010) |
| 7070<sub>(10,11,14,16)</sub> | (123,120) |
| 7076<sub>(10,11,15,16)</sub> | (123,210) |
| 7092<sub>(10,11,18,20)</sub> | (123,210) |
| 7094<sub>(10,11,19,20)</sub> | (123,120) |
| 7103<sub>(10,12,13,20)</sub> | (312,210) |
| 7116<sub>(10,12,15,20)</sub> | (312,100) |
| 7118<sub>(10,12,16,17)</sub> | (132,120) |
| 7120<sub>(10,12,16,19)</sub> | (132,010) |
| 7149<sub>(10,13,16,20)</sub> | (123,010) |
| 7156<sub>(10,13,18,20)</sub> | (123,010) |
| 7160<sub>(10,13,20,21)</sub> | (312,210) |
| 7167<sub>(10,14,16,17)</sub> | (123,100) |
| 7169<sub>(10,14,16,19)</sub> | (123,120) |
| 7185<sub>(10,15,16,20)</sub> | (123,210) |
| 7192<sub>(10,15,18,20)</sub> | (123,210) |
| 7196<sub>(10,15,20,21)</sub> | (312,100) |
| 7199<sub>(10,16,17,20)</sub> | (123,100) |
| 7200<sub>(10,16,17,21)</sub> | (132,120) |
| 7204<sub>(10,16,19,20)</sub> | (123,120) |
| 7205<sub>(10,16,19,21)</sub> | (132,010) |
| 7223<sub>(11,12,13,20)</sub> | (312,210) |
| 7230<sub>(11,12,14,20)</sub> | (312,020) |
| 7238<sub>(11,12,16,17)</sub> | (132,120) |
| 7239<sub>(11,12,16,18)</sub> | (132,200) |
| 7269<sub>(11,13,16,20)</sub> | (123,020) |
| 7278<sub>(11,13,19,20)</sub> | (123,020) |
| 7280<sub>(11,13,20,21)</sub> | (312,210) |
| 7290<sub>(11,14,16,20)</sub> | (123,120) |
| 7299<sub>(11,14,19,20)</sub> | (123,120) |
| 7301<sub>(11,14,20,21)</sub> | (312,020) |
| 7302<sub>(11,15,16,17)</sub> | (123,200) |
| 7303<sub>(11,15,16,18)</sub> | (123,210) |
| 7319<sub>(11,16,17,20)</sub> | (123,200) |
| 7320<sub>(11,16,17,21)</sub> | (132,120) |
| 7322<sub>(11,16,18,20)</sub> | (123,210) |
| 7323<sub>(11,16,18,21)</sub> | (132,200) |
| 7567<sub>(1,2,3,5,9)</sub> | (312,200) |
| 7568<sub>(1,2,3,5,10)</sub> | (132,000) |
| 7571<sub>(1,2,3,5,13)</sub> | (312,200) |
| 7574<sub>(1,2,3,5,16)</sub> | (132,000) |
| 7576<sub>(1,2,3,5,18)</sub> | (132,000) |
| 7578<sub>(1,2,3,5,20)</sub> | (312,200) |
| 7583<sub>(1,2,3,6,10)</sub> | (312,010) |
| 7584<sub>(1,2,3,6,11)</sub> | (132,110) |
| 7587<sub>(1,2,3,6,14)</sub> | (312,010) |
| 7589<sub>(1,2,3,6,16)</sub> | (132,110) |
| 7592<sub>(1,2,3,6,19)</sub> | (132,110) |
| 7593<sub>(1,2,3,6,20)</sub> | (312,010) |
| 7596<sub>(1,2,3,7,9)</sub> | (132,220) |
| 7598<sub>(1,2,3,7,11)</sub> | (312,120) |
| 7602<sub>(1,2,3,7,15)</sub> | (312,120) |
| 7603<sub>(1,2,3,7,16)</sub> | (132,220) |
| 7604<sub>(1,2,3,7,17)</sub> | (132,220) |
| 7607<sub>(1,2,3,7,20)</sub> | (312,120) |
| 7625<sub>(1,2,3,9,13)</sub> | (312,200) |
| 7628<sub>(1,2,3,9,16)</sub> | (132,220) |
| 7629<sub>(1,2,3,9,17)</sub> | (132,220) |
| 7632<sub>(1,2,3,9,20)</sub> | (312,200) |
| 7637<sub>(1,2,3,10,14)</sub> | (312,010) |
| 7639<sub>(1,2,3,10,16)</sub> | (132,000) |
| 7641<sub>(1,2,3,10,18)</sub> | (132,000) |
| 7643<sub>(1,2,3,10,20)</sub> | (312,010) |
| 7648<sub>(1,2,3,11,15)</sub> | (312,120) |
| 7649<sub>(1,2,3,11,16)</sub> | (132,110) |
| 7652<sub>(1,2,3,11,19)</sub> | (132,110) |
| 7653<sub>(1,2,3,11,20)</sub> | (312,120) |
| 7670<sub>(1,2,3,13,20)</sub> | (312,200) |
| 7677<sub>(1,2,3,14,20)</sub> | (312,010) |
| 7683<sub>(1,2,3,15,20)</sub> | (312,120) |
| 7685<sub>(1,2,3,16,17)</sub> | (132,220) |
| 7686<sub>(1,2,3,16,18)</sub> | (132,000) |
| 7687<sub>(1,2,3,16,19)</sub> | (132,110) |
| 7703<sub>(1,2,4,5,9)</sub> | (312,200) |
| 7704<sub>(1,2,4,5,10)</sub> | (132,000) |
| 7707<sub>(1,2,4,5,13)</sub> | (312,200) |
| 7710<sub>(1,2,4,5,16)</sub> | (132,000) |
| 7712<sub>(1,2,4,5,18)</sub> | (132,000) |
| 7714<sub>(1,2,4,5,20)</sub> | (312,200) |
| 7719<sub>(1,2,4,6,10)</sub> | (312,010) |
| 7720<sub>(1,2,4,6,11)</sub> | (132,110) |
| 7723<sub>(1,2,4,6,14)</sub> | (312,010) |
| 7725<sub>(1,2,4,6,16)</sub> | (132,110) |
| 7728<sub>(1,2,4,6,19)</sub> | (132,110) |
| 7729<sub>(1,2,4,6,20)</sub> | (312,010) |
| 7732<sub>(1,2,4,7,9)</sub> | (132,220) |
| 7734<sub>(1,2,4,7,11)</sub> | (312,120) |
| 7738<sub>(1,2,4,7,15)</sub> | (312,120) |
| 7739<sub>(1,2,4,7,16)</sub> | (132,220) |
| 7740<sub>(1,2,4,7,17)</sub> | (132,220) |
| 7743<sub>(1,2,4,7,20)</sub> | (312,120) |
| 7761<sub>(1,2,4,9,13)</sub> | (312,200) |
| 7764<sub>(1,2,4,9,16)</sub> | (132,220) |
| 7765<sub>(1,2,4,9,17)</sub> | (132,220) |
| 7768<sub>(1,2,4,9,20)</sub> | (312,200) |
| 7773<sub>(1,2,4,10,14)</sub> | (312,010) |
| 7775<sub>(1,2,4,10,16)</sub> | (132,000) |
| 7777<sub>(1,2,4,10,18)</sub> | (132,000) |
| 7779<sub>(1,2,4,10,20)</sub> | (312,010) |
| 7784<sub>(1,2,4,11,15)</sub> | (312,120) |
| 7785<sub>(1,2,4,11,16)</sub> | (132,110) |
| 7788<sub>(1,2,4,11,19)</sub> | (132,110) |
| 7789<sub>(1,2,4,11,20)</sub> | (312,120) |
| 7806<sub>(1,2,4,13,20)</sub> | (312,200) |
| 7813<sub>(1,2,4,14,20)</sub> | (312,010) |
| 7819<sub>(1,2,4,15,20)</sub> | (312,120) |
| 7821<sub>(1,2,4,16,17)</sub> | (132,220) |
| 7822<sub>(1,2,4,16,18)</sub> | (132,000) |
| 7823<sub>(1,2,4,16,19)</sub> | (132,110) |
| 7852<sub>(1,2,5,7,9)</sub> | (123,000) |
| 7856<sub>(1,2,5,7,13)</sub> | (123,000) |
| 7859<sub>(1,2,5,7,16)</sub> | (123,000) |
| 7860<sub>(1,2,5,7,17)</sub> | (123,000) |
| 7863<sub>(1,2,5,7,20)</sub> | (123,000) |
| 7884<sub>(1,2,5,9,16)</sub> | (123,000) |
| 7885<sub>(1,2,5,9,17)</sub> | (123,000) |
| 7889<sub>(1,2,5,9,21)</sub> | (312,200) |
| 7895<sub>(1,2,5,10,16)</sub> | (132,000) |
| 7897<sub>(1,2,5,10,18)</sub> | (132,000) |
| 7900<sub>(1,2,5,10,21)</sub> | (132,000) |
| 7922<sub>(1,2,5,13,16)</sub> | (123,000) |
| 7923<sub>(1,2,5,13,17)</sub> | (123,000) |
| 7927<sub>(1,2,5,13,21)</sub> | (312,200) |
| 7941<sub>(1,2,5,16,17)</sub> | (123,000) |
| 7942<sub>(1,2,5,16,18)</sub> | (132,000) |
| 7944<sub>(1,2,5,16,20)</sub> | (123,000) |
| 7945<sub>(1,2,5,16,21)</sub> | (132,000) |
| 7948<sub>(1,2,5,17,20)</sub> | (123,000) |
| 7952<sub>(1,2,5,18,21)</sub> | (132,000) |
| 7955<sub>(1,2,5,20,21)</sub> | (312,200) |
| 7995<sub>(1,2,6,10,11)</sub> | (123,120) |
| 8000<sub>(1,2,6,10,16)</sub> | (123,120) |
| 8003<sub>(1,2,6,10,19)</sub> | (123,120) |
| 8005<sub>(1,2,6,10,21)</sub> | (312,010) |
| 8008<sub>(1,2,6,11,14)</sub> | (123,120) |
| 8014<sub>(1,2,6,11,20)</sub> | (123,120) |
| 8015<sub>(1,2,6,11,21)</sub> | (132,110) |
| 8034<sub>(1,2,6,14,16)</sub> | (123,120) |
| 8037<sub>(1,2,6,14,19)</sub> | (123,120) |
| 8039<sub>(1,2,6,14,21)</sub> | (312,010) |
| 8049<sub>(1,2,6,16,20)</sub> | (123,120) |
| 8050<sub>(1,2,6,16,21)</sub> | (132,110) |
| 8058<sub>(1,2,6,19,20)</sub> | (123,120) |
| 8059<sub>(1,2,6,19,21)</sub> | (132,110) |
| 8060<sub>(1,2,6,20,21)</sub> | (312,010) |
| 8077<sub>(1,2,7,9,13)</sub> | (123,000) |
| 8084<sub>(1,2,7,9,20)</sub> | (123,000) |
| 8085<sub>(1,2,7,9,21)</sub> | (132,220) |
| 8100<sub>(1,2,7,11,15)</sub> | (312,120) |
| 8105<sub>(1,2,7,11,20)</sub> | (312,120) |
| 8106<sub>(1,2,7,11,21)</sub> | (312,120) |
| 8118<sub>(1,2,7,13,16)</sub> | (123,000) |
| 8119<sub>(1,2,7,13,17)</sub> | (123,000) |
| 8122<sub>(1,2,7,13,20)</sub> | (123,000) |
| 8135<sub>(1,2,7,15,20)</sub> | (312,120) |
| 8136<sub>(1,2,7,15,21)</sub> | (312,120) |
| 8140<sub>(1,2,7,16,20)</sub> | (123,000) |
| 8141<sub>(1,2,7,16,21)</sub> | (132,220) |
| 8144<sub>(1,2,7,17,20)</sub> | (123,000) |
| 8145<sub>(1,2,7,17,21)</sub> | (132,220) |
| 8151<sub>(1,2,7,20,21)</sub> | (312,120) |
| 8262<sub>(1,2,9,13,16)</sub> | (123,000) |
| 8263<sub>(1,2,9,13,17)</sub> | (123,000) |
| 8267<sub>(1,2,9,13,21)</sub> | (312,200) |
| 8284<sub>(1,2,9,16,20)</sub> | (123,000) |
| 8285<sub>(1,2,9,16,21)</sub> | (132,220) |
| 8288<sub>(1,2,9,17,20)</sub> | (123,000) |
| 8289<sub>(1,2,9,17,21)</sub> | (132,220) |
| 8295<sub>(1,2,9,20,21)</sub> | (312,200) |
| 8298<sub>(1,2,10,11,14)</sub> | (123,120) |
| 8300<sub>(1,2,10,11,16)</sub> | (123,120) |
| 8303<sub>(1,2,10,11,19)</sub> | (123,120) |
| 8304<sub>(1,2,10,11,20)</sub> | (123,120) |
| 8324<sub>(1,2,10,14,16)</sub> | (123,120) |
| 8327<sub>(1,2,10,14,19)</sub> | (123,120) |
| 8329<sub>(1,2,10,14,21)</sub> | (312,010) |
| 8337<sub>(1,2,10,16,18)</sub> | (132,000) |
| 8338<sub>(1,2,10,16,19)</sub> | (123,120) |
| 8339<sub>(1,2,10,16,20)</sub> | (123,120) |
| 8340<sub>(1,2,10,16,21)</sub> | (132,000) |
| 8347<sub>(1,2,10,18,21)</sub> | (132,000) |
| 8348<sub>(1,2,10,19,20)</sub> | (123,120) |
| 8350<sub>(1,2,10,20,21)</sub> | (312,010) |
| 8369<sub>(1,2,11,14,16)</sub> | (123,120) |
| 8372<sub>(1,2,11,14,19)</sub> | (123,120) |
| 8373<sub>(1,2,11,14,20)</sub> | (123,120) |
| 8379<sub>(1,2,11,15,20)</sub> | (312,120) |
| 8380<sub>(1,2,11,15,21)</sub> | (312,120) |
| 8384<sub>(1,2,11,16,20)</sub> | (123,120) |
| 8385<sub>(1,2,11,16,21)</sub> | (132,110) |
| 8393<sub>(1,2,11,19,20)</sub> | (123,120) |
| 8394<sub>(1,2,11,19,21)</sub> | (132,110) |
| 8395<sub>(1,2,11,20,21)</sub> | (312,120) |
| 8445<sub>(1,2,13,16,17)</sub> | (123,000) |
| 8448<sub>(1,2,13,16,20)</sub> | (123,000) |
| 8452<sub>(1,2,13,17,20)</sub> | (123,000) |
| 8459<sub>(1,2,13,20,21)</sub> | (312,200) |
| 8468<sub>(1,2,14,16,19)</sub> | (123,120) |
| 8469<sub>(1,2,14,16,20)</sub> | (123,120) |
| 8478<sub>(1,2,14,19,20)</sub> | (123,120) |
| 8480<sub>(1,2,14,20,21)</sub> | (312,010) |
| 8495<sub>(1,2,15,20,21)</sub> | (312,120) |
| 8498<sub>(1,2,16,17,20)</sub> | (123,000) |
| 8499<sub>(1,2,16,17,21)</sub> | (132,220) |
| 8502<sub>(1,2,16,18,21)</sub> | (132,000) |
| 8503<sub>(1,2,16,19,20)</sub> | (123,120) |
| 8504<sub>(1,2,16,19,21)</sub> | (132,110) |
| 8519<sub>(1,3,4,5,9)</sub> | (312,200) |
| 8520<sub>(1,3,4,5,10)</sub> | (132,000) |
| 8523<sub>(1,3,4,5,13)</sub> | (312,200) |
| 8526<sub>(1,3,4,5,16)</sub> | (132,000) |
| 8528<sub>(1,3,4,5,18)</sub> | (132,000) |
| 8530<sub>(1,3,4,5,20)</sub> | (312,200) |
| 8535<sub>(1,3,4,6,10)</sub> | (312,010) |
| 8536<sub>(1,3,4,6,11)</sub> | (132,110) |
| 8539<sub>(1,3,4,6,14)</sub> | (312,010) |
| 8541<sub>(1,3,4,6,16)</sub> | (132,110) |
| 8544<sub>(1,3,4,6,19)</sub> | (132,110) |
| 8545<sub>(1,3,4,6,20)</sub> | (312,010) |
| 8548<sub>(1,3,4,7,9)</sub> | (132,220) |
| 8550<sub>(1,3,4,7,11)</sub> | (312,120) |
| 8554<sub>(1,3,4,7,15)</sub> | (312,120) |
| 8555<sub>(1,3,4,7,16)</sub> | (132,220) |
| 8556<sub>(1,3,4,7,17)</sub> | (132,220) |
| 8559<sub>(1,3,4,7,20)</sub> | (312,120) |
| 8577<sub>(1,3,4,9,13)</sub> | (312,200) |
| 8580<sub>(1,3,4,9,16)</sub> | (132,220) |
| 8581<sub>(1,3,4,9,17)</sub> | (132,220) |
| 8584<sub>(1,3,4,9,20)</sub> | (312,200) |
| 8589<sub>(1,3,4,10,14)</sub> | (312,010) |
| 8591<sub>(1,3,4,10,16)</sub> | (132,000) |
| 8593<sub>(1,3,4,10,18)</sub> | (132,000) |
| 8595<sub>(1,3,4,10,20)</sub> | (312,010) |
| 8600<sub>(1,3,4,11,15)</sub> | (312,120) |
| 8601<sub>(1,3,4,11,16)</sub> | (132,110) |
| 8604<sub>(1,3,4,11,19)</sub> | (132,110) |
| 8605<sub>(1,3,4,11,20)</sub> | (312,120) |
| 8622<sub>(1,3,4,13,20)</sub> | (312,200) |
| 8629<sub>(1,3,4,14,20)</sub> | (312,010) |
| 8635<sub>(1,3,4,15,20)</sub> | (312,120) |
| 8637<sub>(1,3,4,16,17)</sub> | (132,220) |
| 8638<sub>(1,3,4,16,18)</sub> | (132,000) |
| 8639<sub>(1,3,4,16,19)</sub> | (132,110) |
| 8694<sub>(1,3,5,9,10)</sub> | (123,010) |
| 8700<sub>(1,3,5,9,16)</sub> | (123,010) |
| 8702<sub>(1,3,5,9,18)</sub> | (123,010) |
| 8705<sub>(1,3,5,9,21)</sub> | (312,200) |
| 8708<sub>(1,3,5,10,13)</sub> | (123,010) |
| 8715<sub>(1,3,5,10,20)</sub> | (123,010) |
| 8716<sub>(1,3,5,10,21)</sub> | (132,000) |
| 8738<sub>(1,3,5,13,16)</sub> | (123,010) |
| 8740<sub>(1,3,5,13,18)</sub> | (123,010) |
| 8743<sub>(1,3,5,13,21)</sub> | (312,200) |
| 8760<sub>(1,3,5,16,20)</sub> | (123,010) |
| 8761<sub>(1,3,5,16,21)</sub> | (132,000) |
| 8767<sub>(1,3,5,18,20)</sub> | (123,010) |
| 8768<sub>(1,3,5,18,21)</sub> | (132,000) |
| 8771<sub>(1,3,5,20,21)</sub> | (312,200) |
| 8775<sub>(1,3,6,7,11)</sub> | (123,220) |
| 8779<sub>(1,3,6,7,15)</sub> | (123,220) |
| 8780<sub>(1,3,6,7,16)</sub> | (123,220) |
| 8783<sub>(1,3,6,7,19)</sub> | (123,220) |
| 8784<sub>(1,3,6,7,20)</sub> | (123,220) |
| 8814<sub>(1,3,6,10,14)</sub> | (312,010) |
| 8820<sub>(1,3,6,10,20)</sub> | (312,010) |
| 8821<sub>(1,3,6,10,21)</sub> | (312,010) |
| 8825<sub>(1,3,6,11,15)</sub> | (123,220) |
| 8830<sub>(1,3,6,11,20)</sub> | (123,220) |
| 8831<sub>(1,3,6,11,21)</sub> | (132,110) |
| 8854<sub>(1,3,6,14,20)</sub> | (312,010) |
| 8855<sub>(1,3,6,14,21)</sub> | (312,010) |
| 8856<sub>(1,3,6,15,16)</sub> | (123,220) |
| 8859<sub>(1,3,6,15,19)</sub> | (123,220) |
| 8860<sub>(1,3,6,15,20)</sub> | (123,220) |
| 8865<sub>(1,3,6,16,20)</sub> | (123,220) |
| 8866<sub>(1,3,6,16,21)</sub> | (132,110) |
| 8874<sub>(1,3,6,19,20)</sub> | (123,220) |
| 8875<sub>(1,3,6,19,21)</sub> | (132,110) |
| 8876<sub>(1,3,6,20,21)</sub> | (312,010) |
| 8896<sub>(1,3,7,9,16)</sub> | (132,220) |
| 8897<sub>(1,3,7,9,17)</sub> | (132,220) |
| 8901<sub>(1,3,7,9,21)</sub> | (132,220) |
| 8917<sub>(1,3,7,11,16)</sub> | (123,220) |
| 8920<sub>(1,3,7,11,19)</sub> | (123,220) |
| 8922<sub>(1,3,7,11,21)</sub> | (312,120) |
| 8947<sub>(1,3,7,15,16)</sub> | (123,220) |
| 8950<sub>(1,3,7,15,19)</sub> | (123,220) |
| 8952<sub>(1,3,7,15,21)</sub> | (312,120) |
| 8953<sub>(1,3,7,16,17)</sub> | (132,220) |
| 8955<sub>(1,3,7,16,19)</sub> | (123,220) |
| 8956<sub>(1,3,7,16,20)</sub> | (123,220) |
| 8957<sub>(1,3,7,16,21)</sub> | (132,220) |
| 8961<sub>(1,3,7,17,21)</sub> | (132,220) |
| 8965<sub>(1,3,7,19,20)</sub> | (123,220) |
| 8967<sub>(1,3,7,20,21)</sub> | (312,120) |
| 9048<sub>(1,3,9,10,13)</sub> | (123,010) |
| 9051<sub>(1,3,9,10,16)</sub> | (123,010) |
| 9053<sub>(1,3,9,10,18)</sub> | (123,010) |
| 9055<sub>(1,3,9,10,20)</sub> | (123,010) |
| 9078<sub>(1,3,9,13,16)</sub> | (123,010) |
| 9080<sub>(1,3,9,13,18)</sub> | (123,010) |
| 9083<sub>(1,3,9,13,21)</sub> | (312,200) |
| 9097<sub>(1,3,9,16,17)</sub> | (132,220) |
| 9098<sub>(1,3,9,16,18)</sub> | (123,010) |
| 9100<sub>(1,3,9,16,20)</sub> | (123,010) |
| 9101<sub>(1,3,9,16,21)</sub> | (132,220) |
| 9105<sub>(1,3,9,17,21)</sub> | (132,220) |
| 9107<sub>(1,3,9,18,20)</sub> | (123,010) |
| 9111<sub>(1,3,9,20,21)</sub> | (312,200) |
| 9133<sub>(1,3,10,13,16)</sub> | (123,010) |
| 9135<sub>(1,3,10,13,18)</sub> | (123,010) |
| 9137<sub>(1,3,10,13,20)</sub> | (123,010) |
| 9144<sub>(1,3,10,14,20)</sub> | (312,010) |
| 9145<sub>(1,3,10,14,21)</sub> | (312,010) |
| 9155<sub>(1,3,10,16,20)</sub> | (123,010) |
| 9156<sub>(1,3,10,16,21)</sub> | (132,000) |
| 9162<sub>(1,3,10,18,20)</sub> | (123,010) |
| 9163<sub>(1,3,10,18,21)</sub> | (132,000) |
| 9166<sub>(1,3,10,20,21)</sub> | (312,010) |
| 9191<sub>(1,3,11,15,16)</sub> | (123,220) |
| 9194<sub>(1,3,11,15,19)</sub> | (123,220) |
| 9196<sub>(1,3,11,15,21)</sub> | (312,120) |
| 9200<sub>(1,3,11,16,20)</sub> | (123,220) |
| 9201<sub>(1,3,11,16,21)</sub> | (132,110) |
| 9209<sub>(1,3,11,19,20)</sub> | (123,220) |
| 9210<sub>(1,3,11,19,21)</sub> | (132,110) |
| 9211<sub>(1,3,11,20,21)</sub> | (312,120) |
| 9262<sub>(1,3,13,16,18)</sub> | (123,010) |
| 9264<sub>(1,3,13,16,20)</sub> | (123,010) |
| 9271<sub>(1,3,13,18,20)</sub> | (123,010) |
| 9275<sub>(1,3,13,20,21)</sub> | (312,200) |
| 9296<sub>(1,3,14,20,21)</sub> | (312,010) |
| 9299<sub>(1,3,15,16,19)</sub> | (123,220) |
| 9300<sub>(1,3,15,16,20)</sub> | (123,220) |
| 9309<sub>(1,3,15,19,20)</sub> | (123,220) |
| 9311<sub>(1,3,15,20,21)</sub> | (312,120) |
| 9315<sub>(1,3,16,17,21)</sub> | (132,220) |
| 9317<sub>(1,3,16,18,20)</sub> | (123,010) |
| 9318<sub>(1,3,16,18,21)</sub> | (132,000) |
| 9319<sub>(1,3,16,19,20)</sub> | (123,220) |
| 9320<sub>(1,3,16,19,21)</sub> | (132,110) |
| 9385<sub>(1,4,5,9,21)</sub> | (312,200) |
| 9391<sub>(1,4,5,10,16)</sub> | (132,000) |
| 9393<sub>(1,4,5,10,18)</sub> | (132,000) |
| 9396<sub>(1,4,5,10,21)</sub> | (132,000) |
| 9423<sub>(1,4,5,13,21)</sub> | (312,200) |
| 9438<sub>(1,4,5,16,18)</sub> | (132,000) |
| 9441<sub>(1,4,5,16,21)</sub> | (132,000) |
| 9448<sub>(1,4,5,18,21)</sub> | (132,000) |
| 9451<sub>(1,4,5,20,21)</sub> | (312,200) |
| 9494<sub>(1,4,6,10,14)</sub> | (312,010) |
| 9500<sub>(1,4,6,10,20)</sub> | (312,010) |
| 9501<sub>(1,4,6,10,21)</sub> | (312,010) |
| 9511<sub>(1,4,6,11,21)</sub> | (132,110) |
| 9534<sub>(1,4,6,14,20)</sub> | (312,010) |
| 9535<sub>(1,4,6,14,21)</sub> | (312,010) |
| 9546<sub>(1,4,6,16,21)</sub> | (132,110) |
| 9555<sub>(1,4,6,19,21)</sub> | (132,110) |
| 9556<sub>(1,4,6,20,21)</sub> | (312,010) |
| 9576<sub>(1,4,7,9,16)</sub> | (132,220) |
| 9577<sub>(1,4,7,9,17)</sub> | (132,220) |
| 9581<sub>(1,4,7,9,21)</sub> | (132,220) |
| 9596<sub>(1,4,7,11,15)</sub> | (312,120) |
| 9601<sub>(1,4,7,11,20)</sub> | (312,120) |
| 9602<sub>(1,4,7,11,21)</sub> | (312,120) |
| 9631<sub>(1,4,7,15,20)</sub> | (312,120) |
| 9632<sub>(1,4,7,15,21)</sub> | (312,120) |
| 9633<sub>(1,4,7,16,17)</sub> | (132,220) |
| 9637<sub>(1,4,7,16,21)</sub> | (132,220) |
| 9641<sub>(1,4,7,17,21)</sub> | (132,220) |
| 9647<sub>(1,4,7,20,21)</sub> | (312,120) |
| 9763<sub>(1,4,9,13,21)</sub> | (312,200) |
| 9777<sub>(1,4,9,16,17)</sub> | (132,220) |
| 9781<sub>(1,4,9,16,21)</sub> | (132,220) |
| 9785<sub>(1,4,9,17,21)</sub> | (132,220) |
| 9791<sub>(1,4,9,20,21)</sub> | (312,200) |
| 9824<sub>(1,4,10,14,20)</sub> | (312,010) |
| 9825<sub>(1,4,10,14,21)</sub> | (312,010) |
| 9833<sub>(1,4,10,16,18)</sub> | (132,000) |
| 9836<sub>(1,4,10,16,21)</sub> | (132,000) |
| 9843<sub>(1,4,10,18,21)</sub> | (132,000) |
| 9846<sub>(1,4,10,20,21)</sub> | (312,010) |
| 9875<sub>(1,4,11,15,20)</sub> | (312,120) |
| 9876<sub>(1,4,11,15,21)</sub> | (312,120) |
| 9881<sub>(1,4,11,16,21)</sub> | (132,110) |
| 9890<sub>(1,4,11,19,21)</sub> | (132,110) |
| 9891<sub>(1,4,11,20,21)</sub> | (312,120) |
| 9955<sub>(1,4,13,20,21)</sub> | (312,200) |
| 9976<sub>(1,4,14,20,21)</sub> | (312,010) |
| 9991<sub>(1,4,15,20,21)</sub> | (312,120) |
| 9995<sub>(1,4,16,17,21)</sub> | (132,220) |
| 9998<sub>(1,4,16,18,21)</sub> | (132,000) |
| 10000<sub>(1,4,16,19,21)</sub> | (132,110) |
| 10013<sub>(1,5,6,7,9)</sub> | (312,220) |
| 10015<sub>(1,5,6,7,11)</sub> | (132,210) |
| 10017<sub>(1,5,6,7,13)</sub> | (312,220) |
| 10020<sub>(1,5,6,7,16)</sub> | (132,210) |
| 10023<sub>(1,5,6,7,19)</sub> | (132,210) |
| 10024<sub>(1,5,6,7,20)</sub> | (312,220) |
| 10026<sub>(1,5,6,8,9)</sub> | (312,220) |
| 10028<sub>(1,5,6,8,11)</sub> | (132,210) |
| 10030<sub>(1,5,6,8,13)</sub> | (312,220) |
| 10033<sub>(1,5,6,8,16)</sub> | (132,210) |
| 10036<sub>(1,5,6,8,19)</sub> | (132,210) |
| 10037<sub>(1,5,6,8,20)</sub> | (312,220) |
| 10040<sub>(1,5,6,9,11)</sub> | (123,020) |
| 10045<sub>(1,5,6,9,16)</sub> | (123,020) |
| 10048<sub>(1,5,6,9,19)</sub> | (123,020) |
| 10050<sub>(1,5,6,9,21)</sub> | (312,220) |
| 10063<sub>(1,5,6,11,13)</sub> | (123,020) |
| 10070<sub>(1,5,6,11,20)</sub> | (123,020) |
| 10071<sub>(1,5,6,11,21)</sub> | (132,210) |
| 10083<sub>(1,5,6,13,16)</sub> | (123,020) |
| 10086<sub>(1,5,6,13,19)</sub> | (123,020) |
| 10088<sub>(1,5,6,13,21)</sub> | (312,220) |
| 10105<sub>(1,5,6,16,20)</sub> | (123,020) |
| 10106<sub>(1,5,6,16,21)</sub> | (132,210) |
| 10114<sub>(1,5,6,19,20)</sub> | (123,020) |
| 10115<sub>(1,5,6,19,21)</sub> | (132,210) |
| 10116<sub>(1,5,6,20,21)</sub> | (312,220) |
| 10117<sub>(1,5,7,8,9)</sub> | (312,220) |
| 10119<sub>(1,5,7,8,11)</sub> | (132,210) |
| 10121<sub>(1,5,7,8,13)</sub> | (312,220) |
| 10124<sub>(1,5,7,8,16)</sub> | (132,210) |
| 10127<sub>(1,5,7,8,19)</sub> | (132,210) |
| 10128<sub>(1,5,7,8,20)</sub> | (312,220) |
| 10136<sub>(1,5,7,9,16)</sub> | (123,000) |
| 10137<sub>(1,5,7,9,17)</sub> | (123,000) |
| 10141<sub>(1,5,7,9,21)</sub> | (312,220) |
| 10157<sub>(1,5,7,11,16)</sub> | (132,210) |
| 10160<sub>(1,5,7,11,19)</sub> | (132,210) |
| 10162<sub>(1,5,7,11,21)</sub> | (132,210) |
| 10174<sub>(1,5,7,13,16)</sub> | (123,000) |
| 10175<sub>(1,5,7,13,17)</sub> | (123,000) |
| 10179<sub>(1,5,7,13,21)</sub> | (312,220) |
| 10193<sub>(1,5,7,16,17)</sub> | (123,000) |
| 10195<sub>(1,5,7,16,19)</sub> | (132,210) |
| 10196<sub>(1,5,7,16,20)</sub> | (123,000) |
| 10197<sub>(1,5,7,16,21)</sub> | (132,210) |
| 10200<sub>(1,5,7,17,20)</sub> | (123,000) |
| 10206<sub>(1,5,7,19,21)</sub> | (132,210) |
| 10207<sub>(1,5,7,20,21)</sub> | (312,220) |
| 10219<sub>(1,5,8,9,21)</sub> | (312,220) |
| 10235<sub>(1,5,8,11,16)</sub> | (132,210) |
| 10238<sub>(1,5,8,11,19)</sub> | (132,210) |
| 10240<sub>(1,5,8,11,21)</sub> | (132,210) |
| 10257<sub>(1,5,8,13,21)</sub> | (312,220) |
| 10273<sub>(1,5,8,16,19)</sub> | (132,210) |
| 10275<sub>(1,5,8,16,21)</sub> | (132,210) |
| 10284<sub>(1,5,8,19,21)</sub> | (132,210) |
| 10285<sub>(1,5,8,20,21)</sub> | (312,220) |
| 10286<sub>(1,5,9,10,11)</sub> | (312,210) |
| 10287<sub>(1,5,9,10,12)</sub> | (312,210) |
| 10291<sub>(1,5,9,10,16)</sub> | (123,010) |
| 10293<sub>(1,5,9,10,18)</sub> | (123,010) |
| 10296<sub>(1,5,9,10,21)</sub> | (312,210) |
| 10297<sub>(1,5,9,11,12)</sub> | (312,210) |
| 10301<sub>(1,5,9,11,16)</sub> | (123,020) |
| 10304<sub>(1,5,9,11,19)</sub> | (123,020) |
| 10306<sub>(1,5,9,11,21)</sub> | (312,210) |
| 10315<sub>(1,5,9,12,21)</sub> | (312,210) |
| 10337<sub>(1,5,9,16,17)</sub> | (123,000) |
| 10338<sub>(1,5,9,16,18)</sub> | (123,010) |
| 10339<sub>(1,5,9,16,19)</sub> | (123,020) |
| 10352<sub>(1,5,10,11,12)</sub> | (312,210) |
| 10353<sub>(1,5,10,11,13)</sub> | (312,210) |
| 10360<sub>(1,5,10,11,20)</sub> | (312,210) |
| 10361<sub>(1,5,10,11,21)</sub> | (312,210) |
| 10362<sub>(1,5,10,12,13)</sub> | (312,210) |
| 10369<sub>(1,5,10,12,20)</sub> | (312,210) |
| 10370<sub>(1,5,10,12,21)</sub> | (312,210) |
| 10373<sub>(1,5,10,13,16)</sub> | (123,010) |
| 10375<sub>(1,5,10,13,18)</sub> | (123,010) |
| 10378<sub>(1,5,10,13,21)</sub> | (312,210) |
| 10395<sub>(1,5,10,16,20)</sub> | (123,010) |
| 10396<sub>(1,5,10,16,21)</sub> | (132,000) |
| 10402<sub>(1,5,10,18,20)</sub> | (123,010) |
| 10403<sub>(1,5,10,18,21)</sub> | (132,000) |
| 10406<sub>(1,5,10,20,21)</sub> | (312,210) |
| 10407<sub>(1,5,11,12,13)</sub> | (312,210) |
| 10414<sub>(1,5,11,12,20)</sub> | (312,210) |
| 10415<sub>(1,5,11,12,21)</sub> | (312,210) |
| 10418<sub>(1,5,11,13,16)</sub> | (123,020) |
| 10421<sub>(1,5,11,13,19)</sub> | (123,020) |
| 10423<sub>(1,5,11,13,21)</sub> | (312,210) |
| 10440<sub>(1,5,11,16,20)</sub> | (123,020) |
| 10441<sub>(1,5,11,16,21)</sub> | (132,210) |
| 10449<sub>(1,5,11,19,20)</sub> | (123,020) |
| 10450<sub>(1,5,11,19,21)</sub> | (132,210) |
| 10451<sub>(1,5,11,20,21)</sub> | (312,210) |
| 10459<sub>(1,5,12,13,21)</sub> | (312,210) |
| 10487<sub>(1,5,12,20,21)</sub> | (312,210) |
| 10501<sub>(1,5,13,16,17)</sub> | (123,000) |
| 10502<sub>(1,5,13,16,18)</sub> | (123,010) |
| 10503<sub>(1,5,13,16,19)</sub> | (123,020) |
| 10554<sub>(1,5,16,17,20)</sub> | (123,000) |
| 10557<sub>(1,5,16,18,20)</sub> | (123,010) |
| 10558<sub>(1,5,16,18,21)</sub> | (132,000) |
| 10559<sub>(1,5,16,19,20)</sub> | (123,020) |
| 10560<sub>(1,5,16,19,21)</sub> | (132,210) |
| 10572<sub>(1,6,7,8,9)</sub> | (312,220) |
| 10574<sub>(1,6,7,8,11)</sub> | (132,210) |
| 10576<sub>(1,6,7,8,13)</sub> | (312,220) |
| 10579<sub>(1,6,7,8,16)</sub> | (132,210) |
| 10582<sub>(1,6,7,8,19)</sub> | (132,210) |
| 10583<sub>(1,6,7,8,20)</sub> | (312,220) |
| 10588<sub>(1,6,7,9,13)</sub> | (312,220) |
| 10595<sub>(1,6,7,9,20)</sub> | (312,220) |
| 10596<sub>(1,6,7,9,21)</sub> | (312,220) |
| 10611<sub>(1,6,7,11,15)</sub> | (123,220) |
| 10616<sub>(1,6,7,11,20)</sub> | (123,220) |
| 10617<sub>(1,6,7,11,21)</sub> | (132,210) |
| 10633<sub>(1,6,7,13,20)</sub> | (312,220) |
| 10634<sub>(1,6,7,13,21)</sub> | (312,220) |
| 10642<sub>(1,6,7,15,16)</sub> | (123,220) |
| 10645<sub>(1,6,7,15,19)</sub> | (123,220) |
| 10646<sub>(1,6,7,15,20)</sub> | (123,220) |
| 10651<sub>(1,6,7,16,20)</sub> | (123,220) |
| 10652<sub>(1,6,7,16,21)</sub> | (132,210) |
| 10660<sub>(1,6,7,19,20)</sub> | (123,220) |
| 10661<sub>(1,6,7,19,21)</sub> | (132,210) |
| 10662<sub>(1,6,7,20,21)</sub> | (312,220) |
| 10666<sub>(1,6,8,9,13)</sub> | (312,220) |
| 10673<sub>(1,6,8,9,20)</sub> | (312,220) |
| 10674<sub>(1,6,8,9,21)</sub> | (312,220) |
| 10695<sub>(1,6,8,11,21)</sub> | (132,210) |
| 10711<sub>(1,6,8,13,20)</sub> | (312,220) |
| 10712<sub>(1,6,8,13,21)</sub> | (312,220) |
| 10730<sub>(1,6,8,16,21)</sub> | (132,210) |
| 10739<sub>(1,6,8,19,21)</sub> | (132,210) |
| 10740<sub>(1,6,8,20,21)</sub> | (312,220) |
| 10741<sub>(1,6,9,10,11)</sub> | (132,010) |
| 10742<sub>(1,6,9,10,12)</sub> | (132,010) |
| 10746<sub>(1,6,9,10,16)</sub> | (132,010) |
| 10749<sub>(1,6,9,10,19)</sub> | (132,010) |
| 10751<sub>(1,6,9,10,21)</sub> | (132,010) |
| 10752<sub>(1,6,9,11,12)</sub> | (132,010) |
| 10753<sub>(1,6,9,11,13)</sub> | (123,020) |
| 10760<sub>(1,6,9,11,20)</sub> | (123,020) |
| 10761<sub>(1,6,9,11,21)</sub> | (132,010) |
| 10765<sub>(1,6,9,12,16)</sub> | (132,010) |
| 10768<sub>(1,6,9,12,19)</sub> | (132,010) |
| 10770<sub>(1,6,9,12,21)</sub> | (132,010) |
| 10773<sub>(1,6,9,13,16)</sub> | (123,020) |
| 10776<sub>(1,6,9,13,19)</sub> | (123,020) |
| 10778<sub>(1,6,9,13,21)</sub> | (312,220) |
| 10795<sub>(1,6,9,16,20)</sub> | (123,020) |
| 10796<sub>(1,6,9,16,21)</sub> | (132,010) |
| 10804<sub>(1,6,9,19,20)</sub> | (123,020) |
| 10805<sub>(1,6,9,19,21)</sub> | (132,010) |
| 10806<sub>(1,6,9,20,21)</sub> | (312,220) |
| 10807<sub>(1,6,10,11,12)</sub> | (132,010) |
| 10809<sub>(1,6,10,11,14)</sub> | (123,120) |
| 10815<sub>(1,6,10,11,20)</sub> | (123,120) |
| 10816<sub>(1,6,10,11,21)</sub> | (132,010) |
| 10820<sub>(1,6,10,12,16)</sub> | (132,010) |
| 10823<sub>(1,6,10,12,19)</sub> | (132,010) |
| 10825<sub>(1,6,10,12,21)</sub> | (132,010) |
| 10835<sub>(1,6,10,14,16)</sub> | (123,120) |
| 10838<sub>(1,6,10,14,19)</sub> | (123,120) |
| 10840<sub>(1,6,10,14,21)</sub> | (312,010) |
| 10850<sub>(1,6,10,16,20)</sub> | (123,120) |
| 10851<sub>(1,6,10,16,21)</sub> | (132,010) |
| 10859<sub>(1,6,10,19,20)</sub> | (123,120) |
| 10860<sub>(1,6,10,19,21)</sub> | (132,010) |
| 10861<sub>(1,6,10,20,21)</sub> | (312,010) |
| 10870<sub>(1,6,11,12,21)</sub> | (132,010) |
| 10877<sub>(1,6,11,13,20)</sub> | (123,020) |
| 10884<sub>(1,6,11,14,20)</sub> | (123,120) |
| 10890<sub>(1,6,11,15,20)</sub> | (123,220) |
| 10932<sub>(1,6,12,16,21)</sub> | (132,010) |
| 10941<sub>(1,6,12,19,21)</sub> | (132,010) |
| 10959<sub>(1,6,13,16,20)</sub> | (123,020) |
| 10968<sub>(1,6,13,19,20)</sub> | (123,020) |
| 10970<sub>(1,6,13,20,21)</sub> | (312,220) |
| 10980<sub>(1,6,14,16,20)</sub> | (123,120) |
| 10989<sub>(1,6,14,19,20)</sub> | (123,120) |
| 10991<sub>(1,6,14,20,21)</sub> | (312,010) |
| 10995<sub>(1,6,15,16,20)</sub> | (123,220) |
| 11004<sub>(1,6,15,19,20)</sub> | (123,220) |
| 11030<sub>(1,7,8,9,13)</sub> | (312,220) |
| 11037<sub>(1,7,8,9,20)</sub> | (312,220) |
| 11038<sub>(1,7,8,9,21)</sub> | (312,220) |
| 11054<sub>(1,7,8,11,16)</sub> | (132,210) |
| 11057<sub>(1,7,8,11,19)</sub> | (132,210) |
| 11059<sub>(1,7,8,11,21)</sub> | (132,210) |
| 11075<sub>(1,7,8,13,20)</sub> | (312,220) |
| 11076<sub>(1,7,8,13,21)</sub> | (312,220) |
| 11092<sub>(1,7,8,16,19)</sub> | (132,210) |
| 11094<sub>(1,7,8,16,21)</sub> | (132,210) |
| 11103<sub>(1,7,8,19,21)</sub> | (132,210) |
| 11104<sub>(1,7,8,20,21)</sub> | (312,220) |
| 11137<sub>(1,7,9,13,16)</sub> | (123,000) |
| 11138<sub>(1,7,9,13,17)</sub> | (123,000) |
| 11142<sub>(1,7,9,13,21)</sub> | (312,220) |
| 11159<sub>(1,7,9,16,20)</sub> | (123,000) |
| 11160<sub>(1,7,9,16,21)</sub> | (132,220) |
| 11163<sub>(1,7,9,17,20)</sub> | (123,000) |
| 11164<sub>(1,7,9,17,21)</sub> | (132,220) |
| 11170<sub>(1,7,9,20,21)</sub> | (312,220) |
| 11250<sub>(1,7,11,15,16)</sub> | (123,220) |
| 11253<sub>(1,7,11,15,19)</sub> | (123,220) |
| 11255<sub>(1,7,11,15,21)</sub> | (312,120) |
| 11259<sub>(1,7,11,16,20)</sub> | (123,220) |
| 11260<sub>(1,7,11,16,21)</sub> | (132,210) |
| 11268<sub>(1,7,11,19,20)</sub> | (123,220) |
| 11269<sub>(1,7,11,19,21)</sub> | (132,210) |
| 11270<sub>(1,7,11,20,21)</sub> | (312,120) |
| 11320<sub>(1,7,13,16,17)</sub> | (123,000) |
| 11323<sub>(1,7,13,16,20)</sub> | (123,000) |
| 11327<sub>(1,7,13,17,20)</sub> | (123,000) |
| 11334<sub>(1,7,13,20,21)</sub> | (312,220) |
| 11358<sub>(1,7,15,16,19)</sub> | (123,220) |
| 11359<sub>(1,7,15,16,20)</sub> | (123,220) |
| 11368<sub>(1,7,15,19,20)</sub> | (123,220) |
| 11370<sub>(1,7,15,20,21)</sub> | (312,120) |
| 11373<sub>(1,7,16,17,20)</sub> | (123,000) |
| 11374<sub>(1,7,16,17,21)</sub> | (132,220) |
| 11378<sub>(1,7,16,19,20)</sub> | (123,220) |
| 11379<sub>(1,7,16,19,21)</sub> | (132,210) |
| 11428<sub>(1,8,9,13,21)</sub> | (312,220) |
| 11456<sub>(1,8,9,20,21)</sub> | (312,220) |
| 11546<sub>(1,8,11,16,21)</sub> | (132,210) |
| 11555<sub>(1,8,11,19,21)</sub> | (132,210) |
| 11620<sub>(1,8,13,20,21)</sub> | (312,220) |
| 11665<sub>(1,8,16,19,21)</sub> | (132,210) |
| 11678<sub>(1,9,10,11,13)</sub> | (312,210) |
| 11681<sub>(1,9,10,11,16)</sub> | (132,010) |
| 11684<sub>(1,9,10,11,19)</sub> | (132,010) |
| 11685<sub>(1,9,10,11,20)</sub> | (312,210) |
| 11687<sub>(1,9,10,12,13)</sub> | (312,210) |
| 11690<sub>(1,9,10,12,16)</sub> | (132,010) |
| 11693<sub>(1,9,10,12,19)</sub> | (132,010) |
| 11694<sub>(1,9,10,12,20)</sub> | (312,210) |
| 11698<sub>(1,9,10,13,16)</sub> | (123,010) |
| 11700<sub>(1,9,10,13,18)</sub> | (123,010) |
| 11703<sub>(1,9,10,13,21)</sub> | (312,210) |
| 11718<sub>(1,9,10,16,18)</sub> | (123,010) |
| 11719<sub>(1,9,10,16,19)</sub> | (132,010) |
| 11720<sub>(1,9,10,16,20)</sub> | (123,010) |
| 11721<sub>(1,9,10,16,21)</sub> | (132,010) |
| 11727<sub>(1,9,10,18,20)</sub> | (123,010) |
| 11730<sub>(1,9,10,19,21)</sub> | (132,010) |
| 11731<sub>(1,9,10,20,21)</sub> | (312,210) |
| 11732<sub>(1,9,11,12,13)</sub> | (312,210) |
| 11735<sub>(1,9,11,12,16)</sub> | (132,010) |
| 11738<sub>(1,9,11,12,19)</sub> | (132,010) |
| 11739<sub>(1,9,11,12,20)</sub> | (312,210) |
| 11743<sub>(1,9,11,13,16)</sub> | (123,020) |
| 11746<sub>(1,9,11,13,19)</sub> | (123,020) |
| 11748<sub>(1,9,11,13,21)</sub> | (312,210) |
| 11765<sub>(1,9,11,16,20)</sub> | (123,020) |
| 11766<sub>(1,9,11,16,21)</sub> | (132,010) |
| 11774<sub>(1,9,11,19,20)</sub> | (123,020) |
| 11775<sub>(1,9,11,19,21)</sub> | (132,010) |
| 11776<sub>(1,9,11,20,21)</sub> | (312,210) |
| 11784<sub>(1,9,12,13,21)</sub> | (312,210) |
| 11800<sub>(1,9,12,16,19)</sub> | (132,010) |
| 11802<sub>(1,9,12,16,21)</sub> | (132,010) |
| 11811<sub>(1,9,12,19,21)</sub> | (132,010) |
| 11812<sub>(1,9,12,20,21)</sub> | (312,210) |
| 11826<sub>(1,9,13,16,17)</sub> | (123,000) |
| 11827<sub>(1,9,13,16,18)</sub> | (123,010) |
| 11828<sub>(1,9,13,16,19)</sub> | (123,020) |
| 11879<sub>(1,9,16,17,20)</sub> | (123,000) |
| 11880<sub>(1,9,16,17,21)</sub> | (132,220) |
| 11882<sub>(1,9,16,18,20)</sub> | (123,010) |
| 11884<sub>(1,9,16,19,20)</sub> | (123,020) |
| 11885<sub>(1,9,16,19,21)</sub> | (132,010) |
| 11897<sub>(1,10,11,12,13)</sub> | (312,210) |
| 11900<sub>(1,10,11,12,16)</sub> | (132,010) |
| 11903<sub>(1,10,11,12,19)</sub> | (132,010) |
| 11904<sub>(1,10,11,12,20)</sub> | (312,210) |
| 11912<sub>(1,10,11,13,20)</sub> | (312,210) |
| 11913<sub>(1,10,11,13,21)</sub> | (312,210) |
| 11915<sub>(1,10,11,14,16)</sub> | (123,120) |
| 11918<sub>(1,10,11,14,19)</sub> | (123,120) |
| 11919<sub>(1,10,11,14,20)</sub> | (123,120) |
| 11930<sub>(1,10,11,16,20)</sub> | (123,120) |
| 11931<sub>(1,10,11,16,21)</sub> | (132,010) |
| 11939<sub>(1,10,11,19,20)</sub> | (123,120) |
| 11940<sub>(1,10,11,19,21)</sub> | (132,010) |
| 11941<sub>(1,10,11,20,21)</sub> | (312,210) |
| 11948<sub>(1,10,12,13,20)</sub> | (312,210) |
| 11949<sub>(1,10,12,13,21)</sub> | (312,210) |
| 11965<sub>(1,10,12,16,19)</sub> | (132,010) |
| 11967<sub>(1,10,12,16,21)</sub> | (132,010) |
| 11976<sub>(1,10,12,19,21)</sub> | (132,010) |
| 11977<sub>(1,10,12,20,21)</sub> | (312,210) |
| 11992<sub>(1,10,13,16,18)</sub> | (123,010) |
| 11994<sub>(1,10,13,16,20)</sub> | (123,010) |
| 12001<sub>(1,10,13,18,20)</sub> | (123,010) |
| 12005<sub>(1,10,13,20,21)</sub> | (312,210) |
| 12014<sub>(1,10,14,16,19)</sub> | (123,120) |
| 12015<sub>(1,10,14,16,20)</sub> | (123,120) |
| 12024<sub>(1,10,14,19,20)</sub> | (123,120) |
| 12026<sub>(1,10,14,20,21)</sub> | (312,010) |
| 12047<sub>(1,10,16,18,20)</sub> | (123,010) |
| 12048<sub>(1,10,16,18,21)</sub> | (132,000) |
| 12049<sub>(1,10,16,19,20)</sub> | (123,120) |
| 12050<sub>(1,10,16,19,21)</sub> | (132,010) |
| 12068<sub>(1,11,12,13,20)</sub> | (312,210) |
| 12069<sub>(1,11,12,13,21)</sub> | (312,210) |
| 12087<sub>(1,11,12,16,21)</sub> | (132,010) |
| 12096<sub>(1,11,12,19,21)</sub> | (132,010) |
| 12097<sub>(1,11,12,20,21)</sub> | (312,210) |
| 12114<sub>(1,11,13,16,20)</sub> | (123,020) |
| 12123<sub>(1,11,13,19,20)</sub> | (123,020) |
| 12125<sub>(1,11,13,20,21)</sub> | (312,210) |
| 12135<sub>(1,11,14,16,20)</sub> | (123,120) |
| 12144<sub>(1,11,14,19,20)</sub> | (123,120) |
| 12150<sub>(1,11,15,16,20)</sub> | (123,220) |
| 12159<sub>(1,11,15,19,20)</sub> | (123,220) |
| 12161<sub>(1,11,15,20,21)</sub> | (312,120) |
| 12209<sub>(1,12,13,20,21)</sub> | (312,210) |
| 12254<sub>(1,12,16,19,21)</sub> | (132,010) |
| 12304<sub>(1,13,16,17,20)</sub> | (123,000) |
| 12307<sub>(1,13,16,18,20)</sub> | (123,010) |
| 12309<sub>(1,13,16,19,20)</sub> | (123,020) |
| 12344<sub>(1,14,16,19,20)</sub> | (123,120) |
| 12364<sub>(1,15,16,19,20)</sub> | (123,220) |
| 12395<sub>(2,3,4,5,9)</sub> | (312,200) |
| 12396<sub>(2,3,4,5,10)</sub> | (132,000) |
| 12399<sub>(2,3,4,5,13)</sub> | (312,200) |
| 12402<sub>(2,3,4,5,16)</sub> | (132,000) |
| 12404<sub>(2,3,4,5,18)</sub> | (132,000) |
| 12406<sub>(2,3,4,5,20)</sub> | (312,200) |
| 12411<sub>(2,3,4,6,10)</sub> | (312,010) |
| 12412<sub>(2,3,4,6,11)</sub> | (132,110) |
| 12415<sub>(2,3,4,6,14)</sub> | (312,010) |
| 12417<sub>(2,3,4,6,16)</sub> | (132,110) |
| 12420<sub>(2,3,4,6,19)</sub> | (132,110) |
| 12421<sub>(2,3,4,6,20)</sub> | (312,010) |
| 12424<sub>(2,3,4,7,9)</sub> | (132,220) |
| 12426<sub>(2,3,4,7,11)</sub> | (312,120) |
| 12430<sub>(2,3,4,7,15)</sub> | (312,120) |
| 12431<sub>(2,3,4,7,16)</sub> | (132,220) |
| 12432<sub>(2,3,4,7,17)</sub> | (132,220) |
| 12435<sub>(2,3,4,7,20)</sub> | (312,120) |
| 12453<sub>(2,3,4,9,13)</sub> | (312,200) |
| 12456<sub>(2,3,4,9,16)</sub> | (132,220) |
| 12457<sub>(2,3,4,9,17)</sub> | (132,220) |
| 12460<sub>(2,3,4,9,20)</sub> | (312,200) |
| 12465<sub>(2,3,4,10,14)</sub> | (312,010) |
| 12467<sub>(2,3,4,10,16)</sub> | (132,000) |
| 12469<sub>(2,3,4,10,18)</sub> | (132,000) |
| 12471<sub>(2,3,4,10,20)</sub> | (312,010) |
| 12476<sub>(2,3,4,11,15)</sub> | (312,120) |
| 12477<sub>(2,3,4,11,16)</sub> | (132,110) |
| 12480<sub>(2,3,4,11,19)</sub> | (132,110) |
| 12481<sub>(2,3,4,11,20)</sub> | (312,120) |
| 12498<sub>(2,3,4,13,20)</sub> | (312,200) |
| 12505<sub>(2,3,4,14,20)</sub> | (312,010) |
| 12511<sub>(2,3,4,15,20)</sub> | (312,120) |
| 12513<sub>(2,3,4,16,17)</sub> | (132,220) |
| 12514<sub>(2,3,4,16,18)</sub> | (132,000) |
| 12515<sub>(2,3,4,16,19)</sub> | (132,110) |
| 12531<sub>(2,3,5,6,10)</sub> | (123,110) |
| 12535<sub>(2,3,5,6,14)</sub> | (123,110) |
| 12537<sub>(2,3,5,6,16)</sub> | (123,110) |
| 12539<sub>(2,3,5,6,18)</sub> | (123,110) |
| 12541<sub>(2,3,5,6,20)</sub> | (123,110) |
| 12573<sub>(2,3,5,9,13)</sub> | (312,200) |
| 12580<sub>(2,3,5,9,20)</sub> | (312,200) |
| 12581<sub>(2,3,5,9,21)</sub> | (312,200) |
| 12585<sub>(2,3,5,10,14)</sub> | (123,110) |
| 12591<sub>(2,3,5,10,20)</sub> | (123,110) |
| 12592<sub>(2,3,5,10,21)</sub> | (132,000) |
| 12618<sub>(2,3,5,13,20)</sub> | (312,200) |
| 12619<sub>(2,3,5,13,21)</sub> | (312,200) |
| 12621<sub>(2,3,5,14,16)</sub> | (123,110) |
| 12623<sub>(2,3,5,14,18)</sub> | (123,110) |
| 12625<sub>(2,3,5,14,20)</sub> | (123,110) |
| 12636<sub>(2,3,5,16,20)</sub> | (123,110) |
| 12637<sub>(2,3,5,16,21)</sub> | (132,000) |
| 12643<sub>(2,3,5,18,20)</sub> | (123,110) |
| 12644<sub>(2,3,5,18,21)</sub> | (132,000) |
| 12647<sub>(2,3,5,20,21)</sub> | (312,200) |
| 12692<sub>(2,3,6,10,16)</sub> | (123,110) |
| 12694<sub>(2,3,6,10,18)</sub> | (123,110) |
| 12697<sub>(2,3,6,10,21)</sub> | (312,010) |
| 12702<sub>(2,3,6,11,16)</sub> | (132,110) |
| 12705<sub>(2,3,6,11,19)</sub> | (132,110) |
| 12707<sub>(2,3,6,11,21)</sub> | (132,110) |
| 12726<sub>(2,3,6,14,16)</sub> | (123,110) |
| 12728<sub>(2,3,6,14,18)</sub> | (123,110) |
| 12731<sub>(2,3,6,14,21)</sub> | (312,010) |
| 12739<sub>(2,3,6,16,18)</sub> | (123,110) |
| 12740<sub>(2,3,6,16,19)</sub> | (132,110) |
| 12741<sub>(2,3,6,16,20)</sub> | (123,110) |
| 12742<sub>(2,3,6,16,21)</sub> | (132,110) |
| 12748<sub>(2,3,6,18,20)</sub> | (123,110) |
| 12751<sub>(2,3,6,19,21)</sub> | (132,110) |
| 12752<sub>(2,3,6,20,21)</sub> | (312,010) |
| 12767<sub>(2,3,7,9,11)</sub> | (123,200) |
| 12771<sub>(2,3,7,9,15)</sub> | (123,200) |
| 12776<sub>(2,3,7,9,20)</sub> | (123,200) |
| 12777<sub>(2,3,7,9,21)</sub> | (132,220) |
| 12793<sub>(2,3,7,11,16)</sub> | (123,200) |
| 12794<sub>(2,3,7,11,17)</sub> | (123,200) |
| 12798<sub>(2,3,7,11,21)</sub> | (312,120) |
| 12823<sub>(2,3,7,15,16)</sub> | (123,200) |
| 12824<sub>(2,3,7,15,17)</sub> | (123,200) |
| 12828<sub>(2,3,7,15,21)</sub> | (312,120) |
| 12832<sub>(2,3,7,16,20)</sub> | (123,200) |
| 12833<sub>(2,3,7,16,21)</sub> | (132,220) |
| 12836<sub>(2,3,7,17,20)</sub> | (123,200) |
| 12837<sub>(2,3,7,17,21)</sub> | (132,220) |
| 12843<sub>(2,3,7,20,21)</sub> | (312,120) |
| 12936<sub>(2,3,9,11,15)</sub> | (123,200) |
| 12937<sub>(2,3,9,11,16)</sub> | (123,200) |
| 12938<sub>(2,3,9,11,17)</sub> | (123,200) |
| 12941<sub>(2,3,9,11,20)</sub> | (123,200) |
| 12958<sub>(2,3,9,13,20)</sub> | (312,200) |
| 12959<sub>(2,3,9,13,21)</sub> | (312,200) |
| 12967<sub>(2,3,9,15,16)</sub> | (123,200) |
| 12968<sub>(2,3,9,15,17)</sub> | (123,200) |
| 12971<sub>(2,3,9,15,20)</sub> | (123,200) |
| 12976<sub>(2,3,9,16,20)</sub> | (123,200) |
| 12977<sub>(2,3,9,16,21)</sub> | (132,220) |
| 12980<sub>(2,3,9,17,20)</sub> | (123,200) |
| 12981<sub>(2,3,9,17,21)</sub> | (132,220) |
| 12987<sub>(2,3,9,20,21)</sub> | (312,200) |
| 13016<sub>(2,3,10,14,16)</sub> | (123,110) |
| 13018<sub>(2,3,10,14,18)</sub> | (123,110) |
| 13021<sub>(2,3,10,14,21)</sub> | (312,010) |
| 13031<sub>(2,3,10,16,20)</sub> | (123,110) |
| 13032<sub>(2,3,10,16,21)</sub> | (132,000) |
| 13038<sub>(2,3,10,18,20)</sub> | (123,110) |
| 13039<sub>(2,3,10,18,21)</sub> | (132,000) |
| 13042<sub>(2,3,10,20,21)</sub> | (312,010) |
| 13067<sub>(2,3,11,15,16)</sub> | (123,200) |
| 13068<sub>(2,3,11,15,17)</sub> | (123,200) |
| 13072<sub>(2,3,11,15,21)</sub> | (312,120) |
| 13073<sub>(2,3,11,16,17)</sub> | (123,200) |
| 13075<sub>(2,3,11,16,19)</sub> | (132,110) |
| 13076<sub>(2,3,11,16,20)</sub> | (123,200) |
| 13077<sub>(2,3,11,16,21)</sub> | (132,110) |
| 13080<sub>(2,3,11,17,20)</sub> | (123,200) |
| 13086<sub>(2,3,11,19,21)</sub> | (132,110) |
| 13087<sub>(2,3,11,20,21)</sub> | (312,120) |
| 13151<sub>(2,3,13,20,21)</sub> | (312,200) |
| 13159<sub>(2,3,14,16,18)</sub> | (123,110) |
| 13161<sub>(2,3,14,16,20)</sub> | (123,110) |
| 13168<sub>(2,3,14,18,20)</sub> | (123,110) |
| 13172<sub>(2,3,14,20,21)</sub> | (312,010) |
| 13173<sub>(2,3,15,16,17)</sub> | (123,200) |
| 13176<sub>(2,3,15,16,20)</sub> | (123,200) |
| 13180<sub>(2,3,15,17,20)</sub> | (123,200) |
| 13187<sub>(2,3,15,20,21)</sub> | (312,120) |
| 13190<sub>(2,3,16,17,20)</sub> | (123,200) |
| 13191<sub>(2,3,16,17,21)</sub> | (132,220) |
| 13193<sub>(2,3,16,18,20)</sub> | (123,110) |
| 13194<sub>(2,3,16,18,21)</sub> | (132,000) |
| 13196<sub>(2,3,16,19,21)</sub> | (132,110) |
| 13253<sub>(2,4,5,9,13)</sub> | (312,200) |
| 13260<sub>(2,4,5,9,20)</sub> | (312,200) |
| 13261<sub>(2,4,5,9,21)</sub> | (312,200) |
| 13267<sub>(2,4,5,10,16)</sub> | (132,000) |
| 13269<sub>(2,4,5,10,18)</sub> | (132,000) |
| 13272<sub>(2,4,5,10,21)</sub> | (132,000) |
| 13298<sub>(2,4,5,13,20)</sub> | (312,200) |
| 13299<sub>(2,4,5,13,21)</sub> | (312,200) |
| 13314<sub>(2,4,5,16,18)</sub> | (132,000) |
| 13317<sub>(2,4,5,16,21)</sub> | (132,000) |
| 13324<sub>(2,4,5,18,21)</sub> | (132,000) |
| 13327<sub>(2,4,5,20,21)</sub> | (312,200) |
| 13377<sub>(2,4,6,10,21)</sub> | (312,010) |
| 13382<sub>(2,4,6,11,16)</sub> | (132,110) |
| 13385<sub>(2,4,6,11,19)</sub> | (132,110) |
| 13387<sub>(2,4,6,11,21)</sub> | (132,110) |
| 13411<sub>(2,4,6,14,21)</sub> | (312,010) |
| 13420<sub>(2,4,6,16,19)</sub> | (132,110) |
| 13422<sub>(2,4,6,16,21)</sub> | (132,110) |
| 13431<sub>(2,4,6,19,21)</sub> | (132,110) |
| 13432<sub>(2,4,6,20,21)</sub> | (312,010) |
| 13457<sub>(2,4,7,9,21)</sub> | (132,220) |
| 13472<sub>(2,4,7,11,15)</sub> | (312,120) |
| 13477<sub>(2,4,7,11,20)</sub> | (312,120) |
| 13478<sub>(2,4,7,11,21)</sub> | (312,120) |
| 13507<sub>(2,4,7,15,20)</sub> | (312,120) |
| 13508<sub>(2,4,7,15,21)</sub> | (312,120) |
| 13513<sub>(2,4,7,16,21)</sub> | (132,220) |
| 13517<sub>(2,4,7,17,21)</sub> | (132,220) |
| 13523<sub>(2,4,7,20,21)</sub> | (312,120) |
| 13638<sub>(2,4,9,13,20)</sub> | (312,200) |
| 13639<sub>(2,4,9,13,21)</sub> | (312,200) |
| 13657<sub>(2,4,9,16,21)</sub> | (132,220) |
| 13661<sub>(2,4,9,17,21)</sub> | (132,220) |
| 13667<sub>(2,4,9,20,21)</sub> | (312,200) |
| 13701<sub>(2,4,10,14,21)</sub> | (312,010) |
| 13709<sub>(2,4,10,16,18)</sub> | (132,000) |
| 13712<sub>(2,4,10,16,21)</sub> | (132,000) |
| 13719<sub>(2,4,10,18,21)</sub> | (132,000) |
| 13722<sub>(2,4,10,20,21)</sub> | (312,010) |
| 13751<sub>(2,4,11,15,20)</sub> | (312,120) |
| 13752<sub>(2,4,11,15,21)</sub> | (312,120) |
| 13755<sub>(2,4,11,16,19)</sub> | (132,110) |
| 13757<sub>(2,4,11,16,21)</sub> | (132,110) |
| 13766<sub>(2,4,11,19,21)</sub> | (132,110) |
| 13767<sub>(2,4,11,20,21)</sub> | (312,120) |
| 13831<sub>(2,4,13,20,21)</sub> | (312,200) |
| 13852<sub>(2,4,14,20,21)</sub> | (312,010) |
| 13867<sub>(2,4,15,20,21)</sub> | (312,120) |
| 13871<sub>(2,4,16,17,21)</sub> | (132,220) |
| 13874<sub>(2,4,16,18,21)</sub> | (132,000) |
| 13876<sub>(2,4,16,19,21)</sub> | (132,110) |
| 13889<sub>(2,5,6,7,9)</sub> | (132,020) |
| 13890<sub>(2,5,6,7,10)</sub> | (312,000) |
| 13894<sub>(2,5,6,7,14)</sub> | (312,000) |
| 13896<sub>(2,5,6,7,16)</sub> | (132,020) |
| 13897<sub>(2,5,6,7,17)</sub> | (132,020) |
| 13900<sub>(2,5,6,7,20)</sub> | (312,000) |
| 13902<sub>(2,5,6,8,9)</sub> | (132,020) |
| 13903<sub>(2,5,6,8,10)</sub> | (312,000) |
| 13907<sub>(2,5,6,8,14)</sub> | (312,000) |
| 13909<sub>(2,5,6,8,16)</sub> | (132,020) |
| 13910<sub>(2,5,6,8,17)</sub> | (132,020) |
| 13913<sub>(2,5,6,8,20)</sub> | (312,000) |
| 13921<sub>(2,5,6,9,16)</sub> | (132,020) |
| 13922<sub>(2,5,6,9,17)</sub> | (132,020) |
| 13926<sub>(2,5,6,9,21)</sub> | (132,020) |
| 13932<sub>(2,5,6,10,16)</sub> | (123,110) |
| 13934<sub>(2,5,6,10,18)</sub> | (123,110) |
| 13937<sub>(2,5,6,10,21)</sub> | (312,000) |
| 13966<sub>(2,5,6,14,16)</sub> | (123,110) |
| 13968<sub>(2,5,6,14,18)</sub> | (123,110) |
| 13971<sub>(2,5,6,14,21)</sub> | (312,000) |
| 13978<sub>(2,5,6,16,17)</sub> | (132,020) |
| 13979<sub>(2,5,6,16,18)</sub> | (123,110) |
| 13981<sub>(2,5,6,16,20)</sub> | (123,110) |
| 13982<sub>(2,5,6,16,21)</sub> | (132,020) |
| 13986<sub>(2,5,6,17,21)</sub> | (132,020) |
| 13988<sub>(2,5,6,18,20)</sub> | (123,110) |
| 13992<sub>(2,5,6,20,21)</sub> | (312,000) |
| 13993<sub>(2,5,7,8,9)</sub> | (132,020) |
| 13994<sub>(2,5,7,8,10)</sub> | (312,000) |
| 13998<sub>(2,5,7,8,14)</sub> | (312,000) |
| 14000<sub>(2,5,7,8,16)</sub> | (132,020) |
| 14001<sub>(2,5,7,8,17)</sub> | (132,020) |
| 14004<sub>(2,5,7,8,20)</sub> | (312,000) |
| 14009<sub>(2,5,7,9,13)</sub> | (123,000) |
| 14016<sub>(2,5,7,9,20)</sub> | (123,000) |
| 14017<sub>(2,5,7,9,21)</sub> | (132,020) |
| 14021<sub>(2,5,7,10,14)</sub> | (312,000) |
| 14027<sub>(2,5,7,10,20)</sub> | (312,000) |
| 14028<sub>(2,5,7,10,21)</sub> | (312,000) |
| 14050<sub>(2,5,7,13,16)</sub> | (123,000) |
| 14051<sub>(2,5,7,13,17)</sub> | (123,000) |
| 14054<sub>(2,5,7,13,20)</sub> | (123,000) |
| 14061<sub>(2,5,7,14,20)</sub> | (312,000) |
| 14062<sub>(2,5,7,14,21)</sub> | (312,000) |
| 14072<sub>(2,5,7,16,20)</sub> | (123,000) |
| 14073<sub>(2,5,7,16,21)</sub> | (132,020) |
| 14076<sub>(2,5,7,17,20)</sub> | (123,000) |
| 14077<sub>(2,5,7,17,21)</sub> | (132,020) |
| 14083<sub>(2,5,7,20,21)</sub> | (312,000) |
| 14090<sub>(2,5,8,9,16)</sub> | (132,020) |
| 14091<sub>(2,5,8,9,17)</sub> | (132,020) |
| 14095<sub>(2,5,8,9,21)</sub> | (132,020) |
| 14099<sub>(2,5,8,10,14)</sub> | (312,000) |
| 14105<sub>(2,5,8,10,20)</sub> | (312,000) |
| 14106<sub>(2,5,8,10,21)</sub> | (312,000) |
| 14139<sub>(2,5,8,14,20)</sub> | (312,000) |
| 14140<sub>(2,5,8,14,21)</sub> | (312,000) |
| 14147<sub>(2,5,8,16,17)</sub> | (132,020) |
| 14151<sub>(2,5,8,16,21)</sub> | (132,020) |
| 14155<sub>(2,5,8,17,21)</sub> | (132,020) |
| 14161<sub>(2,5,8,20,21)</sub> | (312,000) |
| 14194<sub>(2,5,9,13,16)</sub> | (123,000) |
| 14195<sub>(2,5,9,13,17)</sub> | (123,000) |
| 14199<sub>(2,5,9,13,21)</sub> | (312,200) |
| 14216<sub>(2,5,9,16,20)</sub> | (123,000) |
| 14217<sub>(2,5,9,16,21)</sub> | (132,020) |
| 14220<sub>(2,5,9,17,20)</sub> | (123,000) |
| 14221<sub>(2,5,9,17,21)</sub> | (132,020) |
| 14227<sub>(2,5,9,20,21)</sub> | (312,200) |
| 14256<sub>(2,5,10,14,16)</sub> | (123,110) |
| 14258<sub>(2,5,10,14,18)</sub> | (123,110) |
| 14261<sub>(2,5,10,14,21)</sub> | (312,000) |
| 14271<sub>(2,5,10,16,20)</sub> | (123,110) |
| 14272<sub>(2,5,10,16,21)</sub> | (132,000) |
| 14278<sub>(2,5,10,18,20)</sub> | (123,110) |
| 14279<sub>(2,5,10,18,21)</sub> | (132,000) |
| 14282<sub>(2,5,10,20,21)</sub> | (312,000) |
| 14377<sub>(2,5,13,16,17)</sub> | (123,000) |
| 14380<sub>(2,5,13,16,20)</sub> | (123,000) |
| 14384<sub>(2,5,13,17,20)</sub> | (123,000) |
| 14391<sub>(2,5,13,20,21)</sub> | (312,200) |
| 14399<sub>(2,5,14,16,18)</sub> | (123,110) |
| 14401<sub>(2,5,14,16,20)</sub> | (123,110) |
| 14408<sub>(2,5,14,18,20)</sub> | (123,110) |
| 14412<sub>(2,5,14,20,21)</sub> | (312,000) |
| 14430<sub>(2,5,16,17,20)</sub> | (123,000) |
| 14431<sub>(2,5,16,17,21)</sub> | (132,020) |
| 14433<sub>(2,5,16,18,20)</sub> | (123,110) |
| 14434<sub>(2,5,16,18,21)</sub> | (132,000) |
| 14448<sub>(2,6,7,8,9)</sub> | (132,020) |
| 14449<sub>(2,6,7,8,10)</sub> | (312,000) |
| 14453<sub>(2,6,7,8,14)</sub> | (312,000) |
| 14455<sub>(2,6,7,8,16)</sub> | (132,020) |
| 14456<sub>(2,6,7,8,17)</sub> | (132,020) |
| 14459<sub>(2,6,7,8,20)</sub> | (312,000) |
| 14461<sub>(2,6,7,9,10)</sub> | (123,100) |
| 14465<sub>(2,6,7,9,14)</sub> | (123,100) |
| 14471<sub>(2,6,7,9,20)</sub> | (123,100) |
| 14472<sub>(2,6,7,9,21)</sub> | (132,020) |
| 14478<sub>(2,6,7,10,16)</sub> | (123,100) |
| 14479<sub>(2,6,7,10,17)</sub> | (123,100) |
| 14483<sub>(2,6,7,10,21)</sub> | (312,000) |
| 14512<sub>(2,6,7,14,16)</sub> | (123,100) |
| 14513<sub>(2,6,7,14,17)</sub> | (123,100) |
| 14517<sub>(2,6,7,14,21)</sub> | (312,000) |
| 14527<sub>(2,6,7,16,20)</sub> | (123,100) |
| 14528<sub>(2,6,7,16,21)</sub> | (132,020) |
| 14531<sub>(2,6,7,17,20)</sub> | (123,100) |
| 14532<sub>(2,6,7,17,21)</sub> | (132,020) |
| 14538<sub>(2,6,7,20,21)</sub> | (312,000) |
| 14545<sub>(2,6,8,9,16)</sub> | (132,020) |
| 14546<sub>(2,6,8,9,17)</sub> | (132,020) |
| 14550<sub>(2,6,8,9,21)</sub> | (132,020) |
| 14561<sub>(2,6,8,10,21)</sub> | (312,000) |
| 14595<sub>(2,6,8,14,21)</sub> | (312,000) |
| 14602<sub>(2,6,8,16,17)</sub> | (132,020) |
| 14606<sub>(2,6,8,16,21)</sub> | (132,020) |
| 14610<sub>(2,6,8,17,21)</sub> | (132,020) |
| 14616<sub>(2,6,8,20,21)</sub> | (312,000) |
| 14617<sub>(2,6,9,10,11)</sub> | (312,020) |
| 14618<sub>(2,6,9,10,12)</sub> | (312,020) |
| 14622<sub>(2,6,9,10,16)</sub> | (123,100) |
| 14623<sub>(2,6,9,10,17)</sub> | (123,100) |
| 14627<sub>(2,6,9,10,21)</sub> | (312,020) |
| 14628<sub>(2,6,9,11,12)</sub> | (312,020) |
| 14630<sub>(2,6,9,11,14)</sub> | (312,020) |
| 14636<sub>(2,6,9,11,20)</sub> | (312,020) |
| 14637<sub>(2,6,9,11,21)</sub> | (312,020) |
| 14639<sub>(2,6,9,12,14)</sub> | (312,020) |
| 14645<sub>(2,6,9,12,20)</sub> | (312,020) |
| 14646<sub>(2,6,9,12,21)</sub> | (312,020) |
| 14656<sub>(2,6,9,14,16)</sub> | (123,100) |
| 14657<sub>(2,6,9,14,17)</sub> | (123,100) |
| 14661<sub>(2,6,9,14,21)</sub> | (312,020) |
| 14671<sub>(2,6,9,16,20)</sub> | (123,100) |
| 14672<sub>(2,6,9,16,21)</sub> | (132,020) |
| 14675<sub>(2,6,9,17,20)</sub> | (123,100) |
| 14676<sub>(2,6,9,17,21)</sub> | (132,020) |
| 14682<sub>(2,6,9,20,21)</sub> | (312,020) |
| 14683<sub>(2,6,10,11,12)</sub> | (312,020) |
| 14687<sub>(2,6,10,11,16)</sub> | (123,120) |
| 14690<sub>(2,6,10,11,19)</sub> | (123,120) |
| 14692<sub>(2,6,10,11,21)</sub> | (312,020) |
| 14701<sub>(2,6,10,12,21)</sub> | (312,020) |
| 14723<sub>(2,6,10,16,17)</sub> | (123,100) |
| 14724<sub>(2,6,10,16,18)</sub> | (123,110) |
| 14725<sub>(2,6,10,16,19)</sub> | (123,120) |
| 14739<sub>(2,6,11,12,14)</sub> | (312,020) |
| 14745<sub>(2,6,11,12,20)</sub> | (312,020) |
| 14746<sub>(2,6,11,12,21)</sub> | (312,020) |
| 14756<sub>(2,6,11,14,16)</sub> | (123,120) |
| 14759<sub>(2,6,11,14,19)</sub> | (123,120) |
| 14761<sub>(2,6,11,14,21)</sub> | (312,020) |
| 14771<sub>(2,6,11,16,20)</sub> | (123,120) |
| 14772<sub>(2,6,11,16,21)</sub> | (132,110) |
| 14780<sub>(2,6,11,19,20)</sub> | (123,120) |
| 14781<sub>(2,6,11,19,21)</sub> | (132,110) |
| 14782<sub>(2,6,11,20,21)</sub> | (312,020) |
| 14797<sub>(2,6,12,14,21)</sub> | (312,020) |
| 14818<sub>(2,6,12,20,21)</sub> | (312,020) |
| 14853<sub>(2,6,14,16,17)</sub> | (123,100) |
| 14854<sub>(2,6,14,16,18)</sub> | (123,110) |
| 14855<sub>(2,6,14,16,19)</sub> | (123,120) |
| 14885<sub>(2,6,16,17,20)</sub> | (123,100) |
| 14886<sub>(2,6,16,17,21)</sub> | (132,020) |
| 14888<sub>(2,6,16,18,20)</sub> | (123,110) |
| 14890<sub>(2,6,16,19,20)</sub> | (123,120) |
| 14891<sub>(2,6,16,19,21)</sub> | (132,110) |
| 14914<sub>(2,7,8,9,21)</sub> | (132,020) |
| 14918<sub>(2,7,8,10,14)</sub> | (312,000) |
| 14924<sub>(2,7,8,10,20)</sub> | (312,000) |
| 14925<sub>(2,7,8,10,21)</sub> | (312,000) |
| 14958<sub>(2,7,8,14,20)</sub> | (312,000) |
| 14959<sub>(2,7,8,14,21)</sub> | (312,000) |
| 14970<sub>(2,7,8,16,21)</sub> | (132,020) |
| 14974<sub>(2,7,8,17,21)</sub> | (132,020) |
| 14980<sub>(2,7,8,20,21)</sub> | (312,000) |
| 14981<sub>(2,7,9,10,11)</sub> | (132,120) |
| 14982<sub>(2,7,9,10,12)</sub> | (132,120) |
| 14984<sub>(2,7,9,10,14)</sub> | (123,100) |
| 14990<sub>(2,7,9,10,20)</sub> | (123,100) |
| 14991<sub>(2,7,9,10,21)</sub> | (132,120) |
| 14992<sub>(2,7,9,11,12)</sub> | (132,120) |
| 14995<sub>(2,7,9,11,15)</sub> | (123,200) |
| 15000<sub>(2,7,9,11,20)</sub> | (123,200) |
| 15001<sub>(2,7,9,11,21)</sub> | (132,120) |
| 15010<sub>(2,7,9,12,21)</sub> | (132,120) |
| 15017<sub>(2,7,9,13,20)</sub> | (123,000) |
| 15024<sub>(2,7,9,14,20)</sub> | (123,100) |
| 15030<sub>(2,7,9,15,20)</sub> | (123,200) |
| 15047<sub>(2,7,10,11,12)</sub> | (132,120) |
| 15051<sub>(2,7,10,11,16)</sub> | (132,120) |
| 15052<sub>(2,7,10,11,17)</sub> | (132,120) |
| 15056<sub>(2,7,10,11,21)</sub> | (132,120) |
| 15060<sub>(2,7,10,12,16)</sub> | (132,120) |
| 15061<sub>(2,7,10,12,17)</sub> | (132,120) |
| 15065<sub>(2,7,10,12,21)</sub> | (132,120) |
| 15075<sub>(2,7,10,14,16)</sub> | (123,100) |
| 15076<sub>(2,7,10,14,17)</sub> | (123,100) |
| 15080<sub>(2,7,10,14,21)</sub> | (312,000) |
| 15090<sub>(2,7,10,16,20)</sub> | (123,100) |
| 15091<sub>(2,7,10,16,21)</sub> | (132,120) |
| 15094<sub>(2,7,10,17,20)</sub> | (123,100) |
| 15095<sub>(2,7,10,17,21)</sub> | (132,120) |
| 15101<sub>(2,7,10,20,21)</sub> | (312,000) |
| 15105<sub>(2,7,11,12,16)</sub> | (132,120) |
| 15106<sub>(2,7,11,12,17)</sub> | (132,120) |
| 15110<sub>(2,7,11,12,21)</sub> | (132,120) |
| 15126<sub>(2,7,11,15,16)</sub> | (123,200) |
| 15127<sub>(2,7,11,15,17)</sub> | (123,200) |
| 15131<sub>(2,7,11,15,21)</sub> | (312,120) |
| 15135<sub>(2,7,11,16,20)</sub> | (123,200) |
| 15136<sub>(2,7,11,16,21)</sub> | (132,120) |
| 15139<sub>(2,7,11,17,20)</sub> | (123,200) |
| 15140<sub>(2,7,11,17,21)</sub> | (132,120) |
| 15146<sub>(2,7,11,20,21)</sub> | (312,120) |
| 15172<sub>(2,7,12,16,21)</sub> | (132,120) |
| 15176<sub>(2,7,12,17,21)</sub> | (132,120) |
| 15199<sub>(2,7,13,16,20)</sub> | (123,000) |
| 15203<sub>(2,7,13,17,20)</sub> | (123,000) |
| 15220<sub>(2,7,14,16,20)</sub> | (123,100) |
| 15224<sub>(2,7,14,17,20)</sub> | (123,100) |
| 15231<sub>(2,7,14,20,21)</sub> | (312,000) |
| 15235<sub>(2,7,15,16,20)</sub> | (123,200) |
| 15239<sub>(2,7,15,17,20)</sub> | (123,200) |
| 15246<sub>(2,7,15,20,21)</sub> | (312,120) |
| 15322<sub>(2,8,9,16,21)</sub> | (132,020) |
| 15326<sub>(2,8,9,17,21)</sub> | (132,020) |
| 15366<sub>(2,8,10,14,21)</sub> | (312,000) |
| 15387<sub>(2,8,10,20,21)</sub> | (312,000) |
| 15517<sub>(2,8,14,20,21)</sub> | (312,000) |
| 15536<sub>(2,8,16,17,21)</sub> | (132,020) |
| 15555<sub>(2,9,10,11,14)</sub> | (312,020) |
| 15557<sub>(2,9,10,11,16)</sub> | (132,120) |
| 15558<sub>(2,9,10,11,17)</sub> | (132,120) |
| 15561<sub>(2,9,10,11,20)</sub> | (312,020) |
| 15564<sub>(2,9,10,12,14)</sub> | (312,020) |
| 15566<sub>(2,9,10,12,16)</sub> | (132,120) |
| 15567<sub>(2,9,10,12,17)</sub> | (132,120) |
| 15570<sub>(2,9,10,12,20)</sub> | (312,020) |
| 15581<sub>(2,9,10,14,16)</sub> | (123,100) |
| 15582<sub>(2,9,10,14,17)</sub> | (123,100) |
| 15586<sub>(2,9,10,14,21)</sub> | (312,020) |
| 15596<sub>(2,9,10,16,20)</sub> | (123,100) |
| 15597<sub>(2,9,10,16,21)</sub> | (132,120) |
| 15600<sub>(2,9,10,17,20)</sub> | (123,100) |
| 15601<sub>(2,9,10,17,21)</sub> | (132,120) |
| 15607<sub>(2,9,10,20,21)</sub> | (312,020) |
| 15609<sub>(2,9,11,12,14)</sub> | (312,020) |
| 15611<sub>(2,9,11,12,16)</sub> | (132,120) |
| 15612<sub>(2,9,11,12,17)</sub> | (132,120) |
| 15615<sub>(2,9,11,12,20)</sub> | (312,020) |
| 15630<sub>(2,9,11,14,20)</sub> | (312,020) |
| 15631<sub>(2,9,11,14,21)</sub> | (312,020) |
| 15632<sub>(2,9,11,15,16)</sub> | (123,200) |
| 15633<sub>(2,9,11,15,17)</sub> | (123,200) |
| 15636<sub>(2,9,11,15,20)</sub> | (123,200) |
| 15641<sub>(2,9,11,16,20)</sub> | (123,200) |
| 15642<sub>(2,9,11,16,21)</sub> | (132,120) |
| 15645<sub>(2,9,11,17,20)</sub> | (123,200) |
| 15646<sub>(2,9,11,17,21)</sub> | (132,120) |
| 15652<sub>(2,9,11,20,21)</sub> | (312,020) |
| 15666<sub>(2,9,12,14,20)</sub> | (312,020) |
| 15667<sub>(2,9,12,14,21)</sub> | (312,020) |
| 15678<sub>(2,9,12,16,21)</sub> | (132,120) |
| 15682<sub>(2,9,12,17,21)</sub> | (132,120) |
| 15688<sub>(2,9,12,20,21)</sub> | (312,020) |
| 15705<sub>(2,9,13,16,20)</sub> | (123,000) |
| 15709<sub>(2,9,13,17,20)</sub> | (123,000) |
| 15716<sub>(2,9,13,20,21)</sub> | (312,200) |
| 15726<sub>(2,9,14,16,20)</sub> | (123,100) |
| 15730<sub>(2,9,14,17,20)</sub> | (123,100) |
| 15737<sub>(2,9,14,20,21)</sub> | (312,020) |
| 15741<sub>(2,9,15,16,20)</sub> | (123,200) |
| 15745<sub>(2,9,15,17,20)</sub> | (123,200) |
| 15774<sub>(2,10,11,12,14)</sub> | (312,020) |
| 15776<sub>(2,10,11,12,16)</sub> | (132,120) |
| 15777<sub>(2,10,11,12,17)</sub> | (132,120) |
| 15780<sub>(2,10,11,12,20)</sub> | (312,020) |
| 15791<sub>(2,10,11,14,16)</sub> | (123,120) |
| 15794<sub>(2,10,11,14,19)</sub> | (123,120) |
| 15796<sub>(2,10,11,14,21)</sub> | (312,020) |
| 15803<sub>(2,10,11,16,17)</sub> | (132,120) |
| 15805<sub>(2,10,11,16,19)</sub> | (123,120) |
| 15806<sub>(2,10,11,16,20)</sub> | (123,120) |
| 15807<sub>(2,10,11,16,21)</sub> | (132,120) |
| 15811<sub>(2,10,11,17,21)</sub> | (132,120) |
| 15815<sub>(2,10,11,19,20)</sub> | (123,120) |
| 15817<sub>(2,10,11,20,21)</sub> | (312,020) |
| 15832<sub>(2,10,12,14,21)</sub> | (312,020) |
| 15839<sub>(2,10,12,16,17)</sub> | (132,120) |
| 15843<sub>(2,10,12,16,21)</sub> | (132,120) |
| 15847<sub>(2,10,12,17,21)</sub> | (132,120) |
| 15853<sub>(2,10,12,20,21)</sub> | (312,020) |
| 15888<sub>(2,10,14,16,17)</sub> | (123,100) |
| 15889<sub>(2,10,14,16,18)</sub> | (123,110) |
| 15890<sub>(2,10,14,16,19)</sub> | (123,120) |
| 15920<sub>(2,10,16,17,20)</sub> | (123,100) |
| 15921<sub>(2,10,16,17,21)</sub> | (132,120) |
| 15923<sub>(2,10,16,18,20)</sub> | (123,110) |
| 15924<sub>(2,10,16,18,21)</sub> | (132,000) |
| 15925<sub>(2,10,16,19,20)</sub> | (123,120) |
| 15951<sub>(2,11,12,14,20)</sub> | (312,020) |
| 15952<sub>(2,11,12,14,21)</sub> | (312,020) |
| 15959<sub>(2,11,12,16,17)</sub> | (132,120) |
| 15963<sub>(2,11,12,16,21)</sub> | (132,120) |
| 15967<sub>(2,11,12,17,21)</sub> | (132,120) |
| 15973<sub>(2,11,12,20,21)</sub> | (312,020) |
| 16010<sub>(2,11,14,16,19)</sub> | (123,120) |
| 16011<sub>(2,11,14,16,20)</sub> | (123,120) |
| 16020<sub>(2,11,14,19,20)</sub> | (123,120) |
| 16022<sub>(2,11,14,20,21)</sub> | (312,020) |
| 16023<sub>(2,11,15,16,17)</sub> | (123,200) |
| 16026<sub>(2,11,15,16,20)</sub> | (123,200) |
| 16030<sub>(2,11,15,17,20)</sub> | (123,200) |
| 16037<sub>(2,11,15,20,21)</sub> | (312,120) |
| 16040<sub>(2,11,16,17,20)</sub> | (123,200) |
| 16041<sub>(2,11,16,17,21)</sub> | (132,120) |
| 16045<sub>(2,11,16,19,20)</sub> | (123,120) |
| 16046<sub>(2,11,16,19,21)</sub> | (132,110) |
| 16106<sub>(2,12,14,20,21)</sub> | (312,020) |
| 16125<sub>(2,12,16,17,21)</sub> | (132,120) |
| 16180<sub>(2,13,16,17,20)</sub> | (123,000) |
| 16215<sub>(2,14,16,17,20)</sub> | (123,100) |
| 16218<sub>(2,14,16,18,20)</sub> | (123,110) |
| 16220<sub>(2,14,16,19,20)</sub> | (123,120) |
| 16235<sub>(2,15,16,17,20)</sub> | (123,200) |
| 16313<sub>(3,4,5,9,13)</sub> | (312,200) |
| 16320<sub>(3,4,5,9,20)</sub> | (312,200) |
| 16321<sub>(3,4,5,9,21)</sub> | (312,200) |
| 16332<sub>(3,4,5,10,21)</sub> | (132,000) |
| 16358<sub>(3,4,5,13,20)</sub> | (312,200) |
| 16359<sub>(3,4,5,13,21)</sub> | (312,200) |
| 16377<sub>(3,4,5,16,21)</sub> | (132,000) |
| 16384<sub>(3,4,5,18,21)</sub> | (132,000) |
| 16387<sub>(3,4,5,20,21)</sub> | (312,200) |
| 16430<sub>(3,4,6,10,14)</sub> | (312,010) |
| 16436<sub>(3,4,6,10,20)</sub> | (312,010) |
| 16437<sub>(3,4,6,10,21)</sub> | (312,010) |
| 16442<sub>(3,4,6,11,16)</sub> | (132,110) |
| 16445<sub>(3,4,6,11,19)</sub> | (132,110) |
| 16447<sub>(3,4,6,11,21)</sub> | (132,110) |
| 16470<sub>(3,4,6,14,20)</sub> | (312,010) |
| 16471<sub>(3,4,6,14,21)</sub> | (312,010) |
| 16480<sub>(3,4,6,16,19)</sub> | (132,110) |
| 16482<sub>(3,4,6,16,21)</sub> | (132,110) |
| 16491<sub>(3,4,6,19,21)</sub> | (132,110) |
| 16492<sub>(3,4,6,20,21)</sub> | (312,010) |
| 16512<sub>(3,4,7,9,16)</sub> | (132,220) |
| 16513<sub>(3,4,7,9,17)</sub> | (132,220) |
| 16517<sub>(3,4,7,9,21)</sub> | (132,220) |
| 16538<sub>(3,4,7,11,21)</sub> | (312,120) |
| 16568<sub>(3,4,7,15,21)</sub> | (312,120) |
| 16569<sub>(3,4,7,16,17)</sub> | (132,220) |
| 16573<sub>(3,4,7,16,21)</sub> | (132,220) |
| 16577<sub>(3,4,7,17,21)</sub> | (132,220) |
| 16583<sub>(3,4,7,20,21)</sub> | (312,120) |
| 16698<sub>(3,4,9,13,20)</sub> | (312,200) |
| 16699<sub>(3,4,9,13,21)</sub> | (312,200) |
| 16713<sub>(3,4,9,16,17)</sub> | (132,220) |
| 16717<sub>(3,4,9,16,21)</sub> | (132,220) |
| 16721<sub>(3,4,9,17,21)</sub> | (132,220) |
| 16727<sub>(3,4,9,20,21)</sub> | (312,200) |
| 16760<sub>(3,4,10,14,20)</sub> | (312,010) |
| 16761<sub>(3,4,10,14,21)</sub> | (312,010) |
| 16772<sub>(3,4,10,16,21)</sub> | (132,000) |
| 16779<sub>(3,4,10,18,21)</sub> | (132,000) |
| 16782<sub>(3,4,10,20,21)</sub> | (312,010) |
| 16812<sub>(3,4,11,15,21)</sub> | (312,120) |
| 16815<sub>(3,4,11,16,19)</sub> | (132,110) |
| 16817<sub>(3,4,11,16,21)</sub> | (132,110) |
| 16826<sub>(3,4,11,19,21)</sub> | (132,110) |
| 16827<sub>(3,4,11,20,21)</sub> | (312,120) |
| 16891<sub>(3,4,13,20,21)</sub> | (312,200) |
| 16912<sub>(3,4,14,20,21)</sub> | (312,010) |
| 16927<sub>(3,4,15,20,21)</sub> | (312,120) |
| 16931<sub>(3,4,16,17,21)</sub> | (132,220) |
| 16934<sub>(3,4,16,18,21)</sub> | (132,000) |
| 16936<sub>(3,4,16,19,21)</sub> | (132,110) |
| 16950<sub>(3,5,6,7,10)</sub> | (132,100) |
| 16951<sub>(3,5,6,7,11)</sub> | (312,110) |
| 16955<sub>(3,5,6,7,15)</sub> | (312,110) |
| 16956<sub>(3,5,6,7,16)</sub> | (132,100) |
| 16958<sub>(3,5,6,7,18)</sub> | (132,100) |
| 16960<sub>(3,5,6,7,20)</sub> | (312,110) |
| 16963<sub>(3,5,6,8,10)</sub> | (132,100) |
| 16964<sub>(3,5,6,8,11)</sub> | (312,110) |
| 16968<sub>(3,5,6,8,15)</sub> | (312,110) |
| 16969<sub>(3,5,6,8,16)</sub> | (132,100) |
| 16971<sub>(3,5,6,8,18)</sub> | (132,100) |
| 16973<sub>(3,5,6,8,20)</sub> | (312,110) |
| 16990<sub>(3,5,6,10,14)</sub> | (123,110) |
| 16996<sub>(3,5,6,10,20)</sub> | (123,110) |
| 16997<sub>(3,5,6,10,21)</sub> | (132,100) |
| 17001<sub>(3,5,6,11,15)</sub> | (312,110) |
| 17006<sub>(3,5,6,11,20)</sub> | (312,110) |
| 17007<sub>(3,5,6,11,21)</sub> | (312,110) |
| 17026<sub>(3,5,6,14,16)</sub> | (123,110) |
| 17028<sub>(3,5,6,14,18)</sub> | (123,110) |
| 17030<sub>(3,5,6,14,20)</sub> | (123,110) |
| 17036<sub>(3,5,6,15,20)</sub> | (312,110) |
| 17037<sub>(3,5,6,15,21)</sub> | (312,110) |
| 17041<sub>(3,5,6,16,20)</sub> | (123,110) |
| 17042<sub>(3,5,6,16,21)</sub> | (132,100) |
| 17048<sub>(3,5,6,18,20)</sub> | (123,110) |
| 17049<sub>(3,5,6,18,21)</sub> | (132,100) |
| 17052<sub>(3,5,6,20,21)</sub> | (312,110) |
| 17054<sub>(3,5,7,8,10)</sub> | (132,100) |
| 17055<sub>(3,5,7,8,11)</sub> | (312,110) |
| 17059<sub>(3,5,7,8,15)</sub> | (312,110) |
| 17060<sub>(3,5,7,8,16)</sub> | (132,100) |
| 17062<sub>(3,5,7,8,18)</sub> | (132,100) |
| 17064<sub>(3,5,7,8,20)</sub> | (312,110) |
| 17078<sub>(3,5,7,10,11)</sub> | (123,210) |
| 17082<sub>(3,5,7,10,15)</sub> | (123,210) |
| 17087<sub>(3,5,7,10,20)</sub> | (123,210) |
| 17088<sub>(3,5,7,10,21)</sub> | (132,100) |
| 17093<sub>(3,5,7,11,16)</sub> | (123,210) |
| 17095<sub>(3,5,7,11,18)</sub> | (123,210) |
| 17098<sub>(3,5,7,11,21)</sub> | (312,110) |
| 17123<sub>(3,5,7,15,16)</sub> | (123,210) |
| 17125<sub>(3,5,7,15,18)</sub> | (123,210) |
| 17128<sub>(3,5,7,15,21)</sub> | (312,110) |
| 17132<sub>(3,5,7,16,20)</sub> | (123,210) |
| 17133<sub>(3,5,7,16,21)</sub> | (132,100) |
| 17139<sub>(3,5,7,18,20)</sub> | (123,210) |
| 17140<sub>(3,5,7,18,21)</sub> | (132,100) |
| 17143<sub>(3,5,7,20,21)</sub> | (312,110) |
| 17166<sub>(3,5,8,10,21)</sub> | (132,100) |
| 17170<sub>(3,5,8,11,15)</sub> | (312,110) |
| 17175<sub>(3,5,8,11,20)</sub> | (312,110) |
| 17176<sub>(3,5,8,11,21)</sub> | (312,110) |
| 17205<sub>(3,5,8,15,20)</sub> | (312,110) |
| 17206<sub>(3,5,8,15,21)</sub> | (312,110) |
| 17211<sub>(3,5,8,16,21)</sub> | (132,100) |
| 17218<sub>(3,5,8,18,21)</sub> | (132,100) |
| 17221<sub>(3,5,8,20,21)</sub> | (312,110) |
| 17222<sub>(3,5,9,10,11)</sub> | (132,200) |
| 17223<sub>(3,5,9,10,12)</sub> | (132,200) |
| 17224<sub>(3,5,9,10,13)</sub> | (123,010) |
| 17231<sub>(3,5,9,10,20)</sub> | (123,010) |
| 17232<sub>(3,5,9,10,21)</sub> | (132,200) |
| 17233<sub>(3,5,9,11,12)</sub> | (132,200) |
| 17237<sub>(3,5,9,11,16)</sub> | (132,200) |
| 17239<sub>(3,5,9,11,18)</sub> | (132,200) |
| 17242<sub>(3,5,9,11,21)</sub> | (132,200) |
| 17246<sub>(3,5,9,12,16)</sub> | (132,200) |
| 17248<sub>(3,5,9,12,18)</sub> | (132,200) |
| 17251<sub>(3,5,9,12,21)</sub> | (132,200) |
| 17254<sub>(3,5,9,13,16)</sub> | (123,010) |
| 17256<sub>(3,5,9,13,18)</sub> | (123,010) |
| 17259<sub>(3,5,9,13,21)</sub> | (312,200) |
| 17276<sub>(3,5,9,16,20)</sub> | (123,010) |
| 17277<sub>(3,5,9,16,21)</sub> | (132,200) |
| 17283<sub>(3,5,9,18,20)</sub> | (123,010) |
| 17284<sub>(3,5,9,18,21)</sub> | (132,200) |
| 17287<sub>(3,5,9,20,21)</sub> | (312,200) |
| 17288<sub>(3,5,10,11,12)</sub> | (132,200) |
| 17291<sub>(3,5,10,11,15)</sub> | (123,210) |
| 17296<sub>(3,5,10,11,20)</sub> | (123,210) |
| 17297<sub>(3,5,10,11,21)</sub> | (132,200) |
| 17306<sub>(3,5,10,12,21)</sub> | (132,200) |
| 17313<sub>(3,5,10,13,20)</sub> | (123,010) |
| 17320<sub>(3,5,10,14,20)</sub> | (123,110) |
| 17326<sub>(3,5,10,15,20)</sub> | (123,210) |
| 17346<sub>(3,5,11,12,16)</sub> | (132,200) |
| 17348<sub>(3,5,11,12,18)</sub> | (132,200) |
| 17351<sub>(3,5,11,12,21)</sub> | (132,200) |
| 17367<sub>(3,5,11,15,16)</sub> | (123,210) |
| 17369<sub>(3,5,11,15,18)</sub> | (123,210) |
| 17372<sub>(3,5,11,15,21)</sub> | (312,110) |
| 17376<sub>(3,5,11,16,20)</sub> | (123,210) |
| 17377<sub>(3,5,11,16,21)</sub> | (132,200) |
| 17383<sub>(3,5,11,18,20)</sub> | (123,210) |
| 17384<sub>(3,5,11,18,21)</sub> | (132,200) |
| 17387<sub>(3,5,11,20,21)</sub> | (312,110) |
| 17413<sub>(3,5,12,16,21)</sub> | (132,200) |
| 17420<sub>(3,5,12,18,21)</sub> | (132,200) |
| 17440<sub>(3,5,13,16,20)</sub> | (123,010) |
| 17447<sub>(3,5,13,18,20)</sub> | (123,010) |
| 17451<sub>(3,5,13,20,21)</sub> | (312,200) |
| 17461<sub>(3,5,14,16,20)</sub> | (123,110) |
| 17468<sub>(3,5,14,18,20)</sub> | (123,110) |
| 17476<sub>(3,5,15,16,20)</sub> | (123,210) |
| 17483<sub>(3,5,15,18,20)</sub> | (123,210) |
| 17487<sub>(3,5,15,20,21)</sub> | (312,110) |
| 17509<sub>(3,6,7,8,10)</sub> | (132,100) |
| 17510<sub>(3,6,7,8,11)</sub> | (312,110) |
| 17514<sub>(3,6,7,8,15)</sub> | (312,110) |
| 17515<sub>(3,6,7,8,16)</sub> | (132,100) |
| 17517<sub>(3,6,7,8,18)</sub> | (132,100) |
| 17519<sub>(3,6,7,8,20)</sub> | (312,110) |
| 17538<sub>(3,6,7,10,16)</sub> | (132,100) |
| 17540<sub>(3,6,7,10,18)</sub> | (132,100) |
| 17543<sub>(3,6,7,10,21)</sub> | (132,100) |
| 17548<sub>(3,6,7,11,16)</sub> | (123,220) |
| 17551<sub>(3,6,7,11,19)</sub> | (123,220) |
| 17553<sub>(3,6,7,11,21)</sub> | (312,110) |
| 17578<sub>(3,6,7,15,16)</sub> | (123,220) |
| 17581<sub>(3,6,7,15,19)</sub> | (123,220) |
| 17583<sub>(3,6,7,15,21)</sub> | (312,110) |
| 17585<sub>(3,6,7,16,18)</sub> | (132,100) |
| 17586<sub>(3,6,7,16,19)</sub> | (123,220) |
| 17587<sub>(3,6,7,16,20)</sub> | (123,220) |
| 17588<sub>(3,6,7,16,21)</sub> | (132,100) |
| 17595<sub>(3,6,7,18,21)</sub> | (132,100) |
| 17596<sub>(3,6,7,19,20)</sub> | (123,220) |
| 17598<sub>(3,6,7,20,21)</sub> | (312,110) |
| 17616<sub>(3,6,8,10,16)</sub> | (132,100) |
| 17618<sub>(3,6,8,10,18)</sub> | (132,100) |
| 17621<sub>(3,6,8,10,21)</sub> | (132,100) |
| 17625<sub>(3,6,8,11,15)</sub> | (312,110) |
| 17630<sub>(3,6,8,11,20)</sub> | (312,110) |
| 17631<sub>(3,6,8,11,21)</sub> | (312,110) |
| 17660<sub>(3,6,8,15,20)</sub> | (312,110) |
| 17661<sub>(3,6,8,15,21)</sub> | (312,110) |
| 17663<sub>(3,6,8,16,18)</sub> | (132,100) |
| 17666<sub>(3,6,8,16,21)</sub> | (132,100) |
| 17673<sub>(3,6,8,18,21)</sub> | (132,100) |
| 17676<sub>(3,6,8,20,21)</sub> | (312,110) |
| 17771<sub>(3,6,10,14,16)</sub> | (123,110) |
| 17773<sub>(3,6,10,14,18)</sub> | (123,110) |
| 17776<sub>(3,6,10,14,21)</sub> | (312,010) |
| 17786<sub>(3,6,10,16,20)</sub> | (123,110) |
| 17787<sub>(3,6,10,16,21)</sub> | (132,100) |
| 17793<sub>(3,6,10,18,20)</sub> | (123,110) |
| 17794<sub>(3,6,10,18,21)</sub> | (132,100) |
| 17797<sub>(3,6,10,20,21)</sub> | (312,010) |
| 17822<sub>(3,6,11,15,16)</sub> | (123,220) |
| 17825<sub>(3,6,11,15,19)</sub> | (123,220) |
| 17827<sub>(3,6,11,15,21)</sub> | (312,110) |
| 17831<sub>(3,6,11,16,20)</sub> | (123,220) |
| 17832<sub>(3,6,11,16,21)</sub> | (132,110) |
| 17840<sub>(3,6,11,19,20)</sub> | (123,220) |
| 17841<sub>(3,6,11,19,21)</sub> | (132,110) |
| 17842<sub>(3,6,11,20,21)</sub> | (312,110) |
| 17914<sub>(3,6,14,16,18)</sub> | (123,110) |
| 17916<sub>(3,6,14,16,20)</sub> | (123,110) |
| 17923<sub>(3,6,14,18,20)</sub> | (123,110) |
| 17927<sub>(3,6,14,20,21)</sub> | (312,010) |
| 17930<sub>(3,6,15,16,19)</sub> | (123,220) |
| 17931<sub>(3,6,15,16,20)</sub> | (123,220) |
| 17940<sub>(3,6,15,19,20)</sub> | (123,220) |
| 17942<sub>(3,6,15,20,21)</sub> | (312,110) |
| 17948<sub>(3,6,16,18,20)</sub> | (123,110) |
| 17949<sub>(3,6,16,18,21)</sub> | (132,100) |
| 17950<sub>(3,6,16,19,20)</sub> | (123,220) |
| 17951<sub>(3,6,16,19,21)</sub> | (132,110) |
| 17980<sub>(3,7,8,10,16)</sub> | (132,100) |
| 17982<sub>(3,7,8,10,18)</sub> | (132,100) |
| 17985<sub>(3,7,8,10,21)</sub> | (132,100) |
| 17995<sub>(3,7,8,11,21)</sub> | (312,110) |
| 18025<sub>(3,7,8,15,21)</sub> | (312,110) |
| 18027<sub>(3,7,8,16,18)</sub> | (132,100) |
| 18030<sub>(3,7,8,16,21)</sub> | (132,100) |
| 18037<sub>(3,7,8,18,21)</sub> | (132,100) |
| 18040<sub>(3,7,8,20,21)</sub> | (312,110) |
| 18041<sub>(3,7,9,10,11)</sub> | (312,100) |
| 18042<sub>(3,7,9,10,12)</sub> | (312,100) |
| 18045<sub>(3,7,9,10,15)</sub> | (312,100) |
| 18050<sub>(3,7,9,10,20)</sub> | (312,100) |
| 18051<sub>(3,7,9,10,21)</sub> | (312,100) |
| 18052<sub>(3,7,9,11,12)</sub> | (312,100) |
| 18056<sub>(3,7,9,11,16)</sub> | (123,200) |
| 18057<sub>(3,7,9,11,17)</sub> | (123,200) |
| 18061<sub>(3,7,9,11,21)</sub> | (312,100) |
| 18064<sub>(3,7,9,12,15)</sub> | (312,100) |
| 18069<sub>(3,7,9,12,20)</sub> | (312,100) |
| 18070<sub>(3,7,9,12,21)</sub> | (312,100) |
| 18086<sub>(3,7,9,15,16)</sub> | (123,200) |
| 18087<sub>(3,7,9,15,17)</sub> | (123,200) |
| 18091<sub>(3,7,9,15,21)</sub> | (312,100) |
| 18095<sub>(3,7,9,16,20)</sub> | (123,200) |
| 18096<sub>(3,7,9,16,21)</sub> | (132,220) |
| 18099<sub>(3,7,9,17,20)</sub> | (123,200) |
| 18100<sub>(3,7,9,17,21)</sub> | (132,220) |
| 18106<sub>(3,7,9,20,21)</sub> | (312,100) |
| 18107<sub>(3,7,10,11,12)</sub> | (312,100) |
| 18111<sub>(3,7,10,11,16)</sub> | (123,210) |
| 18113<sub>(3,7,10,11,18)</sub> | (123,210) |
| 18116<sub>(3,7,10,11,21)</sub> | (312,100) |
| 18119<sub>(3,7,10,12,15)</sub> | (312,100) |
| 18124<sub>(3,7,10,12,20)</sub> | (312,100) |
| 18125<sub>(3,7,10,12,21)</sub> | (312,100) |
| 18141<sub>(3,7,10,15,16)</sub> | (123,210) |
| 18143<sub>(3,7,10,15,18)</sub> | (123,210) |
| 18146<sub>(3,7,10,15,21)</sub> | (312,100) |
| 18150<sub>(3,7,10,16,20)</sub> | (123,210) |
| 18151<sub>(3,7,10,16,21)</sub> | (132,100) |
| 18157<sub>(3,7,10,18,20)</sub> | (123,210) |
| 18158<sub>(3,7,10,18,21)</sub> | (132,100) |
| 18161<sub>(3,7,10,20,21)</sub> | (312,100) |
| 18170<sub>(3,7,11,12,21)</sub> | (312,100) |
| 18192<sub>(3,7,11,16,17)</sub> | (123,200) |
| 18193<sub>(3,7,11,16,18)</sub> | (123,210) |
| 18194<sub>(3,7,11,16,19)</sub> | (123,220) |
| 18227<sub>(3,7,12,15,21)</sub> | (312,100) |
| 18242<sub>(3,7,12,20,21)</sub> | (312,100) |
| 18292<sub>(3,7,15,16,17)</sub> | (123,200) |
| 18293<sub>(3,7,15,16,18)</sub> | (123,210) |
| 18294<sub>(3,7,15,16,19)</sub> | (123,220) |
| 18309<sub>(3,7,16,17,20)</sub> | (123,200) |
| 18310<sub>(3,7,16,17,21)</sub> | (132,220) |
| 18312<sub>(3,7,16,18,20)</sub> | (123,210) |
| 18313<sub>(3,7,16,18,21)</sub> | (132,100) |
| 18314<sub>(3,7,16,19,20)</sub> | (123,220) |
| 18437<sub>(3,8,10,16,21)</sub> | (132,100) |
| 18444<sub>(3,8,10,18,21)</sub> | (132,100) |
| 18477<sub>(3,8,11,15,21)</sub> | (312,110) |
| 18492<sub>(3,8,11,20,21)</sub> | (312,110) |
| 18592<sub>(3,8,15,20,21)</sub> | (312,110) |
| 18599<sub>(3,8,16,18,21)</sub> | (132,100) |
| 18616<sub>(3,9,10,11,15)</sub> | (312,100) |
| 18617<sub>(3,9,10,11,16)</sub> | (132,200) |
| 18619<sub>(3,9,10,11,18)</sub> | (132,200) |
| 18621<sub>(3,9,10,11,20)</sub> | (312,100) |
| 18625<sub>(3,9,10,12,15)</sub> | (312,100) |
| 18626<sub>(3,9,10,12,16)</sub> | (132,200) |
| 18628<sub>(3,9,10,12,18)</sub> | (132,200) |
| 18630<sub>(3,9,10,12,20)</sub> | (312,100) |
| 18634<sub>(3,9,10,13,16)</sub> | (123,010) |
| 18636<sub>(3,9,10,13,18)</sub> | (123,010) |
| 18638<sub>(3,9,10,13,20)</sub> | (123,010) |
| 18651<sub>(3,9,10,15,20)</sub> | (312,100) |
| 18652<sub>(3,9,10,15,21)</sub> | (312,100) |
| 18656<sub>(3,9,10,16,20)</sub> | (123,010) |
| 18657<sub>(3,9,10,16,21)</sub> | (132,200) |
| 18663<sub>(3,9,10,18,20)</sub> | (123,010) |
| 18664<sub>(3,9,10,18,21)</sub> | (132,200) |
| 18667<sub>(3,9,10,20,21)</sub> | (312,100) |
| 18670<sub>(3,9,11,12,15)</sub> | (312,100) |
| 18671<sub>(3,9,11,12,16)</sub> | (132,200) |
| 18673<sub>(3,9,11,12,18)</sub> | (132,200) |
| 18675<sub>(3,9,11,12,20)</sub> | (312,100) |
| 18692<sub>(3,9,11,15,16)</sub> | (123,200) |
| 18693<sub>(3,9,11,15,17)</sub> | (123,200) |
| 18697<sub>(3,9,11,15,21)</sub> | (312,100) |
| 18698<sub>(3,9,11,16,17)</sub> | (123,200) |
| 18699<sub>(3,9,11,16,18)</sub> | (132,200) |
| 18701<sub>(3,9,11,16,20)</sub> | (123,200) |
| 18702<sub>(3,9,11,16,21)</sub> | (132,200) |
| 18705<sub>(3,9,11,17,20)</sub> | (123,200) |
| 18709<sub>(3,9,11,18,21)</sub> | (132,200) |
| 18712<sub>(3,9,11,20,21)</sub> | (312,100) |
| 18732<sub>(3,9,12,15,20)</sub> | (312,100) |
| 18733<sub>(3,9,12,15,21)</sub> | (312,100) |
| 18735<sub>(3,9,12,16,18)</sub> | (132,200) |
| 18738<sub>(3,9,12,16,21)</sub> | (132,200) |
| 18745<sub>(3,9,12,18,21)</sub> | (132,200) |
| 18748<sub>(3,9,12,20,21)</sub> | (312,100) |
| 18763<sub>(3,9,13,16,18)</sub> | (123,010) |
| 18765<sub>(3,9,13,16,20)</sub> | (123,010) |
| 18772<sub>(3,9,13,18,20)</sub> | (123,010) |
| 18776<sub>(3,9,13,20,21)</sub> | (312,200) |
| 18798<sub>(3,9,15,16,17)</sub> | (123,200) |
| 18801<sub>(3,9,15,16,20)</sub> | (123,200) |
| 18805<sub>(3,9,15,17,20)</sub> | (123,200) |
| 18812<sub>(3,9,15,20,21)</sub> | (312,100) |
| 18815<sub>(3,9,16,17,20)</sub> | (123,200) |
| 18816<sub>(3,9,16,17,21)</sub> | (132,220) |
| 18818<sub>(3,9,16,18,20)</sub> | (123,010) |
| 18819<sub>(3,9,16,18,21)</sub> | (132,200) |
| 18835<sub>(3,10,11,12,15)</sub> | (312,100) |
| 18836<sub>(3,10,11,12,16)</sub> | (132,200) |
| 18838<sub>(3,10,11,12,18)</sub> | (132,200) |
| 18840<sub>(3,10,11,12,20)</sub> | (312,100) |
| 18857<sub>(3,10,11,15,16)</sub> | (123,210) |
| 18859<sub>(3,10,11,15,18)</sub> | (123,210) |
| 18862<sub>(3,10,11,15,21)</sub> | (312,100) |
| 18866<sub>(3,10,11,16,20)</sub> | (123,210) |
| 18867<sub>(3,10,11,16,21)</sub> | (132,200) |
| 18873<sub>(3,10,11,18,20)</sub> | (123,210) |
| 18874<sub>(3,10,11,18,21)</sub> | (132,200) |
| 18877<sub>(3,10,11,20,21)</sub> | (312,100) |
| 18897<sub>(3,10,12,15,20)</sub> | (312,100) |
| 18898<sub>(3,10,12,15,21)</sub> | (312,100) |
| 18903<sub>(3,10,12,16,21)</sub> | (132,200) |
| 18910<sub>(3,10,12,18,21)</sub> | (132,200) |
| 18913<sub>(3,10,12,20,21)</sub> | (312,100) |
| 18930<sub>(3,10,13,16,20)</sub> | (123,010) |
| 18937<sub>(3,10,13,18,20)</sub> | (123,010) |
| 18951<sub>(3,10,14,16,20)</sub> | (123,110) |
| 18958<sub>(3,10,14,18,20)</sub> | (123,110) |
| 18962<sub>(3,10,14,20,21)</sub> | (312,010) |
| 18966<sub>(3,10,15,16,20)</sub> | (123,210) |
| 18973<sub>(3,10,15,18,20)</sub> | (123,210) |
| 18977<sub>(3,10,15,20,21)</sub> | (312,100) |
| 19018<sub>(3,11,12,15,21)</sub> | (312,100) |
| 19020<sub>(3,11,12,16,18)</sub> | (132,200) |
| 19023<sub>(3,11,12,16,21)</sub> | (132,200) |
| 19030<sub>(3,11,12,18,21)</sub> | (132,200) |
| 19033<sub>(3,11,12,20,21)</sub> | (312,100) |
| 19083<sub>(3,11,15,16,17)</sub> | (123,200) |
| 19084<sub>(3,11,15,16,18)</sub> | (123,210) |
| 19085<sub>(3,11,15,16,19)</sub> | (123,220) |
| 19100<sub>(3,11,16,17,20)</sub> | (123,200) |
| 19103<sub>(3,11,16,18,20)</sub> | (123,210) |
| 19104<sub>(3,11,16,18,21)</sub> | (132,200) |
| 19105<sub>(3,11,16,19,20)</sub> | (123,220) |
| 19106<sub>(3,11,16,19,21)</sub> | (132,110) |
| 19181<sub>(3,12,15,20,21)</sub> | (312,100) |
| 19188<sub>(3,12,16,18,21)</sub> | (132,200) |
| 19243<sub>(3,13,16,18,20)</sub> | (123,010) |
| 19278<sub>(3,14,16,18,20)</sub> | (123,110) |
| 19295<sub>(3,15,16,17,20)</sub> | (123,200) |
| 19298<sub>(3,15,16,18,20)</sub> | (123,210) |
| 19300<sub>(3,15,16,19,20)</sub> | (123,220) |
| 19639<sub>(4,5,9,13,21)</sub> | (312,200) |
| 19667<sub>(4,5,9,20,21)</sub> | (312,200) |
| 19712<sub>(4,5,10,16,21)</sub> | (132,000) |
| 19719<sub>(4,5,10,18,21)</sub> | (132,000) |
| 19831<sub>(4,5,13,20,21)</sub> | (312,200) |
| 19874<sub>(4,5,16,18,21)</sub> | (132,000) |
| 20156<sub>(4,6,10,14,21)</sub> | (312,010) |
| 20177<sub>(4,6,10,20,21)</sub> | (312,010) |
| 20212<sub>(4,6,11,16,21)</sub> | (132,110) |
| 20221<sub>(4,6,11,19,21)</sub> | (132,110) |
| 20307<sub>(4,6,14,20,21)</sub> | (312,010) |
| 20331<sub>(4,6,16,19,21)</sub> | (132,110) |
| 20476<sub>(4,7,9,16,21)</sub> | (132,220) |
| 20480<sub>(4,7,9,17,21)</sub> | (132,220) |
| 20571<sub>(4,7,11,15,21)</sub> | (312,120) |
| 20586<sub>(4,7,11,20,21)</sub> | (312,120) |
| 20686<sub>(4,7,15,20,21)</sub> | (312,120) |
| 20690<sub>(4,7,16,17,21)</sub> | (132,220) |
| 21156<sub>(4,9,13,20,21)</sub> | (312,200) |
| 21196<sub>(4,9,16,17,21)</sub> | (132,220) |
| 21342<sub>(4,10,14,20,21)</sub> | (312,010) |
| 21364<sub>(4,10,16,18,21)</sub> | (132,000) |
| 21477<sub>(4,11,15,20,21)</sub> | (312,120) |
| 21486<sub>(4,11,16,19,21)</sub> | (132,110) |
| 21724<sub>(5,6,7,9,13)</sub> | (312,220) |
| 21727<sub>(5,6,7,9,16)</sub> | (132,020) |
| 21728<sub>(5,6,7,9,17)</sub> | (132,020) |
| 21731<sub>(5,6,7,9,20)</sub> | (312,220) |
| 21736<sub>(5,6,7,10,14)</sub> | (312,000) |
| 21738<sub>(5,6,7,10,16)</sub> | (132,100) |
| 21740<sub>(5,6,7,10,18)</sub> | (132,100) |
| 21742<sub>(5,6,7,10,20)</sub> | (312,000) |
| 21747<sub>(5,6,7,11,15)</sub> | (312,110) |
| 21748<sub>(5,6,7,11,16)</sub> | (132,210) |
| 21751<sub>(5,6,7,11,19)</sub> | (132,210) |
| 21752<sub>(5,6,7,11,20)</sub> | (312,110) |
| 21769<sub>(5,6,7,13,20)</sub> | (312,220) |
| 21776<sub>(5,6,7,14,20)</sub> | (312,000) |
| 21782<sub>(5,6,7,15,20)</sub> | (312,110) |
| 21784<sub>(5,6,7,16,17)</sub> | (132,020) |
| 21785<sub>(5,6,7,16,18)</sub> | (132,100) |
| 21786<sub>(5,6,7,16,19)</sub> | (132,210) |
| 21802<sub>(5,6,8,9,13)</sub> | (312,220) |
| 21805<sub>(5,6,8,9,16)</sub> | (132,020) |
| 21806<sub>(5,6,8,9,17)</sub> | (132,020) |
| 21809<sub>(5,6,8,9,20)</sub> | (312,220) |
| 21814<sub>(5,6,8,10,14)</sub> | (312,000) |
| 21816<sub>(5,6,8,10,16)</sub> | (132,100) |
| 21818<sub>(5,6,8,10,18)</sub> | (132,100) |
| 21820<sub>(5,6,8,10,20)</sub> | (312,000) |
| 21825<sub>(5,6,8,11,15)</sub> | (312,110) |
| 21826<sub>(5,6,8,11,16)</sub> | (132,210) |
| 21829<sub>(5,6,8,11,19)</sub> | (132,210) |
| 21830<sub>(5,6,8,11,20)</sub> | (312,110) |
| 21847<sub>(5,6,8,13,20)</sub> | (312,220) |
| 21854<sub>(5,6,8,14,20)</sub> | (312,000) |
| 21860<sub>(5,6,8,15,20)</sub> | (312,110) |
| 21862<sub>(5,6,8,16,17)</sub> | (132,020) |
| 21863<sub>(5,6,8,16,18)</sub> | (132,100) |
| 21864<sub>(5,6,8,16,19)</sub> | (132,210) |
| 21889<sub>(5,6,9,11,13)</sub> | (123,020) |
| 21892<sub>(5,6,9,11,16)</sub> | (123,020) |
| 21895<sub>(5,6,9,11,19)</sub> | (123,020) |
| 21896<sub>(5,6,9,11,20)</sub> | (123,020) |
| 21909<sub>(5,6,9,13,16)</sub> | (123,020) |
| 21912<sub>(5,6,9,13,19)</sub> | (123,020) |
| 21914<sub>(5,6,9,13,21)</sub> | (312,220) |
| 21928<sub>(5,6,9,16,17)</sub> | (132,020) |
| 21930<sub>(5,6,9,16,19)</sub> | (123,020) |
| 21931<sub>(5,6,9,16,20)</sub> | (123,020) |
| 21932<sub>(5,6,9,16,21)</sub> | (132,020) |
| 21936<sub>(5,6,9,17,21)</sub> | (132,020) |
| 21940<sub>(5,6,9,19,20)</sub> | (123,020) |
| 21942<sub>(5,6,9,20,21)</sub> | (312,220) |
| 21971<sub>(5,6,10,14,16)</sub> | (123,110) |
| 21973<sub>(5,6,10,14,18)</sub> | (123,110) |
| 21976<sub>(5,6,10,14,21)</sub> | (312,000) |
| 21986<sub>(5,6,10,16,20)</sub> | (123,110) |
| 21987<sub>(5,6,10,16,21)</sub> | (132,100) |
| 21993<sub>(5,6,10,18,20)</sub> | (123,110) |
| 21994<sub>(5,6,10,18,21)</sub> | (132,100) |
| 21997<sub>(5,6,10,20,21)</sub> | (312,000) |
| 22009<sub>(5,6,11,13,16)</sub> | (123,020) |
| 22012<sub>(5,6,11,13,19)</sub> | (123,020) |
| 22013<sub>(5,6,11,13,20)</sub> | (123,020) |
| 22026<sub>(5,6,11,15,20)</sub> | (312,110) |
| 22027<sub>(5,6,11,15,21)</sub> | (312,110) |
| 22031<sub>(5,6,11,16,20)</sub> | (123,020) |
| 22032<sub>(5,6,11,16,21)</sub> | (132,210) |
| 22040<sub>(5,6,11,19,20)</sub> | (123,020) |
| 22041<sub>(5,6,11,19,21)</sub> | (132,210) |
| 22042<sub>(5,6,11,20,21)</sub> | (312,110) |
| 22094<sub>(5,6,13,16,19)</sub> | (123,020) |
| 22095<sub>(5,6,13,16,20)</sub> | (123,020) |
| 22104<sub>(5,6,13,19,20)</sub> | (123,020) |
| 22106<sub>(5,6,13,20,21)</sub> | (312,220) |
| 22114<sub>(5,6,14,16,18)</sub> | (123,110) |
| 22116<sub>(5,6,14,16,20)</sub> | (123,110) |
| 22123<sub>(5,6,14,18,20)</sub> | (123,110) |
| 22127<sub>(5,6,14,20,21)</sub> | (312,000) |
| 22142<sub>(5,6,15,20,21)</sub> | (312,110) |
| 22146<sub>(5,6,16,17,21)</sub> | (132,020) |
| 22148<sub>(5,6,16,18,20)</sub> | (123,110) |
| 22149<sub>(5,6,16,18,21)</sub> | (132,100) |
| 22150<sub>(5,6,16,19,20)</sub> | (123,020) |
| 22151<sub>(5,6,16,19,21)</sub> | (132,210) |
| 22166<sub>(5,7,8,9,13)</sub> | (312,220) |
| 22169<sub>(5,7,8,9,16)</sub> | (132,020) |
| 22170<sub>(5,7,8,9,17)</sub> | (132,020) |
| 22173<sub>(5,7,8,9,20)</sub> | (312,220) |
| 22178<sub>(5,7,8,10,14)</sub> | (312,000) |
| 22180<sub>(5,7,8,10,16)</sub> | (132,100) |
| 22182<sub>(5,7,8,10,18)</sub> | (132,100) |
| 22184<sub>(5,7,8,10,20)</sub> | (312,000) |
| 22189<sub>(5,7,8,11,15)</sub> | (312,110) |
| 22190<sub>(5,7,8,11,16)</sub> | (132,210) |
| 22193<sub>(5,7,8,11,19)</sub> | (132,210) |
| 22194<sub>(5,7,8,11,20)</sub> | (312,110) |
| 22211<sub>(5,7,8,13,20)</sub> | (312,220) |
| 22218<sub>(5,7,8,14,20)</sub> | (312,000) |
| 22224<sub>(5,7,8,15,20)</sub> | (312,110) |
| 22226<sub>(5,7,8,16,17)</sub> | (132,020) |
| 22227<sub>(5,7,8,16,18)</sub> | (132,100) |
| 22228<sub>(5,7,8,16,19)</sub> | (132,210) |
| 22273<sub>(5,7,9,13,16)</sub> | (123,000) |
| 22274<sub>(5,7,9,13,17)</sub> | (123,000) |
| 22278<sub>(5,7,9,13,21)</sub> | (312,220) |
| 22295<sub>(5,7,9,16,20)</sub> | (123,000) |
| 22296<sub>(5,7,9,16,21)</sub> | (132,020) |
| 22299<sub>(5,7,9,17,20)</sub> | (123,000) |
| 22300<sub>(5,7,9,17,21)</sub> | (132,020) |
| 22306<sub>(5,7,9,20,21)</sub> | (312,220) |
| 22310<sub>(5,7,10,11,15)</sub> | (123,210) |
| 22311<sub>(5,7,10,11,16)</sub> | (123,210) |
| 22313<sub>(5,7,10,11,18)</sub> | (123,210) |
| 22315<sub>(5,7,10,11,20)</sub> | (123,210) |
| 22339<sub>(5,7,10,14,20)</sub> | (312,000) |
| 22340<sub>(5,7,10,14,21)</sub> | (312,000) |
| 22341<sub>(5,7,10,15,16)</sub> | (123,210) |
| 22343<sub>(5,7,10,15,18)</sub> | (123,210) |
| 22345<sub>(5,7,10,15,20)</sub> | (123,210) |
| 22350<sub>(5,7,10,16,20)</sub> | (123,210) |
| 22351<sub>(5,7,10,16,21)</sub> | (132,100) |
| 22357<sub>(5,7,10,18,20)</sub> | (123,210) |
| 22358<sub>(5,7,10,18,21)</sub> | (132,100) |
| 22361<sub>(5,7,10,20,21)</sub> | (312,000) |
| 22386<sub>(5,7,11,15,16)</sub> | (123,210) |
| 22388<sub>(5,7,11,15,18)</sub> | (123,210) |
| 22391<sub>(5,7,11,15,21)</sub> | (312,110) |
| 22393<sub>(5,7,11,16,18)</sub> | (123,210) |
| 22394<sub>(5,7,11,16,19)</sub> | (132,210) |
| 22395<sub>(5,7,11,16,20)</sub> | (123,210) |
| 22396<sub>(5,7,11,16,21)</sub> | (132,210) |
| 22402<sub>(5,7,11,18,20)</sub> | (123,210) |
| 22405<sub>(5,7,11,19,21)</sub> | (132,210) |
| 22406<sub>(5,7,11,20,21)</sub> | (312,110) |
| 22456<sub>(5,7,13,16,17)</sub> | (123,000) |
| 22459<sub>(5,7,13,16,20)</sub> | (123,000) |
| 22463<sub>(5,7,13,17,20)</sub> | (123,000) |
| 22470<sub>(5,7,13,20,21)</sub> | (312,220) |
| 22491<sub>(5,7,14,20,21)</sub> | (312,000) |
| 22493<sub>(5,7,15,16,18)</sub> | (123,210) |
| 22495<sub>(5,7,15,16,20)</sub> | (123,210) |
| 22502<sub>(5,7,15,18,20)</sub> | (123,210) |
| 22506<sub>(5,7,15,20,21)</sub> | (312,110) |
| 22509<sub>(5,7,16,17,20)</sub> | (123,000) |
| 22510<sub>(5,7,16,17,21)</sub> | (132,020) |
| 22512<sub>(5,7,16,18,20)</sub> | (123,210) |
| 22513<sub>(5,7,16,18,21)</sub> | (132,100) |
| 22515<sub>(5,7,16,19,21)</sub> | (132,210) |
| 22564<sub>(5,8,9,13,21)</sub> | (312,220) |
| 22578<sub>(5,8,9,16,17)</sub> | (132,020) |
| 22582<sub>(5,8,9,16,21)</sub> | (132,020) |
| 22586<sub>(5,8,9,17,21)</sub> | (132,020) |
| 22592<sub>(5,8,9,20,21)</sub> | (312,220) |
| 22625<sub>(5,8,10,14,20)</sub> | (312,000) |
| 22626<sub>(5,8,10,14,21)</sub> | (312,000) |
| 22637<sub>(5,8,10,16,21)</sub> | (132,100) |
| 22644<sub>(5,8,10,18,21)</sub> | (132,100) |
| 22647<sub>(5,8,10,20,21)</sub> | (312,000) |
| 22676<sub>(5,8,11,15,20)</sub> | (312,110) |
| 22677<sub>(5,8,11,15,21)</sub> | (312,110) |
| 22680<sub>(5,8,11,16,19)</sub> | (132,210) |
| 22682<sub>(5,8,11,16,21)</sub> | (132,210) |
| 22691<sub>(5,8,11,19,21)</sub> | (132,210) |
| 22692<sub>(5,8,11,20,21)</sub> | (312,110) |
| 22756<sub>(5,8,13,20,21)</sub> | (312,220) |
| 22777<sub>(5,8,14,20,21)</sub> | (312,000) |
| 22792<sub>(5,8,15,20,21)</sub> | (312,110) |
| 22796<sub>(5,8,16,17,21)</sub> | (132,020) |
| 22799<sub>(5,8,16,18,21)</sub> | (132,100) |
| 22801<sub>(5,8,16,19,21)</sub> | (132,210) |
| 22814<sub>(5,9,10,11,13)</sub> | (312,210) |
| 22817<sub>(5,9,10,11,16)</sub> | (132,200) |
| 22819<sub>(5,9,10,11,18)</sub> | (132,200) |
| 22821<sub>(5,9,10,11,20)</sub> | (312,210) |
| 22823<sub>(5,9,10,12,13)</sub> | (312,210) |
| 22826<sub>(5,9,10,12,16)</sub> | (132,200) |
| 22828<sub>(5,9,10,12,18)</sub> | (132,200) |
| 22830<sub>(5,9,10,12,20)</sub> | (312,210) |
| 22834<sub>(5,9,10,13,16)</sub> | (123,010) |
| 22836<sub>(5,9,10,13,18)</sub> | (123,010) |
| 22839<sub>(5,9,10,13,21)</sub> | (312,210) |
| 22856<sub>(5,9,10,16,20)</sub> | (123,010) |
| 22857<sub>(5,9,10,16,21)</sub> | (132,200) |
| 22863<sub>(5,9,10,18,20)</sub> | (123,010) |
| 22864<sub>(5,9,10,18,21)</sub> | (132,200) |
| 22867<sub>(5,9,10,20,21)</sub> | (312,210) |
| 22868<sub>(5,9,11,12,13)</sub> | (312,210) |
| 22871<sub>(5,9,11,12,16)</sub> | (132,200) |
| 22873<sub>(5,9,11,12,18)</sub> | (132,200) |
| 22875<sub>(5,9,11,12,20)</sub> | (312,210) |
| 22879<sub>(5,9,11,13,16)</sub> | (123,020) |
| 22882<sub>(5,9,11,13,19)</sub> | (123,020) |
| 22884<sub>(5,9,11,13,21)</sub> | (312,210) |
| 22899<sub>(5,9,11,16,18)</sub> | (132,200) |
| 22900<sub>(5,9,11,16,19)</sub> | (123,020) |
| 22901<sub>(5,9,11,16,20)</sub> | (123,020) |
| 22902<sub>(5,9,11,16,21)</sub> | (132,200) |
| 22909<sub>(5,9,11,18,21)</sub> | (132,200) |
| 22910<sub>(5,9,11,19,20)</sub> | (123,020) |
| 22912<sub>(5,9,11,20,21)</sub> | (312,210) |
| 22920<sub>(5,9,12,13,21)</sub> | (312,210) |
| 22935<sub>(5,9,12,16,18)</sub> | (132,200) |
| 22938<sub>(5,9,12,16,21)</sub> | (132,200) |
| 22945<sub>(5,9,12,18,21)</sub> | (132,200) |
| 22948<sub>(5,9,12,20,21)</sub> | (312,210) |
| 22962<sub>(5,9,13,16,17)</sub> | (123,000) |
| 22963<sub>(5,9,13,16,18)</sub> | (123,010) |
| 22964<sub>(5,9,13,16,19)</sub> | (123,020) |
| 23015<sub>(5,9,16,17,20)</sub> | (123,000) |
| 23016<sub>(5,9,16,17,21)</sub> | (132,020) |
| 23018<sub>(5,9,16,18,20)</sub> | (123,010) |
| 23019<sub>(5,9,16,18,21)</sub> | (132,200) |
| 23020<sub>(5,9,16,19,20)</sub> | (123,020) |
| 23033<sub>(5,10,11,12,13)</sub> | (312,210) |
| 23036<sub>(5,10,11,12,16)</sub> | (132,200) |
| 23038<sub>(5,10,11,12,18)</sub> | (132,200) |
| 23040<sub>(5,10,11,12,20)</sub> | (312,210) |
| 23048<sub>(5,10,11,13,20)</sub> | (312,210) |
| 23049<sub>(5,10,11,13,21)</sub> | (312,210) |
| 23057<sub>(5,10,11,15,16)</sub> | (123,210) |
| 23059<sub>(5,10,11,15,18)</sub> | (123,210) |
| 23061<sub>(5,10,11,15,20)</sub> | (123,210) |
| 23066<sub>(5,10,11,16,20)</sub> | (123,210) |
| 23067<sub>(5,10,11,16,21)</sub> | (132,200) |
| 23073<sub>(5,10,11,18,20)</sub> | (123,210) |
| 23074<sub>(5,10,11,18,21)</sub> | (132,200) |
| 23077<sub>(5,10,11,20,21)</sub> | (312,210) |
| 23084<sub>(5,10,12,13,20)</sub> | (312,210) |
| 23085<sub>(5,10,12,13,21)</sub> | (312,210) |
| 23103<sub>(5,10,12,16,21)</sub> | (132,200) |
| 23110<sub>(5,10,12,18,21)</sub> | (132,200) |
| 23113<sub>(5,10,12,20,21)</sub> | (312,210) |
| 23130<sub>(5,10,13,16,20)</sub> | (123,010) |
| 23137<sub>(5,10,13,18,20)</sub> | (123,010) |
| 23141<sub>(5,10,13,20,21)</sub> | (312,210) |
| 23151<sub>(5,10,14,16,20)</sub> | (123,110) |
| 23158<sub>(5,10,14,18,20)</sub> | (123,110) |
| 23162<sub>(5,10,14,20,21)</sub> | (312,000) |
| 23166<sub>(5,10,15,16,20)</sub> | (123,210) |
| 23173<sub>(5,10,15,18,20)</sub> | (123,210) |
| 23204<sub>(5,11,12,13,20)</sub> | (312,210) |
| 23205<sub>(5,11,12,13,21)</sub> | (312,210) |
| 23220<sub>(5,11,12,16,18)</sub> | (132,200) |
| 23223<sub>(5,11,12,16,21)</sub> | (132,200) |
| 23230<sub>(5,11,12,18,21)</sub> | (132,200) |
| 23233<sub>(5,11,12,20,21)</sub> | (312,210) |
| 23249<sub>(5,11,13,16,19)</sub> | (123,020) |
| 23250<sub>(5,11,13,16,20)</sub> | (123,020) |
| 23259<sub>(5,11,13,19,20)</sub> | (123,020) |
| 23261<sub>(5,11,13,20,21)</sub> | (312,210) |
| 23284<sub>(5,11,15,16,18)</sub> | (123,210) |
| 23286<sub>(5,11,15,16,20)</sub> | (123,210) |
| 23293<sub>(5,11,15,18,20)</sub> | (123,210) |
| 23297<sub>(5,11,15,20,21)</sub> | (312,110) |
| 23303<sub>(5,11,16,18,20)</sub> | (123,210) |
| 23304<sub>(5,11,16,18,21)</sub> | (132,200) |
| 23305<sub>(5,11,16,19,20)</sub> | (123,020) |
| 23306<sub>(5,11,16,19,21)</sub> | (132,210) |
| 23345<sub>(5,12,13,20,21)</sub> | (312,210) |
| 23388<sub>(5,12,16,18,21)</sub> | (132,200) |
| 23440<sub>(5,13,16,17,20)</sub> | (123,000) |
| 23443<sub>(5,13,16,18,20)</sub> | (123,010) |
| 23445<sub>(5,13,16,19,20)</sub> | (123,020) |
| 23478<sub>(5,14,16,18,20)</sub> | (123,110) |
| 23498<sub>(5,15,16,18,20)</sub> | (123,210) |
| 23531<sub>(6,7,8,9,13)</sub> | (312,220) |
| 23534<sub>(6,7,8,9,16)</sub> | (132,020) |
| 23535<sub>(6,7,8,9,17)</sub> | (132,020) |
| 23538<sub>(6,7,8,9,20)</sub> | (312,220) |
| 23543<sub>(6,7,8,10,14)</sub> | (312,000) |
| 23545<sub>(6,7,8,10,16)</sub> | (132,100) |
| 23547<sub>(6,7,8,10,18)</sub> | (132,100) |
| 23549<sub>(6,7,8,10,20)</sub> | (312,000) |
| 23554<sub>(6,7,8,11,15)</sub> | (312,110) |
| 23555<sub>(6,7,8,11,16)</sub> | (132,210) |
| 23558<sub>(6,7,8,11,19)</sub> | (132,210) |
| 23559<sub>(6,7,8,11,20)</sub> | (312,110) |
| 23576<sub>(6,7,8,13,20)</sub> | (312,220) |
| 23583<sub>(6,7,8,14,20)</sub> | (312,000) |
| 23589<sub>(6,7,8,15,20)</sub> | (312,110) |
| 23591<sub>(6,7,8,16,17)</sub> | (132,020) |
| 23592<sub>(6,7,8,16,18)</sub> | (132,100) |
| 23593<sub>(6,7,8,16,19)</sub> | (132,210) |
| 23609<sub>(6,7,9,10,14)</sub> | (123,100) |
| 23611<sub>(6,7,9,10,16)</sub> | (123,100) |
| 23612<sub>(6,7,9,10,17)</sub> | (123,100) |
| 23615<sub>(6,7,9,10,20)</sub> | (123,100) |
| 23642<sub>(6,7,9,13,20)</sub> | (312,220) |
| 23643<sub>(6,7,9,13,21)</sub> | (312,220) |
| 23645<sub>(6,7,9,14,16)</sub> | (123,100) |
| 23646<sub>(6,7,9,14,17)</sub> | (123,100) |
| 23649<sub>(6,7,9,14,20)</sub> | (123,100) |
| 23660<sub>(6,7,9,16,20)</sub> | (123,100) |
| 23661<sub>(6,7,9,16,21)</sub> | (132,020) |
| 23664<sub>(6,7,9,17,20)</sub> | (123,100) |
| 23665<sub>(6,7,9,17,21)</sub> | (132,020) |
| 23671<sub>(6,7,9,20,21)</sub> | (312,220) |
| 23700<sub>(6,7,10,14,16)</sub> | (123,100) |
| 23701<sub>(6,7,10,14,17)</sub> | (123,100) |
| 23705<sub>(6,7,10,14,21)</sub> | (312,000) |
| 23712<sub>(6,7,10,16,17)</sub> | (123,100) |
| 23713<sub>(6,7,10,16,18)</sub> | (132,100) |
| 23715<sub>(6,7,10,16,20)</sub> | (123,100) |
| 23716<sub>(6,7,10,16,21)</sub> | (132,100) |
| 23719<sub>(6,7,10,17,20)</sub> | (123,100) |
| 23723<sub>(6,7,10,18,21)</sub> | (132,100) |
| 23726<sub>(6,7,10,20,21)</sub> | (312,000) |
| 23751<sub>(6,7,11,15,16)</sub> | (123,220) |
| 23754<sub>(6,7,11,15,19)</sub> | (123,220) |
| 23756<sub>(6,7,11,15,21)</sub> | (312,110) |
| 23760<sub>(6,7,11,16,20)</sub> | (123,220) |
| 23761<sub>(6,7,11,16,21)</sub> | (132,210) |
| 23769<sub>(6,7,11,19,20)</sub> | (123,220) |
| 23770<sub>(6,7,11,19,21)</sub> | (132,210) |
| 23771<sub>(6,7,11,20,21)</sub> | (312,110) |
| 23835<sub>(6,7,13,20,21)</sub> | (312,220) |
| 23842<sub>(6,7,14,16,17)</sub> | (123,100) |
| 23845<sub>(6,7,14,16,20)</sub> | (123,100) |
| 23849<sub>(6,7,14,17,20)</sub> | (123,100) |
| 23856<sub>(6,7,14,20,21)</sub> | (312,000) |
| 23859<sub>(6,7,15,16,19)</sub> | (123,220) |
| 23860<sub>(6,7,15,16,20)</sub> | (123,220) |
| 23869<sub>(6,7,15,19,20)</sub> | (123,220) |
| 23871<sub>(6,7,15,20,21)</sub> | (312,110) |
| 23874<sub>(6,7,16,17,20)</sub> | (123,100) |
| 23875<sub>(6,7,16,17,21)</sub> | (132,020) |
| 23878<sub>(6,7,16,18,21)</sub> | (132,100) |
| 23879<sub>(6,7,16,19,20)</sub> | (123,220) |
| 23880<sub>(6,7,16,19,21)</sub> | (132,210) |
| 23928<sub>(6,8,9,13,20)</sub> | (312,220) |
| 23929<sub>(6,8,9,13,21)</sub> | (312,220) |
| 23943<sub>(6,8,9,16,17)</sub> | (132,020) |
| 23947<sub>(6,8,9,16,21)</sub> | (132,020) |
| 23951<sub>(6,8,9,17,21)</sub> | (132,020) |
| 23957<sub>(6,8,9,20,21)</sub> | (312,220) |
| 23991<sub>(6,8,10,14,21)</sub> | (312,000) |
| 23999<sub>(6,8,10,16,18)</sub> | (132,100) |
| 24002<sub>(6,8,10,16,21)</sub> | (132,100) |
| 24009<sub>(6,8,10,18,21)</sub> | (132,100) |
| 24012<sub>(6,8,10,20,21)</sub> | (312,000) |
| 24041<sub>(6,8,11,15,20)</sub> | (312,110) |
| 24042<sub>(6,8,11,15,21)</sub> | (312,110) |
| 24047<sub>(6,8,11,16,21)</sub> | (132,210) |
| 24056<sub>(6,8,11,19,21)</sub> | (132,210) |
| 24057<sub>(6,8,11,20,21)</sub> | (312,110) |
| 24121<sub>(6,8,13,20,21)</sub> | (312,220) |
| 24142<sub>(6,8,14,20,21)</sub> | (312,000) |
| 24157<sub>(6,8,15,20,21)</sub> | (312,110) |
| 24161<sub>(6,8,16,17,21)</sub> | (132,020) |
| 24164<sub>(6,8,16,18,21)</sub> | (132,100) |
| 24166<sub>(6,8,16,19,21)</sub> | (132,210) |
| 24180<sub>(6,9,10,11,14)</sub> | (312,020) |
| 24182<sub>(6,9,10,11,16)</sub> | (132,010) |
| 24185<sub>(6,9,10,11,19)</sub> | (132,010) |
| 24186<sub>(6,9,10,11,20)</sub> | (312,020) |
| 24189<sub>(6,9,10,12,14)</sub> | (312,020) |
| 24191<sub>(6,9,10,12,16)</sub> | (132,010) |
| 24194<sub>(6,9,10,12,19)</sub> | (132,010) |
| 24195<sub>(6,9,10,12,20)</sub> | (312,020) |
| 24206<sub>(6,9,10,14,16)</sub> | (123,100) |
| 24207<sub>(6,9,10,14,17)</sub> | (123,100) |
| 24211<sub>(6,9,10,14,21)</sub> | (312,020) |
| 24218<sub>(6,9,10,16,17)</sub> | (123,100) |
| 24220<sub>(6,9,10,16,19)</sub> | (132,010) |
| 24221<sub>(6,9,10,16,20)</sub> | (123,100) |
| 24222<sub>(6,9,10,16,21)</sub> | (132,010) |
| 24225<sub>(6,9,10,17,20)</sub> | (123,100) |
| 24231<sub>(6,9,10,19,21)</sub> | (132,010) |
| 24232<sub>(6,9,10,20,21)</sub> | (312,020) |
| 24234<sub>(6,9,11,12,14)</sub> | (312,020) |
| 24236<sub>(6,9,11,12,16)</sub> | (132,010) |
| 24239<sub>(6,9,11,12,19)</sub> | (132,010) |
| 24240<sub>(6,9,11,12,20)</sub> | (312,020) |
| 24244<sub>(6,9,11,13,16)</sub> | (123,020) |
| 24247<sub>(6,9,11,13,19)</sub> | (123,020) |
| 24248<sub>(6,9,11,13,20)</sub> | (123,020) |
| 24255<sub>(6,9,11,14,20)</sub> | (312,020) |
| 24256<sub>(6,9,11,14,21)</sub> | (312,020) |
| 24266<sub>(6,9,11,16,20)</sub> | (123,020) |
| 24267<sub>(6,9,11,16,21)</sub> | (132,010) |
| 24275<sub>(6,9,11,19,20)</sub> | (123,020) |
| 24276<sub>(6,9,11,19,21)</sub> | (132,010) |
| 24277<sub>(6,9,11,20,21)</sub> | (312,020) |
| 24291<sub>(6,9,12,14,20)</sub> | (312,020) |
| 24292<sub>(6,9,12,14,21)</sub> | (312,020) |
| 24301<sub>(6,9,12,16,19)</sub> | (132,010) |
| 24303<sub>(6,9,12,16,21)</sub> | (132,010) |
| 24312<sub>(6,9,12,19,21)</sub> | (132,010) |
| 24313<sub>(6,9,12,20,21)</sub> | (312,020) |
| 24329<sub>(6,9,13,16,19)</sub> | (123,020) |
| 24330<sub>(6,9,13,16,20)</sub> | (123,020) |
| 24339<sub>(6,9,13,19,20)</sub> | (123,020) |
| 24341<sub>(6,9,13,20,21)</sub> | (312,220) |
| 24348<sub>(6,9,14,16,17)</sub> | (123,100) |
| 24351<sub>(6,9,14,16,20)</sub> | (123,100) |
| 24355<sub>(6,9,14,17,20)</sub> | (123,100) |
| 24362<sub>(6,9,14,20,21)</sub> | (312,020) |
| 24380<sub>(6,9,16,17,20)</sub> | (123,100) |
| 24381<sub>(6,9,16,17,21)</sub> | (132,020) |
| 24385<sub>(6,9,16,19,20)</sub> | (123,020) |
| 24386<sub>(6,9,16,19,21)</sub> | (132,010) |
| 24399<sub>(6,10,11,12,14)</sub> | (312,020) |
| 24401<sub>(6,10,11,12,16)</sub> | (132,010) |
| 24404<sub>(6,10,11,12,19)</sub> | (132,010) |
| 24405<sub>(6,10,11,12,20)</sub> | (312,020) |
| 24416<sub>(6,10,11,14,16)</sub> | (123,120) |
| 24419<sub>(6,10,11,14,19)</sub> | (123,120) |
| 24421<sub>(6,10,11,14,21)</sub> | (312,020) |
| 24431<sub>(6,10,11,16,20)</sub> | (123,120) |
| 24432<sub>(6,10,11,16,21)</sub> | (132,010) |
| 24440<sub>(6,10,11,19,20)</sub> | (123,120) |
| 24441<sub>(6,10,11,19,21)</sub> | (132,010) |
| 24442<sub>(6,10,11,20,21)</sub> | (312,020) |
| 24457<sub>(6,10,12,14,21)</sub> | (312,020) |
| 24466<sub>(6,10,12,16,19)</sub> | (132,010) |
| 24468<sub>(6,10,12,16,21)</sub> | (132,010) |
| 24477<sub>(6,10,12,19,21)</sub> | (132,010) |
| 24478<sub>(6,10,12,20,21)</sub> | (312,020) |
| 24513<sub>(6,10,14,16,17)</sub> | (123,100) |
| 24514<sub>(6,10,14,16,18)</sub> | (123,110) |
| 24515<sub>(6,10,14,16,19)</sub> | (123,120) |
| 24545<sub>(6,10,16,17,20)</sub> | (123,100) |
| 24548<sub>(6,10,16,18,20)</sub> | (123,110) |
| 24549<sub>(6,10,16,18,21)</sub> | (132,100) |
| 24550<sub>(6,10,16,19,20)</sub> | (123,120) |
| 24551<sub>(6,10,16,19,21)</sub> | (132,010) |
| 24576<sub>(6,11,12,14,20)</sub> | (312,020) |
| 24577<sub>(6,11,12,14,21)</sub> | (312,020) |
| 24588<sub>(6,11,12,16,21)</sub> | (132,010) |
| 24597<sub>(6,11,12,19,21)</sub> | (132,010) |
| 24598<sub>(6,11,12,20,21)</sub> | (312,020) |
| 24615<sub>(6,11,13,16,20)</sub> | (123,020) |
| 24624<sub>(6,11,13,19,20)</sub> | (123,020) |
| 24636<sub>(6,11,14,16,20)</sub> | (123,120) |
| 24645<sub>(6,11,14,19,20)</sub> | (123,120) |
| 24647<sub>(6,11,14,20,21)</sub> | (312,020) |
| 24651<sub>(6,11,15,16,20)</sub> | (123,220) |
| 24660<sub>(6,11,15,19,20)</sub> | (123,220) |
| 24662<sub>(6,11,15,20,21)</sub> | (312,110) |
| 24731<sub>(6,12,14,20,21)</sub> | (312,020) |
| 24755<sub>(6,12,16,19,21)</sub> | (132,010) |
| 24810<sub>(6,13,16,19,20)</sub> | (123,020) |
| 24840<sub>(6,14,16,17,20)</sub> | (123,100) |
| 24843<sub>(6,14,16,18,20)</sub> | (123,110) |
| 24845<sub>(6,14,16,19,20)</sub> | (123,120) |
| 24865<sub>(6,15,16,19,20)</sub> | (123,220) |
| 24929<sub>(7,8,9,13,20)</sub> | (312,220) |
| 24930<sub>(7,8,9,13,21)</sub> | (312,220) |
| 24948<sub>(7,8,9,16,21)</sub> | (132,020) |
| 24952<sub>(7,8,9,17,21)</sub> | (132,020) |
| 24958<sub>(7,8,9,20,21)</sub> | (312,220) |
| 24991<sub>(7,8,10,14,20)</sub> | (312,000) |
| 24992<sub>(7,8,10,14,21)</sub> | (312,000) |
| 25000<sub>(7,8,10,16,18)</sub> | (132,100) |
| 25003<sub>(7,8,10,16,21)</sub> | (132,100) |
| 25010<sub>(7,8,10,18,21)</sub> | (132,100) |
| 25013<sub>(7,8,10,20,21)</sub> | (312,000) |
| 25043<sub>(7,8,11,15,21)</sub> | (312,110) |
| 25046<sub>(7,8,11,16,19)</sub> | (132,210) |
| 25048<sub>(7,8,11,16,21)</sub> | (132,210) |
| 25057<sub>(7,8,11,19,21)</sub> | (132,210) |
| 25058<sub>(7,8,11,20,21)</sub> | (312,110) |
| 25122<sub>(7,8,13,20,21)</sub> | (312,220) |
| 25143<sub>(7,8,14,20,21)</sub> | (312,000) |
| 25158<sub>(7,8,15,20,21)</sub> | (312,110) |
| 25162<sub>(7,8,16,17,21)</sub> | (132,020) |
| 25165<sub>(7,8,16,18,21)</sub> | (132,100) |
| 25167<sub>(7,8,16,19,21)</sub> | (132,210) |
| 25182<sub>(7,9,10,11,15)</sub> | (312,100) |
| 25183<sub>(7,9,10,11,16)</sub> | (132,120) |
| 25184<sub>(7,9,10,11,17)</sub> | (132,120) |
| 25187<sub>(7,9,10,11,20)</sub> | (312,100) |
| 25191<sub>(7,9,10,12,15)</sub> | (312,100) |
| 25192<sub>(7,9,10,12,16)</sub> | (132,120) |
| 25193<sub>(7,9,10,12,17)</sub> | (132,120) |
| 25196<sub>(7,9,10,12,20)</sub> | (312,100) |
| 25207<sub>(7,9,10,14,16)</sub> | (123,100) |
| 25208<sub>(7,9,10,14,17)</sub> | (123,100) |
| 25211<sub>(7,9,10,14,20)</sub> | (123,100) |
| 25217<sub>(7,9,10,15,20)</sub> | (312,100) |
| 25218<sub>(7,9,10,15,21)</sub> | (312,100) |
| 25222<sub>(7,9,10,16,20)</sub> | (123,100) |
| 25223<sub>(7,9,10,16,21)</sub> | (132,120) |
| 25226<sub>(7,9,10,17,20)</sub> | (123,100) |
| 25227<sub>(7,9,10,17,21)</sub> | (132,120) |
| 25233<sub>(7,9,10,20,21)</sub> | (312,100) |
| 25236<sub>(7,9,11,12,15)</sub> | (312,100) |
| 25237<sub>(7,9,11,12,16)</sub> | (132,120) |
| 25238<sub>(7,9,11,12,17)</sub> | (132,120) |
| 25241<sub>(7,9,11,12,20)</sub> | (312,100) |
| 25258<sub>(7,9,11,15,16)</sub> | (123,200) |
| 25259<sub>(7,9,11,15,17)</sub> | (123,200) |
| 25263<sub>(7,9,11,15,21)</sub> | (312,100) |
| 25267<sub>(7,9,11,16,20)</sub> | (123,200) |
| 25268<sub>(7,9,11,16,21)</sub> | (132,120) |
| 25271<sub>(7,9,11,17,20)</sub> | (123,200) |
| 25272<sub>(7,9,11,17,21)</sub> | (132,120) |
| 25278<sub>(7,9,11,20,21)</sub> | (312,100) |
| 25298<sub>(7,9,12,15,20)</sub> | (312,100) |
| 25299<sub>(7,9,12,15,21)</sub> | (312,100) |
| 25304<sub>(7,9,12,16,21)</sub> | (132,120) |
| 25308<sub>(7,9,12,17,21)</sub> | (132,120) |
| 25314<sub>(7,9,12,20,21)</sub> | (312,100) |
| 25331<sub>(7,9,13,16,20)</sub> | (123,000) |
| 25335<sub>(7,9,13,17,20)</sub> | (123,000) |
| 25342<sub>(7,9,13,20,21)</sub> | (312,220) |
| 25352<sub>(7,9,14,16,20)</sub> | (123,100) |
| 25356<sub>(7,9,14,17,20)</sub> | (123,100) |
| 25367<sub>(7,9,15,16,20)</sub> | (123,200) |
| 25371<sub>(7,9,15,17,20)</sub> | (123,200) |
| 25378<sub>(7,9,15,20,21)</sub> | (312,100) |
| 25401<sub>(7,10,11,12,15)</sub> | (312,100) |
| 25402<sub>(7,10,11,12,16)</sub> | (132,120) |
| 25403<sub>(7,10,11,12,17)</sub> | (132,120) |
| 25406<sub>(7,10,11,12,20)</sub> | (312,100) |
| 25423<sub>(7,10,11,15,16)</sub> | (123,210) |
| 25425<sub>(7,10,11,15,18)</sub> | (123,210) |
| 25428<sub>(7,10,11,15,21)</sub> | (312,100) |
| 25429<sub>(7,10,11,16,17)</sub> | (132,120) |
| 25430<sub>(7,10,11,16,18)</sub> | (123,210) |
| 25432<sub>(7,10,11,16,20)</sub> | (123,210) |
| 25433<sub>(7,10,11,16,21)</sub> | (132,120) |
| 25437<sub>(7,10,11,17,21)</sub> | (132,120) |
| 25439<sub>(7,10,11,18,20)</sub> | (123,210) |
| 25443<sub>(7,10,11,20,21)</sub> | (312,100) |
| 25463<sub>(7,10,12,15,20)</sub> | (312,100) |
| 25464<sub>(7,10,12,15,21)</sub> | (312,100) |
| 25465<sub>(7,10,12,16,17)</sub> | (132,120) |
| 25469<sub>(7,10,12,16,21)</sub> | (132,120) |
| 25473<sub>(7,10,12,17,21)</sub> | (132,120) |
| 25479<sub>(7,10,12,20,21)</sub> | (312,100) |
| 25514<sub>(7,10,14,16,17)</sub> | (123,100) |
| 25517<sub>(7,10,14,16,20)</sub> | (123,100) |
| 25521<sub>(7,10,14,17,20)</sub> | (123,100) |
| 25528<sub>(7,10,14,20,21)</sub> | (312,000) |
| 25530<sub>(7,10,15,16,18)</sub> | (123,210) |
| 25532<sub>(7,10,15,16,20)</sub> | (123,210) |
| 25539<sub>(7,10,15,18,20)</sub> | (123,210) |
| 25543<sub>(7,10,15,20,21)</sub> | (312,100) |
| 25546<sub>(7,10,16,17,20)</sub> | (123,100) |
| 25547<sub>(7,10,16,17,21)</sub> | (132,120) |
| 25549<sub>(7,10,16,18,20)</sub> | (123,210) |
| 25550<sub>(7,10,16,18,21)</sub> | (132,100) |
| 25584<sub>(7,11,12,15,21)</sub> | (312,100) |
| 25585<sub>(7,11,12,16,17)</sub> | (132,120) |
| 25589<sub>(7,11,12,16,21)</sub> | (132,120) |
| 25593<sub>(7,11,12,17,21)</sub> | (132,120) |
| 25599<sub>(7,11,12,20,21)</sub> | (312,100) |
| 25649<sub>(7,11,15,16,17)</sub> | (123,200) |
| 25650<sub>(7,11,15,16,18)</sub> | (123,210) |
| 25651<sub>(7,11,15,16,19)</sub> | (123,220) |
| 25666<sub>(7,11,16,17,20)</sub> | (123,200) |
| 25667<sub>(7,11,16,17,21)</sub> | (132,120) |
| 25669<sub>(7,11,16,18,20)</sub> | (123,210) |
| 25671<sub>(7,11,16,19,20)</sub> | (123,220) |
| 25672<sub>(7,11,16,19,21)</sub> | (132,210) |
| 25747<sub>(7,12,15,20,21)</sub> | (312,100) |
| 25751<sub>(7,12,16,17,21)</sub> | (132,120) |
| 25806<sub>(7,13,16,17,20)</sub> | (123,000) |
| 25841<sub>(7,14,16,17,20)</sub> | (123,100) |
| 25861<sub>(7,15,16,17,20)</sub> | (123,200) |
| 25864<sub>(7,15,16,18,20)</sub> | (123,210) |
| 25866<sub>(7,15,16,19,20)</sub> | (123,220) |
| 26057<sub>(8,9,13,20,21)</sub> | (312,220) |
| 26097<sub>(8,9,16,17,21)</sub> | (132,020) |
| 26243<sub>(8,10,14,20,21)</sub> | (312,000) |
| 26265<sub>(8,10,16,18,21)</sub> | (132,100) |
| 26378<sub>(8,11,15,20,21)</sub> | (312,110) |
| 26387<sub>(8,11,16,19,21)</sub> | (132,210) |
| 26624<sub>(9,10,11,13,20)</sub> | (312,210) |
| 26631<sub>(9,10,11,14,20)</sub> | (312,020) |
| 26637<sub>(9,10,11,15,20)</sub> | (312,100) |
| 26639<sub>(9,10,11,16,17)</sub> | (132,120) |
| 26640<sub>(9,10,11,16,18)</sub> | (132,200) |
| 26641<sub>(9,10,11,16,19)</sub> | (132,010) |
| 26660<sub>(9,10,12,13,20)</sub> | (312,210) |
| 26667<sub>(9,10,12,14,20)</sub> | (312,020) |
| 26673<sub>(9,10,12,15,20)</sub> | (312,100) |
| 26675<sub>(9,10,12,16,17)</sub> | (132,120) |
| 26676<sub>(9,10,12,16,18)</sub> | (132,200) |
| 26677<sub>(9,10,12,16,19)</sub> | (132,010) |
| 26704<sub>(9,10,13,16,18)</sub> | (123,010) |
| 26706<sub>(9,10,13,16,20)</sub> | (123,010) |
| 26713<sub>(9,10,13,18,20)</sub> | (123,010) |
| 26717<sub>(9,10,13,20,21)</sub> | (312,210) |
| 26724<sub>(9,10,14,16,17)</sub> | (123,100) |
| 26727<sub>(9,10,14,16,20)</sub> | (123,100) |
| 26731<sub>(9,10,14,17,20)</sub> | (123,100) |
| 26738<sub>(9,10,14,20,21)</sub> | (312,020) |
| 26753<sub>(9,10,15,20,21)</sub> | (312,100) |
| 26756<sub>(9,10,16,17,20)</sub> | (123,100) |
| 26757<sub>(9,10,16,17,21)</sub> | (132,120) |
| 26759<sub>(9,10,16,18,20)</sub> | (123,010) |
| 26760<sub>(9,10,16,18,21)</sub> | (132,200) |
| 26762<sub>(9,10,16,19,21)</sub> | (132,010) |
| 26780<sub>(9,11,12,13,20)</sub> | (312,210) |
| 26787<sub>(9,11,12,14,20)</sub> | (312,020) |
| 26793<sub>(9,11,12,15,20)</sub> | (312,100) |
| 26795<sub>(9,11,12,16,17)</sub> | (132,120) |
| 26796<sub>(9,11,12,16,18)</sub> | (132,200) |
| 26797<sub>(9,11,12,16,19)</sub> | (132,010) |
| 26825<sub>(9,11,13,16,19)</sub> | (123,020) |
| 26826<sub>(9,11,13,16,20)</sub> | (123,020) |
| 26835<sub>(9,11,13,19,20)</sub> | (123,020) |
| 26837<sub>(9,11,13,20,21)</sub> | (312,210) |
| 26858<sub>(9,11,14,20,21)</sub> | (312,020) |
| 26859<sub>(9,11,15,16,17)</sub> | (123,200) |
| 26862<sub>(9,11,15,16,20)</sub> | (123,200) |
| 26866<sub>(9,11,15,17,20)</sub> | (123,200) |
| 26873<sub>(9,11,15,20,21)</sub> | (312,100) |
| 26876<sub>(9,11,16,17,20)</sub> | (123,200) |
| 26877<sub>(9,11,16,17,21)</sub> | (132,120) |
| 26880<sub>(9,11,16,18,21)</sub> | (132,200) |
| 26881<sub>(9,11,16,19,20)</sub> | (123,020) |
| 26882<sub>(9,11,16,19,21)</sub> | (132,010) |
| 26921<sub>(9,12,13,20,21)</sub> | (312,210) |
| 26942<sub>(9,12,14,20,21)</sub> | (312,020) |
| 26957<sub>(9,12,15,20,21)</sub> | (312,100) |
| 26961<sub>(9,12,16,17,21)</sub> | (132,120) |
| 26964<sub>(9,12,16,18,21)</sub> | (132,200) |
| 26966<sub>(9,12,16,19,21)</sub> | (132,010) |
| 27016<sub>(9,13,16,17,20)</sub> | (123,000) |
| 27019<sub>(9,13,16,18,20)</sub> | (123,010) |
| 27021<sub>(9,13,16,19,20)</sub> | (123,020) |
| 27051<sub>(9,14,16,17,20)</sub> | (123,100) |
| 27071<sub>(9,15,16,17,20)</sub> | (123,200) |
| 27110<sub>(10,11,12,13,20)</sub> | (312,210) |
| 27117<sub>(10,11,12,14,20)</sub> | (312,020) |
| 27123<sub>(10,11,12,15,20)</sub> | (312,100) |
| 27125<sub>(10,11,12,16,17)</sub> | (132,120) |
| 27126<sub>(10,11,12,16,18)</sub> | (132,200) |
| 27127<sub>(10,11,12,16,19)</sub> | (132,010) |
| 27167<sub>(10,11,13,20,21)</sub> | (312,210) |
| 27176<sub>(10,11,14,16,19)</sub> | (123,120) |
| 27177<sub>(10,11,14,16,20)</sub> | (123,120) |
| 27186<sub>(10,11,14,19,20)</sub> | (123,120) |
| 27188<sub>(10,11,14,20,21)</sub> | (312,020) |
| 27190<sub>(10,11,15,16,18)</sub> | (123,210) |
| 27192<sub>(10,11,15,16,20)</sub> | (123,210) |
| 27199<sub>(10,11,15,18,20)</sub> | (123,210) |
| 27203<sub>(10,11,15,20,21)</sub> | (312,100) |
| 27207<sub>(10,11,16,17,21)</sub> | (132,120) |
| 27209<sub>(10,11,16,18,20)</sub> | (123,210) |
| 27210<sub>(10,11,16,18,21)</sub> | (132,200) |
| 27211<sub>(10,11,16,19,20)</sub> | (123,120) |
| 27212<sub>(10,11,16,19,21)</sub> | (132,010) |
| 27251<sub>(10,12,13,20,21)</sub> | (312,210) |
| 27272<sub>(10,12,14,20,21)</sub> | (312,020) |
| 27287<sub>(10,12,15,20,21)</sub> | (312,100) |
| 27291<sub>(10,12,16,17,21)</sub> | (132,120) |
| 27294<sub>(10,12,16,18,21)</sub> | (132,200) |
| 27296<sub>(10,12,16,19,21)</sub> | (132,010) |
| 27349<sub>(10,13,16,18,20)</sub> | (123,010) |
| 27381<sub>(10,14,16,17,20)</sub> | (123,100) |
| 27384<sub>(10,14,16,18,20)</sub> | (123,110) |
| 27386<sub>(10,14,16,19,20)</sub> | (123,120) |
| 27404<sub>(10,15,16,18,20)</sub> | (123,210) |
| 27461<sub>(11,12,13,20,21)</sub> | (312,210) |
| 27482<sub>(11,12,14,20,21)</sub> | (312,020) |
| 27497<sub>(11,12,15,20,21)</sub> | (312,100) |
| 27501<sub>(11,12,16,17,21)</sub> | (132,120) |
| 27504<sub>(11,12,16,18,21)</sub> | (132,200) |
| 27506<sub>(11,12,16,19,21)</sub> | (132,010) |
| 27561<sub>(11,13,16,19,20)</sub> | (123,020) |
| 27596<sub>(11,14,16,19,20)</sub> | (123,120) |
| 27611<sub>(11,15,16,17,20)</sub> | (123,200) |
| 27614<sub>(11,15,16,18,20)</sub> | (123,210) |
| 27616<sub>(11,15,16,19,20)</sub> | (123,220) |
| 27899<sub>(1,2,3,4,5,9)</sub> | (312,200) |
| 27900<sub>(1,2,3,4,5,10)</sub> | (132,000) |
| 27903<sub>(1,2,3,4,5,13)</sub> | (312,200) |
| 27906<sub>(1,2,3,4,5,16)</sub> | (132,000) |
| 27908<sub>(1,2,3,4,5,18)</sub> | (132,000) |
| 27910<sub>(1,2,3,4,5,20)</sub> | (312,200) |
| 27915<sub>(1,2,3,4,6,10)</sub> | (312,010) |
| 27916<sub>(1,2,3,4,6,11)</sub> | (132,110) |
| 27919<sub>(1,2,3,4,6,14)</sub> | (312,010) |
| 27921<sub>(1,2,3,4,6,16)</sub> | (132,110) |
| 27924<sub>(1,2,3,4,6,19)</sub> | (132,110) |
| 27925<sub>(1,2,3,4,6,20)</sub> | (312,010) |
| 27928<sub>(1,2,3,4,7,9)</sub> | (132,220) |
| 27930<sub>(1,2,3,4,7,11)</sub> | (312,120) |
| 27934<sub>(1,2,3,4,7,15)</sub> | (312,120) |
| 27935<sub>(1,2,3,4,7,16)</sub> | (132,220) |
| 27936<sub>(1,2,3,4,7,17)</sub> | (132,220) |
| 27939<sub>(1,2,3,4,7,20)</sub> | (312,120) |
| 27957<sub>(1,2,3,4,9,13)</sub> | (312,200) |
| 27960<sub>(1,2,3,4,9,16)</sub> | (132,220) |
| 27961<sub>(1,2,3,4,9,17)</sub> | (132,220) |
| 27964<sub>(1,2,3,4,9,20)</sub> | (312,200) |
| 27969<sub>(1,2,3,4,10,14)</sub> | (312,010) |
| 27971<sub>(1,2,3,4,10,16)</sub> | (132,000) |
| 27973<sub>(1,2,3,4,10,18)</sub> | (132,000) |
| 27975<sub>(1,2,3,4,10,20)</sub> | (312,010) |
| 27980<sub>(1,2,3,4,11,15)</sub> | (312,120) |
| 27981<sub>(1,2,3,4,11,16)</sub> | (132,110) |
| 27984<sub>(1,2,3,4,11,19)</sub> | (132,110) |
| 27985<sub>(1,2,3,4,11,20)</sub> | (312,120) |
| 28002<sub>(1,2,3,4,13,20)</sub> | (312,200) |
| 28009<sub>(1,2,3,4,14,20)</sub> | (312,010) |
| 28015<sub>(1,2,3,4,15,20)</sub> | (312,120) |
| 28017<sub>(1,2,3,4,16,17)</sub> | (132,220) |
| 28018<sub>(1,2,3,4,16,18)</sub> | (132,000) |
| 28019<sub>(1,2,3,4,16,19)</sub> | (132,110) |
| 28077<sub>(1,2,3,5,9,13)</sub> | (312,200) |
| 28084<sub>(1,2,3,5,9,20)</sub> | (312,200) |
| 28085<sub>(1,2,3,5,9,21)</sub> | (312,200) |
| 28091<sub>(1,2,3,5,10,16)</sub> | (132,000) |
| 28093<sub>(1,2,3,5,10,18)</sub> | (132,000) |
| 28096<sub>(1,2,3,5,10,21)</sub> | (132,000) |
| 28122<sub>(1,2,3,5,13,20)</sub> | (312,200) |
| 28123<sub>(1,2,3,5,13,21)</sub> | (312,200) |
| 28138<sub>(1,2,3,5,16,18)</sub> | (132,000) |
| 28141<sub>(1,2,3,5,16,21)</sub> | (132,000) |
| 28148<sub>(1,2,3,5,18,21)</sub> | (132,000) |
| 28151<sub>(1,2,3,5,20,21)</sub> | (312,200) |
| 28194<sub>(1,2,3,6,10,14)</sub> | (312,010) |
| 28200<sub>(1,2,3,6,10,20)</sub> | (312,010) |
| 28201<sub>(1,2,3,6,10,21)</sub> | (312,010) |
| 28206<sub>(1,2,3,6,11,16)</sub> | (132,110) |
| 28209<sub>(1,2,3,6,11,19)</sub> | (132,110) |
| 28211<sub>(1,2,3,6,11,21)</sub> | (132,110) |
| 28234<sub>(1,2,3,6,14,20)</sub> | (312,010) |
| 28235<sub>(1,2,3,6,14,21)</sub> | (312,010) |
| 28244<sub>(1,2,3,6,16,19)</sub> | (132,110) |
| 28246<sub>(1,2,3,6,16,21)</sub> | (132,110) |
| 28255<sub>(1,2,3,6,19,21)</sub> | (132,110) |
| 28256<sub>(1,2,3,6,20,21)</sub> | (312,010) |
| 28276<sub>(1,2,3,7,9,16)</sub> | (132,220) |
| 28277<sub>(1,2,3,7,9,17)</sub> | (132,220) |
| 28281<sub>(1,2,3,7,9,21)</sub> | (132,220) |
| 28296<sub>(1,2,3,7,11,15)</sub> | (312,120) |
| 28301<sub>(1,2,3,7,11,20)</sub> | (312,120) |
| 28302<sub>(1,2,3,7,11,21)</sub> | (312,120) |
| 28331<sub>(1,2,3,7,15,20)</sub> | (312,120) |
| 28332<sub>(1,2,3,7,15,21)</sub> | (312,120) |
| 28333<sub>(1,2,3,7,16,17)</sub> | (132,220) |
| 28337<sub>(1,2,3,7,16,21)</sub> | (132,220) |
| 28341<sub>(1,2,3,7,17,21)</sub> | (132,220) |
| 28347<sub>(1,2,3,7,20,21)</sub> | (312,120) |
| 28462<sub>(1,2,3,9,13,20)</sub> | (312,200) |
| 28463<sub>(1,2,3,9,13,21)</sub> | (312,200) |
| 28477<sub>(1,2,3,9,16,17)</sub> | (132,220) |
| 28481<sub>(1,2,3,9,16,21)</sub> | (132,220) |
| 28485<sub>(1,2,3,9,17,21)</sub> | (132,220) |
| 28491<sub>(1,2,3,9,20,21)</sub> | (312,200) |
| 28524<sub>(1,2,3,10,14,20)</sub> | (312,010) |
| 28525<sub>(1,2,3,10,14,21)</sub> | (312,010) |
| 28533<sub>(1,2,3,10,16,18)</sub> | (132,000) |
| 28536<sub>(1,2,3,10,16,21)</sub> | (132,000) |
| 28543<sub>(1,2,3,10,18,21)</sub> | (132,000) |
| 28546<sub>(1,2,3,10,20,21)</sub> | (312,010) |
| 28575<sub>(1,2,3,11,15,20)</sub> | (312,120) |
| 28576<sub>(1,2,3,11,15,21)</sub> | (312,120) |
| 28579<sub>(1,2,3,11,16,19)</sub> | (132,110) |
| 28581<sub>(1,2,3,11,16,21)</sub> | (132,110) |
| 28590<sub>(1,2,3,11,19,21)</sub> | (132,110) |
| 28591<sub>(1,2,3,11,20,21)</sub> | (312,120) |
| 28655<sub>(1,2,3,13,20,21)</sub> | (312,200) |
| 28676<sub>(1,2,3,14,20,21)</sub> | (312,010) |
| 28691<sub>(1,2,3,15,20,21)</sub> | (312,120) |
| 28695<sub>(1,2,3,16,17,21)</sub> | (132,220) |
| 28698<sub>(1,2,3,16,18,21)</sub> | (132,000) |
| 28700<sub>(1,2,3,16,19,21)</sub> | (132,110) |
| 28757<sub>(1,2,4,5,9,13)</sub> | (312,200) |
| 28764<sub>(1,2,4,5,9,20)</sub> | (312,200) |
| 28765<sub>(1,2,4,5,9,21)</sub> | (312,200) |
| 28771<sub>(1,2,4,5,10,16)</sub> | (132,000) |
| 28773<sub>(1,2,4,5,10,18)</sub> | (132,000) |
| 28776<sub>(1,2,4,5,10,21)</sub> | (132,000) |
| 28802<sub>(1,2,4,5,13,20)</sub> | (312,200) |
| 28803<sub>(1,2,4,5,13,21)</sub> | (312,200) |
| 28818<sub>(1,2,4,5,16,18)</sub> | (132,000) |
| 28821<sub>(1,2,4,5,16,21)</sub> | (132,000) |
| 28828<sub>(1,2,4,5,18,21)</sub> | (132,000) |
| 28831<sub>(1,2,4,5,20,21)</sub> | (312,200) |
| 28874<sub>(1,2,4,6,10,14)</sub> | (312,010) |
| 28880<sub>(1,2,4,6,10,20)</sub> | (312,010) |
| 28881<sub>(1,2,4,6,10,21)</sub> | (312,010) |
| 28886<sub>(1,2,4,6,11,16)</sub> | (132,110) |
| 28889<sub>(1,2,4,6,11,19)</sub> | (132,110) |
| 28891<sub>(1,2,4,6,11,21)</sub> | (132,110) |
| 28914<sub>(1,2,4,6,14,20)</sub> | (312,010) |
| 28915<sub>(1,2,4,6,14,21)</sub> | (312,010) |
| 28924<sub>(1,2,4,6,16,19)</sub> | (132,110) |
| 28926<sub>(1,2,4,6,16,21)</sub> | (132,110) |
| 28935<sub>(1,2,4,6,19,21)</sub> | (132,110) |
| 28936<sub>(1,2,4,6,20,21)</sub> | (312,010) |
| 28956<sub>(1,2,4,7,9,16)</sub> | (132,220) |
| 28957<sub>(1,2,4,7,9,17)</sub> | (132,220) |
| 28961<sub>(1,2,4,7,9,21)</sub> | (132,220) |
| 28976<sub>(1,2,4,7,11,15)</sub> | (312,120) |
| 28981<sub>(1,2,4,7,11,20)</sub> | (312,120) |
| 28982<sub>(1,2,4,7,11,21)</sub> | (312,120) |
| 29011<sub>(1,2,4,7,15,20)</sub> | (312,120) |
| 29012<sub>(1,2,4,7,15,21)</sub> | (312,120) |
| 29013<sub>(1,2,4,7,16,17)</sub> | (132,220) |
| 29017<sub>(1,2,4,7,16,21)</sub> | (132,220) |
| 29021<sub>(1,2,4,7,17,21)</sub> | (132,220) |
| 29027<sub>(1,2,4,7,20,21)</sub> | (312,120) |
| 29142<sub>(1,2,4,9,13,20)</sub> | (312,200) |
| 29143<sub>(1,2,4,9,13,21)</sub> | (312,200) |
| 29157<sub>(1,2,4,9,16,17)</sub> | (132,220) |
| 29161<sub>(1,2,4,9,16,21)</sub> | (132,220) |
| 29165<sub>(1,2,4,9,17,21)</sub> | (132,220) |
| 29171<sub>(1,2,4,9,20,21)</sub> | (312,200) |
| 29204<sub>(1,2,4,10,14,20)</sub> | (312,010) |
| 29205<sub>(1,2,4,10,14,21)</sub> | (312,010) |
| 29213<sub>(1,2,4,10,16,18)</sub> | (132,000) |
| 29216<sub>(1,2,4,10,16,21)</sub> | (132,000) |
| 29223<sub>(1,2,4,10,18,21)</sub> | (132,000) |
| 29226<sub>(1,2,4,10,20,21)</sub> | (312,010) |
| 29255<sub>(1,2,4,11,15,20)</sub> | (312,120) |
| 29256<sub>(1,2,4,11,15,21)</sub> | (312,120) |
| 29259<sub>(1,2,4,11,16,19)</sub> | (132,110) |
| 29261<sub>(1,2,4,11,16,21)</sub> | (132,110) |
| 29270<sub>(1,2,4,11,19,21)</sub> | (132,110) |
| 29271<sub>(1,2,4,11,20,21)</sub> | (312,120) |
| 29335<sub>(1,2,4,13,20,21)</sub> | (312,200) |
| 29356<sub>(1,2,4,14,20,21)</sub> | (312,010) |
| 29371<sub>(1,2,4,15,20,21)</sub> | (312,120) |
| 29375<sub>(1,2,4,16,17,21)</sub> | (132,220) |
| 29378<sub>(1,2,4,16,18,21)</sub> | (132,000) |
| 29380<sub>(1,2,4,16,19,21)</sub> | (132,110) |
| 29513<sub>(1,2,5,7,9,13)</sub> | (123,000) |
| 29516<sub>(1,2,5,7,9,16)</sub> | (123,000) |
| 29517<sub>(1,2,5,7,9,17)</sub> | (123,000) |
| 29520<sub>(1,2,5,7,9,20)</sub> | (123,000) |
| 29554<sub>(1,2,5,7,13,16)</sub> | (123,000) |
| 29555<sub>(1,2,5,7,13,17)</sub> | (123,000) |
| 29558<sub>(1,2,5,7,13,20)</sub> | (123,000) |
| 29573<sub>(1,2,5,7,16,17)</sub> | (123,000) |
| 29576<sub>(1,2,5,7,16,20)</sub> | (123,000) |
| 29580<sub>(1,2,5,7,17,20)</sub> | (123,000) |
| 29698<sub>(1,2,5,9,13,16)</sub> | (123,000) |
| 29699<sub>(1,2,5,9,13,17)</sub> | (123,000) |
| 29703<sub>(1,2,5,9,13,21)</sub> | (312,200) |
| 29717<sub>(1,2,5,9,16,17)</sub> | (123,000) |
| 29720<sub>(1,2,5,9,16,20)</sub> | (123,000) |
| 29724<sub>(1,2,5,9,17,20)</sub> | (123,000) |
| 29731<sub>(1,2,5,9,20,21)</sub> | (312,200) |
| 29773<sub>(1,2,5,10,16,18)</sub> | (132,000) |
| 29776<sub>(1,2,5,10,16,21)</sub> | (132,000) |
| 29783<sub>(1,2,5,10,18,21)</sub> | (132,000) |
| 29881<sub>(1,2,5,13,16,17)</sub> | (123,000) |
| 29884<sub>(1,2,5,13,16,20)</sub> | (123,000) |
| 29888<sub>(1,2,5,13,17,20)</sub> | (123,000) |
| 29895<sub>(1,2,5,13,20,21)</sub> | (312,200) |
| 29934<sub>(1,2,5,16,17,20)</sub> | (123,000) |
| 29938<sub>(1,2,5,16,18,21)</sub> | (132,000) |
| 30189<sub>(1,2,6,10,11,14)</sub> | (123,120) |
| 30191<sub>(1,2,6,10,11,16)</sub> | (123,120) |
| 30194<sub>(1,2,6,10,11,19)</sub> | (123,120) |
| 30195<sub>(1,2,6,10,11,20)</sub> | (123,120) |
| 30215<sub>(1,2,6,10,14,16)</sub> | (123,120) |
| 30218<sub>(1,2,6,10,14,19)</sub> | (123,120) |
| 30220<sub>(1,2,6,10,14,21)</sub> | (312,010) |
| 30229<sub>(1,2,6,10,16,19)</sub> | (123,120) |
| 30230<sub>(1,2,6,10,16,20)</sub> | (123,120) |
| 30239<sub>(1,2,6,10,19,20)</sub> | (123,120) |
| 30241<sub>(1,2,6,10,20,21)</sub> | (312,010) |
| 30260<sub>(1,2,6,11,14,16)</sub> | (123,120) |
| 30263<sub>(1,2,6,11,14,19)</sub> | (123,120) |
| 30264<sub>(1,2,6,11,14,20)</sub> | (123,120) |
| 30275<sub>(1,2,6,11,16,20)</sub> | (123,120) |
| 30276<sub>(1,2,6,11,16,21)</sub> | (132,110) |
| 30284<sub>(1,2,6,11,19,20)</sub> | (123,120) |
| 30285<sub>(1,2,6,11,19,21)</sub> | (132,110) |
| 30359<sub>(1,2,6,14,16,19)</sub> | (123,120) |
| 30360<sub>(1,2,6,14,16,20)</sub> | (123,120) |
| 30369<sub>(1,2,6,14,19,20)</sub> | (123,120) |
| 30371<sub>(1,2,6,14,20,21)</sub> | (312,010) |
| 30394<sub>(1,2,6,16,19,20)</sub> | (123,120) |
| 30395<sub>(1,2,6,16,19,21)</sub> | (132,110) |
| 30517<sub>(1,2,7,9,13,16)</sub> | (123,000) |
| 30518<sub>(1,2,7,9,13,17)</sub> | (123,000) |
| 30521<sub>(1,2,7,9,13,20)</sub> | (123,000) |
| 30539<sub>(1,2,7,9,16,20)</sub> | (123,000) |
| 30540<sub>(1,2,7,9,16,21)</sub> | (132,220) |
| 30543<sub>(1,2,7,9,17,20)</sub> | (123,000) |
| 30544<sub>(1,2,7,9,17,21)</sub> | (132,220) |
| 30634<sub>(1,2,7,11,15,20)</sub> | (312,120) |
| 30635<sub>(1,2,7,11,15,21)</sub> | (312,120) |
| 30650<sub>(1,2,7,11,20,21)</sub> | (312,120) |
| 30700<sub>(1,2,7,13,16,17)</sub> | (123,000) |
| 30703<sub>(1,2,7,13,16,20)</sub> | (123,000) |
| 30707<sub>(1,2,7,13,17,20)</sub> | (123,000) |
| 30750<sub>(1,2,7,15,20,21)</sub> | (312,120) |
| 30753<sub>(1,2,7,16,17,20)</sub> | (123,000) |
| 30754<sub>(1,2,7,16,17,21)</sub> | (132,220) |
| 31206<sub>(1,2,9,13,16,17)</sub> | (123,000) |
| 31209<sub>(1,2,9,13,16,20)</sub> | (123,000) |
| 31213<sub>(1,2,9,13,17,20)</sub> | (123,000) |
| 31220<sub>(1,2,9,13,20,21)</sub> | (312,200) |
| 31259<sub>(1,2,9,16,17,20)</sub> | (123,000) |
| 31260<sub>(1,2,9,16,17,21)</sub> | (132,220) |
| 31295<sub>(1,2,10,11,14,16)</sub> | (123,120) |
| 31298<sub>(1,2,10,11,14,19)</sub> | (123,120) |
| 31299<sub>(1,2,10,11,14,20)</sub> | (123,120) |
| 31309<sub>(1,2,10,11,16,19)</sub> | (123,120) |
| 31310<sub>(1,2,10,11,16,20)</sub> | (123,120) |
| 31319<sub>(1,2,10,11,19,20)</sub> | (123,120) |
| 31394<sub>(1,2,10,14,16,19)</sub> | (123,120) |
| 31395<sub>(1,2,10,14,16,20)</sub> | (123,120) |
| 31404<sub>(1,2,10,14,19,20)</sub> | (123,120) |
| 31406<sub>(1,2,10,14,20,21)</sub> | (312,010) |
| 31428<sub>(1,2,10,16,18,21)</sub> | (132,000) |
| 31429<sub>(1,2,10,16,19,20)</sub> | (123,120) |
| 31514<sub>(1,2,11,14,16,19)</sub> | (123,120) |
| 31515<sub>(1,2,11,14,16,20)</sub> | (123,120) |
| 31524<sub>(1,2,11,14,19,20)</sub> | (123,120) |
| 31541<sub>(1,2,11,15,20,21)</sub> | (312,120) |
| 31549<sub>(1,2,11,16,19,20)</sub> | (123,120) |
| 31550<sub>(1,2,11,16,19,21)</sub> | (132,110) |
| 31684<sub>(1,2,13,16,17,20)</sub> | (123,000) |
| 31724<sub>(1,2,14,16,19,20)</sub> | (123,120) |
| 31817<sub>(1,3,4,5,9,13)</sub> | (312,200) |
| 31824<sub>(1,3,4,5,9,20)</sub> | (312,200) |
| 31825<sub>(1,3,4,5,9,21)</sub> | (312,200) |
| 31831<sub>(1,3,4,5,10,16)</sub> | (132,000) |
| 31833<sub>(1,3,4,5,10,18)</sub> | (132,000) |
| 31836<sub>(1,3,4,5,10,21)</sub> | (132,000) |
| 31862<sub>(1,3,4,5,13,20)</sub> | (312,200) |
| 31863<sub>(1,3,4,5,13,21)</sub> | (312,200) |
| 31878<sub>(1,3,4,5,16,18)</sub> | (132,000) |
| 31881<sub>(1,3,4,5,16,21)</sub> | (132,000) |
| 31888<sub>(1,3,4,5,18,21)</sub> | (132,000) |
| 31891<sub>(1,3,4,5,20,21)</sub> | (312,200) |
| 31934<sub>(1,3,4,6,10,14)</sub> | (312,010) |
| 31940<sub>(1,3,4,6,10,20)</sub> | (312,010) |
| 31941<sub>(1,3,4,6,10,21)</sub> | (312,010) |
| 31946<sub>(1,3,4,6,11,16)</sub> | (132,110) |
| 31949<sub>(1,3,4,6,11,19)</sub> | (132,110) |
| 31951<sub>(1,3,4,6,11,21)</sub> | (132,110) |
| 31974<sub>(1,3,4,6,14,20)</sub> | (312,010) |
| 31975<sub>(1,3,4,6,14,21)</sub> | (312,010) |
| 31984<sub>(1,3,4,6,16,19)</sub> | (132,110) |
| 31986<sub>(1,3,4,6,16,21)</sub> | (132,110) |
| 31995<sub>(1,3,4,6,19,21)</sub> | (132,110) |
| 31996<sub>(1,3,4,6,20,21)</sub> | (312,010) |
| 32016<sub>(1,3,4,7,9,16)</sub> | (132,220) |
| 32017<sub>(1,3,4,7,9,17)</sub> | (132,220) |
| 32021<sub>(1,3,4,7,9,21)</sub> | (132,220) |
| 32036<sub>(1,3,4,7,11,15)</sub> | (312,120) |
| 32041<sub>(1,3,4,7,11,20)</sub> | (312,120) |
| 32042<sub>(1,3,4,7,11,21)</sub> | (312,120) |
| 32071<sub>(1,3,4,7,15,20)</sub> | (312,120) |
| 32072<sub>(1,3,4,7,15,21)</sub> | (312,120) |
| 32073<sub>(1,3,4,7,16,17)</sub> | (132,220) |
| 32077<sub>(1,3,4,7,16,21)</sub> | (132,220) |
| 32081<sub>(1,3,4,7,17,21)</sub> | (132,220) |
| 32087<sub>(1,3,4,7,20,21)</sub> | (312,120) |
| 32202<sub>(1,3,4,9,13,20)</sub> | (312,200) |
| 32203<sub>(1,3,4,9,13,21)</sub> | (312,200) |
| 32217<sub>(1,3,4,9,16,17)</sub> | (132,220) |
| 32221<sub>(1,3,4,9,16,21)</sub> | (132,220) |
| 32225<sub>(1,3,4,9,17,21)</sub> | (132,220) |
| 32231<sub>(1,3,4,9,20,21)</sub> | (312,200) |
| 32264<sub>(1,3,4,10,14,20)</sub> | (312,010) |
| 32265<sub>(1,3,4,10,14,21)</sub> | (312,010) |
| 32273<sub>(1,3,4,10,16,18)</sub> | (132,000) |
| 32276<sub>(1,3,4,10,16,21)</sub> | (132,000) |
| 32283<sub>(1,3,4,10,18,21)</sub> | (132,000) |
| 32286<sub>(1,3,4,10,20,21)</sub> | (312,010) |
| 32315<sub>(1,3,4,11,15,20)</sub> | (312,120) |
| 32316<sub>(1,3,4,11,15,21)</sub> | (312,120) |
| 32319<sub>(1,3,4,11,16,19)</sub> | (132,110) |
| 32321<sub>(1,3,4,11,16,21)</sub> | (132,110) |
| 32330<sub>(1,3,4,11,19,21)</sub> | (132,110) |
| 32331<sub>(1,3,4,11,20,21)</sub> | (312,120) |
| 32395<sub>(1,3,4,13,20,21)</sub> | (312,200) |
| 32416<sub>(1,3,4,14,20,21)</sub> | (312,010) |
| 32431<sub>(1,3,4,15,20,21)</sub> | (312,120) |
| 32435<sub>(1,3,4,16,17,21)</sub> | (132,220) |
| 32438<sub>(1,3,4,16,18,21)</sub> | (132,000) |
| 32440<sub>(1,3,4,16,19,21)</sub> | (132,110) |
| 32728<sub>(1,3,5,9,10,13)</sub> | (123,010) |
| 32731<sub>(1,3,5,9,10,16)</sub> | (123,010) |
| 32733<sub>(1,3,5,9,10,18)</sub> | (123,010) |
| 32735<sub>(1,3,5,9,10,20)</sub> | (123,010) |
| 32758<sub>(1,3,5,9,13,16)</sub> | (123,010) |
| 32760<sub>(1,3,5,9,13,18)</sub> | (123,010) |
| 32763<sub>(1,3,5,9,13,21)</sub> | (312,200) |
| 32778<sub>(1,3,5,9,16,18)</sub> | (123,010) |
| 32780<sub>(1,3,5,9,16,20)</sub> | (123,010) |
| 32787<sub>(1,3,5,9,18,20)</sub> | (123,010) |
| 32791<sub>(1,3,5,9,20,21)</sub> | (312,200) |
| 32813<sub>(1,3,5,10,13,16)</sub> | (123,010) |
| 32815<sub>(1,3,5,10,13,18)</sub> | (123,010) |
| 32817<sub>(1,3,5,10,13,20)</sub> | (123,010) |
| 32835<sub>(1,3,5,10,16,20)</sub> | (123,010) |
| 32836<sub>(1,3,5,10,16,21)</sub> | (132,000) |
| 32842<sub>(1,3,5,10,18,20)</sub> | (123,010) |
| 32843<sub>(1,3,5,10,18,21)</sub> | (132,000) |
| 32942<sub>(1,3,5,13,16,18)</sub> | (123,010) |
| 32944<sub>(1,3,5,13,16,20)</sub> | (123,010) |
| 32951<sub>(1,3,5,13,18,20)</sub> | (123,010) |
| 32955<sub>(1,3,5,13,20,21)</sub> | (312,200) |
| 32997<sub>(1,3,5,16,18,20)</sub> | (123,010) |
| 32998<sub>(1,3,5,16,18,21)</sub> | (132,000) |
| 33051<sub>(1,3,6,7,11,15)</sub> | (123,220) |
| 33052<sub>(1,3,6,7,11,16)</sub> | (123,220) |
| 33055<sub>(1,3,6,7,11,19)</sub> | (123,220) |
| 33056<sub>(1,3,6,7,11,20)</sub> | (123,220) |
| 33082<sub>(1,3,6,7,15,16)</sub> | (123,220) |
| 33085<sub>(1,3,6,7,15,19)</sub> | (123,220) |
| 33086<sub>(1,3,6,7,15,20)</sub> | (123,220) |
| 33090<sub>(1,3,6,7,16,19)</sub> | (123,220) |
| 33091<sub>(1,3,6,7,16,20)</sub> | (123,220) |
| 33100<sub>(1,3,6,7,19,20)</sub> | (123,220) |
| 33279<sub>(1,3,6,10,14,20)</sub> | (312,010) |
| 33280<sub>(1,3,6,10,14,21)</sub> | (312,010) |
| 33301<sub>(1,3,6,10,20,21)</sub> | (312,010) |
| 33326<sub>(1,3,6,11,15,16)</sub> | (123,220) |
| 33329<sub>(1,3,6,11,15,19)</sub> | (123,220) |
| 33330<sub>(1,3,6,11,15,20)</sub> | (123,220) |
| 33335<sub>(1,3,6,11,16,20)</sub> | (123,220) |
| 33336<sub>(1,3,6,11,16,21)</sub> | (132,110) |
| 33344<sub>(1,3,6,11,19,20)</sub> | (123,220) |
| 33345<sub>(1,3,6,11,19,21)</sub> | (132,110) |
| 33431<sub>(1,3,6,14,20,21)</sub> | (312,010) |
| 33434<sub>(1,3,6,15,16,19)</sub> | (123,220) |
| 33435<sub>(1,3,6,15,16,20)</sub> | (123,220) |
| 33444<sub>(1,3,6,15,19,20)</sub> | (123,220) |
| 33454<sub>(1,3,6,16,19,20)</sub> | (123,220) |
| 33455<sub>(1,3,6,16,19,21)</sub> | (132,110) |
| 33596<sub>(1,3,7,9,16,17)</sub> | (132,220) |
| 33600<sub>(1,3,7,9,16,21)</sub> | (132,220) |
| 33604<sub>(1,3,7,9,17,21)</sub> | (132,220) |
| 33690<sub>(1,3,7,11,15,16)</sub> | (123,220) |
| 33693<sub>(1,3,7,11,15,19)</sub> | (123,220) |
| 33695<sub>(1,3,7,11,15,21)</sub> | (312,120) |
| 33698<sub>(1,3,7,11,16,19)</sub> | (123,220) |
| 33699<sub>(1,3,7,11,16,20)</sub> | (123,220) |
| 33708<sub>(1,3,7,11,19,20)</sub> | (123,220) |
| 33710<sub>(1,3,7,11,20,21)</sub> | (312,120) |
| 33798<sub>(1,3,7,15,16,19)</sub> | (123,220) |
| 33799<sub>(1,3,7,15,16,20)</sub> | (123,220) |
| 33808<sub>(1,3,7,15,19,20)</sub> | (123,220) |
| 33810<sub>(1,3,7,15,20,21)</sub> | (312,120) |
| 33814<sub>(1,3,7,16,17,21)</sub> | (132,220) |
| 33818<sub>(1,3,7,16,19,20)</sub> | (123,220) |
| 34138<sub>(1,3,9,10,13,16)</sub> | (123,010) |
| 34140<sub>(1,3,9,10,13,18)</sub> | (123,010) |
| 34142<sub>(1,3,9,10,13,20)</sub> | (123,010) |
| 34158<sub>(1,3,9,10,16,18)</sub> | (123,010) |
| 34160<sub>(1,3,9,10,16,20)</sub> | (123,010) |
| 34167<sub>(1,3,9,10,18,20)</sub> | (123,010) |
| 34267<sub>(1,3,9,13,16,18)</sub> | (123,010) |
| 34269<sub>(1,3,9,13,16,20)</sub> | (123,010) |
| 34276<sub>(1,3,9,13,18,20)</sub> | (123,010) |
| 34280<sub>(1,3,9,13,20,21)</sub> | (312,200) |
| 34320<sub>(1,3,9,16,17,21)</sub> | (132,220) |
| 34322<sub>(1,3,9,16,18,20)</sub> | (123,010) |
| 34432<sub>(1,3,10,13,16,18)</sub> | (123,010) |
| 34434<sub>(1,3,10,13,16,20)</sub> | (123,010) |
| 34441<sub>(1,3,10,13,18,20)</sub> | (123,010) |
| 34466<sub>(1,3,10,14,20,21)</sub> | (312,010) |
| 34487<sub>(1,3,10,16,18,20)</sub> | (123,010) |
| 34488<sub>(1,3,10,16,18,21)</sub> | (132,000) |
| 34589<sub>(1,3,11,15,16,19)</sub> | (123,220) |
| 34590<sub>(1,3,11,15,16,20)</sub> | (123,220) |
| 34599<sub>(1,3,11,15,19,20)</sub> | (123,220) |
| 34601<sub>(1,3,11,15,20,21)</sub> | (312,120) |
| 34609<sub>(1,3,11,16,19,20)</sub> | (123,220) |
| 34610<sub>(1,3,11,16,19,21)</sub> | (132,110) |
| 34747<sub>(1,3,13,16,18,20)</sub> | (123,010) |
| 34804<sub>(1,3,15,16,19,20)</sub> | (123,220) |
| 35143<sub>(1,4,5,9,13,21)</sub> | (312,200) |
| 35171<sub>(1,4,5,9,20,21)</sub> | (312,200) |
| 35213<sub>(1,4,5,10,16,18)</sub> | (132,000) |
| 35216<sub>(1,4,5,10,16,21)</sub> | (132,000) |
| 35223<sub>(1,4,5,10,18,21)</sub> | (132,000) |
| 35335<sub>(1,4,5,13,20,21)</sub> | (312,200) |
| 35378<sub>(1,4,5,16,18,21)</sub> | (132,000) |
| 35659<sub>(1,4,6,10,14,20)</sub> | (312,010) |
| 35660<sub>(1,4,6,10,14,21)</sub> | (312,010) |
| 35681<sub>(1,4,6,10,20,21)</sub> | (312,010) |
| 35716<sub>(1,4,6,11,16,21)</sub> | (132,110) |
| 35725<sub>(1,4,6,11,19,21)</sub> | (132,110) |
| 35811<sub>(1,4,6,14,20,21)</sub> | (312,010) |
| 35835<sub>(1,4,6,16,19,21)</sub> | (132,110) |
| 35976<sub>(1,4,7,9,16,17)</sub> | (132,220) |
| 35980<sub>(1,4,7,9,16,21)</sub> | (132,220) |
| 35984<sub>(1,4,7,9,17,21)</sub> | (132,220) |
| 36074<sub>(1,4,7,11,15,20)</sub> | (312,120) |
| 36075<sub>(1,4,7,11,15,21)</sub> | (312,120) |
| 36090<sub>(1,4,7,11,20,21)</sub> | (312,120) |
| 36190<sub>(1,4,7,15,20,21)</sub> | (312,120) |
| 36194<sub>(1,4,7,16,17,21)</sub> | (132,220) |
| 36660<sub>(1,4,9,13,20,21)</sub> | (312,200) |
| 36700<sub>(1,4,9,16,17,21)</sub> | (132,220) |
| 36846<sub>(1,4,10,14,20,21)</sub> | (312,010) |
| 36868<sub>(1,4,10,16,18,21)</sub> | (132,000) |
| 36981<sub>(1,4,11,15,20,21)</sub> | (312,120) |
| 36990<sub>(1,4,11,16,19,21)</sub> | (132,110) |
| 37212<sub>(1,5,6,7,8,9)</sub> | (312,220) |
| 37214<sub>(1,5,6,7,8,11)</sub> | (132,210) |
| 37216<sub>(1,5,6,7,8,13)</sub> | (312,220) |
| 37219<sub>(1,5,6,7,8,16)</sub> | (132,210) |
| 37222<sub>(1,5,6,7,8,19)</sub> | (132,210) |
| 37223<sub>(1,5,6,7,8,20)</sub> | (312,220) |
| 37228<sub>(1,5,6,7,9,13)</sub> | (312,220) |
| 37235<sub>(1,5,6,7,9,20)</sub> | (312,220) |
| 37236<sub>(1,5,6,7,9,21)</sub> | (312,220) |
| 37252<sub>(1,5,6,7,11,16)</sub> | (132,210) |
| 37255<sub>(1,5,6,7,11,19)</sub> | (132,210) |
| 37257<sub>(1,5,6,7,11,21)</sub> | (132,210) |
| 37273<sub>(1,5,6,7,13,20)</sub> | (312,220) |
| 37274<sub>(1,5,6,7,13,21)</sub> | (312,220) |
| 37290<sub>(1,5,6,7,16,19)</sub> | (132,210) |
| 37292<sub>(1,5,6,7,16,21)</sub> | (132,210) |
| 37301<sub>(1,5,6,7,19,21)</sub> | (132,210) |
| 37302<sub>(1,5,6,7,20,21)</sub> | (312,220) |
| 37306<sub>(1,5,6,8,9,13)</sub> | (312,220) |
| 37313<sub>(1,5,6,8,9,20)</sub> | (312,220) |
| 37314<sub>(1,5,6,8,9,21)</sub> | (312,220) |
| 37330<sub>(1,5,6,8,11,16)</sub> | (132,210) |
| 37333<sub>(1,5,6,8,11,19)</sub> | (132,210) |
| 37335<sub>(1,5,6,8,11,21)</sub> | (132,210) |
| 37351<sub>(1,5,6,8,13,20)</sub> | (312,220) |
| 37352<sub>(1,5,6,8,13,21)</sub> | (312,220) |
| 37368<sub>(1,5,6,8,16,19)</sub> | (132,210) |
| 37370<sub>(1,5,6,8,16,21)</sub> | (132,210) |
| 37379<sub>(1,5,6,8,19,21)</sub> | (132,210) |
| 37380<sub>(1,5,6,8,20,21)</sub> | (312,220) |
| 37393<sub>(1,5,6,9,11,13)</sub> | (123,020) |
| 37396<sub>(1,5,6,9,11,16)</sub> | (123,020) |
| 37399<sub>(1,5,6,9,11,19)</sub> | (123,020) |
| 37400<sub>(1,5,6,9,11,20)</sub> | (123,020) |
| 37413<sub>(1,5,6,9,13,16)</sub> | (123,020) |
| 37416<sub>(1,5,6,9,13,19)</sub> | (123,020) |
| 37418<sub>(1,5,6,9,13,21)</sub> | (312,220) |
| 37434<sub>(1,5,6,9,16,19)</sub> | (123,020) |
| 37435<sub>(1,5,6,9,16,20)</sub> | (123,020) |
| 37444<sub>(1,5,6,9,19,20)</sub> | (123,020) |
| 37446<sub>(1,5,6,9,20,21)</sub> | (312,220) |
| 37513<sub>(1,5,6,11,13,16)</sub> | (123,020) |
| 37516<sub>(1,5,6,11,13,19)</sub> | (123,020) |
| 37517<sub>(1,5,6,11,13,20)</sub> | (123,020) |
| 37535<sub>(1,5,6,11,16,20)</sub> | (123,020) |
| 37536<sub>(1,5,6,11,16,21)</sub> | (132,210) |
| 37544<sub>(1,5,6,11,19,20)</sub> | (123,020) |
| 37545<sub>(1,5,6,11,19,21)</sub> | (132,210) |
| 37598<sub>(1,5,6,13,16,19)</sub> | (123,020) |
| 37599<sub>(1,5,6,13,16,20)</sub> | (123,020) |
| 37608<sub>(1,5,6,13,19,20)</sub> | (123,020) |
| 37610<sub>(1,5,6,13,20,21)</sub> | (312,220) |
| 37654<sub>(1,5,6,16,19,20)</sub> | (123,020) |
| 37655<sub>(1,5,6,16,19,21)</sub> | (132,210) |
| 37670<sub>(1,5,7,8,9,13)</sub> | (312,220) |
| 37677<sub>(1,5,7,8,9,20)</sub> | (312,220) |
| 37678<sub>(1,5,7,8,9,21)</sub> | (312,220) |
| 37694<sub>(1,5,7,8,11,16)</sub> | (132,210) |
| 37697<sub>(1,5,7,8,11,19)</sub> | (132,210) |
| 37699<sub>(1,5,7,8,11,21)</sub> | (132,210) |
| 37715<sub>(1,5,7,8,13,20)</sub> | (312,220) |
| 37716<sub>(1,5,7,8,13,21)</sub> | (312,220) |
| 37732<sub>(1,5,7,8,16,19)</sub> | (132,210) |
| 37734<sub>(1,5,7,8,16,21)</sub> | (132,210) |
| 37743<sub>(1,5,7,8,19,21)</sub> | (132,210) |
| 37744<sub>(1,5,7,8,20,21)</sub> | (312,220) |
| 37777<sub>(1,5,7,9,13,16)</sub> | (123,000) |
| 37778<sub>(1,5,7,9,13,17)</sub> | (123,000) |
| 37782<sub>(1,5,7,9,13,21)</sub> | (312,220) |
| 37796<sub>(1,5,7,9,16,17)</sub> | (123,000) |
| 37799<sub>(1,5,7,9,16,20)</sub> | (123,000) |
| 37803<sub>(1,5,7,9,17,20)</sub> | (123,000) |
| 37810<sub>(1,5,7,9,20,21)</sub> | (312,220) |
| 37898<sub>(1,5,7,11,16,19)</sub> | (132,210) |
| 37900<sub>(1,5,7,11,16,21)</sub> | (132,210) |
| 37909<sub>(1,5,7,11,19,21)</sub> | (132,210) |
| 37960<sub>(1,5,7,13,16,17)</sub> | (123,000) |
| 37963<sub>(1,5,7,13,16,20)</sub> | (123,000) |
| 37967<sub>(1,5,7,13,17,20)</sub> | (123,000) |
| 37974<sub>(1,5,7,13,20,21)</sub> | (312,220) |
| 38013<sub>(1,5,7,16,17,20)</sub> | (123,000) |
| 38019<sub>(1,5,7,16,19,21)</sub> | (132,210) |
| 38068<sub>(1,5,8,9,13,21)</sub> | (312,220) |
| 38096<sub>(1,5,8,9,20,21)</sub> | (312,220) |
| 38184<sub>(1,5,8,11,16,19)</sub> | (132,210) |
| 38186<sub>(1,5,8,11,16,21)</sub> | (132,210) |
| 38195<sub>(1,5,8,11,19,21)</sub> | (132,210) |
| 38260<sub>(1,5,8,13,20,21)</sub> | (312,220) |
| 38305<sub>(1,5,8,16,19,21)</sub> | (132,210) |
| 38317<sub>(1,5,9,10,11,12)</sub> | (312,210) |
| 38318<sub>(1,5,9,10,11,13)</sub> | (312,210) |
| 38325<sub>(1,5,9,10,11,20)</sub> | (312,210) |
| 38326<sub>(1,5,9,10,11,21)</sub> | (312,210) |
| 38327<sub>(1,5,9,10,12,13)</sub> | (312,210) |
| 38334<sub>(1,5,9,10,12,20)</sub> | (312,210) |
| 38335<sub>(1,5,9,10,12,21)</sub> | (312,210) |
| 38338<sub>(1,5,9,10,13,16)</sub> | (123,010) |
| 38340<sub>(1,5,9,10,13,18)</sub> | (123,010) |
| 38343<sub>(1,5,9,10,13,21)</sub> | (312,210) |
| 38358<sub>(1,5,9,10,16,18)</sub> | (123,010) |
| 38360<sub>(1,5,9,10,16,20)</sub> | (123,010) |
| 38367<sub>(1,5,9,10,18,20)</sub> | (123,010) |
| 38371<sub>(1,5,9,10,20,21)</sub> | (312,210) |
| 38372<sub>(1,5,9,11,12,13)</sub> | (312,210) |
| 38379<sub>(1,5,9,11,12,20)</sub> | (312,210) |
| 38380<sub>(1,5,9,11,12,21)</sub> | (312,210) |
| 38383<sub>(1,5,9,11,13,16)</sub> | (123,020) |
| 38386<sub>(1,5,9,11,13,19)</sub> | (123,020) |
| 38388<sub>(1,5,9,11,13,21)</sub> | (312,210) |
| 38404<sub>(1,5,9,11,16,19)</sub> | (123,020) |
| 38405<sub>(1,5,9,11,16,20)</sub> | (123,020) |
| 38414<sub>(1,5,9,11,19,20)</sub> | (123,020) |
| 38416<sub>(1,5,9,11,20,21)</sub> | (312,210) |
| 38424<sub>(1,5,9,12,13,21)</sub> | (312,210) |
| 38452<sub>(1,5,9,12,20,21)</sub> | (312,210) |
| 38466<sub>(1,5,9,13,16,17)</sub> | (123,000) |
| 38467<sub>(1,5,9,13,16,18)</sub> | (123,010) |
| 38468<sub>(1,5,9,13,16,19)</sub> | (123,020) |
| 38519<sub>(1,5,9,16,17,20)</sub> | (123,000) |
| 38522<sub>(1,5,9,16,18,20)</sub> | (123,010) |
| 38524<sub>(1,5,9,16,19,20)</sub> | (123,020) |
| 38537<sub>(1,5,10,11,12,13)</sub> | (312,210) |
| 38544<sub>(1,5,10,11,12,20)</sub> | (312,210) |
| 38545<sub>(1,5,10,11,12,21)</sub> | (312,210) |
| 38552<sub>(1,5,10,11,13,20)</sub> | (312,210) |
| 38553<sub>(1,5,10,11,13,21)</sub> | (312,210) |
| 38581<sub>(1,5,10,11,20,21)</sub> | (312,210) |
| 38588<sub>(1,5,10,12,13,20)</sub> | (312,210) |
| 38589<sub>(1,5,10,12,13,21)</sub> | (312,210) |
| 38617<sub>(1,5,10,12,20,21)</sub> | (312,210) |
| 38632<sub>(1,5,10,13,16,18)</sub> | (123,010) |
| 38634<sub>(1,5,10,13,16,20)</sub> | (123,010) |
| 38641<sub>(1,5,10,13,18,20)</sub> | (123,010) |
| 38645<sub>(1,5,10,13,20,21)</sub> | (312,210) |
| 38687<sub>(1,5,10,16,18,20)</sub> | (123,010) |
| 38688<sub>(1,5,10,16,18,21)</sub> | (132,000) |
| 38708<sub>(1,5,11,12,13,20)</sub> | (312,210) |
| 38709<sub>(1,5,11,12,13,21)</sub> | (312,210) |
| 38737<sub>(1,5,11,12,20,21)</sub> | (312,210) |
| 38753<sub>(1,5,11,13,16,19)</sub> | (123,020) |
| 38754<sub>(1,5,11,13,16,20)</sub> | (123,020) |
| 38763<sub>(1,5,11,13,19,20)</sub> | (123,020) |
| 38765<sub>(1,5,11,13,20,21)</sub> | (312,210) |
| 38809<sub>(1,5,11,16,19,20)</sub> | (123,020) |
| 38810<sub>(1,5,11,16,19,21)</sub> | (132,210) |
| 38849<sub>(1,5,12,13,20,21)</sub> | (312,210) |
| 38944<sub>(1,5,13,16,17,20)</sub> | (123,000) |
| 38947<sub>(1,5,13,16,18,20)</sub> | (123,010) |
| 38949<sub>(1,5,13,16,19,20)</sub> | (123,020) |
| 39035<sub>(1,6,7,8,9,13)</sub> | (312,220) |
| 39042<sub>(1,6,7,8,9,20)</sub> | (312,220) |
| 39043<sub>(1,6,7,8,9,21)</sub> | (312,220) |
| 39059<sub>(1,6,7,8,11,16)</sub> | (132,210) |
| 39062<sub>(1,6,7,8,11,19)</sub> | (132,210) |
| 39064<sub>(1,6,7,8,11,21)</sub> | (132,210) |
| 39080<sub>(1,6,7,8,13,20)</sub> | (312,220) |
| 39081<sub>(1,6,7,8,13,21)</sub> | (312,220) |
| 39097<sub>(1,6,7,8,16,19)</sub> | (132,210) |
| 39099<sub>(1,6,7,8,16,21)</sub> | (132,210) |
| 39108<sub>(1,6,7,8,19,21)</sub> | (132,210) |
| 39109<sub>(1,6,7,8,20,21)</sub> | (312,220) |
| 39146<sub>(1,6,7,9,13,20)</sub> | (312,220) |
| 39147<sub>(1,6,7,9,13,21)</sub> | (312,220) |
| 39175<sub>(1,6,7,9,20,21)</sub> | (312,220) |
| 39255<sub>(1,6,7,11,15,16)</sub> | (123,220) |
| 39258<sub>(1,6,7,11,15,19)</sub> | (123,220) |
| 39259<sub>(1,6,7,11,15,20)</sub> | (123,220) |
| 39264<sub>(1,6,7,11,16,20)</sub> | (123,220) |
| 39265<sub>(1,6,7,11,16,21)</sub> | (132,210) |
| 39273<sub>(1,6,7,11,19,20)</sub> | (123,220) |
| 39274<sub>(1,6,7,11,19,21)</sub> | (132,210) |
| 39339<sub>(1,6,7,13,20,21)</sub> | (312,220) |
| 39363<sub>(1,6,7,15,16,19)</sub> | (123,220) |
| 39364<sub>(1,6,7,15,16,20)</sub> | (123,220) |
| 39373<sub>(1,6,7,15,19,20)</sub> | (123,220) |
| 39383<sub>(1,6,7,16,19,20)</sub> | (123,220) |
| 39384<sub>(1,6,7,16,19,21)</sub> | (132,210) |
| 39432<sub>(1,6,8,9,13,20)</sub> | (312,220) |
| 39433<sub>(1,6,8,9,13,21)</sub> | (312,220) |
| 39461<sub>(1,6,8,9,20,21)</sub> | (312,220) |
| 39551<sub>(1,6,8,11,16,21)</sub> | (132,210) |
| 39560<sub>(1,6,8,11,19,21)</sub> | (132,210) |
| 39625<sub>(1,6,8,13,20,21)</sub> | (312,220) |
| 39670<sub>(1,6,8,16,19,21)</sub> | (132,210) |
| 39682<sub>(1,6,9,10,11,12)</sub> | (132,010) |
| 39686<sub>(1,6,9,10,11,16)</sub> | (132,010) |
| 39689<sub>(1,6,9,10,11,19)</sub> | (132,010) |
| 39691<sub>(1,6,9,10,11,21)</sub> | (132,010) |
| 39695<sub>(1,6,9,10,12,16)</sub> | (132,010) |
| 39698<sub>(1,6,9,10,12,19)</sub> | (132,010) |
| 39700<sub>(1,6,9,10,12,21)</sub> | (132,010) |
| 39724<sub>(1,6,9,10,16,19)</sub> | (132,010) |
| 39726<sub>(1,6,9,10,16,21)</sub> | (132,010) |
| 39735<sub>(1,6,9,10,19,21)</sub> | (132,010) |
| 39740<sub>(1,6,9,11,12,16)</sub> | (132,010) |
| 39743<sub>(1,6,9,11,12,19)</sub> | (132,010) |
| 39745<sub>(1,6,9,11,12,21)</sub> | (132,010) |
| 39748<sub>(1,6,9,11,13,16)</sub> | (123,020) |
| 39751<sub>(1,6,9,11,13,19)</sub> | (123,020) |
| 39752<sub>(1,6,9,11,13,20)</sub> | (123,020) |
| 39770<sub>(1,6,9,11,16,20)</sub> | (123,020) |
| 39771<sub>(1,6,9,11,16,21)</sub> | (132,010) |
| 39779<sub>(1,6,9,11,19,20)</sub> | (123,020) |
| 39780<sub>(1,6,9,11,19,21)</sub> | (132,010) |
| 39805<sub>(1,6,9,12,16,19)</sub> | (132,010) |
| 39807<sub>(1,6,9,12,16,21)</sub> | (132,010) |
| 39816<sub>(1,6,9,12,19,21)</sub> | (132,010) |
| 39833<sub>(1,6,9,13,16,19)</sub> | (123,020) |
| 39834<sub>(1,6,9,13,16,20)</sub> | (123,020) |
| 39843<sub>(1,6,9,13,19,20)</sub> | (123,020) |
| 39845<sub>(1,6,9,13,20,21)</sub> | (312,220) |
| 39889<sub>(1,6,9,16,19,20)</sub> | (123,020) |
| 39890<sub>(1,6,9,16,19,21)</sub> | (132,010) |
| 39905<sub>(1,6,10,11,12,16)</sub> | (132,010) |
| 39908<sub>(1,6,10,11,12,19)</sub> | (132,010) |
| 39910<sub>(1,6,10,11,12,21)</sub> | (132,010) |
| 39920<sub>(1,6,10,11,14,16)</sub> | (123,120) |
| 39923<sub>(1,6,10,11,14,19)</sub> | (123,120) |
| 39924<sub>(1,6,10,11,14,20)</sub> | (123,120) |
| 39935<sub>(1,6,10,11,16,20)</sub> | (123,120) |
| 39936<sub>(1,6,10,11,16,21)</sub> | (132,010) |
| 39944<sub>(1,6,10,11,19,20)</sub> | (123,120) |
| 39945<sub>(1,6,10,11,19,21)</sub> | (132,010) |
| 39970<sub>(1,6,10,12,16,19)</sub> | (132,010) |
| 39972<sub>(1,6,10,12,16,21)</sub> | (132,010) |
| 39981<sub>(1,6,10,12,19,21)</sub> | (132,010) |
| 40019<sub>(1,6,10,14,16,19)</sub> | (123,120) |
| 40020<sub>(1,6,10,14,16,20)</sub> | (123,120) |
| 40029<sub>(1,6,10,14,19,20)</sub> | (123,120) |
| 40031<sub>(1,6,10,14,20,21)</sub> | (312,010) |
| 40054<sub>(1,6,10,16,19,20)</sub> | (123,120) |
| 40055<sub>(1,6,10,16,19,21)</sub> | (132,010) |
| 40092<sub>(1,6,11,12,16,21)</sub> | (132,010) |
| 40101<sub>(1,6,11,12,19,21)</sub> | (132,010) |
| 40119<sub>(1,6,11,13,16,20)</sub> | (123,020) |
| 40128<sub>(1,6,11,13,19,20)</sub> | (123,020) |
| 40140<sub>(1,6,11,14,16,20)</sub> | (123,120) |
| 40149<sub>(1,6,11,14,19,20)</sub> | (123,120) |
| 40155<sub>(1,6,11,15,16,20)</sub> | (123,220) |
| 40164<sub>(1,6,11,15,19,20)</sub> | (123,220) |
| 40259<sub>(1,6,12,16,19,21)</sub> | (132,010) |
| 40314<sub>(1,6,13,16,19,20)</sub> | (123,020) |
| 40349<sub>(1,6,14,16,19,20)</sub> | (123,120) |
| 40369<sub>(1,6,15,16,19,20)</sub> | (123,220) |
| 40433<sub>(1,7,8,9,13,20)</sub> | (312,220) |
| 40434<sub>(1,7,8,9,13,21)</sub> | (312,220) |
| 40462<sub>(1,7,8,9,20,21)</sub> | (312,220) |
| 40550<sub>(1,7,8,11,16,19)</sub> | (132,210) |
| 40552<sub>(1,7,8,11,16,21)</sub> | (132,210) |
| 40561<sub>(1,7,8,11,19,21)</sub> | (132,210) |
| 40626<sub>(1,7,8,13,20,21)</sub> | (312,220) |
| 40671<sub>(1,7,8,16,19,21)</sub> | (132,210) |
| 40832<sub>(1,7,9,13,16,17)</sub> | (123,000) |
| 40835<sub>(1,7,9,13,16,20)</sub> | (123,000) |
| 40839<sub>(1,7,9,13,17,20)</sub> | (123,000) |
| 40846<sub>(1,7,9,13,20,21)</sub> | (312,220) |
| 40885<sub>(1,7,9,16,17,20)</sub> | (123,000) |
| 40886<sub>(1,7,9,16,17,21)</sub> | (132,220) |
| 41155<sub>(1,7,11,15,16,19)</sub> | (123,220) |
| 41156<sub>(1,7,11,15,16,20)</sub> | (123,220) |
| 41165<sub>(1,7,11,15,19,20)</sub> | (123,220) |
| 41167<sub>(1,7,11,15,20,21)</sub> | (312,120) |
| 41175<sub>(1,7,11,16,19,20)</sub> | (123,220) |
| 41176<sub>(1,7,11,16,19,21)</sub> | (132,210) |
| 41310<sub>(1,7,13,16,17,20)</sub> | (123,000) |
| 41370<sub>(1,7,15,16,19,20)</sub> | (123,220) |
| 41561<sub>(1,8,9,13,20,21)</sub> | (312,220) |
| 41891<sub>(1,8,11,16,19,21)</sub> | (132,210) |
| 42113<sub>(1,9,10,11,12,13)</sub> | (312,210) |
| 42116<sub>(1,9,10,11,12,16)</sub> | (132,010) |
| 42119<sub>(1,9,10,11,12,19)</sub> | (132,010) |
| 42120<sub>(1,9,10,11,12,20)</sub> | (312,210) |
| 42128<sub>(1,9,10,11,13,20)</sub> | (312,210) |
| 42129<sub>(1,9,10,11,13,21)</sub> | (312,210) |
| 42145<sub>(1,9,10,11,16,19)</sub> | (132,010) |
| 42147<sub>(1,9,10,11,16,21)</sub> | (132,010) |
| 42156<sub>(1,9,10,11,19,21)</sub> | (132,010) |
| 42157<sub>(1,9,10,11,20,21)</sub> | (312,210) |
| 42164<sub>(1,9,10,12,13,20)</sub> | (312,210) |
| 42165<sub>(1,9,10,12,13,21)</sub> | (312,210) |
| 42181<sub>(1,9,10,12,16,19)</sub> | (132,010) |
| 42183<sub>(1,9,10,12,16,21)</sub> | (132,010) |
| 42192<sub>(1,9,10,12,19,21)</sub> | (132,010) |
| 42193<sub>(1,9,10,12,20,21)</sub> | (312,210) |
| 42208<sub>(1,9,10,13,16,18)</sub> | (123,010) |
| 42210<sub>(1,9,10,13,16,20)</sub> | (123,010) |
| 42217<sub>(1,9,10,13,18,20)</sub> | (123,010) |
| 42221<sub>(1,9,10,13,20,21)</sub> | (312,210) |
| 42263<sub>(1,9,10,16,18,20)</sub> | (123,010) |
| 42266<sub>(1,9,10,16,19,21)</sub> | (132,010) |
| 42284<sub>(1,9,11,12,13,20)</sub> | (312,210) |
| 42285<sub>(1,9,11,12,13,21)</sub> | (312,210) |
| 42301<sub>(1,9,11,12,16,19)</sub> | (132,010) |
| 42303<sub>(1,9,11,12,16,21)</sub> | (132,010) |
| 42312<sub>(1,9,11,12,19,21)</sub> | (132,010) |
| 42313<sub>(1,9,11,12,20,21)</sub> | (312,210) |
| 42329<sub>(1,9,11,13,16,19)</sub> | (123,020) |
| 42330<sub>(1,9,11,13,16,20)</sub> | (123,020) |
| 42339<sub>(1,9,11,13,19,20)</sub> | (123,020) |
| 42341<sub>(1,9,11,13,20,21)</sub> | (312,210) |
| 42385<sub>(1,9,11,16,19,20)</sub> | (123,020) |
| 42386<sub>(1,9,11,16,19,21)</sub> | (132,010) |
| 42425<sub>(1,9,12,13,20,21)</sub> | (312,210) |
| 42470<sub>(1,9,12,16,19,21)</sub> | (132,010) |
| 42520<sub>(1,9,13,16,17,20)</sub> | (123,000) |
| 42523<sub>(1,9,13,16,18,20)</sub> | (123,010) |
| 42525<sub>(1,9,13,16,19,20)</sub> | (123,020) |
| 42614<sub>(1,10,11,12,13,20)</sub> | (312,210) |
| 42615<sub>(1,10,11,12,13,21)</sub> | (312,210) |
| 42631<sub>(1,10,11,12,16,19)</sub> | (132,010) |
| 42633<sub>(1,10,11,12,16,21)</sub> | (132,010) |
| 42642<sub>(1,10,11,12,19,21)</sub> | (132,010) |
| 42643<sub>(1,10,11,12,20,21)</sub> | (312,210) |
| 42671<sub>(1,10,11,13,20,21)</sub> | (312,210) |
| 42680<sub>(1,10,11,14,16,19)</sub> | (123,120) |
| 42681<sub>(1,10,11,14,16,20)</sub> | (123,120) |
| 42690<sub>(1,10,11,14,19,20)</sub> | (123,120) |
| 42715<sub>(1,10,11,16,19,20)</sub> | (123,120) |
| 42716<sub>(1,10,11,16,19,21)</sub> | (132,010) |
| 42755<sub>(1,10,12,13,20,21)</sub> | (312,210) |
| 42800<sub>(1,10,12,16,19,21)</sub> | (132,010) |
| 42853<sub>(1,10,13,16,18,20)</sub> | (123,010) |
| 42890<sub>(1,10,14,16,19,20)</sub> | (123,120) |
| 42965<sub>(1,11,12,13,20,21)</sub> | (312,210) |
| 43010<sub>(1,11,12,16,19,21)</sub> | (132,010) |
| 43065<sub>(1,11,13,16,19,20)</sub> | (123,020) |
| 43100<sub>(1,11,14,16,19,20)</sub> | (123,120) |
| 43120<sub>(1,11,15,16,19,20)</sub> | (123,220) |
| 43445<sub>(2,3,4,5,9,13)</sub> | (312,200) |
| 43452<sub>(2,3,4,5,9,20)</sub> | (312,200) |
| 43453<sub>(2,3,4,5,9,21)</sub> | (312,200) |
| 43459<sub>(2,3,4,5,10,16)</sub> | (132,000) |
| 43461<sub>(2,3,4,5,10,18)</sub> | (132,000) |
| 43464<sub>(2,3,4,5,10,21)</sub> | (132,000) |
| 43490<sub>(2,3,4,5,13,20)</sub> | (312,200) |
| 43491<sub>(2,3,4,5,13,21)</sub> | (312,200) |
| 43506<sub>(2,3,4,5,16,18)</sub> | (132,000) |
| 43509<sub>(2,3,4,5,16,21)</sub> | (132,000) |
| 43516<sub>(2,3,4,5,18,21)</sub> | (132,000) |
| 43519<sub>(2,3,4,5,20,21)</sub> | (312,200) |
| 43562<sub>(2,3,4,6,10,14)</sub> | (312,010) |
| 43568<sub>(2,3,4,6,10,20)</sub> | (312,010) |
| 43569<sub>(2,3,4,6,10,21)</sub> | (312,010) |
| 43574<sub>(2,3,4,6,11,16)</sub> | (132,110) |
| 43577<sub>(2,3,4,6,11,19)</sub> | (132,110) |
| 43579<sub>(2,3,4,6,11,21)</sub> | (132,110) |
| 43602<sub>(2,3,4,6,14,20)</sub> | (312,010) |
| 43603<sub>(2,3,4,6,14,21)</sub> | (312,010) |
| 43612<sub>(2,3,4,6,16,19)</sub> | (132,110) |
| 43614<sub>(2,3,4,6,16,21)</sub> | (132,110) |
| 43623<sub>(2,3,4,6,19,21)</sub> | (132,110) |
| 43624<sub>(2,3,4,6,20,21)</sub> | (312,010) |
| 43644<sub>(2,3,4,7,9,16)</sub> | (132,220) |
| 43645<sub>(2,3,4,7,9,17)</sub> | (132,220) |
| 43649<sub>(2,3,4,7,9,21)</sub> | (132,220) |
| 43664<sub>(2,3,4,7,11,15)</sub> | (312,120) |
| 43669<sub>(2,3,4,7,11,20)</sub> | (312,120) |
| 43670<sub>(2,3,4,7,11,21)</sub> | (312,120) |
| 43699<sub>(2,3,4,7,15,20)</sub> | (312,120) |
| 43700<sub>(2,3,4,7,15,21)</sub> | (312,120) |
| 43701<sub>(2,3,4,7,16,17)</sub> | (132,220) |
| 43705<sub>(2,3,4,7,16,21)</sub> | (132,220) |
| 43709<sub>(2,3,4,7,17,21)</sub> | (132,220) |
| 43715<sub>(2,3,4,7,20,21)</sub> | (312,120) |
| 43830<sub>(2,3,4,9,13,20)</sub> | (312,200) |
| 43831<sub>(2,3,4,9,13,21)</sub> | (312,200) |
| 43845<sub>(2,3,4,9,16,17)</sub> | (132,220) |
| 43849<sub>(2,3,4,9,16,21)</sub> | (132,220) |
| 43853<sub>(2,3,4,9,17,21)</sub> | (132,220) |
| 43859<sub>(2,3,4,9,20,21)</sub> | (312,200) |
| 43892<sub>(2,3,4,10,14,20)</sub> | (312,010) |
| 43893<sub>(2,3,4,10,14,21)</sub> | (312,010) |
| 43901<sub>(2,3,4,10,16,18)</sub> | (132,000) |
| 43904<sub>(2,3,4,10,16,21)</sub> | (132,000) |
| 43911<sub>(2,3,4,10,18,21)</sub> | (132,000) |
| 43914<sub>(2,3,4,10,20,21)</sub> | (312,010) |
| 43943<sub>(2,3,4,11,15,20)</sub> | (312,120) |
| 43944<sub>(2,3,4,11,15,21)</sub> | (312,120) |
| 43947<sub>(2,3,4,11,16,19)</sub> | (132,110) |
| 43949<sub>(2,3,4,11,16,21)</sub> | (132,110) |
| 43958<sub>(2,3,4,11,19,21)</sub> | (132,110) |
| 43959<sub>(2,3,4,11,20,21)</sub> | (312,120) |
| 44023<sub>(2,3,4,13,20,21)</sub> | (312,200) |
| 44044<sub>(2,3,4,14,20,21)</sub> | (312,010) |
| 44059<sub>(2,3,4,15,20,21)</sub> | (312,120) |
| 44063<sub>(2,3,4,16,17,21)</sub> | (132,220) |
| 44066<sub>(2,3,4,16,18,21)</sub> | (132,000) |
| 44068<sub>(2,3,4,16,19,21)</sub> | (132,110) |
| 44122<sub>(2,3,5,6,10,14)</sub> | (123,110) |
| 44124<sub>(2,3,5,6,10,16)</sub> | (123,110) |
| 44126<sub>(2,3,5,6,10,18)</sub> | (123,110) |
| 44128<sub>(2,3,5,6,10,20)</sub> | (123,110) |
| 44158<sub>(2,3,5,6,14,16)</sub> | (123,110) |
| 44160<sub>(2,3,5,6,14,18)</sub> | (123,110) |
| 44162<sub>(2,3,5,6,14,20)</sub> | (123,110) |
| 44171<sub>(2,3,5,6,16,18)</sub> | (123,110) |
| 44173<sub>(2,3,5,6,16,20)</sub> | (123,110) |
| 44180<sub>(2,3,5,6,18,20)</sub> | (123,110) |
| 44390<sub>(2,3,5,9,13,20)</sub> | (312,200) |
| 44391<sub>(2,3,5,9,13,21)</sub> | (312,200) |
| 44419<sub>(2,3,5,9,20,21)</sub> | (312,200) |
| 44448<sub>(2,3,5,10,14,16)</sub> | (123,110) |
| 44450<sub>(2,3,5,10,14,18)</sub> | (123,110) |
| 44452<sub>(2,3,5,10,14,20)</sub> | (123,110) |
| 44463<sub>(2,3,5,10,16,20)</sub> | (123,110) |
| 44464<sub>(2,3,5,10,16,21)</sub> | (132,000) |
| 44470<sub>(2,3,5,10,18,20)</sub> | (123,110) |
| 44471<sub>(2,3,5,10,18,21)</sub> | (132,000) |
| 44583<sub>(2,3,5,13,20,21)</sub> | (312,200) |
| 44591<sub>(2,3,5,14,16,18)</sub> | (123,110) |
| 44593<sub>(2,3,5,14,16,20)</sub> | (123,110) |
| 44600<sub>(2,3,5,14,18,20)</sub> | (123,110) |
| 44625<sub>(2,3,5,16,18,20)</sub> | (123,110) |
| 44626<sub>(2,3,5,16,18,21)</sub> | (132,000) |
| 44903<sub>(2,3,6,10,14,16)</sub> | (123,110) |
| 44905<sub>(2,3,6,10,14,18)</sub> | (123,110) |
| 44908<sub>(2,3,6,10,14,21)</sub> | (312,010) |
| 44916<sub>(2,3,6,10,16,18)</sub> | (123,110) |
| 44918<sub>(2,3,6,10,16,20)</sub> | (123,110) |
| 44925<sub>(2,3,6,10,18,20)</sub> | (123,110) |
| 44929<sub>(2,3,6,10,20,21)</sub> | (312,010) |
| 44962<sub>(2,3,6,11,16,19)</sub> | (132,110) |
| 44964<sub>(2,3,6,11,16,21)</sub> | (132,110) |
| 44973<sub>(2,3,6,11,19,21)</sub> | (132,110) |
| 45046<sub>(2,3,6,14,16,18)</sub> | (123,110) |
| 45048<sub>(2,3,6,14,16,20)</sub> | (123,110) |
| 45055<sub>(2,3,6,14,18,20)</sub> | (123,110) |
| 45059<sub>(2,3,6,14,20,21)</sub> | (312,010) |
| 45080<sub>(2,3,6,16,18,20)</sub> | (123,110) |
| 45083<sub>(2,3,6,16,19,21)</sub> | (132,110) |
| 45187<sub>(2,3,7,9,11,15)</sub> | (123,200) |
| 45188<sub>(2,3,7,9,11,16)</sub> | (123,200) |
| 45189<sub>(2,3,7,9,11,17)</sub> | (123,200) |
| 45192<sub>(2,3,7,9,11,20)</sub> | (123,200) |
| 45218<sub>(2,3,7,9,15,16)</sub> | (123,200) |
| 45219<sub>(2,3,7,9,15,17)</sub> | (123,200) |
| 45222<sub>(2,3,7,9,15,20)</sub> | (123,200) |
| 45227<sub>(2,3,7,9,16,20)</sub> | (123,200) |
| 45228<sub>(2,3,7,9,16,21)</sub> | (132,220) |
| 45231<sub>(2,3,7,9,17,20)</sub> | (123,200) |
| 45232<sub>(2,3,7,9,17,21)</sub> | (132,220) |
| 45318<sub>(2,3,7,11,15,16)</sub> | (123,200) |
| 45319<sub>(2,3,7,11,15,17)</sub> | (123,200) |
| 45323<sub>(2,3,7,11,15,21)</sub> | (312,120) |
| 45324<sub>(2,3,7,11,16,17)</sub> | (123,200) |
| 45327<sub>(2,3,7,11,16,20)</sub> | (123,200) |
| 45331<sub>(2,3,7,11,17,20)</sub> | (123,200) |
| 45338<sub>(2,3,7,11,20,21)</sub> | (312,120) |
| 45424<sub>(2,3,7,15,16,17)</sub> | (123,200) |
| 45427<sub>(2,3,7,15,16,20)</sub> | (123,200) |
| 45431<sub>(2,3,7,15,17,20)</sub> | (123,200) |
| 45438<sub>(2,3,7,15,20,21)</sub> | (312,120) |
| 45441<sub>(2,3,7,16,17,20)</sub> | (123,200) |
| 45442<sub>(2,3,7,16,17,21)</sub> | (132,220) |
| 45824<sub>(2,3,9,11,15,16)</sub> | (123,200) |
| 45825<sub>(2,3,9,11,15,17)</sub> | (123,200) |
| 45828<sub>(2,3,9,11,15,20)</sub> | (123,200) |
| 45830<sub>(2,3,9,11,16,17)</sub> | (123,200) |
| 45833<sub>(2,3,9,11,16,20)</sub> | (123,200) |
| 45837<sub>(2,3,9,11,17,20)</sub> | (123,200) |
| 45908<sub>(2,3,9,13,20,21)</sub> | (312,200) |
| 45930<sub>(2,3,9,15,16,17)</sub> | (123,200) |
| 45933<sub>(2,3,9,15,16,20)</sub> | (123,200) |
| 45937<sub>(2,3,9,15,17,20)</sub> | (123,200) |
| 45947<sub>(2,3,9,16,17,20)</sub> | (123,200) |
| 45948<sub>(2,3,9,16,17,21)</sub> | (132,220) |
| 46081<sub>(2,3,10,14,16,18)</sub> | (123,110) |
| 46083<sub>(2,3,10,14,16,20)</sub> | (123,110) |
| 46090<sub>(2,3,10,14,18,20)</sub> | (123,110) |
| 46094<sub>(2,3,10,14,20,21)</sub> | (312,010) |
| 46115<sub>(2,3,10,16,18,20)</sub> | (123,110) |
| 46116<sub>(2,3,10,16,18,21)</sub> | (132,000) |
| 46215<sub>(2,3,11,15,16,17)</sub> | (123,200) |
| 46218<sub>(2,3,11,15,16,20)</sub> | (123,200) |
| 46222<sub>(2,3,11,15,17,20)</sub> | (123,200) |
| 46229<sub>(2,3,11,15,20,21)</sub> | (312,120) |
| 46232<sub>(2,3,11,16,17,20)</sub> | (123,200) |
| 46238<sub>(2,3,11,16,19,21)</sub> | (132,110) |
| 46410<sub>(2,3,14,16,18,20)</sub> | (123,110) |
| 46427<sub>(2,3,15,16,17,20)</sub> | (123,200) |
| 46770<sub>(2,4,5,9,13,20)</sub> | (312,200) |
| 46771<sub>(2,4,5,9,13,21)</sub> | (312,200) |
| 46799<sub>(2,4,5,9,20,21)</sub> | (312,200) |
| 46841<sub>(2,4,5,10,16,18)</sub> | (132,000) |
| 46844<sub>(2,4,5,10,16,21)</sub> | (132,000) |
| 46851<sub>(2,4,5,10,18,21)</sub> | (132,000) |
| 46963<sub>(2,4,5,13,20,21)</sub> | (312,200) |
| 47006<sub>(2,4,5,16,18,21)</sub> | (132,000) |
| 47288<sub>(2,4,6,10,14,21)</sub> | (312,010) |
| 47309<sub>(2,4,6,10,20,21)</sub> | (312,010) |
| 47342<sub>(2,4,6,11,16,19)</sub> | (132,110) |
| 47344<sub>(2,4,6,11,16,21)</sub> | (132,110) |
| 47353<sub>(2,4,6,11,19,21)</sub> | (132,110) |
| 47439<sub>(2,4,6,14,20,21)</sub> | (312,010) |
| 47463<sub>(2,4,6,16,19,21)</sub> | (132,110) |
| 47608<sub>(2,4,7,9,16,21)</sub> | (132,220) |
| 47612<sub>(2,4,7,9,17,21)</sub> | (132,220) |
| 47702<sub>(2,4,7,11,15,20)</sub> | (312,120) |
| 47703<sub>(2,4,7,11,15,21)</sub> | (312,120) |
| 47718<sub>(2,4,7,11,20,21)</sub> | (312,120) |
| 47818<sub>(2,4,7,15,20,21)</sub> | (312,120) |
| 47822<sub>(2,4,7,16,17,21)</sub> | (132,220) |
| 48288<sub>(2,4,9,13,20,21)</sub> | (312,200) |
| 48328<sub>(2,4,9,16,17,21)</sub> | (132,220) |
| 48474<sub>(2,4,10,14,20,21)</sub> | (312,010) |
| 48496<sub>(2,4,10,16,18,21)</sub> | (132,000) |
| 48609<sub>(2,4,11,15,20,21)</sub> | (312,120) |
| 48618<sub>(2,4,11,16,19,21)</sub> | (132,110) |
| 48840<sub>(2,5,6,7,8,9)</sub> | (132,020) |
| 48841<sub>(2,5,6,7,8,10)</sub> | (312,000) |
| 48845<sub>(2,5,6,7,8,14)</sub> | (312,000) |
| 48847<sub>(2,5,6,7,8,16)</sub> | (132,020) |
| 48848<sub>(2,5,6,7,8,17)</sub> | (132,020) |
| 48851<sub>(2,5,6,7,8,20)</sub> | (312,000) |
| 48859<sub>(2,5,6,7,9,16)</sub> | (132,020) |
| 48860<sub>(2,5,6,7,9,17)</sub> | (132,020) |
| 48864<sub>(2,5,6,7,9,21)</sub> | (132,020) |
| 48868<sub>(2,5,6,7,10,14)</sub> | (312,000) |
| 48874<sub>(2,5,6,7,10,20)</sub> | (312,000) |
| 48875<sub>(2,5,6,7,10,21)</sub> | (312,000) |
| 48908<sub>(2,5,6,7,14,20)</sub> | (312,000) |
| 48909<sub>(2,5,6,7,14,21)</sub> | (312,000) |
| 48916<sub>(2,5,6,7,16,17)</sub> | (132,020) |
| 48920<sub>(2,5,6,7,16,21)</sub> | (132,020) |
| 48924<sub>(2,5,6,7,17,21)</sub> | (132,020) |
| 48930<sub>(2,5,6,7,20,21)</sub> | (312,000) |
| 48937<sub>(2,5,6,8,9,16)</sub> | (132,020) |
| 48938<sub>(2,5,6,8,9,17)</sub> | (132,020) |
| 48942<sub>(2,5,6,8,9,21)</sub> | (132,020) |
| 48946<sub>(2,5,6,8,10,14)</sub> | (312,000) |
| 48952<sub>(2,5,6,8,10,20)</sub> | (312,000) |
| 48953<sub>(2,5,6,8,10,21)</sub> | (312,000) |
| 48986<sub>(2,5,6,8,14,20)</sub> | (312,000) |
| 48987<sub>(2,5,6,8,14,21)</sub> | (312,000) |
| 48994<sub>(2,5,6,8,16,17)</sub> | (132,020) |
| 48998<sub>(2,5,6,8,16,21)</sub> | (132,020) |
| 49002<sub>(2,5,6,8,17,21)</sub> | (132,020) |
| 49008<sub>(2,5,6,8,20,21)</sub> | (312,000) |
| 49060<sub>(2,5,6,9,16,17)</sub> | (132,020) |
| 49064<sub>(2,5,6,9,16,21)</sub> | (132,020) |
| 49068<sub>(2,5,6,9,17,21)</sub> | (132,020) |
| 49103<sub>(2,5,6,10,14,16)</sub> | (123,110) |
| 49105<sub>(2,5,6,10,14,18)</sub> | (123,110) |
| 49108<sub>(2,5,6,10,14,21)</sub> | (312,000) |
| 49116<sub>(2,5,6,10,16,18)</sub> | (123,110) |
| 49118<sub>(2,5,6,10,16,20)</sub> | (123,110) |
| 49125<sub>(2,5,6,10,18,20)</sub> | (123,110) |
| 49129<sub>(2,5,6,10,20,21)</sub> | (312,000) |
| 49246<sub>(2,5,6,14,16,18)</sub> | (123,110) |
| 49248<sub>(2,5,6,14,16,20)</sub> | (123,110) |
| 49255<sub>(2,5,6,14,18,20)</sub> | (123,110) |
| 49259<sub>(2,5,6,14,20,21)</sub> | (312,000) |
| 49278<sub>(2,5,6,16,17,21)</sub> | (132,020) |
| 49280<sub>(2,5,6,16,18,20)</sub> | (123,110) |
| 49301<sub>(2,5,7,8,9,16)</sub> | (132,020) |
| 49302<sub>(2,5,7,8,9,17)</sub> | (132,020) |
| 49306<sub>(2,5,7,8,9,21)</sub> | (132,020) |
| 49310<sub>(2,5,7,8,10,14)</sub> | (312,000) |
| 49316<sub>(2,5,7,8,10,20)</sub> | (312,000) |
| 49317<sub>(2,5,7,8,10,21)</sub> | (312,000) |
| 49350<sub>(2,5,7,8,14,20)</sub> | (312,000) |
| 49351<sub>(2,5,7,8,14,21)</sub> | (312,000) |
| 49358<sub>(2,5,7,8,16,17)</sub> | (132,020) |
| 49362<sub>(2,5,7,8,16,21)</sub> | (132,020) |
| 49366<sub>(2,5,7,8,17,21)</sub> | (132,020) |
| 49372<sub>(2,5,7,8,20,21)</sub> | (312,000) |
| 49405<sub>(2,5,7,9,13,16)</sub> | (123,000) |
| 49406<sub>(2,5,7,9,13,17)</sub> | (123,000) |
| 49409<sub>(2,5,7,9,13,20)</sub> | (123,000) |
| 49427<sub>(2,5,7,9,16,20)</sub> | (123,000) |
| 49428<sub>(2,5,7,9,16,21)</sub> | (132,020) |
| 49431<sub>(2,5,7,9,17,20)</sub> | (123,000) |
| 49432<sub>(2,5,7,9,17,21)</sub> | (132,020) |
| 49471<sub>(2,5,7,10,14,20)</sub> | (312,000) |
| 49472<sub>(2,5,7,10,14,21)</sub> | (312,000) |
| 49493<sub>(2,5,7,10,20,21)</sub> | (312,000) |
| 49588<sub>(2,5,7,13,16,17)</sub> | (123,000) |
| 49591<sub>(2,5,7,13,16,20)</sub> | (123,000) |
| 49595<sub>(2,5,7,13,17,20)</sub> | (123,000) |
| 49623<sub>(2,5,7,14,20,21)</sub> | (312,000) |
| 49641<sub>(2,5,7,16,17,20)</sub> | (123,000) |
| 49642<sub>(2,5,7,16,17,21)</sub> | (132,020) |
| 49710<sub>(2,5,8,9,16,17)</sub> | (132,020) |
| 49714<sub>(2,5,8,9,16,21)</sub> | (132,020) |
| 49718<sub>(2,5,8,9,17,21)</sub> | (132,020) |
| 49757<sub>(2,5,8,10,14,20)</sub> | (312,000) |
| 49758<sub>(2,5,8,10,14,21)</sub> | (312,000) |
| 49779<sub>(2,5,8,10,20,21)</sub> | (312,000) |
| 49909<sub>(2,5,8,14,20,21)</sub> | (312,000) |
| 49928<sub>(2,5,8,16,17,21)</sub> | (132,020) |
| 50094<sub>(2,5,9,13,16,17)</sub> | (123,000) |
| 50097<sub>(2,5,9,13,16,20)</sub> | (123,000) |
| 50101<sub>(2,5,9,13,17,20)</sub> | (123,000) |
| 50108<sub>(2,5,9,13,20,21)</sub> | (312,200) |
| 50147<sub>(2,5,9,16,17,20)</sub> | (123,000) |
| 50148<sub>(2,5,9,16,17,21)</sub> | (132,020) |
| 50281<sub>(2,5,10,14,16,18)</sub> | (123,110) |
| 50283<sub>(2,5,10,14,16,20)</sub> | (123,110) |
| 50290<sub>(2,5,10,14,18,20)</sub> | (123,110) |
| 50294<sub>(2,5,10,14,20,21)</sub> | (312,000) |
| 50315<sub>(2,5,10,16,18,20)</sub> | (123,110) |
| 50316<sub>(2,5,10,16,18,21)</sub> | (132,000) |
| 50572<sub>(2,5,13,16,17,20)</sub> | (123,000) |
| 50610<sub>(2,5,14,16,18,20)</sub> | (123,110) |
| 50666<sub>(2,6,7,8,9,16)</sub> | (132,020) |
| 50667<sub>(2,6,7,8,9,17)</sub> | (132,020) |
| 50671<sub>(2,6,7,8,9,21)</sub> | (132,020) |
| 50675<sub>(2,6,7,8,10,14)</sub> | (312,000) |
| 50681<sub>(2,6,7,8,10,20)</sub> | (312,000) |
| 50682<sub>(2,6,7,8,10,21)</sub> | (312,000) |
| 50715<sub>(2,6,7,8,14,20)</sub> | (312,000) |
| 50716<sub>(2,6,7,8,14,21)</sub> | (312,000) |
| 50723<sub>(2,6,7,8,16,17)</sub> | (132,020) |
| 50727<sub>(2,6,7,8,16,21)</sub> | (132,020) |
| 50731<sub>(2,6,7,8,17,21)</sub> | (132,020) |
| 50737<sub>(2,6,7,8,20,21)</sub> | (312,000) |
| 50741<sub>(2,6,7,9,10,14)</sub> | (123,100) |
| 50743<sub>(2,6,7,9,10,16)</sub> | (123,100) |
| 50744<sub>(2,6,7,9,10,17)</sub> | (123,100) |
| 50747<sub>(2,6,7,9,10,20)</sub> | (123,100) |
| 50777<sub>(2,6,7,9,14,16)</sub> | (123,100) |
| 50778<sub>(2,6,7,9,14,17)</sub> | (123,100) |
| 50781<sub>(2,6,7,9,14,20)</sub> | (123,100) |
| 50792<sub>(2,6,7,9,16,20)</sub> | (123,100) |
| 50793<sub>(2,6,7,9,16,21)</sub> | (132,020) |
| 50796<sub>(2,6,7,9,17,20)</sub> | (123,100) |
| 50797<sub>(2,6,7,9,17,21)</sub> | (132,020) |
| 50832<sub>(2,6,7,10,14,16)</sub> | (123,100) |
| 50833<sub>(2,6,7,10,14,17)</sub> | (123,100) |
| 50837<sub>(2,6,7,10,14,21)</sub> | (312,000) |
| 50844<sub>(2,6,7,10,16,17)</sub> | (123,100) |
| 50847<sub>(2,6,7,10,16,20)</sub> | (123,100) |
| 50851<sub>(2,6,7,10,17,20)</sub> | (123,100) |
| 50858<sub>(2,6,7,10,20,21)</sub> | (312,000) |
| 50974<sub>(2,6,7,14,16,17)</sub> | (123,100) |
| 50977<sub>(2,6,7,14,16,20)</sub> | (123,100) |
| 50981<sub>(2,6,7,14,17,20)</sub> | (123,100) |
| 50988<sub>(2,6,7,14,20,21)</sub> | (312,000) |
| 51006<sub>(2,6,7,16,17,20)</sub> | (123,100) |
| 51007<sub>(2,6,7,16,17,21)</sub> | (132,020) |
| 51075<sub>(2,6,8,9,16,17)</sub> | (132,020) |
| 51079<sub>(2,6,8,9,16,21)</sub> | (132,020) |
| 51083<sub>(2,6,8,9,17,21)</sub> | (132,020) |
| 51123<sub>(2,6,8,10,14,21)</sub> | (312,000) |
| 51144<sub>(2,6,8,10,20,21)</sub> | (312,000) |
| 51274<sub>(2,6,8,14,20,21)</sub> | (312,000) |
| 51293<sub>(2,6,8,16,17,21)</sub> | (132,020) |
| 51310<sub>(2,6,9,10,11,12)</sub> | (312,020) |
| 51312<sub>(2,6,9,10,11,14)</sub> | (312,020) |
| 51318<sub>(2,6,9,10,11,20)</sub> | (312,020) |
| 51319<sub>(2,6,9,10,11,21)</sub> | (312,020) |
| 51321<sub>(2,6,9,10,12,14)</sub> | (312,020) |
| 51327<sub>(2,6,9,10,12,20)</sub> | (312,020) |
| 51328<sub>(2,6,9,10,12,21)</sub> | (312,020) |
| 51338<sub>(2,6,9,10,14,16)</sub> | (123,100) |
| 51339<sub>(2,6,9,10,14,17)</sub> | (123,100) |
| 51343<sub>(2,6,9,10,14,21)</sub> | (312,020) |
| 51350<sub>(2,6,9,10,16,17)</sub> | (123,100) |
| 51353<sub>(2,6,9,10,16,20)</sub> | (123,100) |
| 51357<sub>(2,6,9,10,17,20)</sub> | (123,100) |
| 51364<sub>(2,6,9,10,20,21)</sub> | (312,020) |
| 51366<sub>(2,6,9,11,12,14)</sub> | (312,020) |
| 51372<sub>(2,6,9,11,12,20)</sub> | (312,020) |
| 51373<sub>(2,6,9,11,12,21)</sub> | (312,020) |
| 51387<sub>(2,6,9,11,14,20)</sub> | (312,020) |
| 51388<sub>(2,6,9,11,14,21)</sub> | (312,020) |
| 51409<sub>(2,6,9,11,20,21)</sub> | (312,020) |
| 51423<sub>(2,6,9,12,14,20)</sub> | (312,020) |
| 51424<sub>(2,6,9,12,14,21)</sub> | (312,020) |
| 51445<sub>(2,6,9,12,20,21)</sub> | (312,020) |
| 51480<sub>(2,6,9,14,16,17)</sub> | (123,100) |
| 51483<sub>(2,6,9,14,16,20)</sub> | (123,100) |
| 51487<sub>(2,6,9,14,17,20)</sub> | (123,100) |
| 51494<sub>(2,6,9,14,20,21)</sub> | (312,020) |
| 51512<sub>(2,6,9,16,17,20)</sub> | (123,100) |
| 51513<sub>(2,6,9,16,17,21)</sub> | (132,020) |
| 51531<sub>(2,6,10,11,12,14)</sub> | (312,020) |
| 51537<sub>(2,6,10,11,12,20)</sub> | (312,020) |
| 51538<sub>(2,6,10,11,12,21)</sub> | (312,020) |
| 51548<sub>(2,6,10,11,14,16)</sub> | (123,120) |
| 51551<sub>(2,6,10,11,14,19)</sub> | (123,120) |
| 51553<sub>(2,6,10,11,14,21)</sub> | (312,020) |
| 51562<sub>(2,6,10,11,16,19)</sub> | (123,120) |
| 51563<sub>(2,6,10,11,16,20)</sub> | (123,120) |
| 51572<sub>(2,6,10,11,19,20)</sub> | (123,120) |
| 51574<sub>(2,6,10,11,20,21)</sub> | (312,020) |
| 51589<sub>(2,6,10,12,14,21)</sub> | (312,020) |
| 51610<sub>(2,6,10,12,20,21)</sub> | (312,020) |
| 51645<sub>(2,6,10,14,16,17)</sub> | (123,100) |
| 51646<sub>(2,6,10,14,16,18)</sub> | (123,110) |
| 51647<sub>(2,6,10,14,16,19)</sub> | (123,120) |
| 51677<sub>(2,6,10,16,17,20)</sub> | (123,100) |
| 51680<sub>(2,6,10,16,18,20)</sub> | (123,110) |
| 51682<sub>(2,6,10,16,19,20)</sub> | (123,120) |
| 51708<sub>(2,6,11,12,14,20)</sub> | (312,020) |
| 51709<sub>(2,6,11,12,14,21)</sub> | (312,020) |
| 51730<sub>(2,6,11,12,20,21)</sub> | (312,020) |
| 51767<sub>(2,6,11,14,16,19)</sub> | (123,120) |
| 51768<sub>(2,6,11,14,16,20)</sub> | (123,120) |
| 51777<sub>(2,6,11,14,19,20)</sub> | (123,120) |
| 51779<sub>(2,6,11,14,20,21)</sub> | (312,020) |
| 51802<sub>(2,6,11,16,19,20)</sub> | (123,120) |
| 51803<sub>(2,6,11,16,19,21)</sub> | (132,110) |
| 51863<sub>(2,6,12,14,20,21)</sub> | (312,020) |
| 51972<sub>(2,6,14,16,17,20)</sub> | (123,100) |
| 51975<sub>(2,6,14,16,18,20)</sub> | (123,110) |
| 51977<sub>(2,6,14,16,19,20)</sub> | (123,120) |
| 52080<sub>(2,7,8,9,16,21)</sub> | (132,020) |
| 52084<sub>(2,7,8,9,17,21)</sub> | (132,020) |
| 52123<sub>(2,7,8,10,14,20)</sub> | (312,000) |
| 52124<sub>(2,7,8,10,14,21)</sub> | (312,000) |
| 52145<sub>(2,7,8,10,20,21)</sub> | (312,000) |
| 52275<sub>(2,7,8,14,20,21)</sub> | (312,000) |
| 52294<sub>(2,7,8,16,17,21)</sub> | (132,020) |
| 52311<sub>(2,7,9,10,11,12)</sub> | (132,120) |
| 52315<sub>(2,7,9,10,11,16)</sub> | (132,120) |
| 52316<sub>(2,7,9,10,11,17)</sub> | (132,120) |
| 52320<sub>(2,7,9,10,11,21)</sub> | (132,120) |
| 52324<sub>(2,7,9,10,12,16)</sub> | (132,120) |
| 52325<sub>(2,7,9,10,12,17)</sub> | (132,120) |
| 52329<sub>(2,7,9,10,12,21)</sub> | (132,120) |
| 52339<sub>(2,7,9,10,14,16)</sub> | (123,100) |
| 52340<sub>(2,7,9,10,14,17)</sub> | (123,100) |
| 52343<sub>(2,7,9,10,14,20)</sub> | (123,100) |
| 52354<sub>(2,7,9,10,16,20)</sub> | (123,100) |
| 52355<sub>(2,7,9,10,16,21)</sub> | (132,120) |
| 52358<sub>(2,7,9,10,17,20)</sub> | (123,100) |
| 52359<sub>(2,7,9,10,17,21)</sub> | (132,120) |
| 52369<sub>(2,7,9,11,12,16)</sub> | (132,120) |
| 52370<sub>(2,7,9,11,12,17)</sub> | (132,120) |
| 52374<sub>(2,7,9,11,12,21)</sub> | (132,120) |
| 52390<sub>(2,7,9,11,15,16)</sub> | (123,200) |
| 52391<sub>(2,7,9,11,15,17)</sub> | (123,200) |
| 52394<sub>(2,7,9,11,15,20)</sub> | (123,200) |
| 52399<sub>(2,7,9,11,16,20)</sub> | (123,200) |
| 52400<sub>(2,7,9,11,16,21)</sub> | (132,120) |
| 52403<sub>(2,7,9,11,17,20)</sub> | (123,200) |
| 52404<sub>(2,7,9,11,17,21)</sub> | (132,120) |
| 52436<sub>(2,7,9,12,16,21)</sub> | (132,120) |
| 52440<sub>(2,7,9,12,17,21)</sub> | (132,120) |
| 52463<sub>(2,7,9,13,16,20)</sub> | (123,000) |
| 52467<sub>(2,7,9,13,17,20)</sub> | (123,000) |
| 52484<sub>(2,7,9,14,16,20)</sub> | (123,100) |
| 52488<sub>(2,7,9,14,17,20)</sub> | (123,100) |
| 52499<sub>(2,7,9,15,16,20)</sub> | (123,200) |
| 52503<sub>(2,7,9,15,17,20)</sub> | (123,200) |
| 52534<sub>(2,7,10,11,12,16)</sub> | (132,120) |
| 52535<sub>(2,7,10,11,12,17)</sub> | (132,120) |
| 52539<sub>(2,7,10,11,12,21)</sub> | (132,120) |
| 52561<sub>(2,7,10,11,16,17)</sub> | (132,120) |
| 52565<sub>(2,7,10,11,16,21)</sub> | (132,120) |
| 52569<sub>(2,7,10,11,17,21)</sub> | (132,120) |
| 52597<sub>(2,7,10,12,16,17)</sub> | (132,120) |
| 52601<sub>(2,7,10,12,16,21)</sub> | (132,120) |
| 52605<sub>(2,7,10,12,17,21)</sub> | (132,120) |
| 52646<sub>(2,7,10,14,16,17)</sub> | (123,100) |
| 52649<sub>(2,7,10,14,16,20)</sub> | (123,100) |
| 52653<sub>(2,7,10,14,17,20)</sub> | (123,100) |
| 52660<sub>(2,7,10,14,20,21)</sub> | (312,000) |
| 52678<sub>(2,7,10,16,17,20)</sub> | (123,100) |
| 52679<sub>(2,7,10,16,17,21)</sub> | (132,120) |
| 52717<sub>(2,7,11,12,16,17)</sub> | (132,120) |
| 52721<sub>(2,7,11,12,16,21)</sub> | (132,120) |
| 52725<sub>(2,7,11,12,17,21)</sub> | (132,120) |
| 52781<sub>(2,7,11,15,16,17)</sub> | (123,200) |
| 52784<sub>(2,7,11,15,16,20)</sub> | (123,200) |
| 52788<sub>(2,7,11,15,17,20)</sub> | (123,200) |
| 52795<sub>(2,7,11,15,20,21)</sub> | (312,120) |
| 52798<sub>(2,7,11,16,17,20)</sub> | (123,200) |
| 52799<sub>(2,7,11,16,17,21)</sub> | (132,120) |
| 52883<sub>(2,7,12,16,17,21)</sub> | (132,120) |
| 52938<sub>(2,7,13,16,17,20)</sub> | (123,000) |
| 52973<sub>(2,7,14,16,17,20)</sub> | (123,100) |
| 52993<sub>(2,7,15,16,17,20)</sub> | (123,200) |
| 53229<sub>(2,8,9,16,17,21)</sub> | (132,020) |
| 53375<sub>(2,8,10,14,20,21)</sub> | (312,000) |
| 53742<sub>(2,9,10,11,12,14)</sub> | (312,020) |
| 53744<sub>(2,9,10,11,12,16)</sub> | (132,120) |
| 53745<sub>(2,9,10,11,12,17)</sub> | (132,120) |
| 53748<sub>(2,9,10,11,12,20)</sub> | (312,020) |
| 53763<sub>(2,9,10,11,14,20)</sub> | (312,020) |
| 53764<sub>(2,9,10,11,14,21)</sub> | (312,020) |
| 53771<sub>(2,9,10,11,16,17)</sub> | (132,120) |
| 53775<sub>(2,9,10,11,16,21)</sub> | (132,120) |
| 53779<sub>(2,9,10,11,17,21)</sub> | (132,120) |
| 53785<sub>(2,9,10,11,20,21)</sub> | (312,020) |
| 53799<sub>(2,9,10,12,14,20)</sub> | (312,020) |
| 53800<sub>(2,9,10,12,14,21)</sub> | (312,020) |
| 53807<sub>(2,9,10,12,16,17)</sub> | (132,120) |
| 53811<sub>(2,9,10,12,16,21)</sub> | (132,120) |
| 53815<sub>(2,9,10,12,17,21)</sub> | (132,120) |
| 53821<sub>(2,9,10,12,20,21)</sub> | (312,020) |
| 53856<sub>(2,9,10,14,16,17)</sub> | (123,100) |
| 53859<sub>(2,9,10,14,16,20)</sub> | (123,100) |
| 53863<sub>(2,9,10,14,17,20)</sub> | (123,100) |
| 53870<sub>(2,9,10,14,20,21)</sub> | (312,020) |
| 53888<sub>(2,9,10,16,17,20)</sub> | (123,100) |
| 53889<sub>(2,9,10,16,17,21)</sub> | (132,120) |
| 53919<sub>(2,9,11,12,14,20)</sub> | (312,020) |
| 53920<sub>(2,9,11,12,14,21)</sub> | (312,020) |
| 53927<sub>(2,9,11,12,16,17)</sub> | (132,120) |
| 53931<sub>(2,9,11,12,16,21)</sub> | (132,120) |
| 53935<sub>(2,9,11,12,17,21)</sub> | (132,120) |
| 53941<sub>(2,9,11,12,20,21)</sub> | (312,020) |
| 53990<sub>(2,9,11,14,20,21)</sub> | (312,020) |
| 53991<sub>(2,9,11,15,16,17)</sub> | (123,200) |
| 53994<sub>(2,9,11,15,16,20)</sub> | (123,200) |
| 53998<sub>(2,9,11,15,17,20)</sub> | (123,200) |
| 54008<sub>(2,9,11,16,17,20)</sub> | (123,200) |
| 54009<sub>(2,9,11,16,17,21)</sub> | (132,120) |
| 54074<sub>(2,9,12,14,20,21)</sub> | (312,020) |
| 54093<sub>(2,9,12,16,17,21)</sub> | (132,120) |
| 54148<sub>(2,9,13,16,17,20)</sub> | (123,000) |
| 54183<sub>(2,9,14,16,17,20)</sub> | (123,100) |
| 54203<sub>(2,9,15,16,17,20)</sub> | (123,200) |
| 54249<sub>(2,10,11,12,14,20)</sub> | (312,020) |
| 54250<sub>(2,10,11,12,14,21)</sub> | (312,020) |
| 54257<sub>(2,10,11,12,16,17)</sub> | (132,120) |
| 54261<sub>(2,10,11,12,16,21)</sub> | (132,120) |
| 54265<sub>(2,10,11,12,17,21)</sub> | (132,120) |
| 54271<sub>(2,10,11,12,20,21)</sub> | (312,020) |
| 54308<sub>(2,10,11,14,16,19)</sub> | (123,120) |
| 54309<sub>(2,10,11,14,16,20)</sub> | (123,120) |
| 54318<sub>(2,10,11,14,19,20)</sub> | (123,120) |
| 54320<sub>(2,10,11,14,20,21)</sub> | (312,020) |
| 54339<sub>(2,10,11,16,17,21)</sub> | (132,120) |
| 54343<sub>(2,10,11,16,19,20)</sub> | (123,120) |
| 54404<sub>(2,10,12,14,20,21)</sub> | (312,020) |
| 54423<sub>(2,10,12,16,17,21)</sub> | (132,120) |
| 54513<sub>(2,10,14,16,17,20)</sub> | (123,100) |
| 54516<sub>(2,10,14,16,18,20)</sub> | (123,110) |
| 54518<sub>(2,10,14,16,19,20)</sub> | (123,120) |
| 54614<sub>(2,11,12,14,20,21)</sub> | (312,020) |
| 54633<sub>(2,11,12,16,17,21)</sub> | (132,120) |
| 54728<sub>(2,11,14,16,19,20)</sub> | (123,120) |
| 54743<sub>(2,11,15,16,17,20)</sub> | (123,200) |
| 55338<sub>(3,4,5,9,13,20)</sub> | (312,200) |
| 55339<sub>(3,4,5,9,13,21)</sub> | (312,200) |
| 55367<sub>(3,4,5,9,20,21)</sub> | (312,200) |
| 55412<sub>(3,4,5,10,16,21)</sub> | (132,000) |
| 55419<sub>(3,4,5,10,18,21)</sub> | (132,000) |
| 55531<sub>(3,4,5,13,20,21)</sub> | (312,200) |
| 55574<sub>(3,4,5,16,18,21)</sub> | (132,000) |
| 55855<sub>(3,4,6,10,14,20)</sub> | (312,010) |
| 55856<sub>(3,4,6,10,14,21)</sub> | (312,010) |
| 55877<sub>(3,4,6,10,20,21)</sub> | (312,010) |
| 55910<sub>(3,4,6,11,16,19)</sub> | (132,110) |
| 55912<sub>(3,4,6,11,16,21)</sub> | (132,110) |
| 55921<sub>(3,4,6,11,19,21)</sub> | (132,110) |
| 56007<sub>(3,4,6,14,20,21)</sub> | (312,010) |
| 56031<sub>(3,4,6,16,19,21)</sub> | (132,110) |
| 56172<sub>(3,4,7,9,16,17)</sub> | (132,220) |
| 56176<sub>(3,4,7,9,16,21)</sub> | (132,220) |
| 56180<sub>(3,4,7,9,17,21)</sub> | (132,220) |
| 56271<sub>(3,4,7,11,15,21)</sub> | (312,120) |
| 56286<sub>(3,4,7,11,20,21)</sub> | (312,120) |
| 56386<sub>(3,4,7,15,20,21)</sub> | (312,120) |
| 56390<sub>(3,4,7,16,17,21)</sub> | (132,220) |
| 56856<sub>(3,4,9,13,20,21)</sub> | (312,200) |
| 56896<sub>(3,4,9,16,17,21)</sub> | (132,220) |
| 57042<sub>(3,4,10,14,20,21)</sub> | (312,010) |
| 57064<sub>(3,4,10,16,18,21)</sub> | (132,000) |
| 57177<sub>(3,4,11,15,20,21)</sub> | (312,120) |
| 57186<sub>(3,4,11,16,19,21)</sub> | (132,110) |
| 57409<sub>(3,5,6,7,8,10)</sub> | (132,100) |
| 57410<sub>(3,5,6,7,8,11)</sub> | (312,110) |
| 57414<sub>(3,5,6,7,8,15)</sub> | (312,110) |
| 57415<sub>(3,5,6,7,8,16)</sub> | (132,100) |
| 57417<sub>(3,5,6,7,8,18)</sub> | (132,100) |
| 57419<sub>(3,5,6,7,8,20)</sub> | (312,110) |
| 57438<sub>(3,5,6,7,10,16)</sub> | (132,100) |
| 57440<sub>(3,5,6,7,10,18)</sub> | (132,100) |
| 57443<sub>(3,5,6,7,10,21)</sub> | (132,100) |
| 57447<sub>(3,5,6,7,11,15)</sub> | (312,110) |
| 57452<sub>(3,5,6,7,11,20)</sub> | (312,110) |
| 57453<sub>(3,5,6,7,11,21)</sub> | (312,110) |
| 57482<sub>(3,5,6,7,15,20)</sub> | (312,110) |
| 57483<sub>(3,5,6,7,15,21)</sub> | (312,110) |
| 57485<sub>(3,5,6,7,16,18)</sub> | (132,100) |
| 57488<sub>(3,5,6,7,16,21)</sub> | (132,100) |
| 57495<sub>(3,5,6,7,18,21)</sub> | (132,100) |
| 57498<sub>(3,5,6,7,20,21)</sub> | (312,110) |
| 57516<sub>(3,5,6,8,10,16)</sub> | (132,100) |
| 57518<sub>(3,5,6,8,10,18)</sub> | (132,100) |
| 57521<sub>(3,5,6,8,10,21)</sub> | (132,100) |
| 57525<sub>(3,5,6,8,11,15)</sub> | (312,110) |
| 57530<sub>(3,5,6,8,11,20)</sub> | (312,110) |
| 57531<sub>(3,5,6,8,11,21)</sub> | (312,110) |
| 57560<sub>(3,5,6,8,15,20)</sub> | (312,110) |
| 57561<sub>(3,5,6,8,15,21)</sub> | (312,110) |
| 57563<sub>(3,5,6,8,16,18)</sub> | (132,100) |
| 57566<sub>(3,5,6,8,16,21)</sub> | (132,100) |
| 57573<sub>(3,5,6,8,18,21)</sub> | (132,100) |
| 57576<sub>(3,5,6,8,20,21)</sub> | (312,110) |
| 57671<sub>(3,5,6,10,14,16)</sub> | (123,110) |
| 57673<sub>(3,5,6,10,14,18)</sub> | (123,110) |
| 57675<sub>(3,5,6,10,14,20)</sub> | (123,110) |
| 57686<sub>(3,5,6,10,16,20)</sub> | (123,110) |
| 57687<sub>(3,5,6,10,16,21)</sub> | (132,100) |
| 57693<sub>(3,5,6,10,18,20)</sub> | (123,110) |
| 57694<sub>(3,5,6,10,18,21)</sub> | (132,100) |
| 57726<sub>(3,5,6,11,15,20)</sub> | (312,110) |
| 57727<sub>(3,5,6,11,15,21)</sub> | (312,110) |
| 57742<sub>(3,5,6,11,20,21)</sub> | (312,110) |
| 57814<sub>(3,5,6,14,16,18)</sub> | (123,110) |
| 57816<sub>(3,5,6,14,16,20)</sub> | (123,110) |
| 57823<sub>(3,5,6,14,18,20)</sub> | (123,110) |
| 57842<sub>(3,5,6,15,20,21)</sub> | (312,110) |
| 57848<sub>(3,5,6,16,18,20)</sub> | (123,110) |
| 57849<sub>(3,5,6,16,18,21)</sub> | (132,100) |
| 57880<sub>(3,5,7,8,10,16)</sub> | (132,100) |
| 57882<sub>(3,5,7,8,10,18)</sub> | (132,100) |
| 57885<sub>(3,5,7,8,10,21)</sub> | (132,100) |
| 57889<sub>(3,5,7,8,11,15)</sub> | (312,110) |
| 57894<sub>(3,5,7,8,11,20)</sub> | (312,110) |
| 57895<sub>(3,5,7,8,11,21)</sub> | (312,110) |
| 57924<sub>(3,5,7,8,15,20)</sub> | (312,110) |
| 57925<sub>(3,5,7,8,15,21)</sub> | (312,110) |
| 57927<sub>(3,5,7,8,16,18)</sub> | (132,100) |
| 57930<sub>(3,5,7,8,16,21)</sub> | (132,100) |
| 57937<sub>(3,5,7,8,18,21)</sub> | (132,100) |
| 57940<sub>(3,5,7,8,20,21)</sub> | (312,110) |
| 58010<sub>(3,5,7,10,11,15)</sub> | (123,210) |
| 58011<sub>(3,5,7,10,11,16)</sub> | (123,210) |
| 58013<sub>(3,5,7,10,11,18)</sub> | (123,210) |
| 58015<sub>(3,5,7,10,11,20)</sub> | (123,210) |
| 58041<sub>(3,5,7,10,15,16)</sub> | (123,210) |
| 58043<sub>(3,5,7,10,15,18)</sub> | (123,210) |
| 58045<sub>(3,5,7,10,15,20)</sub> | (123,210) |
| 58050<sub>(3,5,7,10,16,20)</sub> | (123,210) |
| 58051<sub>(3,5,7,10,16,21)</sub> | (132,100) |
| 58057<sub>(3,5,7,10,18,20)</sub> | (123,210) |
| 58058<sub>(3,5,7,10,18,21)</sub> | (132,100) |
| 58086<sub>(3,5,7,11,15,16)</sub> | (123,210) |
| 58088<sub>(3,5,7,11,15,18)</sub> | (123,210) |
| 58091<sub>(3,5,7,11,15,21)</sub> | (312,110) |
| 58093<sub>(3,5,7,11,16,18)</sub> | (123,210) |
| 58095<sub>(3,5,7,11,16,20)</sub> | (123,210) |
| 58102<sub>(3,5,7,11,18,20)</sub> | (123,210) |
| 58106<sub>(3,5,7,11,20,21)</sub> | (312,110) |
| 58193<sub>(3,5,7,15,16,18)</sub> | (123,210) |
| 58195<sub>(3,5,7,15,16,20)</sub> | (123,210) |
| 58202<sub>(3,5,7,15,18,20)</sub> | (123,210) |
| 58206<sub>(3,5,7,15,20,21)</sub> | (312,110) |
| 58212<sub>(3,5,7,16,18,20)</sub> | (123,210) |
| 58213<sub>(3,5,7,16,18,21)</sub> | (132,100) |
| 58337<sub>(3,5,8,10,16,21)</sub> | (132,100) |
| 58344<sub>(3,5,8,10,18,21)</sub> | (132,100) |
| 58376<sub>(3,5,8,11,15,20)</sub> | (312,110) |
| 58377<sub>(3,5,8,11,15,21)</sub> | (312,110) |
| 58392<sub>(3,5,8,11,20,21)</sub> | (312,110) |
| 58492<sub>(3,5,8,15,20,21)</sub> | (312,110) |
| 58499<sub>(3,5,8,16,18,21)</sub> | (132,100) |
| 58513<sub>(3,5,9,10,11,12)</sub> | (132,200) |
| 58517<sub>(3,5,9,10,11,16)</sub> | (132,200) |
| 58519<sub>(3,5,9,10,11,18)</sub> | (132,200) |
| 58522<sub>(3,5,9,10,11,21)</sub> | (132,200) |
| 58526<sub>(3,5,9,10,12,16)</sub> | (132,200) |
| 58528<sub>(3,5,9,10,12,18)</sub> | (132,200) |
| 58531<sub>(3,5,9,10,12,21)</sub> | (132,200) |
| 58534<sub>(3,5,9,10,13,16)</sub> | (123,010) |
| 58536<sub>(3,5,9,10,13,18)</sub> | (123,010) |
| 58538<sub>(3,5,9,10,13,20)</sub> | (123,010) |
| 58556<sub>(3,5,9,10,16,20)</sub> | (123,010) |
| 58557<sub>(3,5,9,10,16,21)</sub> | (132,200) |
| 58563<sub>(3,5,9,10,18,20)</sub> | (123,010) |
| 58564<sub>(3,5,9,10,18,21)</sub> | (132,200) |
| 58571<sub>(3,5,9,11,12,16)</sub> | (132,200) |
| 58573<sub>(3,5,9,11,12,18)</sub> | (132,200) |
| 58576<sub>(3,5,9,11,12,21)</sub> | (132,200) |
| 58599<sub>(3,5,9,11,16,18)</sub> | (132,200) |
| 58602<sub>(3,5,9,11,16,21)</sub> | (132,200) |
| 58609<sub>(3,5,9,11,18,21)</sub> | (132,200) |
| 58635<sub>(3,5,9,12,16,18)</sub> | (132,200) |
| 58638<sub>(3,5,9,12,16,21)</sub> | (132,200) |
| 58645<sub>(3,5,9,12,18,21)</sub> | (132,200) |
| 58663<sub>(3,5,9,13,16,18)</sub> | (123,010) |
| 58665<sub>(3,5,9,13,16,20)</sub> | (123,010) |
| 58672<sub>(3,5,9,13,18,20)</sub> | (123,010) |
| 58676<sub>(3,5,9,13,20,21)</sub> | (312,200) |
| 58718<sub>(3,5,9,16,18,20)</sub> | (123,010) |
| 58719<sub>(3,5,9,16,18,21)</sub> | (132,200) |
| 58736<sub>(3,5,10,11,12,16)</sub> | (132,200) |
| 58738<sub>(3,5,10,11,12,18)</sub> | (132,200) |
| 58741<sub>(3,5,10,11,12,21)</sub> | (132,200) |
| 58757<sub>(3,5,10,11,15,16)</sub> | (123,210) |
| 58759<sub>(3,5,10,11,15,18)</sub> | (123,210) |
| 58761<sub>(3,5,10,11,15,20)</sub> | (123,210) |
| 58766<sub>(3,5,10,11,16,20)</sub> | (123,210) |
| 58767<sub>(3,5,10,11,16,21)</sub> | (132,200) |
| 58773<sub>(3,5,10,11,18,20)</sub> | (123,210) |
| 58774<sub>(3,5,10,11,18,21)</sub> | (132,200) |
| 58803<sub>(3,5,10,12,16,21)</sub> | (132,200) |
| 58810<sub>(3,5,10,12,18,21)</sub> | (132,200) |
| 58830<sub>(3,5,10,13,16,20)</sub> | (123,010) |
| 58837<sub>(3,5,10,13,18,20)</sub> | (123,010) |
| 58851<sub>(3,5,10,14,16,20)</sub> | (123,110) |
| 58858<sub>(3,5,10,14,18,20)</sub> | (123,110) |
| 58866<sub>(3,5,10,15,16,20)</sub> | (123,210) |
| 58873<sub>(3,5,10,15,18,20)</sub> | (123,210) |
| 58920<sub>(3,5,11,12,16,18)</sub> | (132,200) |
| 58923<sub>(3,5,11,12,16,21)</sub> | (132,200) |
| 58930<sub>(3,5,11,12,18,21)</sub> | (132,200) |
| 58984<sub>(3,5,11,15,16,18)</sub> | (123,210) |
| 58986<sub>(3,5,11,15,16,20)</sub> | (123,210) |
| 58993<sub>(3,5,11,15,18,20)</sub> | (123,210) |
| 58997<sub>(3,5,11,15,20,21)</sub> | (312,110) |
| 59003<sub>(3,5,11,16,18,20)</sub> | (123,210) |
| 59004<sub>(3,5,11,16,18,21)</sub> | (132,200) |
| 59088<sub>(3,5,12,16,18,21)</sub> | (132,200) |
| 59143<sub>(3,5,13,16,18,20)</sub> | (123,010) |
| 59178<sub>(3,5,14,16,18,20)</sub> | (123,110) |
| 59198<sub>(3,5,15,16,18,20)</sub> | (123,210) |
| 59245<sub>(3,6,7,8,10,16)</sub> | (132,100) |
| 59247<sub>(3,6,7,8,10,18)</sub> | (132,100) |
| 59250<sub>(3,6,7,8,10,21)</sub> | (132,100) |
| 59254<sub>(3,6,7,8,11,15)</sub> | (312,110) |
| 59259<sub>(3,6,7,8,11,20)</sub> | (312,110) |
| 59260<sub>(3,6,7,8,11,21)</sub> | (312,110) |
| 59289<sub>(3,6,7,8,15,20)</sub> | (312,110) |
| 59290<sub>(3,6,7,8,15,21)</sub> | (312,110) |
| 59292<sub>(3,6,7,8,16,18)</sub> | (132,100) |
| 59295<sub>(3,6,7,8,16,21)</sub> | (132,100) |
| 59302<sub>(3,6,7,8,18,21)</sub> | (132,100) |
| 59305<sub>(3,6,7,8,20,21)</sub> | (312,110) |
| 59413<sub>(3,6,7,10,16,18)</sub> | (132,100) |
| 59416<sub>(3,6,7,10,16,21)</sub> | (132,100) |
| 59423<sub>(3,6,7,10,18,21)</sub> | (132,100) |
| 59451<sub>(3,6,7,11,15,16)</sub> | (123,220) |
| 59454<sub>(3,6,7,11,15,19)</sub> | (123,220) |
| 59456<sub>(3,6,7,11,15,21)</sub> | (312,110) |
| 59459<sub>(3,6,7,11,16,19)</sub> | (123,220) |
| 59460<sub>(3,6,7,11,16,20)</sub> | (123,220) |
| 59469<sub>(3,6,7,11,19,20)</sub> | (123,220) |
| 59471<sub>(3,6,7,11,20,21)</sub> | (312,110) |
| 59559<sub>(3,6,7,15,16,19)</sub> | (123,220) |
| 59560<sub>(3,6,7,15,16,20)</sub> | (123,220) |
| 59569<sub>(3,6,7,15,19,20)</sub> | (123,220) |
| 59571<sub>(3,6,7,15,20,21)</sub> | (312,110) |
| 59578<sub>(3,6,7,16,18,21)</sub> | (132,100) |
| 59579<sub>(3,6,7,16,19,20)</sub> | (123,220) |
| 59699<sub>(3,6,8,10,16,18)</sub> | (132,100) |
| 59702<sub>(3,6,8,10,16,21)</sub> | (132,100) |
| 59709<sub>(3,6,8,10,18,21)</sub> | (132,100) |
| 59741<sub>(3,6,8,11,15,20)</sub> | (312,110) |
| 59742<sub>(3,6,8,11,15,21)</sub> | (312,110) |
| 59757<sub>(3,6,8,11,20,21)</sub> | (312,110) |
| 59857<sub>(3,6,8,15,20,21)</sub> | (312,110) |
| 59864<sub>(3,6,8,16,18,21)</sub> | (132,100) |
| 60214<sub>(3,6,10,14,16,18)</sub> | (123,110) |
| 60216<sub>(3,6,10,14,16,20)</sub> | (123,110) |
| 60223<sub>(3,6,10,14,18,20)</sub> | (123,110) |
| 60227<sub>(3,6,10,14,20,21)</sub> | (312,010) |
| 60248<sub>(3,6,10,16,18,20)</sub> | (123,110) |
| 60249<sub>(3,6,10,16,18,21)</sub> | (132,100) |
| 60350<sub>(3,6,11,15,16,19)</sub> | (123,220) |
| 60351<sub>(3,6,11,15,16,20)</sub> | (123,220) |
| 60360<sub>(3,6,11,15,19,20)</sub> | (123,220) |
| 60362<sub>(3,6,11,15,20,21)</sub> | (312,110) |
| 60370<sub>(3,6,11,16,19,20)</sub> | (123,220) |
| 60371<sub>(3,6,11,16,19,21)</sub> | (132,110) |
| 60543<sub>(3,6,14,16,18,20)</sub> | (123,110) |
| 60565<sub>(3,6,15,16,19,20)</sub> | (123,220) |
| 60700<sub>(3,7,8,10,16,18)</sub> | (132,100) |
| 60703<sub>(3,7,8,10,16,21)</sub> | (132,100) |
| 60710<sub>(3,7,8,10,18,21)</sub> | (132,100) |
| 60743<sub>(3,7,8,11,15,21)</sub> | (312,110) |
| 60758<sub>(3,7,8,11,20,21)</sub> | (312,110) |
| 60858<sub>(3,7,8,15,20,21)</sub> | (312,110) |
| 60865<sub>(3,7,8,16,18,21)</sub> | (132,100) |
| 60879<sub>(3,7,9,10,11,12)</sub> | (312,100) |
| 60882<sub>(3,7,9,10,11,15)</sub> | (312,100) |
| 60887<sub>(3,7,9,10,11,20)</sub> | (312,100) |
| 60888<sub>(3,7,9,10,11,21)</sub> | (312,100) |
| 60891<sub>(3,7,9,10,12,15)</sub> | (312,100) |
| 60896<sub>(3,7,9,10,12,20)</sub> | (312,100) |
| 60897<sub>(3,7,9,10,12,21)</sub> | (312,100) |
| 60917<sub>(3,7,9,10,15,20)</sub> | (312,100) |
| 60918<sub>(3,7,9,10,15,21)</sub> | (312,100) |
| 60933<sub>(3,7,9,10,20,21)</sub> | (312,100) |
| 60936<sub>(3,7,9,11,12,15)</sub> | (312,100) |
| 60941<sub>(3,7,9,11,12,20)</sub> | (312,100) |
| 60942<sub>(3,7,9,11,12,21)</sub> | (312,100) |
| 60958<sub>(3,7,9,11,15,16)</sub> | (123,200) |
| 60959<sub>(3,7,9,11,15,17)</sub> | (123,200) |
| 60963<sub>(3,7,9,11,15,21)</sub> | (312,100) |
| 60964<sub>(3,7,9,11,16,17)</sub> | (123,200) |
| 60967<sub>(3,7,9,11,16,20)</sub> | (123,200) |
| 60971<sub>(3,7,9,11,17,20)</sub> | (123,200) |
| 60978<sub>(3,7,9,11,20,21)</sub> | (312,100) |
| 60998<sub>(3,7,9,12,15,20)</sub> | (312,100) |
| 60999<sub>(3,7,9,12,15,21)</sub> | (312,100) |
| 61014<sub>(3,7,9,12,20,21)</sub> | (312,100) |
| 61064<sub>(3,7,9,15,16,17)</sub> | (123,200) |
| 61067<sub>(3,7,9,15,16,20)</sub> | (123,200) |
| 61071<sub>(3,7,9,15,17,20)</sub> | (123,200) |
| 61078<sub>(3,7,9,15,20,21)</sub> | (312,100) |
| 61081<sub>(3,7,9,16,17,20)</sub> | (123,200) |
| 61082<sub>(3,7,9,16,17,21)</sub> | (132,220) |
| 61101<sub>(3,7,10,11,12,15)</sub> | (312,100) |
| 61106<sub>(3,7,10,11,12,20)</sub> | (312,100) |
| 61107<sub>(3,7,10,11,12,21)</sub> | (312,100) |
| 61123<sub>(3,7,10,11,15,16)</sub> | (123,210) |
| 61125<sub>(3,7,10,11,15,18)</sub> | (123,210) |
| 61128<sub>(3,7,10,11,15,21)</sub> | (312,100) |
| 61130<sub>(3,7,10,11,16,18)</sub> | (123,210) |
| 61132<sub>(3,7,10,11,16,20)</sub> | (123,210) |
| 61139<sub>(3,7,10,11,18,20)</sub> | (123,210) |
| 61143<sub>(3,7,10,11,20,21)</sub> | (312,100) |
| 61163<sub>(3,7,10,12,15,20)</sub> | (312,100) |
| 61164<sub>(3,7,10,12,15,21)</sub> | (312,100) |
| 61179<sub>(3,7,10,12,20,21)</sub> | (312,100) |
| 61230<sub>(3,7,10,15,16,18)</sub> | (123,210) |
| 61232<sub>(3,7,10,15,16,20)</sub> | (123,210) |
| 61239<sub>(3,7,10,15,18,20)</sub> | (123,210) |
| 61243<sub>(3,7,10,15,20,21)</sub> | (312,100) |
| 61249<sub>(3,7,10,16,18,20)</sub> | (123,210) |
| 61250<sub>(3,7,10,16,18,21)</sub> | (132,100) |
| 61284<sub>(3,7,11,12,15,21)</sub> | (312,100) |
| 61299<sub>(3,7,11,12,20,21)</sub> | (312,100) |
| 61349<sub>(3,7,11,15,16,17)</sub> | (123,200) |
| 61350<sub>(3,7,11,15,16,18)</sub> | (123,210) |
| 61351<sub>(3,7,11,15,16,19)</sub> | (123,220) |
| 61366<sub>(3,7,11,16,17,20)</sub> | (123,200) |
| 61369<sub>(3,7,11,16,18,20)</sub> | (123,210) |
| 61371<sub>(3,7,11,16,19,20)</sub> | (123,220) |
| 61447<sub>(3,7,12,15,20,21)</sub> | (312,100) |
| 61561<sub>(3,7,15,16,17,20)</sub> | (123,200) |
| 61564<sub>(3,7,15,16,18,20)</sub> | (123,210) |
| 61566<sub>(3,7,15,16,19,20)</sub> | (123,220) |
| 61965<sub>(3,8,10,16,18,21)</sub> | (132,100) |
| 62078<sub>(3,8,11,15,20,21)</sub> | (312,110) |
| 62311<sub>(3,9,10,11,12,15)</sub> | (312,100) |
| 62312<sub>(3,9,10,11,12,16)</sub> | (132,200) |
| 62314<sub>(3,9,10,11,12,18)</sub> | (132,200) |
| 62316<sub>(3,9,10,11,12,20)</sub> | (312,100) |
| 62337<sub>(3,9,10,11,15,20)</sub> | (312,100) |
| 62338<sub>(3,9,10,11,15,21)</sub> | (312,100) |
| 62340<sub>(3,9,10,11,16,18)</sub> | (132,200) |
| 62343<sub>(3,9,10,11,16,21)</sub> | (132,200) |
| 62350<sub>(3,9,10,11,18,21)</sub> | (132,200) |
| 62353<sub>(3,9,10,11,20,21)</sub> | (312,100) |
| 62373<sub>(3,9,10,12,15,20)</sub> | (312,100) |
| 62374<sub>(3,9,10,12,15,21)</sub> | (312,100) |
| 62376<sub>(3,9,10,12,16,18)</sub> | (132,200) |
| 62379<sub>(3,9,10,12,16,21)</sub> | (132,200) |
| 62386<sub>(3,9,10,12,18,21)</sub> | (132,200) |
| 62389<sub>(3,9,10,12,20,21)</sub> | (312,100) |
| 62404<sub>(3,9,10,13,16,18)</sub> | (123,010) |
| 62406<sub>(3,9,10,13,16,20)</sub> | (123,010) |
| 62413<sub>(3,9,10,13,18,20)</sub> | (123,010) |
| 62453<sub>(3,9,10,15,20,21)</sub> | (312,100) |
| 62459<sub>(3,9,10,16,18,20)</sub> | (123,010) |
| 62460<sub>(3,9,10,16,18,21)</sub> | (132,200) |
| 62493<sub>(3,9,11,12,15,20)</sub> | (312,100) |
| 62494<sub>(3,9,11,12,15,21)</sub> | (312,100) |
| 62496<sub>(3,9,11,12,16,18)</sub> | (132,200) |
| 62499<sub>(3,9,11,12,16,21)</sub> | (132,200) |
| 62506<sub>(3,9,11,12,18,21)</sub> | (132,200) |
| 62509<sub>(3,9,11,12,20,21)</sub> | (312,100) |
| 62559<sub>(3,9,11,15,16,17)</sub> | (123,200) |
| 62562<sub>(3,9,11,15,16,20)</sub> | (123,200) |
| 62566<sub>(3,9,11,15,17,20)</sub> | (123,200) |
| 62573<sub>(3,9,11,15,20,21)</sub> | (312,100) |
| 62576<sub>(3,9,11,16,17,20)</sub> | (123,200) |
| 62580<sub>(3,9,11,16,18,21)</sub> | (132,200) |
| 62657<sub>(3,9,12,15,20,21)</sub> | (312,100) |
| 62664<sub>(3,9,12,16,18,21)</sub> | (132,200) |
| 62719<sub>(3,9,13,16,18,20)</sub> | (123,010) |
| 62771<sub>(3,9,15,16,17,20)</sub> | (123,200) |
| 62823<sub>(3,10,11,12,15,20)</sub> | (312,100) |
| 62824<sub>(3,10,11,12,15,21)</sub> | (312,100) |
| 62826<sub>(3,10,11,12,16,18)</sub> | (132,200) |
| 62829<sub>(3,10,11,12,16,21)</sub> | (132,200) |
| 62836<sub>(3,10,11,12,18,21)</sub> | (132,200) |
| 62839<sub>(3,10,11,12,20,21)</sub> | (312,100) |
| 62890<sub>(3,10,11,15,16,18)</sub> | (123,210) |
| 62892<sub>(3,10,11,15,16,20)</sub> | (123,210) |
| 62899<sub>(3,10,11,15,18,20)</sub> | (123,210) |
| 62903<sub>(3,10,11,15,20,21)</sub> | (312,100) |
| 62909<sub>(3,10,11,16,18,20)</sub> | (123,210) |
| 62910<sub>(3,10,11,16,18,21)</sub> | (132,200) |
| 62987<sub>(3,10,12,15,20,21)</sub> | (312,100) |
| 62994<sub>(3,10,12,16,18,21)</sub> | (132,200) |
| 63049<sub>(3,10,13,16,18,20)</sub> | (123,010) |
| 63084<sub>(3,10,14,16,18,20)</sub> | (123,110) |
| 63104<sub>(3,10,15,16,18,20)</sub> | (123,210) |
| 63197<sub>(3,11,12,15,20,21)</sub> | (312,100) |
| 63204<sub>(3,11,12,16,18,21)</sub> | (132,200) |
| 63311<sub>(3,11,15,16,17,20)</sub> | (123,200) |
| 63314<sub>(3,11,15,16,18,20)</sub> | (123,210) |
| 63316<sub>(3,11,15,16,19,20)</sub> | (123,220) |
| 64864<sub>(4,5,9,13,20,21)</sub> | (312,200) |
| 65072<sub>(4,5,10,16,18,21)</sub> | (132,000) |
| 66415<sub>(4,6,10,14,20,21)</sub> | (312,010) |
| 66559<sub>(4,6,11,16,19,21)</sub> | (132,110) |
| 67270<sub>(4,7,9,16,17,21)</sub> | (132,220) |
| 67551<sub>(4,7,11,15,20,21)</sub> | (312,120) |
| 69787<sub>(5,6,7,8,9,13)</sub> | (312,220) |
| 69790<sub>(5,6,7,8,9,16)</sub> | (132,020) |
| 69791<sub>(5,6,7,8,9,17)</sub> | (132,020) |
| 69794<sub>(5,6,7,8,9,20)</sub> | (312,220) |
| 69799<sub>(5,6,7,8,10,14)</sub> | (312,000) |
| 69801<sub>(5,6,7,8,10,16)</sub> | (132,100) |
| 69803<sub>(5,6,7,8,10,18)</sub> | (132,100) |
| 69805<sub>(5,6,7,8,10,20)</sub> | (312,000) |
| 69810<sub>(5,6,7,8,11,15)</sub> | (312,110) |
| 69811<sub>(5,6,7,8,11,16)</sub> | (132,210) |
| 69814<sub>(5,6,7,8,11,19)</sub> | (132,210) |
| 69815<sub>(5,6,7,8,11,20)</sub> | (312,110) |
| 69832<sub>(5,6,7,8,13,20)</sub> | (312,220) |
| 69839<sub>(5,6,7,8,14,20)</sub> | (312,000) |
| 69845<sub>(5,6,7,8,15,20)</sub> | (312,110) |
| 69847<sub>(5,6,7,8,16,17)</sub> | (132,020) |
| 69848<sub>(5,6,7,8,16,18)</sub> | (132,100) |
| 69849<sub>(5,6,7,8,16,19)</sub> | (132,210) |
| 69898<sub>(5,6,7,9,13,20)</sub> | (312,220) |
| 69899<sub>(5,6,7,9,13,21)</sub> | (312,220) |
| 69913<sub>(5,6,7,9,16,17)</sub> | (132,020) |
| 69917<sub>(5,6,7,9,16,21)</sub> | (132,020) |
| 69921<sub>(5,6,7,9,17,21)</sub> | (132,020) |
| 69927<sub>(5,6,7,9,20,21)</sub> | (312,220) |
| 69960<sub>(5,6,7,10,14,20)</sub> | (312,000) |
| 69961<sub>(5,6,7,10,14,21)</sub> | (312,000) |
| 69969<sub>(5,6,7,10,16,18)</sub> | (132,100) |
| 69972<sub>(5,6,7,10,16,21)</sub> | (132,100) |
| 69979<sub>(5,6,7,10,18,21)</sub> | (132,100) |
| 69982<sub>(5,6,7,10,20,21)</sub> | (312,000) |
| 70011<sub>(5,6,7,11,15,20)</sub> | (312,110) |
| 70012<sub>(5,6,7,11,15,21)</sub> | (312,110) |
| 70015<sub>(5,6,7,11,16,19)</sub> | (132,210) |
| 70017<sub>(5,6,7,11,16,21)</sub> | (132,210) |
| 70026<sub>(5,6,7,11,19,21)</sub> | (132,210) |
| 70027<sub>(5,6,7,11,20,21)</sub> | (312,110) |
| 70091<sub>(5,6,7,13,20,21)</sub> | (312,220) |
| 70112<sub>(5,6,7,14,20,21)</sub> | (312,000) |
| 70127<sub>(5,6,7,15,20,21)</sub> | (312,110) |
| 70131<sub>(5,6,7,16,17,21)</sub> | (132,020) |
| 70134<sub>(5,6,7,16,18,21)</sub> | (132,100) |
| 70136<sub>(5,6,7,16,19,21)</sub> | (132,210) |
| 70184<sub>(5,6,8,9,13,20)</sub> | (312,220) |
| 70185<sub>(5,6,8,9,13,21)</sub> | (312,220) |
| 70199<sub>(5,6,8,9,16,17)</sub> | (132,020) |
| 70203<sub>(5,6,8,9,16,21)</sub> | (132,020) |
| 70207<sub>(5,6,8,9,17,21)</sub> | (132,020) |
| 70213<sub>(5,6,8,9,20,21)</sub> | (312,220) |
| 70246<sub>(5,6,8,10,14,20)</sub> | (312,000) |
| 70247<sub>(5,6,8,10,14,21)</sub> | (312,000) |
| 70255<sub>(5,6,8,10,16,18)</sub> | (132,100) |
| 70258<sub>(5,6,8,10,16,21)</sub> | (132,100) |
| 70265<sub>(5,6,8,10,18,21)</sub> | (132,100) |
| 70268<sub>(5,6,8,10,20,21)</sub> | (312,000) |
| 70297<sub>(5,6,8,11,15,20)</sub> | (312,110) |
| 70298<sub>(5,6,8,11,15,21)</sub> | (312,110) |
| 70301<sub>(5,6,8,11,16,19)</sub> | (132,210) |
| 70303<sub>(5,6,8,11,16,21)</sub> | (132,210) |
| 70312<sub>(5,6,8,11,19,21)</sub> | (132,210) |
| 70313<sub>(5,6,8,11,20,21)</sub> | (312,110) |
| 70377<sub>(5,6,8,13,20,21)</sub> | (312,220) |
| 70398<sub>(5,6,8,14,20,21)</sub> | (312,000) |
| 70413<sub>(5,6,8,15,20,21)</sub> | (312,110) |
| 70417<sub>(5,6,8,16,17,21)</sub> | (132,020) |
| 70420<sub>(5,6,8,16,18,21)</sub> | (132,100) |
| 70422<sub>(5,6,8,16,19,21)</sub> | (132,210) |
| 70500<sub>(5,6,9,11,13,16)</sub> | (123,020) |
| 70503<sub>(5,6,9,11,13,19)</sub> | (123,020) |
| 70504<sub>(5,6,9,11,13,20)</sub> | (123,020) |
| 70521<sub>(5,6,9,11,16,19)</sub> | (123,020) |
| 70522<sub>(5,6,9,11,16,20)</sub> | (123,020) |
| 70531<sub>(5,6,9,11,19,20)</sub> | (123,020) |
| 70585<sub>(5,6,9,13,16,19)</sub> | (123,020) |
| 70586<sub>(5,6,9,13,16,20)</sub> | (123,020) |
| 70595<sub>(5,6,9,13,19,20)</sub> | (123,020) |
| 70597<sub>(5,6,9,13,20,21)</sub> | (312,220) |
| 70637<sub>(5,6,9,16,17,21)</sub> | (132,020) |
| 70641<sub>(5,6,9,16,19,20)</sub> | (123,020) |
| 70770<sub>(5,6,10,14,16,18)</sub> | (123,110) |
| 70772<sub>(5,6,10,14,16,20)</sub> | (123,110) |
| 70779<sub>(5,6,10,14,18,20)</sub> | (123,110) |
| 70783<sub>(5,6,10,14,20,21)</sub> | (312,000) |
| 70804<sub>(5,6,10,16,18,20)</sub> | (123,110) |
| 70805<sub>(5,6,10,16,18,21)</sub> | (132,100) |
| 70870<sub>(5,6,11,13,16,19)</sub> | (123,020) |
| 70871<sub>(5,6,11,13,16,20)</sub> | (123,020) |
| 70880<sub>(5,6,11,13,19,20)</sub> | (123,020) |
| 70918<sub>(5,6,11,15,20,21)</sub> | (312,110) |
| 70926<sub>(5,6,11,16,19,20)</sub> | (123,020) |
| 70927<sub>(5,6,11,16,19,21)</sub> | (132,210) |
| 71066<sub>(5,6,13,16,19,20)</sub> | (123,020) |
| 71099<sub>(5,6,14,16,18,20)</sub> | (123,110) |
| 71185<sub>(5,7,8,9,13,20)</sub> | (312,220) |
| 71186<sub>(5,7,8,9,13,21)</sub> | (312,220) |
| 71200<sub>(5,7,8,9,16,17)</sub> | (132,020) |
| 71204<sub>(5,7,8,9,16,21)</sub> | (132,020) |
| 71208<sub>(5,7,8,9,17,21)</sub> | (132,020) |
| 71214<sub>(5,7,8,9,20,21)</sub> | (312,220) |
| 71247<sub>(5,7,8,10,14,20)</sub> | (312,000) |
| 71248<sub>(5,7,8,10,14,21)</sub> | (312,000) |
| 71256<sub>(5,7,8,10,16,18)</sub> | (132,100) |
| 71259<sub>(5,7,8,10,16,21)</sub> | (132,100) |
| 71266<sub>(5,7,8,10,18,21)</sub> | (132,100) |
| 71269<sub>(5,7,8,10,20,21)</sub> | (312,000) |
| 71298<sub>(5,7,8,11,15,20)</sub> | (312,110) |
| 71299<sub>(5,7,8,11,15,21)</sub> | (312,110) |
| 71302<sub>(5,7,8,11,16,19)</sub> | (132,210) |
| 71304<sub>(5,7,8,11,16,21)</sub> | (132,210) |
| 71313<sub>(5,7,8,11,19,21)</sub> | (132,210) |
| 71314<sub>(5,7,8,11,20,21)</sub> | (312,110) |
| 71378<sub>(5,7,8,13,20,21)</sub> | (312,220) |
| 71399<sub>(5,7,8,14,20,21)</sub> | (312,000) |
| 71414<sub>(5,7,8,15,20,21)</sub> | (312,110) |
| 71418<sub>(5,7,8,16,17,21)</sub> | (132,020) |
| 71421<sub>(5,7,8,16,18,21)</sub> | (132,100) |
| 71423<sub>(5,7,8,16,19,21)</sub> | (132,210) |
| 71584<sub>(5,7,9,13,16,17)</sub> | (123,000) |
| 71587<sub>(5,7,9,13,16,20)</sub> | (123,000) |
| 71591<sub>(5,7,9,13,17,20)</sub> | (123,000) |
| 71598<sub>(5,7,9,13,20,21)</sub> | (312,220) |
| 71637<sub>(5,7,9,16,17,20)</sub> | (123,000) |
| 71638<sub>(5,7,9,16,17,21)</sub> | (132,020) |
| 71679<sub>(5,7,10,11,15,16)</sub> | (123,210) |
| 71681<sub>(5,7,10,11,15,18)</sub> | (123,210) |
| 71683<sub>(5,7,10,11,15,20)</sub> | (123,210) |
| 71686<sub>(5,7,10,11,16,18)</sub> | (123,210) |
| 71688<sub>(5,7,10,11,16,20)</sub> | (123,210) |
| 71695<sub>(5,7,10,11,18,20)</sub> | (123,210) |
| 71784<sub>(5,7,10,14,20,21)</sub> | (312,000) |
| 71786<sub>(5,7,10,15,16,18)</sub> | (123,210) |
| 71788<sub>(5,7,10,15,16,20)</sub> | (123,210) |
| 71795<sub>(5,7,10,15,18,20)</sub> | (123,210) |
| 71805<sub>(5,7,10,16,18,20)</sub> | (123,210) |
| 71806<sub>(5,7,10,16,18,21)</sub> | (132,100) |
| 71906<sub>(5,7,11,15,16,18)</sub> | (123,210) |
| 71908<sub>(5,7,11,15,16,20)</sub> | (123,210) |
| 71915<sub>(5,7,11,15,18,20)</sub> | (123,210) |
| 71919<sub>(5,7,11,15,20,21)</sub> | (312,110) |
| 71925<sub>(5,7,11,16,18,20)</sub> | (123,210) |
| 71928<sub>(5,7,11,16,19,21)</sub> | (132,210) |
| 72062<sub>(5,7,13,16,17,20)</sub> | (123,000) |
| 72120<sub>(5,7,15,16,18,20)</sub> | (123,210) |
| 72313<sub>(5,8,9,13,20,21)</sub> | (312,220) |
| 72353<sub>(5,8,9,16,17,21)</sub> | (132,020) |
| 72499<sub>(5,8,10,14,20,21)</sub> | (312,000) |
| 72521<sub>(5,8,10,16,18,21)</sub> | (132,100) |
| 72634<sub>(5,8,11,15,20,21)</sub> | (312,110) |
| 72643<sub>(5,8,11,16,19,21)</sub> | (132,210) |
| 72865<sub>(5,9,10,11,12,13)</sub> | (312,210) |
| 72868<sub>(5,9,10,11,12,16)</sub> | (132,200) |
| 72870<sub>(5,9,10,11,12,18)</sub> | (132,200) |
| 72872<sub>(5,9,10,11,12,20)</sub> | (312,210) |
| 72880<sub>(5,9,10,11,13,20)</sub> | (312,210) |
| 72881<sub>(5,9,10,11,13,21)</sub> | (312,210) |
| 72896<sub>(5,9,10,11,16,18)</sub> | (132,200) |
| 72899<sub>(5,9,10,11,16,21)</sub> | (132,200) |
| 72906<sub>(5,9,10,11,18,21)</sub> | (132,200) |
| 72909<sub>(5,9,10,11,20,21)</sub> | (312,210) |
| 72916<sub>(5,9,10,12,13,20)</sub> | (312,210) |
| 72917<sub>(5,9,10,12,13,21)</sub> | (312,210) |
| 72932<sub>(5,9,10,12,16,18)</sub> | (132,200) |
| 72935<sub>(5,9,10,12,16,21)</sub> | (132,200) |
| 72942<sub>(5,9,10,12,18,21)</sub> | (132,200) |
| 72945<sub>(5,9,10,12,20,21)</sub> | (312,210) |
| 72960<sub>(5,9,10,13,16,18)</sub> | (123,010) |
| 72962<sub>(5,9,10,13,16,20)</sub> | (123,010) |
| 72969<sub>(5,9,10,13,18,20)</sub> | (123,010) |
| 72973<sub>(5,9,10,13,20,21)</sub> | (312,210) |
| 73015<sub>(5,9,10,16,18,20)</sub> | (123,010) |
| 73016<sub>(5,9,10,16,18,21)</sub> | (132,200) |
| 73036<sub>(5,9,11,12,13,20)</sub> | (312,210) |
| 73037<sub>(5,9,11,12,13,21)</sub> | (312,210) |
| 73052<sub>(5,9,11,12,16,18)</sub> | (132,200) |
| 73055<sub>(5,9,11,12,16,21)</sub> | (132,200) |
| 73062<sub>(5,9,11,12,18,21)</sub> | (132,200) |
| 73065<sub>(5,9,11,12,20,21)</sub> | (312,210) |
| 73081<sub>(5,9,11,13,16,19)</sub> | (123,020) |
| 73082<sub>(5,9,11,13,16,20)</sub> | (123,020) |
| 73091<sub>(5,9,11,13,19,20)</sub> | (123,020) |
| 73093<sub>(5,9,11,13,20,21)</sub> | (312,210) |
| 73136<sub>(5,9,11,16,18,21)</sub> | (132,200) |
| 73137<sub>(5,9,11,16,19,20)</sub> | (123,020) |
| 73177<sub>(5,9,12,13,20,21)</sub> | (312,210) |
| 73220<sub>(5,9,12,16,18,21)</sub> | (132,200) |
| 73272<sub>(5,9,13,16,17,20)</sub> | (123,000) |
| 73275<sub>(5,9,13,16,18,20)</sub> | (123,010) |
| 73277<sub>(5,9,13,16,19,20)</sub> | (123,020) |
| 73366<sub>(5,10,11,12,13,20)</sub> | (312,210) |
| 73367<sub>(5,10,11,12,13,21)</sub> | (312,210) |
| 73382<sub>(5,10,11,12,16,18)</sub> | (132,200) |
| 73385<sub>(5,10,11,12,16,21)</sub> | (132,200) |
| 73392<sub>(5,10,11,12,18,21)</sub> | (132,200) |
| 73395<sub>(5,10,11,12,20,21)</sub> | (312,210) |
| 73423<sub>(5,10,11,13,20,21)</sub> | (312,210) |
| 73446<sub>(5,10,11,15,16,18)</sub> | (123,210) |
| 73448<sub>(5,10,11,15,16,20)</sub> | (123,210) |
| 73455<sub>(5,10,11,15,18,20)</sub> | (123,210) |
| 73465<sub>(5,10,11,16,18,20)</sub> | (123,210) |
| 73466<sub>(5,10,11,16,18,21)</sub> | (132,200) |
| 73507<sub>(5,10,12,13,20,21)</sub> | (312,210) |
| 73550<sub>(5,10,12,16,18,21)</sub> | (132,200) |
| 73605<sub>(5,10,13,16,18,20)</sub> | (123,010) |
| 73640<sub>(5,10,14,16,18,20)</sub> | (123,110) |
| 73660<sub>(5,10,15,16,18,20)</sub> | (123,210) |
| 73717<sub>(5,11,12,13,20,21)</sub> | (312,210) |
| 73760<sub>(5,11,12,16,18,21)</sub> | (132,200) |
| 73817<sub>(5,11,13,16,19,20)</sub> | (123,020) |
| 73870<sub>(5,11,15,16,18,20)</sub> | (123,210) |
| 74188<sub>(6,7,8,9,13,20)</sub> | (312,220) |
| 74189<sub>(6,7,8,9,13,21)</sub> | (312,220) |
| 74203<sub>(6,7,8,9,16,17)</sub> | (132,020) |
| 74207<sub>(6,7,8,9,16,21)</sub> | (132,020) |
| 74211<sub>(6,7,8,9,17,21)</sub> | (132,020) |
| 74217<sub>(6,7,8,9,20,21)</sub> | (312,220) |
| 74250<sub>(6,7,8,10,14,20)</sub> | (312,000) |
| 74251<sub>(6,7,8,10,14,21)</sub> | (312,000) |
| 74259<sub>(6,7,8,10,16,18)</sub> | (132,100) |
| 74262<sub>(6,7,8,10,16,21)</sub> | (132,100) |
| 74269<sub>(6,7,8,10,18,21)</sub> | (132,100) |
| 74272<sub>(6,7,8,10,20,21)</sub> | (312,000) |
| 74301<sub>(6,7,8,11,15,20)</sub> | (312,110) |
| 74302<sub>(6,7,8,11,15,21)</sub> | (312,110) |
| 74305<sub>(6,7,8,11,16,19)</sub> | (132,210) |
| 74307<sub>(6,7,8,11,16,21)</sub> | (132,210) |
| 74316<sub>(6,7,8,11,19,21)</sub> | (132,210) |
| 74317<sub>(6,7,8,11,20,21)</sub> | (312,110) |
| 74381<sub>(6,7,8,13,20,21)</sub> | (312,220) |
| 74402<sub>(6,7,8,14,20,21)</sub> | (312,000) |
| 74417<sub>(6,7,8,15,20,21)</sub> | (312,110) |
| 74421<sub>(6,7,8,16,17,21)</sub> | (132,020) |
| 74424<sub>(6,7,8,16,18,21)</sub> | (132,100) |
| 74426<sub>(6,7,8,16,19,21)</sub> | (132,210) |
| 74466<sub>(6,7,9,10,14,16)</sub> | (123,100) |
| 74467<sub>(6,7,9,10,14,17)</sub> | (123,100) |
| 74470<sub>(6,7,9,10,14,20)</sub> | (123,100) |
| 74478<sub>(6,7,9,10,16,17)</sub> | (123,100) |
| 74481<sub>(6,7,9,10,16,20)</sub> | (123,100) |
| 74485<sub>(6,7,9,10,17,20)</sub> | (123,100) |
| 74601<sub>(6,7,9,13,20,21)</sub> | (312,220) |
| 74608<sub>(6,7,9,14,16,17)</sub> | (123,100) |
| 74611<sub>(6,7,9,14,16,20)</sub> | (123,100) |
| 74615<sub>(6,7,9,14,17,20)</sub> | (123,100) |
| 74640<sub>(6,7,9,16,17,20)</sub> | (123,100) |
| 74641<sub>(6,7,9,16,17,21)</sub> | (132,020) |
| 74773<sub>(6,7,10,14,16,17)</sub> | (123,100) |
| 74776<sub>(6,7,10,14,16,20)</sub> | (123,100) |
| 74780<sub>(6,7,10,14,17,20)</sub> | (123,100) |
| 74787<sub>(6,7,10,14,20,21)</sub> | (312,000) |
| 74805<sub>(6,7,10,16,17,20)</sub> | (123,100) |
| 74809<sub>(6,7,10,16,18,21)</sub> | (132,100) |
| 74910<sub>(6,7,11,15,16,19)</sub> | (123,220) |
| 74911<sub>(6,7,11,15,16,20)</sub> | (123,220) |
| 74920<sub>(6,7,11,15,19,20)</sub> | (123,220) |
| 74922<sub>(6,7,11,15,20,21)</sub> | (312,110) |
| 74930<sub>(6,7,11,16,19,20)</sub> | (123,220) |
| 74931<sub>(6,7,11,16,19,21)</sub> | (132,210) |
| 75100<sub>(6,7,14,16,17,20)</sub> | (123,100) |
| 75125<sub>(6,7,15,16,19,20)</sub> | (123,220) |
| 75316<sub>(6,8,9,13,20,21)</sub> | (312,220) |
| 75356<sub>(6,8,9,16,17,21)</sub> | (132,020) |
| 75502<sub>(6,8,10,14,20,21)</sub> | (312,000) |
| 75524<sub>(6,8,10,16,18,21)</sub> | (132,100) |
| 75637<sub>(6,8,11,15,20,21)</sub> | (312,110) |
| 75646<sub>(6,8,11,16,19,21)</sub> | (132,210) |
| 75869<sub>(6,9,10,11,12,14)</sub> | (312,020) |
| 75871<sub>(6,9,10,11,12,16)</sub> | (132,010) |
| 75874<sub>(6,9,10,11,12,19)</sub> | (132,010) |
| 75875<sub>(6,9,10,11,12,20)</sub> | (312,020) |
| 75890<sub>(6,9,10,11,14,20)</sub> | (312,020) |
| 75891<sub>(6,9,10,11,14,21)</sub> | (312,020) |
| 75900<sub>(6,9,10,11,16,19)</sub> | (132,010) |
| 75902<sub>(6,9,10,11,16,21)</sub> | (132,010) |
| 75911<sub>(6,9,10,11,19,21)</sub> | (132,010) |
| 75912<sub>(6,9,10,11,20,21)</sub> | (312,020) |
| 75926<sub>(6,9,10,12,14,20)</sub> | (312,020) |
| 75927<sub>(6,9,10,12,14,21)</sub> | (312,020) |
| 75936<sub>(6,9,10,12,16,19)</sub> | (132,010) |
| 75938<sub>(6,9,10,12,16,21)</sub> | (132,010) |
| 75947<sub>(6,9,10,12,19,21)</sub> | (132,010) |
| 75948<sub>(6,9,10,12,20,21)</sub> | (312,020) |
| 75983<sub>(6,9,10,14,16,17)</sub> | (123,100) |
| 75986<sub>(6,9,10,14,16,20)</sub> | (123,100) |
| 75990<sub>(6,9,10,14,17,20)</sub> | (123,100) |
| 75997<sub>(6,9,10,14,20,21)</sub> | (312,020) |
| 76015<sub>(6,9,10,16,17,20)</sub> | (123,100) |
| 76021<sub>(6,9,10,16,19,21)</sub> | (132,010) |
| 76046<sub>(6,9,11,12,14,20)</sub> | (312,020) |
| 76047<sub>(6,9,11,12,14,21)</sub> | (312,020) |
| 76056<sub>(6,9,11,12,16,19)</sub> | (132,010) |
| 76058<sub>(6,9,11,12,16,21)</sub> | (132,010) |
| 76067<sub>(6,9,11,12,19,21)</sub> | (132,010) |
| 76068<sub>(6,9,11,12,20,21)</sub> | (312,020) |
| 76084<sub>(6,9,11,13,16,19)</sub> | (123,020) |
| 76085<sub>(6,9,11,13,16,20)</sub> | (123,020) |
| 76094<sub>(6,9,11,13,19,20)</sub> | (123,020) |
| 76117<sub>(6,9,11,14,20,21)</sub> | (312,020) |
| 76140<sub>(6,9,11,16,19,20)</sub> | (123,020) |
| 76141<sub>(6,9,11,16,19,21)</sub> | (132,010) |
| 76201<sub>(6,9,12,14,20,21)</sub> | (312,020) |
| 76225<sub>(6,9,12,16,19,21)</sub> | (132,010) |
| 76280<sub>(6,9,13,16,19,20)</sub> | (123,020) |
| 76310<sub>(6,9,14,16,17,20)</sub> | (123,100) |
| 76376<sub>(6,10,11,12,14,20)</sub> | (312,020) |
| 76377<sub>(6,10,11,12,14,21)</sub> | (312,020) |
| 76386<sub>(6,10,11,12,16,19)</sub> | (132,010) |
| 76388<sub>(6,10,11,12,16,21)</sub> | (132,010) |
| 76397<sub>(6,10,11,12,19,21)</sub> | (132,010) |
| 76398<sub>(6,10,11,12,20,21)</sub> | (312,020) |
| 76435<sub>(6,10,11,14,16,19)</sub> | (123,120) |
| 76436<sub>(6,10,11,14,16,20)</sub> | (123,120) |
| 76445<sub>(6,10,11,14,19,20)</sub> | (123,120) |
| 76447<sub>(6,10,11,14,20,21)</sub> | (312,020) |
| 76470<sub>(6,10,11,16,19,20)</sub> | (123,120) |
| 76471<sub>(6,10,11,16,19,21)</sub> | (132,010) |
| 76531<sub>(6,10,12,14,20,21)</sub> | (312,020) |
| 76555<sub>(6,10,12,16,19,21)</sub> | (132,010) |
| 76640<sub>(6,10,14,16,17,20)</sub> | (123,100) |
| 76643<sub>(6,10,14,16,18,20)</sub> | (123,110) |
| 76645<sub>(6,10,14,16,19,20)</sub> | (123,120) |
| 76741<sub>(6,11,12,14,20,21)</sub> | (312,020) |
| 76765<sub>(6,11,12,16,19,21)</sub> | (132,010) |
| 76820<sub>(6,11,13,16,19,20)</sub> | (123,020) |
| 76855<sub>(6,11,14,16,19,20)</sub> | (123,120) |
| 76875<sub>(6,11,15,16,19,20)</sub> | (123,220) |
| 77318<sub>(7,8,9,13,20,21)</sub> | (312,220) |
| 77358<sub>(7,8,9,16,17,21)</sub> | (132,020) |
| 77504<sub>(7,8,10,14,20,21)</sub> | (312,000) |
| 77526<sub>(7,8,10,16,18,21)</sub> | (132,100) |
| 77639<sub>(7,8,11,15,20,21)</sub> | (312,110) |
| 77648<sub>(7,8,11,16,19,21)</sub> | (132,210) |
| 77872<sub>(7,9,10,11,12,15)</sub> | (312,100) |
| 77873<sub>(7,9,10,11,12,16)</sub> | (132,120) |
| 77874<sub>(7,9,10,11,12,17)</sub> | (132,120) |
| 77877<sub>(7,9,10,11,12,20)</sub> | (312,100) |
| 77898<sub>(7,9,10,11,15,20)</sub> | (312,100) |
| 77899<sub>(7,9,10,11,15,21)</sub> | (312,100) |
| 77900<sub>(7,9,10,11,16,17)</sub> | (132,120) |
| 77904<sub>(7,9,10,11,16,21)</sub> | (132,120) |
| 77908<sub>(7,9,10,11,17,21)</sub> | (132,120) |
| 77914<sub>(7,9,10,11,20,21)</sub> | (312,100) |
| 77934<sub>(7,9,10,12,15,20)</sub> | (312,100) |
| 77935<sub>(7,9,10,12,15,21)</sub> | (312,100) |
| 77936<sub>(7,9,10,12,16,17)</sub> | (132,120) |
| 77940<sub>(7,9,10,12,16,21)</sub> | (132,120) |
| 77944<sub>(7,9,10,12,17,21)</sub> | (132,120) |
| 77950<sub>(7,9,10,12,20,21)</sub> | (312,100) |
| 77985<sub>(7,9,10,14,16,17)</sub> | (123,100) |
| 77988<sub>(7,9,10,14,16,20)</sub> | (123,100) |
| 77992<sub>(7,9,10,14,17,20)</sub> | (123,100) |
| 78014<sub>(7,9,10,15,20,21)</sub> | (312,100) |
| 78017<sub>(7,9,10,16,17,20)</sub> | (123,100) |
| 78018<sub>(7,9,10,16,17,21)</sub> | (132,120) |
| 78054<sub>(7,9,11,12,15,20)</sub> | (312,100) |
| 78055<sub>(7,9,11,12,15,21)</sub> | (312,100) |
| 78056<sub>(7,9,11,12,16,17)</sub> | (132,120) |
| 78060<sub>(7,9,11,12,16,21)</sub> | (132,120) |
| 78064<sub>(7,9,11,12,17,21)</sub> | (132,120) |
| 78070<sub>(7,9,11,12,20,21)</sub> | (312,100) |
| 78120<sub>(7,9,11,15,16,17)</sub> | (123,200) |
| 78123<sub>(7,9,11,15,16,20)</sub> | (123,200) |
| 78127<sub>(7,9,11,15,17,20)</sub> | (123,200) |
| 78134<sub>(7,9,11,15,20,21)</sub> | (312,100) |
| 78137<sub>(7,9,11,16,17,20)</sub> | (123,200) |
| 78138<sub>(7,9,11,16,17,21)</sub> | (132,120) |
| 78218<sub>(7,9,12,15,20,21)</sub> | (312,100) |
| 78222<sub>(7,9,12,16,17,21)</sub> | (132,120) |
| 78277<sub>(7,9,13,16,17,20)</sub> | (123,000) |
| 78312<sub>(7,9,14,16,17,20)</sub> | (123,100) |
| 78332<sub>(7,9,15,16,17,20)</sub> | (123,200) |
| 78384<sub>(7,10,11,12,15,20)</sub> | (312,100) |
| 78385<sub>(7,10,11,12,15,21)</sub> | (312,100) |
| 78386<sub>(7,10,11,12,16,17)</sub> | (132,120) |
| 78390<sub>(7,10,11,12,16,21)</sub> | (132,120) |
| 78394<sub>(7,10,11,12,17,21)</sub> | (132,120) |
| 78400<sub>(7,10,11,12,20,21)</sub> | (312,100) |
| 78451<sub>(7,10,11,15,16,18)</sub> | (123,210) |
| 78453<sub>(7,10,11,15,16,20)</sub> | (123,210) |
| 78460<sub>(7,10,11,15,18,20)</sub> | (123,210) |
| 78464<sub>(7,10,11,15,20,21)</sub> | (312,100) |
| 78468<sub>(7,10,11,16,17,21)</sub> | (132,120) |
| 78470<sub>(7,10,11,16,18,20)</sub> | (123,210) |
| 78548<sub>(7,10,12,15,20,21)</sub> | (312,100) |
| 78552<sub>(7,10,12,16,17,21)</sub> | (132,120) |
| 78642<sub>(7,10,14,16,17,20)</sub> | (123,100) |
| 78665<sub>(7,10,15,16,18,20)</sub> | (123,210) |
| 78758<sub>(7,11,12,15,20,21)</sub> | (312,100) |
| 78762<sub>(7,11,12,16,17,21)</sub> | (132,120) |
| 78872<sub>(7,11,15,16,17,20)</sub> | (123,200) |
| 78875<sub>(7,11,15,16,18,20)</sub> | (123,210) |
| 78877<sub>(7,11,15,16,19,20)</sub> | (123,220) |
| 80450<sub>(9,10,11,12,13,20)</sub> | (312,210) |
| 80457<sub>(9,10,11,12,14,20)</sub> | (312,020) |
| 80463<sub>(9,10,11,12,15,20)</sub> | (312,100) |
| 80465<sub>(9,10,11,12,16,17)</sub> | (132,120) |
| 80466<sub>(9,10,11,12,16,18)</sub> | (132,200) |
| 80467<sub>(9,10,11,12,16,19)</sub> | (132,010) |
| 80507<sub>(9,10,11,13,20,21)</sub> | (312,210) |
| 80528<sub>(9,10,11,14,20,21)</sub> | (312,020) |
| 80543<sub>(9,10,11,15,20,21)</sub> | (312,100) |
| 80547<sub>(9,10,11,16,17,21)</sub> | (132,120) |
| 80550<sub>(9,10,11,16,18,21)</sub> | (132,200) |
| 80552<sub>(9,10,11,16,19,21)</sub> | (132,010) |
| 80591<sub>(9,10,12,13,20,21)</sub> | (312,210) |
| 80612<sub>(9,10,12,14,20,21)</sub> | (312,020) |
| 80627<sub>(9,10,12,15,20,21)</sub> | (312,100) |
| 80631<sub>(9,10,12,16,17,21)</sub> | (132,120) |
| 80634<sub>(9,10,12,16,18,21)</sub> | (132,200) |
| 80636<sub>(9,10,12,16,19,21)</sub> | (132,010) |
| 80689<sub>(9,10,13,16,18,20)</sub> | (123,010) |
| 80721<sub>(9,10,14,16,17,20)</sub> | (123,100) |
| 80801<sub>(9,11,12,13,20,21)</sub> | (312,210) |
| 80822<sub>(9,11,12,14,20,21)</sub> | (312,020) |
| 80837<sub>(9,11,12,15,20,21)</sub> | (312,100) |
| 80841<sub>(9,11,12,16,17,21)</sub> | (132,120) |
| 80844<sub>(9,11,12,16,18,21)</sub> | (132,200) |
| 80846<sub>(9,11,12,16,19,21)</sub> | (132,010) |
| 80901<sub>(9,11,13,16,19,20)</sub> | (123,020) |
| 80951<sub>(9,11,15,16,17,20)</sub> | (123,200) |
| 81263<sub>(10,11,12,13,20,21)</sub> | (312,210) |
| 81284<sub>(10,11,12,14,20,21)</sub> | (312,020) |
| 81299<sub>(10,11,12,15,20,21)</sub> | (312,100) |
| 81303<sub>(10,11,12,16,17,21)</sub> | (132,120) |
| 81306<sub>(10,11,12,16,18,21)</sub> | (132,200) |
| 81308<sub>(10,11,12,16,19,21)</sub> | (132,010) |
| 81398<sub>(10,11,14,16,19,20)</sub> | (123,120) |
| 81416<sub>(10,11,15,16,18,20)</sub> | (123,210) |
| 82205<sub>(1,2,3,4,5,9,13)</sub> | (312,200) |
| 82212<sub>(1,2,3,4,5,9,20)</sub> | (312,200) |
| 82213<sub>(1,2,3,4,5,9,21)</sub> | (312,200) |
| 82219<sub>(1,2,3,4,5,10,16)</sub> | (132,000) |
| 82221<sub>(1,2,3,4,5,10,18)</sub> | (132,000) |
| 82224<sub>(1,2,3,4,5,10,21)</sub> | (132,000) |
| 82250<sub>(1,2,3,4,5,13,20)</sub> | (312,200) |
| 82251<sub>(1,2,3,4,5,13,21)</sub> | (312,200) |
| 82266<sub>(1,2,3,4,5,16,18)</sub> | (132,000) |
| 82269<sub>(1,2,3,4,5,16,21)</sub> | (132,000) |
| 82276<sub>(1,2,3,4,5,18,21)</sub> | (132,000) |
| 82279<sub>(1,2,3,4,5,20,21)</sub> | (312,200) |
| 82322<sub>(1,2,3,4,6,10,14)</sub> | (312,010) |
| 82328<sub>(1,2,3,4,6,10,20)</sub> | (312,010) |
| 82329<sub>(1,2,3,4,6,10,21)</sub> | (312,010) |
| 82334<sub>(1,2,3,4,6,11,16)</sub> | (132,110) |
| 82337<sub>(1,2,3,4,6,11,19)</sub> | (132,110) |
| 82339<sub>(1,2,3,4,6,11,21)</sub> | (132,110) |
| 82362<sub>(1,2,3,4,6,14,20)</sub> | (312,010) |
| 82363<sub>(1,2,3,4,6,14,21)</sub> | (312,010) |
| 82372<sub>(1,2,3,4,6,16,19)</sub> | (132,110) |
| 82374<sub>(1,2,3,4,6,16,21)</sub> | (132,110) |
| 82383<sub>(1,2,3,4,6,19,21)</sub> | (132,110) |
| 82384<sub>(1,2,3,4,6,20,21)</sub> | (312,010) |
| 82404<sub>(1,2,3,4,7,9,16)</sub> | (132,220) |
| 82405<sub>(1,2,3,4,7,9,17)</sub> | (132,220) |
| 82409<sub>(1,2,3,4,7,9,21)</sub> | (132,220) |
| 82424<sub>(1,2,3,4,7,11,15)</sub> | (312,120) |
| 82429<sub>(1,2,3,4,7,11,20)</sub> | (312,120) |
| 82430<sub>(1,2,3,4,7,11,21)</sub> | (312,120) |
| 82459<sub>(1,2,3,4,7,15,20)</sub> | (312,120) |
| 82460<sub>(1,2,3,4,7,15,21)</sub> | (312,120) |
| 82461<sub>(1,2,3,4,7,16,17)</sub> | (132,220) |
| 82465<sub>(1,2,3,4,7,16,21)</sub> | (132,220) |
| 82469<sub>(1,2,3,4,7,17,21)</sub> | (132,220) |
| 82475<sub>(1,2,3,4,7,20,21)</sub> | (312,120) |
| 82590<sub>(1,2,3,4,9,13,20)</sub> | (312,200) |
| 82591<sub>(1,2,3,4,9,13,21)</sub> | (312,200) |
| 82605<sub>(1,2,3,4,9,16,17)</sub> | (132,220) |
| 82609<sub>(1,2,3,4,9,16,21)</sub> | (132,220) |
| 82613<sub>(1,2,3,4,9,17,21)</sub> | (132,220) |
| 82619<sub>(1,2,3,4,9,20,21)</sub> | (312,200) |
| 82652<sub>(1,2,3,4,10,14,20)</sub> | (312,010) |
| 82653<sub>(1,2,3,4,10,14,21)</sub> | (312,010) |
| 82661<sub>(1,2,3,4,10,16,18)</sub> | (132,000) |
| 82664<sub>(1,2,3,4,10,16,21)</sub> | (132,000) |
| 82671<sub>(1,2,3,4,10,18,21)</sub> | (132,000) |
| 82674<sub>(1,2,3,4,10,20,21)</sub> | (312,010) |
| 82703<sub>(1,2,3,4,11,15,20)</sub> | (312,120) |
| 82704<sub>(1,2,3,4,11,15,21)</sub> | (312,120) |
| 82707<sub>(1,2,3,4,11,16,19)</sub> | (132,110) |
| 82709<sub>(1,2,3,4,11,16,21)</sub> | (132,110) |
| 82718<sub>(1,2,3,4,11,19,21)</sub> | (132,110) |
| 82719<sub>(1,2,3,4,11,20,21)</sub> | (312,120) |
| 82783<sub>(1,2,3,4,13,20,21)</sub> | (312,200) |
| 82804<sub>(1,2,3,4,14,20,21)</sub> | (312,010) |
| 82819<sub>(1,2,3,4,15,20,21)</sub> | (312,120) |
| 82823<sub>(1,2,3,4,16,17,21)</sub> | (132,220) |
| 82826<sub>(1,2,3,4,16,18,21)</sub> | (132,000) |
| 82828<sub>(1,2,3,4,16,19,21)</sub> | (132,110) |
| 83150<sub>(1,2,3,5,9,13,20)</sub> | (312,200) |
| 83151<sub>(1,2,3,5,9,13,21)</sub> | (312,200) |
| 83179<sub>(1,2,3,5,9,20,21)</sub> | (312,200) |
| 83221<sub>(1,2,3,5,10,16,18)</sub> | (132,000) |
| 83224<sub>(1,2,3,5,10,16,21)</sub> | (132,000) |
| 83231<sub>(1,2,3,5,10,18,21)</sub> | (132,000) |
| 83343<sub>(1,2,3,5,13,20,21)</sub> | (312,200) |
| 83386<sub>(1,2,3,5,16,18,21)</sub> | (132,000) |
| 83667<sub>(1,2,3,6,10,14,20)</sub> | (312,010) |
| 83668<sub>(1,2,3,6,10,14,21)</sub> | (312,010) |
| 83689<sub>(1,2,3,6,10,20,21)</sub> | (312,010) |
| 83722<sub>(1,2,3,6,11,16,19)</sub> | (132,110) |
| 83724<sub>(1,2,3,6,11,16,21)</sub> | (132,110) |
| 83733<sub>(1,2,3,6,11,19,21)</sub> | (132,110) |
| 83819<sub>(1,2,3,6,14,20,21)</sub> | (312,010) |
| 83843<sub>(1,2,3,6,16,19,21)</sub> | (132,110) |
| 83984<sub>(1,2,3,7,9,16,17)</sub> | (132,220) |
| 83988<sub>(1,2,3,7,9,16,21)</sub> | (132,220) |
| 83992<sub>(1,2,3,7,9,17,21)</sub> | (132,220) |
| 84082<sub>(1,2,3,7,11,15,20)</sub> | (312,120) |
| 84083<sub>(1,2,3,7,11,15,21)</sub> | (312,120) |
| 84098<sub>(1,2,3,7,11,20,21)</sub> | (312,120) |
| 84198<sub>(1,2,3,7,15,20,21)</sub> | (312,120) |
| 84202<sub>(1,2,3,7,16,17,21)</sub> | (132,220) |
| 84668<sub>(1,2,3,9,13,20,21)</sub> | (312,200) |
| 84708<sub>(1,2,3,9,16,17,21)</sub> | (132,220) |
| 84854<sub>(1,2,3,10,14,20,21)</sub> | (312,010) |
| 84876<sub>(1,2,3,10,16,18,21)</sub> | (132,000) |
| 84989<sub>(1,2,3,11,15,20,21)</sub> | (312,120) |
| 84998<sub>(1,2,3,11,16,19,21)</sub> | (132,110) |
| 85530<sub>(1,2,4,5,9,13,20)</sub> | (312,200) |
| 85531<sub>(1,2,4,5,9,13,21)</sub> | (312,200) |
| 85559<sub>(1,2,4,5,9,20,21)</sub> | (312,200) |
| 85601<sub>(1,2,4,5,10,16,18)</sub> | (132,000) |
| 85604<sub>(1,2,4,5,10,16,21)</sub> | (132,000) |
| 85611<sub>(1,2,4,5,10,18,21)</sub> | (132,000) |
| 85723<sub>(1,2,4,5,13,20,21)</sub> | (312,200) |
| 85766<sub>(1,2,4,5,16,18,21)</sub> | (132,000) |
| 86047<sub>(1,2,4,6,10,14,20)</sub> | (312,010) |
| 86048<sub>(1,2,4,6,10,14,21)</sub> | (312,010) |
| 86069<sub>(1,2,4,6,10,20,21)</sub> | (312,010) |
| 86102<sub>(1,2,4,6,11,16,19)</sub> | (132,110) |
| 86104<sub>(1,2,4,6,11,16,21)</sub> | (132,110) |
| 86113<sub>(1,2,4,6,11,19,21)</sub> | (132,110) |
| 86199<sub>(1,2,4,6,14,20,21)</sub> | (312,010) |
| 86223<sub>(1,2,4,6,16,19,21)</sub> | (132,110) |
| 86364<sub>(1,2,4,7,9,16,17)</sub> | (132,220) |
| 86368<sub>(1,2,4,7,9,16,21)</sub> | (132,220) |
| 86372<sub>(1,2,4,7,9,17,21)</sub> | (132,220) |
| 86462<sub>(1,2,4,7,11,15,20)</sub> | (312,120) |
| 86463<sub>(1,2,4,7,11,15,21)</sub> | (312,120) |
| 86478<sub>(1,2,4,7,11,20,21)</sub> | (312,120) |
| 86578<sub>(1,2,4,7,15,20,21)</sub> | (312,120) |
| 86582<sub>(1,2,4,7,16,17,21)</sub> | (132,220) |
| 87048<sub>(1,2,4,9,13,20,21)</sub> | (312,200) |
| 87088<sub>(1,2,4,9,16,17,21)</sub> | (132,220) |
| 87234<sub>(1,2,4,10,14,20,21)</sub> | (312,010) |
| 87256<sub>(1,2,4,10,16,18,21)</sub> | (132,000) |
| 87369<sub>(1,2,4,11,15,20,21)</sub> | (312,120) |
| 87378<sub>(1,2,4,11,16,19,21)</sub> | (132,110) |
| 88165<sub>(1,2,5,7,9,13,16)</sub> | (123,000) |
| 88166<sub>(1,2,5,7,9,13,17)</sub> | (123,000) |
| 88169<sub>(1,2,5,7,9,13,20)</sub> | (123,000) |
| 88184<sub>(1,2,5,7,9,16,17)</sub> | (123,000) |
| 88187<sub>(1,2,5,7,9,16,20)</sub> | (123,000) |
| 88191<sub>(1,2,5,7,9,17,20)</sub> | (123,000) |
| 88348<sub>(1,2,5,7,13,16,17)</sub> | (123,000) |
| 88351<sub>(1,2,5,7,13,16,20)</sub> | (123,000) |
| 88355<sub>(1,2,5,7,13,17,20)</sub> | (123,000) |
| 88401<sub>(1,2,5,7,16,17,20)</sub> | (123,000) |
| 88854<sub>(1,2,5,9,13,16,17)</sub> | (123,000) |
| 88857<sub>(1,2,5,9,13,16,20)</sub> | (123,000) |
| 88861<sub>(1,2,5,9,13,17,20)</sub> | (123,000) |
| 88868<sub>(1,2,5,9,13,20,21)</sub> | (312,200) |
| 88907<sub>(1,2,5,9,16,17,20)</sub> | (123,000) |
| 89076<sub>(1,2,5,10,16,18,21)</sub> | (132,000) |
| 89332<sub>(1,2,5,13,16,17,20)</sub> | (123,000) |
| 90308<sub>(1,2,6,10,11,14,16)</sub> | (123,120) |
| 90311<sub>(1,2,6,10,11,14,19)</sub> | (123,120) |
| 90312<sub>(1,2,6,10,11,14,20)</sub> | (123,120) |
| 90322<sub>(1,2,6,10,11,16,19)</sub> | (123,120) |
| 90323<sub>(1,2,6,10,11,16,20)</sub> | (123,120) |
| 90332<sub>(1,2,6,10,11,19,20)</sub> | (123,120) |
| 90407<sub>(1,2,6,10,14,16,19)</sub> | (123,120) |
| 90408<sub>(1,2,6,10,14,16,20)</sub> | (123,120) |
| 90417<sub>(1,2,6,10,14,19,20)</sub> | (123,120) |
| 90419<sub>(1,2,6,10,14,20,21)</sub> | (312,010) |
| 90442<sub>(1,2,6,10,16,19,20)</sub> | (123,120) |
| 90527<sub>(1,2,6,11,14,16,19)</sub> | (123,120) |
| 90528<sub>(1,2,6,11,14,16,20)</sub> | (123,120) |
| 90537<sub>(1,2,6,11,14,19,20)</sub> | (123,120) |
| 90562<sub>(1,2,6,11,16,19,20)</sub> | (123,120) |
| 90563<sub>(1,2,6,11,16,19,21)</sub> | (132,110) |
| 90737<sub>(1,2,6,14,16,19,20)</sub> | (123,120) |
| 91220<sub>(1,2,7,9,13,16,17)</sub> | (123,000) |
| 91223<sub>(1,2,7,9,13,16,20)</sub> | (123,000) |
| 91227<sub>(1,2,7,9,13,17,20)</sub> | (123,000) |
| 91273<sub>(1,2,7,9,16,17,20)</sub> | (123,000) |
| 91274<sub>(1,2,7,9,16,17,21)</sub> | (132,220) |
| 91555<sub>(1,2,7,11,15,20,21)</sub> | (312,120) |
| 91698<sub>(1,2,7,13,16,17,20)</sub> | (123,000) |
| 92908<sub>(1,2,9,13,16,17,20)</sub> | (123,000) |
| 93068<sub>(1,2,10,11,14,16,19)</sub> | (123,120) |
| 93069<sub>(1,2,10,11,14,16,20)</sub> | (123,120) |
| 93078<sub>(1,2,10,11,14,19,20)</sub> | (123,120) |
| 93103<sub>(1,2,10,11,16,19,20)</sub> | (123,120) |
| 93278<sub>(1,2,10,14,16,19,20)</sub> | (123,120) |
| 93488<sub>(1,2,11,14,16,19,20)</sub> | (123,120) |
| 94098<sub>(1,3,4,5,9,13,20)</sub> | (312,200) |
| 94099<sub>(1,3,4,5,9,13,21)</sub> | (312,200) |
| 94127<sub>(1,3,4,5,9,20,21)</sub> | (312,200) |
| 94169<sub>(1,3,4,5,10,16,18)</sub> | (132,000) |
| 94172<sub>(1,3,4,5,10,16,21)</sub> | (132,000) |
| 94179<sub>(1,3,4,5,10,18,21)</sub> | (132,000) |
| 94291<sub>(1,3,4,5,13,20,21)</sub> | (312,200) |
| 94334<sub>(1,3,4,5,16,18,21)</sub> | (132,000) |
| 94615<sub>(1,3,4,6,10,14,20)</sub> | (312,010) |
| 94616<sub>(1,3,4,6,10,14,21)</sub> | (312,010) |
| 94637<sub>(1,3,4,6,10,20,21)</sub> | (312,010) |
| 94670<sub>(1,3,4,6,11,16,19)</sub> | (132,110) |
| 94672<sub>(1,3,4,6,11,16,21)</sub> | (132,110) |
| 94681<sub>(1,3,4,6,11,19,21)</sub> | (132,110) |
| 94767<sub>(1,3,4,6,14,20,21)</sub> | (312,010) |
| 94791<sub>(1,3,4,6,16,19,21)</sub> | (132,110) |
| 94932<sub>(1,3,4,7,9,16,17)</sub> | (132,220) |
| 94936<sub>(1,3,4,7,9,16,21)</sub> | (132,220) |
| 94940<sub>(1,3,4,7,9,17,21)</sub> | (132,220) |
| 95030<sub>(1,3,4,7,11,15,20)</sub> | (312,120) |
| 95031<sub>(1,3,4,7,11,15,21)</sub> | (312,120) |
| 95046<sub>(1,3,4,7,11,20,21)</sub> | (312,120) |
| 95146<sub>(1,3,4,7,15,20,21)</sub> | (312,120) |
| 95150<sub>(1,3,4,7,16,17,21)</sub> | (132,220) |
| 95616<sub>(1,3,4,9,13,20,21)</sub> | (312,200) |
| 95656<sub>(1,3,4,9,16,17,21)</sub> | (132,220) |
| 95802<sub>(1,3,4,10,14,20,21)</sub> | (312,010) |
| 95824<sub>(1,3,4,10,16,18,21)</sub> | (132,000) |
| 95937<sub>(1,3,4,11,15,20,21)</sub> | (312,120) |
| 95946<sub>(1,3,4,11,16,19,21)</sub> | (132,110) |
| 97294<sub>(1,3,5,9,10,13,16)</sub> | (123,010) |
| 97296<sub>(1,3,5,9,10,13,18)</sub> | (123,010) |
| 97298<sub>(1,3,5,9,10,13,20)</sub> | (123,010) |
| 97314<sub>(1,3,5,9,10,16,18)</sub> | (123,010) |
| 97316<sub>(1,3,5,9,10,16,20)</sub> | (123,010) |
| 97323<sub>(1,3,5,9,10,18,20)</sub> | (123,010) |
| 97423<sub>(1,3,5,9,13,16,18)</sub> | (123,010) |
| 97425<sub>(1,3,5,9,13,16,20)</sub> | (123,010) |
| 97432<sub>(1,3,5,9,13,18,20)</sub> | (123,010) |
| 97436<sub>(1,3,5,9,13,20,21)</sub> | (312,200) |
| 97478<sub>(1,3,5,9,16,18,20)</sub> | (123,010) |
| 97588<sub>(1,3,5,10,13,16,18)</sub> | (123,010) |
| 97590<sub>(1,3,5,10,13,16,20)</sub> | (123,010) |
| 97597<sub>(1,3,5,10,13,18,20)</sub> | (123,010) |
| 97643<sub>(1,3,5,10,16,18,20)</sub> | (123,010) |
| 97644<sub>(1,3,5,10,16,18,21)</sub> | (132,000) |
| 97903<sub>(1,3,5,13,16,18,20)</sub> | (123,010) |
| 98211<sub>(1,3,6,7,11,15,16)</sub> | (123,220) |
| 98214<sub>(1,3,6,7,11,15,19)</sub> | (123,220) |
| 98215<sub>(1,3,6,7,11,15,20)</sub> | (123,220) |
| 98219<sub>(1,3,6,7,11,16,19)</sub> | (123,220) |
| 98220<sub>(1,3,6,7,11,16,20)</sub> | (123,220) |
| 98229<sub>(1,3,6,7,11,19,20)</sub> | (123,220) |
| 98319<sub>(1,3,6,7,15,16,19)</sub> | (123,220) |
| 98320<sub>(1,3,6,7,15,16,20)</sub> | (123,220) |
| 98329<sub>(1,3,6,7,15,19,20)</sub> | (123,220) |
| 98339<sub>(1,3,6,7,16,19,20)</sub> | (123,220) |
| 98987<sub>(1,3,6,10,14,20,21)</sub> | (312,010) |
| 99110<sub>(1,3,6,11,15,16,19)</sub> | (123,220) |
| 99111<sub>(1,3,6,11,15,16,20)</sub> | (123,220) |
| 99120<sub>(1,3,6,11,15,19,20)</sub> | (123,220) |
| 99130<sub>(1,3,6,11,16,19,20)</sub> | (123,220) |
| 99131<sub>(1,3,6,11,16,19,21)</sub> | (132,110) |
| 99325<sub>(1,3,6,15,16,19,20)</sub> | (123,220) |
| 99842<sub>(1,3,7,9,16,17,21)</sub> | (132,220) |
| 100111<sub>(1,3,7,11,15,16,19)</sub> | (123,220) |
| 100112<sub>(1,3,7,11,15,16,20)</sub> | (123,220) |
| 100121<sub>(1,3,7,11,15,19,20)</sub> | (123,220) |
| 100123<sub>(1,3,7,11,15,20,21)</sub> | (312,120) |
| 100131<sub>(1,3,7,11,16,19,20)</sub> | (123,220) |
| 100326<sub>(1,3,7,15,16,19,20)</sub> | (123,220) |
| 101164<sub>(1,3,9,10,13,16,18)</sub> | (123,010) |
| 101166<sub>(1,3,9,10,13,16,20)</sub> | (123,010) |
| 101173<sub>(1,3,9,10,13,18,20)</sub> | (123,010) |
| 101219<sub>(1,3,9,10,16,18,20)</sub> | (123,010) |
| 101479<sub>(1,3,9,13,16,18,20)</sub> | (123,010) |
| 101809<sub>(1,3,10,13,16,18,20)</sub> | (123,010) |
| 102076<sub>(1,3,11,15,16,19,20)</sub> | (123,220) |
| 103624<sub>(1,4,5,9,13,20,21)</sub> | (312,200) |
| 103832<sub>(1,4,5,10,16,18,21)</sub> | (132,000) |
| 105175<sub>(1,4,6,10,14,20,21)</sub> | (312,010) |
| 105319<sub>(1,4,6,11,16,19,21)</sub> | (132,110) |
| 106030<sub>(1,4,7,9,16,17,21)</sub> | (132,220) |
| 106311<sub>(1,4,7,11,15,20,21)</sub> | (312,120) |
| 108547<sub>(1,5,6,7,8,9,13)</sub> | (312,220) |
| 108554<sub>(1,5,6,7,8,9,20)</sub> | (312,220) |
| 108555<sub>(1,5,6,7,8,9,21)</sub> | (312,220) |
| 108571<sub>(1,5,6,7,8,11,16)</sub> | (132,210) |
| 108574<sub>(1,5,6,7,8,11,19)</sub> | (132,210) |
| 108576<sub>(1,5,6,7,8,11,21)</sub> | (132,210) |
| 108592<sub>(1,5,6,7,8,13,20)</sub> | (312,220) |
| 108593<sub>(1,5,6,7,8,13,21)</sub> | (312,220) |
| 108609<sub>(1,5,6,7,8,16,19)</sub> | (132,210) |
| 108611<sub>(1,5,6,7,8,16,21)</sub> | (132,210) |
| 108620<sub>(1,5,6,7,8,19,21)</sub> | (132,210) |
| 108621<sub>(1,5,6,7,8,20,21)</sub> | (312,220) |
| 108658<sub>(1,5,6,7,9,13,20)</sub> | (312,220) |
| 108659<sub>(1,5,6,7,9,13,21)</sub> | (312,220) |
| 108687<sub>(1,5,6,7,9,20,21)</sub> | (312,220) |
| 108775<sub>(1,5,6,7,11,16,19)</sub> | (132,210) |
| 108777<sub>(1,5,6,7,11,16,21)</sub> | (132,210) |
| 108786<sub>(1,5,6,7,11,19,21)</sub> | (132,210) |
| 108851<sub>(1,5,6,7,13,20,21)</sub> | (312,220) |
| 108896<sub>(1,5,6,7,16,19,21)</sub> | (132,210) |
| 108944<sub>(1,5,6,8,9,13,20)</sub> | (312,220) |
| 108945<sub>(1,5,6,8,9,13,21)</sub> | (312,220) |
| 108973<sub>(1,5,6,8,9,20,21)</sub> | (312,220) |
| 109061<sub>(1,5,6,8,11,16,19)</sub> | (132,210) |
| 109063<sub>(1,5,6,8,11,16,21)</sub> | (132,210) |
| 109072<sub>(1,5,6,8,11,19,21)</sub> | (132,210) |
| 109137<sub>(1,5,6,8,13,20,21)</sub> | (312,220) |
| 109182<sub>(1,5,6,8,16,19,21)</sub> | (132,210) |
| 109260<sub>(1,5,6,9,11,13,16)</sub> | (123,020) |
| 109263<sub>(1,5,6,9,11,13,19)</sub> | (123,020) |
| 109264<sub>(1,5,6,9,11,13,20)</sub> | (123,020) |
| 109281<sub>(1,5,6,9,11,16,19)</sub> | (123,020) |
| 109282<sub>(1,5,6,9,11,16,20)</sub> | (123,020) |
| 109291<sub>(1,5,6,9,11,19,20)</sub> | (123,020) |
| 109345<sub>(1,5,6,9,13,16,19)</sub> | (123,020) |
| 109346<sub>(1,5,6,9,13,16,20)</sub> | (123,020) |
| 109355<sub>(1,5,6,9,13,19,20)</sub> | (123,020) |
| 109357<sub>(1,5,6,9,13,20,21)</sub> | (312,220) |
| 109401<sub>(1,5,6,9,16,19,20)</sub> | (123,020) |
| 109630<sub>(1,5,6,11,13,16,19)</sub> | (123,020) |
| 109631<sub>(1,5,6,11,13,16,20)</sub> | (123,020) |
| 109640<sub>(1,5,6,11,13,19,20)</sub> | (123,020) |
| 109686<sub>(1,5,6,11,16,19,20)</sub> | (123,020) |
| 109687<sub>(1,5,6,11,16,19,21)</sub> | (132,210) |
| 109826<sub>(1,5,6,13,16,19,20)</sub> | (123,020) |
| 109945<sub>(1,5,7,8,9,13,20)</sub> | (312,220) |
| 109946<sub>(1,5,7,8,9,13,21)</sub> | (312,220) |
| 109974<sub>(1,5,7,8,9,20,21)</sub> | (312,220) |
| 110062<sub>(1,5,7,8,11,16,19)</sub> | (132,210) |
| 110064<sub>(1,5,7,8,11,16,21)</sub> | (132,210) |
| 110073<sub>(1,5,7,8,11,19,21)</sub> | (132,210) |
| 110138<sub>(1,5,7,8,13,20,21)</sub> | (312,220) |
| 110183<sub>(1,5,7,8,16,19,21)</sub> | (132,210) |
| 110344<sub>(1,5,7,9,13,16,17)</sub> | (123,000) |
| 110347<sub>(1,5,7,9,13,16,20)</sub> | (123,000) |
| 110351<sub>(1,5,7,9,13,17,20)</sub> | (123,000) |
| 110358<sub>(1,5,7,9,13,20,21)</sub> | (312,220) |
| 110397<sub>(1,5,7,9,16,17,20)</sub> | (123,000) |
| 110688<sub>(1,5,7,11,16,19,21)</sub> | (132,210) |
| 110822<sub>(1,5,7,13,16,17,20)</sub> | (123,000) |
| 111073<sub>(1,5,8,9,13,20,21)</sub> | (312,220) |
| 111403<sub>(1,5,8,11,16,19,21)</sub> | (132,210) |
| 111625<sub>(1,5,9,10,11,12,13)</sub> | (312,210) |
| 111632<sub>(1,5,9,10,11,12,20)</sub> | (312,210) |
| 111633<sub>(1,5,9,10,11,12,21)</sub> | (312,210) |
| 111640<sub>(1,5,9,10,11,13,20)</sub> | (312,210) |
| 111641<sub>(1,5,9,10,11,13,21)</sub> | (312,210) |
| 111669<sub>(1,5,9,10,11,20,21)</sub> | (312,210) |
| 111676<sub>(1,5,9,10,12,13,20)</sub> | (312,210) |
| 111677<sub>(1,5,9,10,12,13,21)</sub> | (312,210) |
| 111705<sub>(1,5,9,10,12,20,21)</sub> | (312,210) |
| 111720<sub>(1,5,9,10,13,16,18)</sub> | (123,010) |
| 111722<sub>(1,5,9,10,13,16,20)</sub> | (123,010) |
| 111729<sub>(1,5,9,10,13,18,20)</sub> | (123,010) |
| 111733<sub>(1,5,9,10,13,20,21)</sub> | (312,210) |
| 111775<sub>(1,5,9,10,16,18,20)</sub> | (123,010) |
| 111796<sub>(1,5,9,11,12,13,20)</sub> | (312,210) |
| 111797<sub>(1,5,9,11,12,13,21)</sub> | (312,210) |
| 111825<sub>(1,5,9,11,12,20,21)</sub> | (312,210) |
| 111841<sub>(1,5,9,11,13,16,19)</sub> | (123,020) |
| 111842<sub>(1,5,9,11,13,16,20)</sub> | (123,020) |
| 111851<sub>(1,5,9,11,13,19,20)</sub> | (123,020) |
| 111853<sub>(1,5,9,11,13,20,21)</sub> | (312,210) |
| 111897<sub>(1,5,9,11,16,19,20)</sub> | (123,020) |
| 111937<sub>(1,5,9,12,13,20,21)</sub> | (312,210) |
| 112032<sub>(1,5,9,13,16,17,20)</sub> | (123,000) |
| 112035<sub>(1,5,9,13,16,18,20)</sub> | (123,010) |
| 112037<sub>(1,5,9,13,16,19,20)</sub> | (123,020) |
| 112126<sub>(1,5,10,11,12,13,20)</sub> | (312,210) |
| 112127<sub>(1,5,10,11,12,13,21)</sub> | (312,210) |
| 112155<sub>(1,5,10,11,12,20,21)</sub> | (312,210) |
| 112183<sub>(1,5,10,11,13,20,21)</sub> | (312,210) |
| 112267<sub>(1,5,10,12,13,20,21)</sub> | (312,210) |
| 112365<sub>(1,5,10,13,16,18,20)</sub> | (123,010) |
| 112477<sub>(1,5,11,12,13,20,21)</sub> | (312,210) |
| 112577<sub>(1,5,11,13,16,19,20)</sub> | (123,020) |
| 112948<sub>(1,6,7,8,9,13,20)</sub> | (312,220) |
| 112949<sub>(1,6,7,8,9,13,21)</sub> | (312,220) |
| 112977<sub>(1,6,7,8,9,20,21)</sub> | (312,220) |
| 113065<sub>(1,6,7,8,11,16,19)</sub> | (132,210) |
| 113067<sub>(1,6,7,8,11,16,21)</sub> | (132,210) |
| 113076<sub>(1,6,7,8,11,19,21)</sub> | (132,210) |
| 113141<sub>(1,6,7,8,13,20,21)</sub> | (312,220) |
| 113186<sub>(1,6,7,8,16,19,21)</sub> | (132,210) |
| 113361<sub>(1,6,7,9,13,20,21)</sub> | (312,220) |
| 113670<sub>(1,6,7,11,15,16,19)</sub> | (123,220) |
| 113671<sub>(1,6,7,11,15,16,20)</sub> | (123,220) |
| 113680<sub>(1,6,7,11,15,19,20)</sub> | (123,220) |
| 113690<sub>(1,6,7,11,16,19,20)</sub> | (123,220) |
| 113691<sub>(1,6,7,11,16,19,21)</sub> | (132,210) |
| 113885<sub>(1,6,7,15,16,19,20)</sub> | (123,220) |
| 114076<sub>(1,6,8,9,13,20,21)</sub> | (312,220) |
| 114406<sub>(1,6,8,11,16,19,21)</sub> | (132,210) |
| 114631<sub>(1,6,9,10,11,12,16)</sub> | (132,010) |
| 114634<sub>(1,6,9,10,11,12,19)</sub> | (132,010) |
| 114636<sub>(1,6,9,10,11,12,21)</sub> | (132,010) |
| 114660<sub>(1,6,9,10,11,16,19)</sub> | (132,010) |
| 114662<sub>(1,6,9,10,11,16,21)</sub> | (132,010) |
| 114671<sub>(1,6,9,10,11,19,21)</sub> | (132,010) |
| 114696<sub>(1,6,9,10,12,16,19)</sub> | (132,010) |
| 114698<sub>(1,6,9,10,12,16,21)</sub> | (132,010) |
| 114707<sub>(1,6,9,10,12,19,21)</sub> | (132,010) |
| 114781<sub>(1,6,9,10,16,19,21)</sub> | (132,010) |
| 114816<sub>(1,6,9,11,12,16,19)</sub> | (132,010) |
| 114818<sub>(1,6,9,11,12,16,21)</sub> | (132,010) |
| 114827<sub>(1,6,9,11,12,19,21)</sub> | (132,010) |
| 114844<sub>(1,6,9,11,13,16,19)</sub> | (123,020) |
| 114845<sub>(1,6,9,11,13,16,20)</sub> | (123,020) |
| 114854<sub>(1,6,9,11,13,19,20)</sub> | (123,020) |
| 114900<sub>(1,6,9,11,16,19,20)</sub> | (123,020) |
| 114901<sub>(1,6,9,11,16,19,21)</sub> | (132,010) |
| 114985<sub>(1,6,9,12,16,19,21)</sub> | (132,010) |
| 115040<sub>(1,6,9,13,16,19,20)</sub> | (123,020) |
| 115146<sub>(1,6,10,11,12,16,19)</sub> | (132,010) |
| 115148<sub>(1,6,10,11,12,16,21)</sub> | (132,010) |
| 115157<sub>(1,6,10,11,12,19,21)</sub> | (132,010) |
| 115195<sub>(1,6,10,11,14,16,19)</sub> | (123,120) |
| 115196<sub>(1,6,10,11,14,16,20)</sub> | (123,120) |
| 115205<sub>(1,6,10,11,14,19,20)</sub> | (123,120) |
| 115230<sub>(1,6,10,11,16,19,20)</sub> | (123,120) |
| 115231<sub>(1,6,10,11,16,19,21)</sub> | (132,010) |
| 115315<sub>(1,6,10,12,16,19,21)</sub> | (132,010) |
| 115405<sub>(1,6,10,14,16,19,20)</sub> | (123,120) |
| 115525<sub>(1,6,11,12,16,19,21)</sub> | (132,010) |
| 115580<sub>(1,6,11,13,16,19,20)</sub> | (123,020) |
| 115615<sub>(1,6,11,14,16,19,20)</sub> | (123,120) |
| 115635<sub>(1,6,11,15,16,19,20)</sub> | (123,220) |
| 116078<sub>(1,7,8,9,13,20,21)</sub> | (312,220) |
| 116408<sub>(1,7,8,11,16,19,21)</sub> | (132,210) |
| 117037<sub>(1,7,9,13,16,17,20)</sub> | (123,000) |
| 117637<sub>(1,7,11,15,16,19,20)</sub> | (123,220) |
| 119210<sub>(1,9,10,11,12,13,20)</sub> | (312,210) |
| 119211<sub>(1,9,10,11,12,13,21)</sub> | (312,210) |
| 119227<sub>(1,9,10,11,12,16,19)</sub> | (132,010) |
| 119229<sub>(1,9,10,11,12,16,21)</sub> | (132,010) |
| 119238<sub>(1,9,10,11,12,19,21)</sub> | (132,010) |
| 119239<sub>(1,9,10,11,12,20,21)</sub> | (312,210) |
| 119267<sub>(1,9,10,11,13,20,21)</sub> | (312,210) |
| 119312<sub>(1,9,10,11,16,19,21)</sub> | (132,010) |
| 119351<sub>(1,9,10,12,13,20,21)</sub> | (312,210) |
| 119396<sub>(1,9,10,12,16,19,21)</sub> | (132,010) |
| 119449<sub>(1,9,10,13,16,18,20)</sub> | (123,010) |
| 119561<sub>(1,9,11,12,13,20,21)</sub> | (312,210) |
| 119606<sub>(1,9,11,12,16,19,21)</sub> | (132,010) |
| 119661<sub>(1,9,11,13,16,19,20)</sub> | (123,020) |
| 120023<sub>(1,10,11,12,13,20,21)</sub> | (312,210) |
| 120068<sub>(1,10,11,12,16,19,21)</sub> | (132,010) |
| 120158<sub>(1,10,11,14,16,19,20)</sub> | (123,120) |
| 121230<sub>(2,3,4,5,9,13,20)</sub> | (312,200) |
| 121231<sub>(2,3,4,5,9,13,21)</sub> | (312,200) |
| 121259<sub>(2,3,4,5,9,20,21)</sub> | (312,200) |
| 121301<sub>(2,3,4,5,10,16,18)</sub> | (132,000) |
| 121304<sub>(2,3,4,5,10,16,21)</sub> | (132,000) |
| 121311<sub>(2,3,4,5,10,18,21)</sub> | (132,000) |
| 121423<sub>(2,3,4,5,13,20,21)</sub> | (312,200) |
| 121466<sub>(2,3,4,5,16,18,21)</sub> | (132,000) |
| 121747<sub>(2,3,4,6,10,14,20)</sub> | (312,010) |
| 121748<sub>(2,3,4,6,10,14,21)</sub> | (312,010) |
| 121769<sub>(2,3,4,6,10,20,21)</sub> | (312,010) |
| 121802<sub>(2,3,4,6,11,16,19)</sub> | (132,110) |
| 121804<sub>(2,3,4,6,11,16,21)</sub> | (132,110) |
| 121813<sub>(2,3,4,6,11,19,21)</sub> | (132,110) |
| 121899<sub>(2,3,4,6,14,20,21)</sub> | (312,010) |
| 121923<sub>(2,3,4,6,16,19,21)</sub> | (132,110) |
| 122064<sub>(2,3,4,7,9,16,17)</sub> | (132,220) |
| 122068<sub>(2,3,4,7,9,16,21)</sub> | (132,220) |
| 122072<sub>(2,3,4,7,9,17,21)</sub> | (132,220) |
| 122162<sub>(2,3,4,7,11,15,20)</sub> | (312,120) |
| 122163<sub>(2,3,4,7,11,15,21)</sub> | (312,120) |
| 122178<sub>(2,3,4,7,11,20,21)</sub> | (312,120) |
| 122278<sub>(2,3,4,7,15,20,21)</sub> | (312,120) |
| 122282<sub>(2,3,4,7,16,17,21)</sub> | (132,220) |
| 122748<sub>(2,3,4,9,13,20,21)</sub> | (312,200) |
| 122788<sub>(2,3,4,9,16,17,21)</sub> | (132,220) |
| 122934<sub>(2,3,4,10,14,20,21)</sub> | (312,010) |
| 122956<sub>(2,3,4,10,16,18,21)</sub> | (132,000) |
| 123069<sub>(2,3,4,11,15,20,21)</sub> | (312,120) |
| 123078<sub>(2,3,4,11,16,19,21)</sub> | (132,110) |
| 123563<sub>(2,3,5,6,10,14,16)</sub> | (123,110) |
| 123565<sub>(2,3,5,6,10,14,18)</sub> | (123,110) |
| 123567<sub>(2,3,5,6,10,14,20)</sub> | (123,110) |
| 123576<sub>(2,3,5,6,10,16,18)</sub> | (123,110) |
| 123578<sub>(2,3,5,6,10,16,20)</sub> | (123,110) |
| 123585<sub>(2,3,5,6,10,18,20)</sub> | (123,110) |
| 123706<sub>(2,3,5,6,14,16,18)</sub> | (123,110) |
| 123708<sub>(2,3,5,6,14,16,20)</sub> | (123,110) |
| 123715<sub>(2,3,5,6,14,18,20)</sub> | (123,110) |
| 123740<sub>(2,3,5,6,16,18,20)</sub> | (123,110) |
| 124568<sub>(2,3,5,9,13,20,21)</sub> | (312,200) |
| 124741<sub>(2,3,5,10,14,16,18)</sub> | (123,110) |
| 124743<sub>(2,3,5,10,14,16,20)</sub> | (123,110) |
| 124750<sub>(2,3,5,10,14,18,20)</sub> | (123,110) |
| 124775<sub>(2,3,5,10,16,18,20)</sub> | (123,110) |
| 124776<sub>(2,3,5,10,16,18,21)</sub> | (132,000) |
| 125070<sub>(2,3,5,14,16,18,20)</sub> | (123,110) |
| 126106<sub>(2,3,6,10,14,16,18)</sub> | (123,110) |
| 126108<sub>(2,3,6,10,14,16,20)</sub> | (123,110) |
| 126115<sub>(2,3,6,10,14,18,20)</sub> | (123,110) |
| 126119<sub>(2,3,6,10,14,20,21)</sub> | (312,010) |
| 126140<sub>(2,3,6,10,16,18,20)</sub> | (123,110) |
| 126263<sub>(2,3,6,11,16,19,21)</sub> | (132,110) |
| 126435<sub>(2,3,6,14,16,18,20)</sub> | (123,110) |
| 126850<sub>(2,3,7,9,11,15,16)</sub> | (123,200) |
| 126851<sub>(2,3,7,9,11,15,17)</sub> | (123,200) |
| 126854<sub>(2,3,7,9,11,15,20)</sub> | (123,200) |
| 126856<sub>(2,3,7,9,11,16,17)</sub> | (123,200) |
| 126859<sub>(2,3,7,9,11,16,20)</sub> | (123,200) |
| 126863<sub>(2,3,7,9,11,17,20)</sub> | (123,200) |
| 126956<sub>(2,3,7,9,15,16,17)</sub> | (123,200) |
| 126959<sub>(2,3,7,9,15,16,20)</sub> | (123,200) |
| 126963<sub>(2,3,7,9,15,17,20)</sub> | (123,200) |
| 126973<sub>(2,3,7,9,16,17,20)</sub> | (123,200) |
| 126974<sub>(2,3,7,9,16,17,21)</sub> | (132,220) |
| 127241<sub>(2,3,7,11,15,16,17)</sub> | (123,200) |
| 127244<sub>(2,3,7,11,15,16,20)</sub> | (123,200) |
| 127248<sub>(2,3,7,11,15,17,20)</sub> | (123,200) |
| 127255<sub>(2,3,7,11,15,20,21)</sub> | (312,120) |
| 127258<sub>(2,3,7,11,16,17,20)</sub> | (123,200) |
| 127453<sub>(2,3,7,15,16,17,20)</sub> | (123,200) |
| 128451<sub>(2,3,9,11,15,16,17)</sub> | (123,200) |
| 128454<sub>(2,3,9,11,15,16,20)</sub> | (123,200) |
| 128458<sub>(2,3,9,11,15,17,20)</sub> | (123,200) |
| 128468<sub>(2,3,9,11,16,17,20)</sub> | (123,200) |
| 128663<sub>(2,3,9,15,16,17,20)</sub> | (123,200) |
| 128976<sub>(2,3,10,14,16,18,20)</sub> | (123,110) |
| 129203<sub>(2,3,11,15,16,17,20)</sub> | (123,200) |
| 130756<sub>(2,4,5,9,13,20,21)</sub> | (312,200) |
| 130964<sub>(2,4,5,10,16,18,21)</sub> | (132,000) |
| 132307<sub>(2,4,6,10,14,20,21)</sub> | (312,010) |
| 132451<sub>(2,4,6,11,16,19,21)</sub> | (132,110) |
| 133162<sub>(2,4,7,9,16,17,21)</sub> | (132,220) |
| 133443<sub>(2,4,7,11,15,20,21)</sub> | (312,120) |
| 135682<sub>(2,5,6,7,8,9,16)</sub> | (132,020) |
| 135683<sub>(2,5,6,7,8,9,17)</sub> | (132,020) |
| 135687<sub>(2,5,6,7,8,9,21)</sub> | (132,020) |
| 135691<sub>(2,5,6,7,8,10,14)</sub> | (312,000) |
| 135697<sub>(2,5,6,7,8,10,20)</sub> | (312,000) |
| 135698<sub>(2,5,6,7,8,10,21)</sub> | (312,000) |
| 135731<sub>(2,5,6,7,8,14,20)</sub> | (312,000) |
| 135732<sub>(2,5,6,7,8,14,21)</sub> | (312,000) |
| 135739<sub>(2,5,6,7,8,16,17)</sub> | (132,020) |
| 135743<sub>(2,5,6,7,8,16,21)</sub> | (132,020) |
| 135747<sub>(2,5,6,7,8,17,21)</sub> | (132,020) |
| 135753<sub>(2,5,6,7,8,20,21)</sub> | (312,000) |
| 135805<sub>(2,5,6,7,9,16,17)</sub> | (132,020) |
| 135809<sub>(2,5,6,7,9,16,21)</sub> | (132,020) |
| 135813<sub>(2,5,6,7,9,17,21)</sub> | (132,020) |
| 135852<sub>(2,5,6,7,10,14,20)</sub> | (312,000) |
| 135853<sub>(2,5,6,7,10,14,21)</sub> | (312,000) |
| 135874<sub>(2,5,6,7,10,20,21)</sub> | (312,000) |
| 136004<sub>(2,5,6,7,14,20,21)</sub> | (312,000) |
| 136023<sub>(2,5,6,7,16,17,21)</sub> | (132,020) |
| 136091<sub>(2,5,6,8,9,16,17)</sub> | (132,020) |
| 136095<sub>(2,5,6,8,9,16,21)</sub> | (132,020) |
| 136099<sub>(2,5,6,8,9,17,21)</sub> | (132,020) |
| 136138<sub>(2,5,6,8,10,14,20)</sub> | (312,000) |
| 136139<sub>(2,5,6,8,10,14,21)</sub> | (312,000) |
| 136160<sub>(2,5,6,8,10,20,21)</sub> | (312,000) |
| 136290<sub>(2,5,6,8,14,20,21)</sub> | (312,000) |
| 136309<sub>(2,5,6,8,16,17,21)</sub> | (132,020) |
| 136529<sub>(2,5,6,9,16,17,21)</sub> | (132,020) |
| 136662<sub>(2,5,6,10,14,16,18)</sub> | (123,110) |
| 136664<sub>(2,5,6,10,14,16,20)</sub> | (123,110) |
| 136671<sub>(2,5,6,10,14,18,20)</sub> | (123,110) |
| 136675<sub>(2,5,6,10,14,20,21)</sub> | (312,000) |
| 136696<sub>(2,5,6,10,16,18,20)</sub> | (123,110) |
| 136991<sub>(2,5,6,14,16,18,20)</sub> | (123,110) |
| 137092<sub>(2,5,7,8,9,16,17)</sub> | (132,020) |
| 137096<sub>(2,5,7,8,9,16,21)</sub> | (132,020) |
| 137100<sub>(2,5,7,8,9,17,21)</sub> | (132,020) |
| 137139<sub>(2,5,7,8,10,14,20)</sub> | (312,000) |
| 137140<sub>(2,5,7,8,10,14,21)</sub> | (312,000) |
| 137161<sub>(2,5,7,8,10,20,21)</sub> | (312,000) |
| 137291<sub>(2,5,7,8,14,20,21)</sub> | (312,000) |
| 137310<sub>(2,5,7,8,16,17,21)</sub> | (132,020) |
| 137476<sub>(2,5,7,9,13,16,17)</sub> | (123,000) |
| 137479<sub>(2,5,7,9,13,16,20)</sub> | (123,000) |
| 137483<sub>(2,5,7,9,13,17,20)</sub> | (123,000) |
| 137529<sub>(2,5,7,9,16,17,20)</sub> | (123,000) |
| 137530<sub>(2,5,7,9,16,17,21)</sub> | (132,020) |
| 137676<sub>(2,5,7,10,14,20,21)</sub> | (312,000) |
| 137954<sub>(2,5,7,13,16,17,20)</sub> | (123,000) |
| 138245<sub>(2,5,8,9,16,17,21)</sub> | (132,020) |
| 138391<sub>(2,5,8,10,14,20,21)</sub> | (312,000) |
| 139164<sub>(2,5,9,13,16,17,20)</sub> | (123,000) |
| 139532<sub>(2,5,10,14,16,18,20)</sub> | (123,110) |
| 140095<sub>(2,6,7,8,9,16,17)</sub> | (132,020) |
| 140099<sub>(2,6,7,8,9,16,21)</sub> | (132,020) |
| 140103<sub>(2,6,7,8,9,17,21)</sub> | (132,020) |
| 140142<sub>(2,6,7,8,10,14,20)</sub> | (312,000) |
| 140143<sub>(2,6,7,8,10,14,21)</sub> | (312,000) |
| 140164<sub>(2,6,7,8,10,20,21)</sub> | (312,000) |
| 140294<sub>(2,6,7,8,14,20,21)</sub> | (312,000) |
| 140313<sub>(2,6,7,8,16,17,21)</sub> | (132,020) |
| 140358<sub>(2,6,7,9,10,14,16)</sub> | (123,100) |
| 140359<sub>(2,6,7,9,10,14,17)</sub> | (123,100) |
| 140362<sub>(2,6,7,9,10,14,20)</sub> | (123,100) |
| 140370<sub>(2,6,7,9,10,16,17)</sub> | (123,100) |
| 140373<sub>(2,6,7,9,10,16,20)</sub> | (123,100) |
| 140377<sub>(2,6,7,9,10,17,20)</sub> | (123,100) |
| 140500<sub>(2,6,7,9,14,16,17)</sub> | (123,100) |
| 140503<sub>(2,6,7,9,14,16,20)</sub> | (123,100) |
| 140507<sub>(2,6,7,9,14,17,20)</sub> | (123,100) |
| 140532<sub>(2,6,7,9,16,17,20)</sub> | (123,100) |
| 140533<sub>(2,6,7,9,16,17,21)</sub> | (132,020) |
| 140665<sub>(2,6,7,10,14,16,17)</sub> | (123,100) |
| 140668<sub>(2,6,7,10,14,16,20)</sub> | (123,100) |
| 140672<sub>(2,6,7,10,14,17,20)</sub> | (123,100) |
| 140679<sub>(2,6,7,10,14,20,21)</sub> | (312,000) |
| 140697<sub>(2,6,7,10,16,17,20)</sub> | (123,100) |
| 140992<sub>(2,6,7,14,16,17,20)</sub> | (123,100) |
| 141248<sub>(2,6,8,9,16,17,21)</sub> | (132,020) |
| 141394<sub>(2,6,8,10,14,20,21)</sub> | (312,000) |
| 141761<sub>(2,6,9,10,11,12,14)</sub> | (312,020) |
| 141767<sub>(2,6,9,10,11,12,20)</sub> | (312,020) |
| 141768<sub>(2,6,9,10,11,12,21)</sub> | (312,020) |
| 141782<sub>(2,6,9,10,11,14,20)</sub> | (312,020) |
| 141783<sub>(2,6,9,10,11,14,21)</sub> | (312,020) |
| 141804<sub>(2,6,9,10,11,20,21)</sub> | (312,020) |
| 141818<sub>(2,6,9,10,12,14,20)</sub> | (312,020) |
| 141819<sub>(2,6,9,10,12,14,21)</sub> | (312,020) |
| 141840<sub>(2,6,9,10,12,20,21)</sub> | (312,020) |
| 141875<sub>(2,6,9,10,14,16,17)</sub> | (123,100) |
| 141878<sub>(2,6,9,10,14,16,20)</sub> | (123,100) |
| 141882<sub>(2,6,9,10,14,17,20)</sub> | (123,100) |
| 141889<sub>(2,6,9,10,14,20,21)</sub> | (312,020) |
| 141907<sub>(2,6,9,10,16,17,20)</sub> | (123,100) |
| 141938<sub>(2,6,9,11,12,14,20)</sub> | (312,020) |
| 141939<sub>(2,6,9,11,12,14,21)</sub> | (312,020) |
| 141960<sub>(2,6,9,11,12,20,21)</sub> | (312,020) |
| 142009<sub>(2,6,9,11,14,20,21)</sub> | (312,020) |
| 142093<sub>(2,6,9,12,14,20,21)</sub> | (312,020) |
| 142202<sub>(2,6,9,14,16,17,20)</sub> | (123,100) |
| 142268<sub>(2,6,10,11,12,14,20)</sub> | (312,020) |
| 142269<sub>(2,6,10,11,12,14,21)</sub> | (312,020) |
| 142290<sub>(2,6,10,11,12,20,21)</sub> | (312,020) |
| 142327<sub>(2,6,10,11,14,16,19)</sub> | (123,120) |
| 142328<sub>(2,6,10,11,14,16,20)</sub> | (123,120) |
| 142337<sub>(2,6,10,11,14,19,20)</sub> | (123,120) |
| 142339<sub>(2,6,10,11,14,20,21)</sub> | (312,020) |
| 142362<sub>(2,6,10,11,16,19,20)</sub> | (123,120) |
| 142423<sub>(2,6,10,12,14,20,21)</sub> | (312,020) |
| 142532<sub>(2,6,10,14,16,17,20)</sub> | (123,100) |
| 142535<sub>(2,6,10,14,16,18,20)</sub> | (123,110) |
| 142537<sub>(2,6,10,14,16,19,20)</sub> | (123,120) |
| 142633<sub>(2,6,11,12,14,20,21)</sub> | (312,020) |
| 142747<sub>(2,6,11,14,16,19,20)</sub> | (123,120) |
| 143250<sub>(2,7,8,9,16,17,21)</sub> | (132,020) |
| 143396<sub>(2,7,8,10,14,20,21)</sub> | (312,000) |
| 143765<sub>(2,7,9,10,11,12,16)</sub> | (132,120) |
| 143766<sub>(2,7,9,10,11,12,17)</sub> | (132,120) |
| 143770<sub>(2,7,9,10,11,12,21)</sub> | (132,120) |
| 143792<sub>(2,7,9,10,11,16,17)</sub> | (132,120) |
| 143796<sub>(2,7,9,10,11,16,21)</sub> | (132,120) |
| 143800<sub>(2,7,9,10,11,17,21)</sub> | (132,120) |
| 143828<sub>(2,7,9,10,12,16,17)</sub> | (132,120) |
| 143832<sub>(2,7,9,10,12,16,21)</sub> | (132,120) |
| 143836<sub>(2,7,9,10,12,17,21)</sub> | (132,120) |
| 143877<sub>(2,7,9,10,14,16,17)</sub> | (123,100) |
| 143880<sub>(2,7,9,10,14,16,20)</sub> | (123,100) |
| 143884<sub>(2,7,9,10,14,17,20)</sub> | (123,100) |
| 143909<sub>(2,7,9,10,16,17,20)</sub> | (123,100) |
| 143910<sub>(2,7,9,10,16,17,21)</sub> | (132,120) |
| 143948<sub>(2,7,9,11,12,16,17)</sub> | (132,120) |
| 143952<sub>(2,7,9,11,12,16,21)</sub> | (132,120) |
| 143956<sub>(2,7,9,11,12,17,21)</sub> | (132,120) |
| 144012<sub>(2,7,9,11,15,16,17)</sub> | (123,200) |
| 144015<sub>(2,7,9,11,15,16,20)</sub> | (123,200) |
| 144019<sub>(2,7,9,11,15,17,20)</sub> | (123,200) |
| 144029<sub>(2,7,9,11,16,17,20)</sub> | (123,200) |
| 144030<sub>(2,7,9,11,16,17,21)</sub> | (132,120) |
| 144114<sub>(2,7,9,12,16,17,21)</sub> | (132,120) |
| 144169<sub>(2,7,9,13,16,17,20)</sub> | (123,000) |
| 144204<sub>(2,7,9,14,16,17,20)</sub> | (123,100) |
| 144224<sub>(2,7,9,15,16,17,20)</sub> | (123,200) |
| 144278<sub>(2,7,10,11,12,16,17)</sub> | (132,120) |
| 144282<sub>(2,7,10,11,12,16,21)</sub> | (132,120) |
| 144286<sub>(2,7,10,11,12,17,21)</sub> | (132,120) |
| 144360<sub>(2,7,10,11,16,17,21)</sub> | (132,120) |
| 144444<sub>(2,7,10,12,16,17,21)</sub> | (132,120) |
| 144534<sub>(2,7,10,14,16,17,20)</sub> | (123,100) |
| 144654<sub>(2,7,11,12,16,17,21)</sub> | (132,120) |
| 144764<sub>(2,7,11,15,16,17,20)</sub> | (123,200) |
| 146349<sub>(2,9,10,11,12,14,20)</sub> | (312,020) |
| 146350<sub>(2,9,10,11,12,14,21)</sub> | (312,020) |
| 146357<sub>(2,9,10,11,12,16,17)</sub> | (132,120) |
| 146361<sub>(2,9,10,11,12,16,21)</sub> | (132,120) |
| 146365<sub>(2,9,10,11,12,17,21)</sub> | (132,120) |
| 146371<sub>(2,9,10,11,12,20,21)</sub> | (312,020) |
| 146420<sub>(2,9,10,11,14,20,21)</sub> | (312,020) |
| 146439<sub>(2,9,10,11,16,17,21)</sub> | (132,120) |
| 146504<sub>(2,9,10,12,14,20,21)</sub> | (312,020) |
| 146523<sub>(2,9,10,12,16,17,21)</sub> | (132,120) |
| 146613<sub>(2,9,10,14,16,17,20)</sub> | (123,100) |
| 146714<sub>(2,9,11,12,14,20,21)</sub> | (312,020) |
| 146733<sub>(2,9,11,12,16,17,21)</sub> | (132,120) |
| 146843<sub>(2,9,11,15,16,17,20)</sub> | (123,200) |
| 147176<sub>(2,10,11,12,14,20,21)</sub> | (312,020) |
| 147195<sub>(2,10,11,12,16,17,21)</sub> | (132,120) |
| 147290<sub>(2,10,11,14,16,19,20)</sub> | (123,120) |
| 149320<sub>(3,4,5,9,13,20,21)</sub> | (312,200) |
| 149528<sub>(3,4,5,10,16,18,21)</sub> | (132,000) |
| 150871<sub>(3,4,6,10,14,20,21)</sub> | (312,010) |
| 151015<sub>(3,4,6,11,16,19,21)</sub> | (132,110) |
| 151726<sub>(3,4,7,9,16,17,21)</sub> | (132,220) |
| 152007<sub>(3,4,7,11,15,20,21)</sub> | (312,120) |
| 154257<sub>(3,5,6,7,8,10,16)</sub> | (132,100) |
| 154259<sub>(3,5,6,7,8,10,18)</sub> | (132,100) |
| 154262<sub>(3,5,6,7,8,10,21)</sub> | (132,100) |
| 154266<sub>(3,5,6,7,8,11,15)</sub> | (312,110) |
| 154271<sub>(3,5,6,7,8,11,20)</sub> | (312,110) |
| 154272<sub>(3,5,6,7,8,11,21)</sub> | (312,110) |
| 154301<sub>(3,5,6,7,8,15,20)</sub> | (312,110) |
| 154302<sub>(3,5,6,7,8,15,21)</sub> | (312,110) |
| 154304<sub>(3,5,6,7,8,16,18)</sub> | (132,100) |
| 154307<sub>(3,5,6,7,8,16,21)</sub> | (132,100) |
| 154314<sub>(3,5,6,7,8,18,21)</sub> | (132,100) |
| 154317<sub>(3,5,6,7,8,20,21)</sub> | (312,110) |
| 154425<sub>(3,5,6,7,10,16,18)</sub> | (132,100) |
| 154428<sub>(3,5,6,7,10,16,21)</sub> | (132,100) |
| 154435<sub>(3,5,6,7,10,18,21)</sub> | (132,100) |
| 154467<sub>(3,5,6,7,11,15,20)</sub> | (312,110) |
| 154468<sub>(3,5,6,7,11,15,21)</sub> | (312,110) |
| 154483<sub>(3,5,6,7,11,20,21)</sub> | (312,110) |
| 154583<sub>(3,5,6,7,15,20,21)</sub> | (312,110) |
| 154590<sub>(3,5,6,7,16,18,21)</sub> | (132,100) |
| 154711<sub>(3,5,6,8,10,16,18)</sub> | (132,100) |
| 154714<sub>(3,5,6,8,10,16,21)</sub> | (132,100) |
| 154721<sub>(3,5,6,8,10,18,21)</sub> | (132,100) |
| 154753<sub>(3,5,6,8,11,15,20)</sub> | (312,110) |
| 154754<sub>(3,5,6,8,11,15,21)</sub> | (312,110) |
| 154769<sub>(3,5,6,8,11,20,21)</sub> | (312,110) |
| 154869<sub>(3,5,6,8,15,20,21)</sub> | (312,110) |
| 154876<sub>(3,5,6,8,16,18,21)</sub> | (132,100) |
| 155226<sub>(3,5,6,10,14,16,18)</sub> | (123,110) |
| 155228<sub>(3,5,6,10,14,16,20)</sub> | (123,110) |
| 155235<sub>(3,5,6,10,14,18,20)</sub> | (123,110) |
| 155260<sub>(3,5,6,10,16,18,20)</sub> | (123,110) |
| 155261<sub>(3,5,6,10,16,18,21)</sub> | (132,100) |
| 155374<sub>(3,5,6,11,15,20,21)</sub> | (312,110) |
| 155555<sub>(3,5,6,14,16,18,20)</sub> | (123,110) |
| 155712<sub>(3,5,7,8,10,16,18)</sub> | (132,100) |
| 155715<sub>(3,5,7,8,10,16,21)</sub> | (132,100) |
| 155722<sub>(3,5,7,8,10,18,21)</sub> | (132,100) |
| 155754<sub>(3,5,7,8,11,15,20)</sub> | (312,110) |
| 155755<sub>(3,5,7,8,11,15,21)</sub> | (312,110) |
| 155770<sub>(3,5,7,8,11,20,21)</sub> | (312,110) |
| 155870<sub>(3,5,7,8,15,20,21)</sub> | (312,110) |
| 155877<sub>(3,5,7,8,16,18,21)</sub> | (132,100) |
| 156135<sub>(3,5,7,10,11,15,16)</sub> | (123,210) |
| 156137<sub>(3,5,7,10,11,15,18)</sub> | (123,210) |
| 156139<sub>(3,5,7,10,11,15,20)</sub> | (123,210) |
| 156142<sub>(3,5,7,10,11,16,18)</sub> | (123,210) |
| 156144<sub>(3,5,7,10,11,16,20)</sub> | (123,210) |
| 156151<sub>(3,5,7,10,11,18,20)</sub> | (123,210) |
| 156242<sub>(3,5,7,10,15,16,18)</sub> | (123,210) |
| 156244<sub>(3,5,7,10,15,16,20)</sub> | (123,210) |
| 156251<sub>(3,5,7,10,15,18,20)</sub> | (123,210) |
| 156261<sub>(3,5,7,10,16,18,20)</sub> | (123,210) |
| 156262<sub>(3,5,7,10,16,18,21)</sub> | (132,100) |
| 156362<sub>(3,5,7,11,15,16,18)</sub> | (123,210) |
| 156364<sub>(3,5,7,11,15,16,20)</sub> | (123,210) |
| 156371<sub>(3,5,7,11,15,18,20)</sub> | (123,210) |
| 156375<sub>(3,5,7,11,15,20,21)</sub> | (312,110) |
| 156381<sub>(3,5,7,11,16,18,20)</sub> | (123,210) |
| 156576<sub>(3,5,7,15,16,18,20)</sub> | (123,210) |
| 156977<sub>(3,5,8,10,16,18,21)</sub> | (132,100) |
| 157090<sub>(3,5,8,11,15,20,21)</sub> | (312,110) |
| 157324<sub>(3,5,9,10,11,12,16)</sub> | (132,200) |
| 157326<sub>(3,5,9,10,11,12,18)</sub> | (132,200) |
| 157329<sub>(3,5,9,10,11,12,21)</sub> | (132,200) |
| 157352<sub>(3,5,9,10,11,16,18)</sub> | (132,200) |
| 157355<sub>(3,5,9,10,11,16,21)</sub> | (132,200) |
| 157362<sub>(3,5,9,10,11,18,21)</sub> | (132,200) |
| 157388<sub>(3,5,9,10,12,16,18)</sub> | (132,200) |
| 157391<sub>(3,5,9,10,12,16,21)</sub> | (132,200) |
| 157398<sub>(3,5,9,10,12,18,21)</sub> | (132,200) |
| 157416<sub>(3,5,9,10,13,16,18)</sub> | (123,010) |
| 157418<sub>(3,5,9,10,13,16,20)</sub> | (123,010) |
| 157425<sub>(3,5,9,10,13,18,20)</sub> | (123,010) |
| 157471<sub>(3,5,9,10,16,18,20)</sub> | (123,010) |
| 157472<sub>(3,5,9,10,16,18,21)</sub> | (132,200) |
| 157508<sub>(3,5,9,11,12,16,18)</sub> | (132,200) |
| 157511<sub>(3,5,9,11,12,16,21)</sub> | (132,200) |
| 157518<sub>(3,5,9,11,12,18,21)</sub> | (132,200) |
| 157592<sub>(3,5,9,11,16,18,21)</sub> | (132,200) |
| 157676<sub>(3,5,9,12,16,18,21)</sub> | (132,200) |
| 157731<sub>(3,5,9,13,16,18,20)</sub> | (123,010) |
| 157838<sub>(3,5,10,11,12,16,18)</sub> | (132,200) |
| 157841<sub>(3,5,10,11,12,16,21)</sub> | (132,200) |
| 157848<sub>(3,5,10,11,12,18,21)</sub> | (132,200) |
| 157902<sub>(3,5,10,11,15,16,18)</sub> | (123,210) |
| 157904<sub>(3,5,10,11,15,16,20)</sub> | (123,210) |
| 157911<sub>(3,5,10,11,15,18,20)</sub> | (123,210) |
| 157921<sub>(3,5,10,11,16,18,20)</sub> | (123,210) |
| 157922<sub>(3,5,10,11,16,18,21)</sub> | (132,200) |
| 158006<sub>(3,5,10,12,16,18,21)</sub> | (132,200) |
| 158061<sub>(3,5,10,13,16,18,20)</sub> | (123,010) |
| 158096<sub>(3,5,10,14,16,18,20)</sub> | (123,110) |
| 158116<sub>(3,5,10,15,16,18,20)</sub> | (123,210) |
| 158216<sub>(3,5,11,12,16,18,21)</sub> | (132,200) |
| 158326<sub>(3,5,11,15,16,18,20)</sub> | (123,210) |
| 158715<sub>(3,6,7,8,10,16,18)</sub> | (132,100) |
| 158718<sub>(3,6,7,8,10,16,21)</sub> | (132,100) |
| 158725<sub>(3,6,7,8,10,18,21)</sub> | (132,100) |
| 158757<sub>(3,6,7,8,11,15,20)</sub> | (312,110) |
| 158758<sub>(3,6,7,8,11,15,21)</sub> | (312,110) |
| 158773<sub>(3,6,7,8,11,20,21)</sub> | (312,110) |
| 158873<sub>(3,6,7,8,15,20,21)</sub> | (312,110) |
| 158880<sub>(3,6,7,8,16,18,21)</sub> | (132,100) |
| 159265<sub>(3,6,7,10,16,18,21)</sub> | (132,100) |
| 159366<sub>(3,6,7,11,15,16,19)</sub> | (123,220) |
| 159367<sub>(3,6,7,11,15,16,20)</sub> | (123,220) |
| 159376<sub>(3,6,7,11,15,19,20)</sub> | (123,220) |
| 159378<sub>(3,6,7,11,15,20,21)</sub> | (312,110) |
| 159386<sub>(3,6,7,11,16,19,20)</sub> | (123,220) |
| 159581<sub>(3,6,7,15,16,19,20)</sub> | (123,220) |
| 159980<sub>(3,6,8,10,16,18,21)</sub> | (132,100) |
| 160093<sub>(3,6,8,11,15,20,21)</sub> | (312,110) |
| 161099<sub>(3,6,10,14,16,18,20)</sub> | (123,110) |
| 161331<sub>(3,6,11,15,16,19,20)</sub> | (123,220) |
| 161982<sub>(3,7,8,10,16,18,21)</sub> | (132,100) |
| 162095<sub>(3,7,8,11,15,20,21)</sub> | (312,110) |
| 162328<sub>(3,7,9,10,11,12,15)</sub> | (312,100) |
| 162333<sub>(3,7,9,10,11,12,20)</sub> | (312,100) |
| 162334<sub>(3,7,9,10,11,12,21)</sub> | (312,100) |
| 162354<sub>(3,7,9,10,11,15,20)</sub> | (312,100) |
| 162355<sub>(3,7,9,10,11,15,21)</sub> | (312,100) |
| 162370<sub>(3,7,9,10,11,20,21)</sub> | (312,100) |
| 162390<sub>(3,7,9,10,12,15,20)</sub> | (312,100) |
| 162391<sub>(3,7,9,10,12,15,21)</sub> | (312,100) |
| 162406<sub>(3,7,9,10,12,20,21)</sub> | (312,100) |
| 162470<sub>(3,7,9,10,15,20,21)</sub> | (312,100) |
| 162510<sub>(3,7,9,11,12,15,20)</sub> | (312,100) |
| 162511<sub>(3,7,9,11,12,15,21)</sub> | (312,100) |
| 162526<sub>(3,7,9,11,12,20,21)</sub> | (312,100) |
| 162576<sub>(3,7,9,11,15,16,17)</sub> | (123,200) |
| 162579<sub>(3,7,9,11,15,16,20)</sub> | (123,200) |
| 162583<sub>(3,7,9,11,15,17,20)</sub> | (123,200) |
| 162590<sub>(3,7,9,11,15,20,21)</sub> | (312,100) |
| 162593<sub>(3,7,9,11,16,17,20)</sub> | (123,200) |
| 162674<sub>(3,7,9,12,15,20,21)</sub> | (312,100) |
| 162788<sub>(3,7,9,15,16,17,20)</sub> | (123,200) |
| 162840<sub>(3,7,10,11,12,15,20)</sub> | (312,100) |
| 162841<sub>(3,7,10,11,12,15,21)</sub> | (312,100) |
| 162856<sub>(3,7,10,11,12,20,21)</sub> | (312,100) |
| 162907<sub>(3,7,10,11,15,16,18)</sub> | (123,210) |
| 162909<sub>(3,7,10,11,15,16,20)</sub> | (123,210) |
| 162916<sub>(3,7,10,11,15,18,20)</sub> | (123,210) |
| 162920<sub>(3,7,10,11,15,20,21)</sub> | (312,100) |
| 162926<sub>(3,7,10,11,16,18,20)</sub> | (123,210) |
| 163004<sub>(3,7,10,12,15,20,21)</sub> | (312,100) |
| 163121<sub>(3,7,10,15,16,18,20)</sub> | (123,210) |
| 163214<sub>(3,7,11,12,15,20,21)</sub> | (312,100) |
| 163328<sub>(3,7,11,15,16,17,20)</sub> | (123,200) |
| 163331<sub>(3,7,11,15,16,18,20)</sub> | (123,210) |
| 163333<sub>(3,7,11,15,16,19,20)</sub> | (123,220) |
| 164919<sub>(3,9,10,11,12,15,20)</sub> | (312,100) |
| 164920<sub>(3,9,10,11,12,15,21)</sub> | (312,100) |
| 164922<sub>(3,9,10,11,12,16,18)</sub> | (132,200) |
| 164925<sub>(3,9,10,11,12,16,21)</sub> | (132,200) |
| 164932<sub>(3,9,10,11,12,18,21)</sub> | (132,200) |
| 164935<sub>(3,9,10,11,12,20,21)</sub> | (312,100) |
| 164999<sub>(3,9,10,11,15,20,21)</sub> | (312,100) |
| 165006<sub>(3,9,10,11,16,18,21)</sub> | (132,200) |
| 165083<sub>(3,9,10,12,15,20,21)</sub> | (312,100) |
| 165090<sub>(3,9,10,12,16,18,21)</sub> | (132,200) |
| 165145<sub>(3,9,10,13,16,18,20)</sub> | (123,010) |
| 165293<sub>(3,9,11,12,15,20,21)</sub> | (312,100) |
| 165300<sub>(3,9,11,12,16,18,21)</sub> | (132,200) |
| 165407<sub>(3,9,11,15,16,17,20)</sub> | (123,200) |
| 165755<sub>(3,10,11,12,15,20,21)</sub> | (312,100) |
| 165762<sub>(3,10,11,12,16,18,21)</sub> | (132,200) |
| 165872<sub>(3,10,11,15,16,18,20)</sub> | (123,210) |
| 179028<sub>(5,6,7,8,9,13,20)</sub> | (312,220) |
| 179029<sub>(5,6,7,8,9,13,21)</sub> | (312,220) |
| 179043<sub>(5,6,7,8,9,16,17)</sub> | (132,020) |
| 179047<sub>(5,6,7,8,9,16,21)</sub> | (132,020) |
| 179051<sub>(5,6,7,8,9,17,21)</sub> | (132,020) |
| 179057<sub>(5,6,7,8,9,20,21)</sub> | (312,220) |
| 179090<sub>(5,6,7,8,10,14,20)</sub> | (312,000) |
| 179091<sub>(5,6,7,8,10,14,21)</sub> | (312,000) |
| 179099<sub>(5,6,7,8,10,16,18)</sub> | (132,100) |
| 179102<sub>(5,6,7,8,10,16,21)</sub> | (132,100) |
| 179109<sub>(5,6,7,8,10,18,21)</sub> | (132,100) |
| 179112<sub>(5,6,7,8,10,20,21)</sub> | (312,000) |
| 179141<sub>(5,6,7,8,11,15,20)</sub> | (312,110) |
| 179142<sub>(5,6,7,8,11,15,21)</sub> | (312,110) |
| 179145<sub>(5,6,7,8,11,16,19)</sub> | (132,210) |
| 179147<sub>(5,6,7,8,11,16,21)</sub> | (132,210) |
| 179156<sub>(5,6,7,8,11,19,21)</sub> | (132,210) |
| 179157<sub>(5,6,7,8,11,20,21)</sub> | (312,110) |
| 179221<sub>(5,6,7,8,13,20,21)</sub> | (312,220) |
| 179242<sub>(5,6,7,8,14,20,21)</sub> | (312,000) |
| 179257<sub>(5,6,7,8,15,20,21)</sub> | (312,110) |
| 179261<sub>(5,6,7,8,16,17,21)</sub> | (132,020) |
| 179264<sub>(5,6,7,8,16,18,21)</sub> | (132,100) |
| 179266<sub>(5,6,7,8,16,19,21)</sub> | (132,210) |
| 179441<sub>(5,6,7,9,13,20,21)</sub> | (312,220) |
| 179481<sub>(5,6,7,9,16,17,21)</sub> | (132,020) |
| 179627<sub>(5,6,7,10,14,20,21)</sub> | (312,000) |
| 179649<sub>(5,6,7,10,16,18,21)</sub> | (132,100) |
| 179762<sub>(5,6,7,11,15,20,21)</sub> | (312,110) |
| 179771<sub>(5,6,7,11,16,19,21)</sub> | (132,210) |
| 180156<sub>(5,6,8,9,13,20,21)</sub> | (312,220) |
| 180196<sub>(5,6,8,9,16,17,21)</sub> | (132,020) |
| 180342<sub>(5,6,8,10,14,20,21)</sub> | (312,000) |
| 180364<sub>(5,6,8,10,16,18,21)</sub> | (132,100) |
| 180477<sub>(5,6,8,11,15,20,21)</sub> | (312,110) |
| 180486<sub>(5,6,8,11,16,19,21)</sub> | (132,210) |
| 180924<sub>(5,6,9,11,13,16,19)</sub> | (123,020) |
| 180925<sub>(5,6,9,11,13,16,20)</sub> | (123,020) |
| 180934<sub>(5,6,9,11,13,19,20)</sub> | (123,020) |
| 180980<sub>(5,6,9,11,16,19,20)</sub> | (123,020) |
| 181120<sub>(5,6,9,13,16,19,20)</sub> | (123,020) |
| 181483<sub>(5,6,10,14,16,18,20)</sub> | (123,110) |
| 181660<sub>(5,6,11,13,16,19,20)</sub> | (123,020) |
| 182158<sub>(5,7,8,9,13,20,21)</sub> | (312,220) |
| 182198<sub>(5,7,8,9,16,17,21)</sub> | (132,020) |
| 182344<sub>(5,7,8,10,14,20,21)</sub> | (312,000) |
| 182366<sub>(5,7,8,10,16,18,21)</sub> | (132,100) |
| 182479<sub>(5,7,8,11,15,20,21)</sub> | (312,110) |
| 182488<sub>(5,7,8,11,16,19,21)</sub> | (132,210) |
| 183117<sub>(5,7,9,13,16,17,20)</sub> | (123,000) |
| 183291<sub>(5,7,10,11,15,16,18)</sub> | (123,210) |
| 183293<sub>(5,7,10,11,15,16,20)</sub> | (123,210) |
| 183300<sub>(5,7,10,11,15,18,20)</sub> | (123,210) |
| 183310<sub>(5,7,10,11,16,18,20)</sub> | (123,210) |
| 183505<sub>(5,7,10,15,16,18,20)</sub> | (123,210) |
| 183715<sub>(5,7,11,15,16,18,20)</sub> | (123,210) |
| 185290<sub>(5,9,10,11,12,13,20)</sub> | (312,210) |
| 185291<sub>(5,9,10,11,12,13,21)</sub> | (312,210) |
| 185306<sub>(5,9,10,11,12,16,18)</sub> | (132,200) |
| 185309<sub>(5,9,10,11,12,16,21)</sub> | (132,200) |
| 185316<sub>(5,9,10,11,12,18,21)</sub> | (132,200) |
| 185319<sub>(5,9,10,11,12,20,21)</sub> | (312,210) |
| 185347<sub>(5,9,10,11,13,20,21)</sub> | (312,210) |
| 185390<sub>(5,9,10,11,16,18,21)</sub> | (132,200) |
| 185431<sub>(5,9,10,12,13,20,21)</sub> | (312,210) |
| 185474<sub>(5,9,10,12,16,18,21)</sub> | (132,200) |
| 185529<sub>(5,9,10,13,16,18,20)</sub> | (123,010) |
| 185641<sub>(5,9,11,12,13,20,21)</sub> | (312,210) |
| 185684<sub>(5,9,11,12,16,18,21)</sub> | (132,200) |
| 185741<sub>(5,9,11,13,16,19,20)</sub> | (123,020) |
| 186103<sub>(5,10,11,12,13,20,21)</sub> | (312,210) |
| 186146<sub>(5,10,11,12,16,18,21)</sub> | (132,200) |
| 186256<sub>(5,10,11,15,16,18,20)</sub> | (123,210) |
| 187163<sub>(6,7,8,9,13,20,21)</sub> | (312,220) |
| 187203<sub>(6,7,8,9,16,17,21)</sub> | (132,020) |
| 187349<sub>(6,7,8,10,14,20,21)</sub> | (312,000) |
| 187371<sub>(6,7,8,10,16,18,21)</sub> | (132,100) |
| 187484<sub>(6,7,8,11,15,20,21)</sub> | (312,110) |
| 187493<sub>(6,7,8,11,16,19,21)</sub> | (132,210) |
| 187830<sub>(6,7,9,10,14,16,17)</sub> | (123,100) |
| 187833<sub>(6,7,9,10,14,16,20)</sub> | (123,100) |
| 187837<sub>(6,7,9,10,14,17,20)</sub> | (123,100) |
| 187862<sub>(6,7,9,10,16,17,20)</sub> | (123,100) |
| 188157<sub>(6,7,9,14,16,17,20)</sub> | (123,100) |
| 188487<sub>(6,7,10,14,16,17,20)</sub> | (123,100) |
| 188722<sub>(6,7,11,15,16,19,20)</sub> | (123,220) |
| 190302<sub>(6,9,10,11,12,14,20)</sub> | (312,020) |
| 190303<sub>(6,9,10,11,12,14,21)</sub> | (312,020) |
| 190312<sub>(6,9,10,11,12,16,19)</sub> | (132,010) |
| 190314<sub>(6,9,10,11,12,16,21)</sub> | (132,010) |
| 190323<sub>(6,9,10,11,12,19,21)</sub> | (132,010) |
| 190324<sub>(6,9,10,11,12,20,21)</sub> | (312,020) |
| 190373<sub>(6,9,10,11,14,20,21)</sub> | (312,020) |
| 190397<sub>(6,9,10,11,16,19,21)</sub> | (132,010) |
| 190457<sub>(6,9,10,12,14,20,21)</sub> | (312,020) |
| 190481<sub>(6,9,10,12,16,19,21)</sub> | (132,010) |
| 190566<sub>(6,9,10,14,16,17,20)</sub> | (123,100) |
| 190667<sub>(6,9,11,12,14,20,21)</sub> | (312,020) |
| 190691<sub>(6,9,11,12,16,19,21)</sub> | (132,010) |
| 190746<sub>(6,9,11,13,16,19,20)</sub> | (123,020) |
| 191129<sub>(6,10,11,12,14,20,21)</sub> | (312,020) |
| 191153<sub>(6,10,11,12,16,19,21)</sub> | (132,010) |
| 191243<sub>(6,10,11,14,16,19,20)</sub> | (123,120) |
| 193311<sub>(7,9,10,11,12,15,20)</sub> | (312,100) |
| 193312<sub>(7,9,10,11,12,15,21)</sub> | (312,100) |
| 193313<sub>(7,9,10,11,12,16,17)</sub> | (132,120) |
| 193317<sub>(7,9,10,11,12,16,21)</sub> | (132,120) |
| 193321<sub>(7,9,10,11,12,17,21)</sub> | (132,120) |
| 193327<sub>(7,9,10,11,12,20,21)</sub> | (312,100) |
| 193391<sub>(7,9,10,11,15,20,21)</sub> | (312,100) |
| 193395<sub>(7,9,10,11,16,17,21)</sub> | (132,120) |
| 193475<sub>(7,9,10,12,15,20,21)</sub> | (312,100) |
| 193479<sub>(7,9,10,12,16,17,21)</sub> | (132,120) |
| 193569<sub>(7,9,10,14,16,17,20)</sub> | (123,100) |
| 193685<sub>(7,9,11,12,15,20,21)</sub> | (312,100) |
| 193689<sub>(7,9,11,12,16,17,21)</sub> | (132,120) |
| 193799<sub>(7,9,11,15,16,17,20)</sub> | (123,200) |
| 194147<sub>(7,10,11,12,15,20,21)</sub> | (312,100) |
| 194151<sub>(7,10,11,12,16,17,21)</sub> | (132,120) |
| 194264<sub>(7,10,11,15,16,18,20)</sub> | (123,210) |
| 196751<sub>(9,10,11,12,13,20,21)</sub> | (312,210) |
| 196772<sub>(9,10,11,12,14,20,21)</sub> | (312,020) |
| 196787<sub>(9,10,11,12,15,20,21)</sub> | (312,100) |
| 196791<sub>(9,10,11,12,16,17,21)</sub> | (132,120) |
| 196794<sub>(9,10,11,12,16,18,21)</sub> | (132,200) |
| 196796<sub>(9,10,11,12,16,19,21)</sub> | (132,010) |
| 198750<sub>(1,2,3,4,5,9,13,20)</sub> | (312,200) |
| 198751<sub>(1,2,3,4,5,9,13,21)</sub> | (312,200) |
| 198779<sub>(1,2,3,4,5,9,20,21)</sub> | (312,200) |
| 198821<sub>(1,2,3,4,5,10,16,18)</sub> | (132,000) |
| 198824<sub>(1,2,3,4,5,10,16,21)</sub> | (132,000) |
| 198831<sub>(1,2,3,4,5,10,18,21)</sub> | (132,000) |
| 198943<sub>(1,2,3,4,5,13,20,21)</sub> | (312,200) |
| 198986<sub>(1,2,3,4,5,16,18,21)</sub> | (132,000) |
| 199267<sub>(1,2,3,4,6,10,14,20)</sub> | (312,010) |
| 199268<sub>(1,2,3,4,6,10,14,21)</sub> | (312,010) |
| 199289<sub>(1,2,3,4,6,10,20,21)</sub> | (312,010) |
| 199322<sub>(1,2,3,4,6,11,16,19)</sub> | (132,110) |
| 199324<sub>(1,2,3,4,6,11,16,21)</sub> | (132,110) |
| 199333<sub>(1,2,3,4,6,11,19,21)</sub> | (132,110) |
| 199419<sub>(1,2,3,4,6,14,20,21)</sub> | (312,010) |
| 199443<sub>(1,2,3,4,6,16,19,21)</sub> | (132,110) |
| 199584<sub>(1,2,3,4,7,9,16,17)</sub> | (132,220) |
| 199588<sub>(1,2,3,4,7,9,16,21)</sub> | (132,220) |
| 199592<sub>(1,2,3,4,7,9,17,21)</sub> | (132,220) |
| 199682<sub>(1,2,3,4,7,11,15,20)</sub> | (312,120) |
| 199683<sub>(1,2,3,4,7,11,15,21)</sub> | (312,120) |
| 199698<sub>(1,2,3,4,7,11,20,21)</sub> | (312,120) |
| 199798<sub>(1,2,3,4,7,15,20,21)</sub> | (312,120) |
| 199802<sub>(1,2,3,4,7,16,17,21)</sub> | (132,220) |
| 200268<sub>(1,2,3,4,9,13,20,21)</sub> | (312,200) |
| 200308<sub>(1,2,3,4,9,16,17,21)</sub> | (132,220) |
| 200454<sub>(1,2,3,4,10,14,20,21)</sub> | (312,010) |
| 200476<sub>(1,2,3,4,10,16,18,21)</sub> | (132,000) |
| 200589<sub>(1,2,3,4,11,15,20,21)</sub> | (312,120) |
| 200598<sub>(1,2,3,4,11,16,19,21)</sub> | (132,110) |
| 202088<sub>(1,2,3,5,9,13,20,21)</sub> | (312,200) |
| 202296<sub>(1,2,3,5,10,16,18,21)</sub> | (132,000) |
| 203639<sub>(1,2,3,6,10,14,20,21)</sub> | (312,010) |
| 203783<sub>(1,2,3,6,11,16,19,21)</sub> | (132,110) |
| 204494<sub>(1,2,3,7,9,16,17,21)</sub> | (132,220) |
| 204775<sub>(1,2,3,7,11,15,20,21)</sub> | (312,120) |
| 208276<sub>(1,2,4,5,9,13,20,21)</sub> | (312,200) |
| 208484<sub>(1,2,4,5,10,16,18,21)</sub> | (132,000) |
| 209827<sub>(1,2,4,6,10,14,20,21)</sub> | (312,010) |
| 209971<sub>(1,2,4,6,11,16,19,21)</sub> | (132,110) |
| 210682<sub>(1,2,4,7,9,16,17,21)</sub> | (132,220) |
| 210963<sub>(1,2,4,7,11,15,20,21)</sub> | (312,120) |
| 214996<sub>(1,2,5,7,9,13,16,17)</sub> | (123,000) |
| 214999<sub>(1,2,5,7,9,13,16,20)</sub> | (123,000) |
| 215003<sub>(1,2,5,7,9,13,17,20)</sub> | (123,000) |
| 215049<sub>(1,2,5,7,9,16,17,20)</sub> | (123,000) |
| 215474<sub>(1,2,5,7,13,16,17,20)</sub> | (123,000) |
| 216684<sub>(1,2,5,9,13,16,17,20)</sub> | (123,000) |
| 219847<sub>(1,2,6,10,11,14,16,19)</sub> | (123,120) |
| 219848<sub>(1,2,6,10,11,14,16,20)</sub> | (123,120) |
| 219857<sub>(1,2,6,10,11,14,19,20)</sub> | (123,120) |
| 219882<sub>(1,2,6,10,11,16,19,20)</sub> | (123,120) |
| 220057<sub>(1,2,6,10,14,16,19,20)</sub> | (123,120) |
| 220267<sub>(1,2,6,11,14,16,19,20)</sub> | (123,120) |
| 221689<sub>(1,2,7,9,13,16,17,20)</sub> | (123,000) |
| 224810<sub>(1,2,10,11,14,16,19,20)</sub> | (123,120) |
| 226840<sub>(1,3,4,5,9,13,20,21)</sub> | (312,200) |
| 227048<sub>(1,3,4,5,10,16,18,21)</sub> | (132,000) |
| 228391<sub>(1,3,4,6,10,14,20,21)</sub> | (312,010) |
| 228535<sub>(1,3,4,6,11,16,19,21)</sub> | (132,110) |
| 229246<sub>(1,3,4,7,9,16,17,21)</sub> | (132,220) |
| 229527<sub>(1,3,4,7,11,15,20,21)</sub> | (312,120) |
| 234936<sub>(1,3,5,9,10,13,16,18)</sub> | (123,010) |
| 234938<sub>(1,3,5,9,10,13,16,20)</sub> | (123,010) |
| 234945<sub>(1,3,5,9,10,13,18,20)</sub> | (123,010) |
| 234991<sub>(1,3,5,9,10,16,18,20)</sub> | (123,010) |
| 235251<sub>(1,3,5,9,13,16,18,20)</sub> | (123,010) |
| 235581<sub>(1,3,5,10,13,16,18,20)</sub> | (123,010) |
| 236886<sub>(1,3,6,7,11,15,16,19)</sub> | (123,220) |
| 236887<sub>(1,3,6,7,11,15,16,20)</sub> | (123,220) |
| 236896<sub>(1,3,6,7,11,15,19,20)</sub> | (123,220) |
| 236906<sub>(1,3,6,7,11,16,19,20)</sub> | (123,220) |
| 237101<sub>(1,3,6,7,15,16,19,20)</sub> | (123,220) |
| 238851<sub>(1,3,6,11,15,16,19,20)</sub> | (123,220) |
| 240853<sub>(1,3,7,11,15,16,19,20)</sub> | (123,220) |
| 242665<sub>(1,3,9,10,13,16,18,20)</sub> | (123,010) |
| 256548<sub>(1,5,6,7,8,9,13,20)</sub> | (312,220) |
| 256549<sub>(1,5,6,7,8,9,13,21)</sub> | (312,220) |
| 256577<sub>(1,5,6,7,8,9,20,21)</sub> | (312,220) |
| 256665<sub>(1,5,6,7,8,11,16,19)</sub> | (132,210) |
| 256667<sub>(1,5,6,7,8,11,16,21)</sub> | (132,210) |
| 256676<sub>(1,5,6,7,8,11,19,21)</sub> | (132,210) |
| 256741<sub>(1,5,6,7,8,13,20,21)</sub> | (312,220) |
| 256786<sub>(1,5,6,7,8,16,19,21)</sub> | (132,210) |
| 256961<sub>(1,5,6,7,9,13,20,21)</sub> | (312,220) |
| 257291<sub>(1,5,6,7,11,16,19,21)</sub> | (132,210) |
| 257676<sub>(1,5,6,8,9,13,20,21)</sub> | (312,220) |
| 258006<sub>(1,5,6,8,11,16,19,21)</sub> | (132,210) |
| 258444<sub>(1,5,6,9,11,13,16,19)</sub> | (123,020) |
| 258445<sub>(1,5,6,9,11,13,16,20)</sub> | (123,020) |
| 258454<sub>(1,5,6,9,11,13,19,20)</sub> | (123,020) |
| 258500<sub>(1,5,6,9,11,16,19,20)</sub> | (123,020) |
| 258640<sub>(1,5,6,9,13,16,19,20)</sub> | (123,020) |
| 259180<sub>(1,5,6,11,13,16,19,20)</sub> | (123,020) |
| 259678<sub>(1,5,7,8,9,13,20,21)</sub> | (312,220) |
| 260008<sub>(1,5,7,8,11,16,19,21)</sub> | (132,210) |
| 260637<sub>(1,5,7,9,13,16,17,20)</sub> | (123,000) |
| 262810<sub>(1,5,9,10,11,12,13,20)</sub> | (312,210) |
| 262811<sub>(1,5,9,10,11,12,13,21)</sub> | (312,210) |
| 262839<sub>(1,5,9,10,11,12,20,21)</sub> | (312,210) |
| 262867<sub>(1,5,9,10,11,13,20,21)</sub> | (312,210) |
| 262951<sub>(1,5,9,10,12,13,20,21)</sub> | (312,210) |
| 263049<sub>(1,5,9,10,13,16,18,20)</sub> | (123,010) |
| 263161<sub>(1,5,9,11,12,13,20,21)</sub> | (312,210) |
| 263261<sub>(1,5,9,11,13,16,19,20)</sub> | (123,020) |
| 263623<sub>(1,5,10,11,12,13,20,21)</sub> | (312,210) |
| 264683<sub>(1,6,7,8,9,13,20,21)</sub> | (312,220) |
| 265013<sub>(1,6,7,8,11,16,19,21)</sub> | (132,210) |
| 266242<sub>(1,6,7,11,15,16,19,20)</sub> | (123,220) |
| 267832<sub>(1,6,9,10,11,12,16,19)</sub> | (132,010) |
| 267834<sub>(1,6,9,10,11,12,16,21)</sub> | (132,010) |
| 267843<sub>(1,6,9,10,11,12,19,21)</sub> | (132,010) |
| 267917<sub>(1,6,9,10,11,16,19,21)</sub> | (132,010) |
| 268001<sub>(1,6,9,10,12,16,19,21)</sub> | (132,010) |
| 268211<sub>(1,6,9,11,12,16,19,21)</sub> | (132,010) |
| 268266<sub>(1,6,9,11,13,16,19,20)</sub> | (123,020) |
| 268673<sub>(1,6,10,11,12,16,19,21)</sub> | (132,010) |
| 268763<sub>(1,6,10,11,14,16,19,20)</sub> | (123,120) |
| 274271<sub>(1,9,10,11,12,13,20,21)</sub> | (312,210) |
| 274316<sub>(1,9,10,11,12,16,19,21)</sub> | (132,010) |
| 277228<sub>(2,3,4,5,9,13,20,21)</sub> | (312,200) |
| 277436<sub>(2,3,4,5,10,16,18,21)</sub> | (132,000) |
| 278779<sub>(2,3,4,6,10,14,20,21)</sub> | (312,010) |
| 278923<sub>(2,3,4,6,11,16,19,21)</sub> | (132,110) |
| 279634<sub>(2,3,4,7,9,16,17,21)</sub> | (132,220) |
| 279915<sub>(2,3,4,7,11,15,20,21)</sub> | (312,120) |
| 283134<sub>(2,3,5,6,10,14,16,18)</sub> | (123,110) |
| 283136<sub>(2,3,5,6,10,14,16,20)</sub> | (123,110) |
| 283143<sub>(2,3,5,6,10,14,18,20)</sub> | (123,110) |
| 283168<sub>(2,3,5,6,10,16,18,20)</sub> | (123,110) |
| 283463<sub>(2,3,5,6,14,16,18,20)</sub> | (123,110) |
| 286004<sub>(2,3,5,10,14,16,18,20)</sub> | (123,110) |
| 289007<sub>(2,3,6,10,14,16,18,20)</sub> | (123,110) |
| 290484<sub>(2,3,7,9,11,15,16,17)</sub> | (123,200) |
| 290487<sub>(2,3,7,9,11,15,16,20)</sub> | (123,200) |
| 290491<sub>(2,3,7,9,11,15,17,20)</sub> | (123,200) |
| 290501<sub>(2,3,7,9,11,16,17,20)</sub> | (123,200) |
| 290696<sub>(2,3,7,9,15,16,17,20)</sub> | (123,200) |
| 291236<sub>(2,3,7,11,15,16,17,20)</sub> | (123,200) |
| 293315<sub>(2,3,9,11,15,16,17,20)</sub> | (123,200) |
| 306951<sub>(2,5,6,7,8,9,16,17)</sub> | (132,020) |
| 306955<sub>(2,5,6,7,8,9,16,21)</sub> | (132,020) |
| 306959<sub>(2,5,6,7,8,9,17,21)</sub> | (132,020) |
| 306998<sub>(2,5,6,7,8,10,14,20)</sub> | (312,000) |
| 306999<sub>(2,5,6,7,8,10,14,21)</sub> | (312,000) |
| 307020<sub>(2,5,6,7,8,10,20,21)</sub> | (312,000) |
| 307150<sub>(2,5,6,7,8,14,20,21)</sub> | (312,000) |
| 307169<sub>(2,5,6,7,8,16,17,21)</sub> | (132,020) |
| 307389<sub>(2,5,6,7,9,16,17,21)</sub> | (132,020) |
| 307535<sub>(2,5,6,7,10,14,20,21)</sub> | (312,000) |
| 308104<sub>(2,5,6,8,9,16,17,21)</sub> | (132,020) |
| 308250<sub>(2,5,6,8,10,14,20,21)</sub> | (312,000) |
| 309391<sub>(2,5,6,10,14,16,18,20)</sub> | (123,110) |
| 310106<sub>(2,5,7,8,9,16,17,21)</sub> | (132,020) |
| 310252<sub>(2,5,7,8,10,14,20,21)</sub> | (312,000) |
| 311025<sub>(2,5,7,9,13,16,17,20)</sub> | (123,000) |
| 315111<sub>(2,6,7,8,9,16,17,21)</sub> | (132,020) |
| 315257<sub>(2,6,7,8,10,14,20,21)</sub> | (312,000) |
| 315738<sub>(2,6,7,9,10,14,16,17)</sub> | (123,100) |
| 315741<sub>(2,6,7,9,10,14,16,20)</sub> | (123,100) |
| 315745<sub>(2,6,7,9,10,14,17,20)</sub> | (123,100) |
| 315770<sub>(2,6,7,9,10,16,17,20)</sub> | (123,100) |
| 316065<sub>(2,6,7,9,14,16,17,20)</sub> | (123,100) |
| 316395<sub>(2,6,7,10,14,16,17,20)</sub> | (123,100) |
| 318210<sub>(2,6,9,10,11,12,14,20)</sub> | (312,020) |
| 318211<sub>(2,6,9,10,11,12,14,21)</sub> | (312,020) |
| 318232<sub>(2,6,9,10,11,12,20,21)</sub> | (312,020) |
| 318281<sub>(2,6,9,10,11,14,20,21)</sub> | (312,020) |
| 318365<sub>(2,6,9,10,12,14,20,21)</sub> | (312,020) |
| 318474<sub>(2,6,9,10,14,16,17,20)</sub> | (123,100) |
| 318575<sub>(2,6,9,11,12,14,20,21)</sub> | (312,020) |
| 319037<sub>(2,6,10,11,12,14,20,21)</sub> | (312,020) |
| 319151<sub>(2,6,10,11,14,16,19,20)</sub> | (123,120) |
| 321221<sub>(2,7,9,10,11,12,16,17)</sub> | (132,120) |
| 321225<sub>(2,7,9,10,11,12,16,21)</sub> | (132,120) |
| 321229<sub>(2,7,9,10,11,12,17,21)</sub> | (132,120) |
| 321303<sub>(2,7,9,10,11,16,17,21)</sub> | (132,120) |
| 321387<sub>(2,7,9,10,12,16,17,21)</sub> | (132,120) |
| 321477<sub>(2,7,9,10,14,16,17,20)</sub> | (123,100) |
| 321597<sub>(2,7,9,11,12,16,17,21)</sub> | (132,120) |
| 321707<sub>(2,7,9,11,15,16,17,20)</sub> | (123,200) |
| 322059<sub>(2,7,10,11,12,16,17,21)</sub> | (132,120) |
| 324680<sub>(2,9,10,11,12,14,20,21)</sub> | (312,020) |
| 324699<sub>(2,9,10,11,12,16,17,21)</sub> | (132,120) |
| 338831<sub>(3,5,6,7,8,10,16,18)</sub> | (132,100) |
| 338834<sub>(3,5,6,7,8,10,16,21)</sub> | (132,100) |
| 338841<sub>(3,5,6,7,8,10,18,21)</sub> | (132,100) |
| 338873<sub>(3,5,6,7,8,11,15,20)</sub> | (312,110) |
| 338874<sub>(3,5,6,7,8,11,15,21)</sub> | (312,110) |
| 338889<sub>(3,5,6,7,8,11,20,21)</sub> | (312,110) |
| 338989<sub>(3,5,6,7,8,15,20,21)</sub> | (312,110) |
| 338996<sub>(3,5,6,7,8,16,18,21)</sub> | (132,100) |
| 339381<sub>(3,5,6,7,10,16,18,21)</sub> | (132,100) |
| 339494<sub>(3,5,6,7,11,15,20,21)</sub> | (312,110) |
| 340096<sub>(3,5,6,8,10,16,18,21)</sub> | (132,100) |
| 340209<sub>(3,5,6,8,11,15,20,21)</sub> | (312,110) |
| 341215<sub>(3,5,6,10,14,16,18,20)</sub> | (123,110) |
| 342098<sub>(3,5,7,8,10,16,18,21)</sub> | (132,100) |
| 342211<sub>(3,5,7,8,11,15,20,21)</sub> | (312,110) |
| 343023<sub>(3,5,7,10,11,15,16,18)</sub> | (123,210) |
| 343025<sub>(3,5,7,10,11,15,16,20)</sub> | (123,210) |
| 343032<sub>(3,5,7,10,11,15,18,20)</sub> | (123,210) |
| 343042<sub>(3,5,7,10,11,16,18,20)</sub> | (123,210) |
| 343237<sub>(3,5,7,10,15,16,18,20)</sub> | (123,210) |
| 343447<sub>(3,5,7,11,15,16,18,20)</sub> | (123,210) |
| 345038<sub>(3,5,9,10,11,12,16,18)</sub> | (132,200) |
| 345041<sub>(3,5,9,10,11,12,16,21)</sub> | (132,200) |
| 345048<sub>(3,5,9,10,11,12,18,21)</sub> | (132,200) |
| 345122<sub>(3,5,9,10,11,16,18,21)</sub> | (132,200) |
| 345206<sub>(3,5,9,10,12,16,18,21)</sub> | (132,200) |
| 345261<sub>(3,5,9,10,13,16,18,20)</sub> | (123,010) |
| 345416<sub>(3,5,9,11,12,16,18,21)</sub> | (132,200) |
| 345878<sub>(3,5,10,11,12,16,18,21)</sub> | (132,200) |
| 345988<sub>(3,5,10,11,15,16,18,20)</sub> | (123,210) |
| 347103<sub>(3,6,7,8,10,16,18,21)</sub> | (132,100) |
| 347216<sub>(3,6,7,8,11,15,20,21)</sub> | (312,110) |
| 348454<sub>(3,6,7,11,15,16,19,20)</sub> | (123,220) |
| 353043<sub>(3,7,9,10,11,12,15,20)</sub> | (312,100) |
| 353044<sub>(3,7,9,10,11,12,15,21)</sub> | (312,100) |
| 353059<sub>(3,7,9,10,11,12,20,21)</sub> | (312,100) |
| 353123<sub>(3,7,9,10,11,15,20,21)</sub> | (312,100) |
| 353207<sub>(3,7,9,10,12,15,20,21)</sub> | (312,100) |
| 353417<sub>(3,7,9,11,12,15,20,21)</sub> | (312,100) |
| 353531<sub>(3,7,9,11,15,16,17,20)</sub> | (123,200) |
| 353879<sub>(3,7,10,11,12,15,20,21)</sub> | (312,100) |
| 353996<sub>(3,7,10,11,15,16,18,20)</sub> | (123,210) |
| 356519<sub>(3,9,10,11,12,15,20,21)</sub> | (312,100) |
| 356526<sub>(3,9,10,11,12,16,18,21)</sub> | (132,200) |
| 377783<sub>(5,6,7,8,9,13,20,21)</sub> | (312,220) |
| 377823<sub>(5,6,7,8,9,16,17,21)</sub> | (132,020) |
| 377969<sub>(5,6,7,8,10,14,20,21)</sub> | (312,000) |
| 377991<sub>(5,6,7,8,10,16,18,21)</sub> | (132,100) |
| 378104<sub>(5,6,7,8,11,15,20,21)</sub> | (312,110) |
| 378113<sub>(5,6,7,8,11,16,19,21)</sub> | (132,210) |
| 381366<sub>(5,6,9,11,13,16,19,20)</sub> | (123,020) |
| 384884<sub>(5,7,10,11,15,16,18,20)</sub> | (123,210) |
| 387371<sub>(5,9,10,11,12,13,20,21)</sub> | (312,210) |
| 387414<sub>(5,9,10,11,12,16,18,21)</sub> | (132,200) |
| 390624<sub>(6,7,9,10,14,16,17,20)</sub> | (123,100) |
| 393827<sub>(6,9,10,11,12,14,20,21)</sub> | (312,020) |
| 393851<sub>(6,9,10,11,12,16,19,21)</sub> | (132,010) |
| 397274<sub>(7,9,10,11,12,15,20,21)</sub> | (312,100) |
| 397278<sub>(7,9,10,11,12,16,17,21)</sub> | (132,120) |
| 403198<sub>(1,2,3,4,5,9,13,20,21)</sub> | (312,200) |
| 403406<sub>(1,2,3,4,5,10,16,18,21)</sub> | (132,000) |
| 404749<sub>(1,2,3,4,6,10,14,20,21)</sub> | (312,010) |
| 404893<sub>(1,2,3,4,6,11,16,19,21)</sub> | (132,110) |
| 405604<sub>(1,2,3,4,7,9,16,17,21)</sub> | (132,220) |
| 405885<sub>(1,2,3,4,7,11,15,20,21)</sub> | (312,120) |
| 436995<sub>(1,2,5,7,9,13,16,17,20)</sub> | (123,000) |
| 445121<sub>(1,2,6,10,11,14,16,19,20)</sub> | (123,120) |
| 471231<sub>(1,3,5,9,10,13,16,18,20)</sub> | (123,010) |
| 474424<sub>(1,3,6,7,11,15,16,19,20)</sub> | (123,220) |
| 503753<sub>(1,5,6,7,8,9,13,20,21)</sub> | (312,220) |
| 504083<sub>(1,5,6,7,8,11,16,19,21)</sub> | (132,210) |
| 507336<sub>(1,5,6,9,11,13,16,19,20)</sub> | (123,020) |
| 513341<sub>(1,5,9,10,11,12,13,20,21)</sub> | (312,210) |
| 519821<sub>(1,6,9,10,11,12,16,19,21)</sub> | (132,010) |
| 542767<sub>(2,3,5,6,10,14,16,18,20)</sub> | (123,110) |
| 555083<sub>(2,3,7,9,11,15,16,17,20)</sub> | (123,200) |
| 579375<sub>(2,5,6,7,8,9,16,17,21)</sub> | (132,020) |
| 579521<sub>(2,5,6,7,8,10,14,20,21)</sub> | (312,000) |
| 592176<sub>(2,6,7,9,10,14,16,17,20)</sub> | (123,100) |
| 595379<sub>(2,6,9,10,11,12,14,20,21)</sub> | (312,020) |
| 598830<sub>(2,7,9,10,11,12,16,17,21)</sub> | (132,120) |
| 623301<sub>(3,5,6,7,8,10,16,18,21)</sub> | (132,100) |
| 623414<sub>(3,5,6,7,8,11,15,20,21)</sub> | (312,110) |
| 630194<sub>(3,5,7,10,11,15,16,18,20)</sub> | (123,210) |
| 632724<sub>(3,5,9,10,11,12,16,18,21)</sub> | (132,200) |
| 642584<sub>(3,7,9,10,11,12,15,20,21)</sub> | (312,100) |

</details>

### Group 62\*

**Representative** $1700_{(1,2,13,17)}$

The admissible coefficient vectors are

- $(-1+\omega,-2-\omega,\omega^2),\quad (\omega^2,\omega^2,-\omega),\quad (\omega,\omega,-1)$,
- $(-1-2\omega,1-\omega,1),\quad (1,1,1+\omega),\quad (2+\omega,1+2\omega,\omega)$.

<details>
<summary>Show 53 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 1709<sub>(1,2,14,19)</sub> | (213,120) |
| 1854<sub>(1,3,13,18)</sub> | (213,010) |
| 1868<sub>(1,3,15,19)</sub> | (123,220) |
| 1898<sub>(1,4,5,18)</sub> | (132,000) |
| 1909<sub>(1,4,6,14)</sub> | (321,010) |
| 1951<sub>(1,4,9,17)</sub> | (231,220) |
| 1970<sub>(1,4,11,15)</sub> | (312,120) |
| 2061<sub>(1,5,8,19)</sub> | (231,210) |
| 2160<sub>(1,6,8,13)</sub> | (312,220) |
| 2443<sub>(1,9,12,19)</sub> | (132,010) |
| 2537<sub>(1,11,12,13)</sub> | (321,210) |
| 2830<sub>(2,3,14,18)</sub> | (123,110) |
| 2835<sub>(2,3,15,17)</sub> | (213,200) |
| 2883<sub>(2,4,6,19)</sub> | (132,110) |
| 2893<sub>(2,4,7,15)</sub> | (321,120) |
| 2916<sub>(2,4,9,13)</sub> | (312,200) |
| 2932<sub>(2,4,10,18)</sub> | (231,000) |
| 3133<sub>(2,6,8,17)</sub> | (231,020) |
| 3221<sub>(2,7,8,14)</sub> | (312,000) |
| 3407<sub>(2,9,12,14)</sub> | (321,020) |
| 3465<sub>(2,10,12,17)</sub> | (132,120) |
| 3678<sub>(3,4,5,13)</sub> | (321,200) |
| 3711<sub>(3,4,7,17)</sub> | (132,220) |
| 3744<sub>(3,4,10,14)</sub> | (312,010) |
| 3759<sub>(3,4,11,19)</sub> | (231,110) |
| 3842<sub>(3,5,8,15)</sub> | (312,110) |
| 4041<sub>(3,7,8,18)</sub> | (231,100) |
| 4279<sub>(3,10,12,15)</sub> | (321,100) |
| 4327<sub>(3,11,12,18)</sub> | (132,200) |
| 5241<sub>(5,6,13,19)</sub> | (123,020) |
| 5247<sub>(5,6,14,18)</sub> | (213,110) |
| 5330<sub>(5,7,13,17)</sub> | (213,000) |
| 5344<sub>(5,7,15,18)</sub> | (123,210) |
| 5370<sub>(5,8,9,17)</sub> | (132,020) |
| 5378<sub>(5,8,10,14)</sub> | (321,000) |
| 5467<sub>(5,9,12,18)</sub> | (231,200) |
| 5517<sub>(5,10,12,13)</sub> | (312,210) |
| 5792<sub>(6,7,14,17)</sub> | (123,100) |
| 5800<sub>(6,7,15,19)</sub> | (213,220) |
| 5837<sub>(6,8,10,18)</sub> | (132,100) |
| 5844<sub>(6,8,11,15)</sub> | (321,110) |
| 5978<sub>(6,10,12,19)</sub> | (231,010) |
| 6018<sub>(6,11,12,14)</sub> | (312,020) |
| 6185<sub>(7,8,9,13)</sub> | (321,220) |
| 6212<sub>(7,8,11,19)</sub> | (132,210) |
| 6283<sub>(7,9,12,15)</sub> | (312,100) |
| 6385<sub>(7,11,12,17)</sub> | (231,120) |
| 6855<sub>(9,10,13,18)</sub> | (123,010) |
| 6861<sub>(9,10,14,17)</sub> | (213,100) |
| 6901<sub>(9,11,13,19)</sub> | (213,020) |
| 6912<sub>(9,11,15,17)</sub> | (123,200) |
| 7073<sub>(10,11,14,19)</sub> | (123,120) |
| 7078<sub>(10,11,15,18)</sub> | (213,210) |

</details>

### Group 63\*

**Representative** $1701_{(1,2,13,18)}$

```math
F(\{1,2,13,18\})=\{(-2-\omega,-1-2\omega,\omega^2),\,(1+2\omega,-1+\omega,\omega),\,(1-\omega,2+\omega,1)\}.
```

<details>
<summary>Show 1,025 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 1708<sub>(1,2,14,18)</sub> | (213,010) |
| 1713<sub>(1,2,15,17)</sub> | (123,220) |
| 1715<sub>(1,2,15,19)</sub> | (213,120) |
| 1853<sub>(1,3,13,17)</sub> | (213,200) |
| 1861<sub>(1,3,14,18)</sub> | (213,010) |
| 1862<sub>(1,3,14,19)</sub> | (123,110) |
| 1866<sub>(1,3,15,17)</sub> | (123,220) |
| 1897<sub>(1,4,5,17)</sub> | (132,000) |
| 1910<sub>(1,4,6,15)</sub> | (321,110) |
| 1952<sub>(1,4,9,18)</sub> | (231,200) |
| 1969<sub>(1,4,11,14)</sub> | (312,120) |
| 2059<sub>(1,5,8,17)</sub> | (231,220) |
| 2102<sub>(1,5,12,18)</sub> | (132,010) |
| 2103<sub>(1,5,12,19)</sub> | (231,210) |
| 2162<sub>(1,6,8,15)</sub> | (312,220) |
| 2202<sub>(1,6,12,13)</sub> | (312,020) |
| 2203<sub>(1,6,12,14)</sub> | (321,010) |
| 2345<sub>(1,8,9,17)</sub> | (231,220) |
| 2347<sub>(1,8,9,19)</sub> | (132,020) |
| 2362<sub>(1,8,11,13)</sub> | (321,210) |
| 2364<sub>(1,8,11,15)</sub> | (312,220) |
| 2395<sub>(1,8,15,16)</sub> | (312,220) |
| 2408<sub>(1,8,17,20)</sub> | (231,220) |
| 2442<sub>(1,9,12,18)</sub> | (132,010) |
| 2538<sub>(1,11,12,14)</sub> | (321,010) |
| 2591<sub>(1,12,14,16)</sub> | (321,010) |
| 2613<sub>(1,12,18,20)</sub> | (132,010) |
| 2663<sub>(1,14,18,21)</sub> | (213,010) |
| 2675<sub>(1,15,17,21)</sub> | (123,220) |
| 2822<sub>(2,3,13,17)</sub> | (213,200) |
| 2823<sub>(2,3,13,18)</sub> | (123,000) |
| 2831<sub>(2,3,14,19)</sub> | (123,110) |
| 2837<sub>(2,3,15,19)</sub> | (213,120) |
| 2882<sub>(2,4,6,18)</sub> | (132,110) |
| 2891<sub>(2,4,7,13)</sub> | (321,220) |
| 2918<sub>(2,4,9,15)</sub> | (312,200) |
| 2933<sub>(2,4,10,19)</sub> | (231,010) |
| 3134<sub>(2,6,8,18)</sub> | (231,000) |
| 3175<sub>(2,6,12,17)</sub> | (231,020) |
| 3177<sub>(2,6,12,19)</sub> | (132,120) |
| 3220<sub>(2,7,8,13)</sub> | (312,000) |
| 3263<sub>(2,7,12,14)</sub> | (312,100) |
| 3264<sub>(2,7,12,15)</sub> | (321,120) |
| 3310<sub>(2,8,9,13)</sub> | (312,000) |
| 3311<sub>(2,8,9,14)</sub> | (321,020) |
| 3325<sub>(2,8,10,17)</sub> | (132,100) |
| 3326<sub>(2,8,10,18)</sub> | (231,000) |
| 3351<sub>(2,8,13,16)</sub> | (312,000) |
| 3380<sub>(2,8,18,20)</sub> | (231,000) |
| 3408<sub>(2,9,12,15)</sub> | (321,120) |
| 3467<sub>(2,10,12,19)</sub> | (132,120) |
| 3566<sub>(2,12,15,16)</sub> | (321,120) |
| 3584<sub>(2,12,19,20)</sub> | (132,120) |
| 3611<sub>(2,13,18,21)</sub> | (123,000) |
| 3649<sub>(2,15,19,21)</sub> | (213,120) |
| 3679<sub>(3,4,5,14)</sub> | (321,000) |
| 3713<sub>(3,4,7,19)</sub> | (132,220) |
| 3743<sub>(3,4,10,13)</sub> | (312,010) |
| 3757<sub>(3,4,11,17)</sub> | (231,120) |
| 3841<sub>(3,5,8,14)</sub> | (312,110) |
| 3882<sub>(3,5,12,13)</sub> | (321,200) |
| 3884<sub>(3,5,12,15)</sub> | (312,210) |
| 4042<sub>(3,7,8,19)</sub> | (231,110) |
| 4082<sub>(3,7,12,17)</sub> | (132,200) |
| 4083<sub>(3,7,12,18)</sub> | (231,100) |
| 4138<sub>(3,8,10,14)</sub> | (312,110) |
| 4139<sub>(3,8,10,15)</sub> | (321,100) |
| 4152<sub>(3,8,11,18)</sub> | (132,210) |
| 4153<sub>(3,8,11,19)</sub> | (231,110) |
| 4174<sub>(3,8,14,16)</sub> | (312,110) |
| 4198<sub>(3,8,19,20)</sub> | (231,110) |
| 4277<sub>(3,10,12,13)</sub> | (321,200) |
| 4326<sub>(3,11,12,17)</sub> | (132,200) |
| 4369<sub>(3,12,13,16)</sub> | (321,200) |
| 4395<sub>(3,12,17,20)</sub> | (132,200) |
| 4424<sub>(3,13,17,21)</sub> | (213,200) |
| 4450<sub>(3,14,19,21)</sub> | (123,110) |
| 4536<sub>(4,5,9,17)</sub> | (132,000) |
| 4537<sub>(4,5,9,18)</sub> | (231,200) |
| 4543<sub>(4,5,10,13)</sub> | (312,010) |
| 4544<sub>(4,5,10,14)</sub> | (321,000) |
| 4580<sub>(4,5,14,16)</sub> | (321,000) |
| 4599<sub>(4,5,17,20)</sub> | (132,000) |
| 4653<sub>(4,6,10,18)</sub> | (132,110) |
| 4654<sub>(4,6,10,19)</sub> | (231,010) |
| 4659<sub>(4,6,11,14)</sub> | (312,120) |
| 4660<sub>(4,6,11,15)</sub> | (321,110) |
| 4691<sub>(4,6,15,16)</sub> | (321,110) |
| 4707<sub>(4,6,18,20)</sub> | (132,110) |
| 4728<sub>(4,7,9,13)</sub> | (321,220) |
| 4730<sub>(4,7,9,15)</sub> | (312,200) |
| 4753<sub>(4,7,11,17)</sub> | (231,120) |
| 4755<sub>(4,7,11,19)</sub> | (132,220) |
| 4769<sub>(4,7,13,16)</sub> | (321,220) |
| 4800<sub>(4,7,19,20)</sub> | (132,220) |
| 4926<sub>(4,9,15,16)</sub> | (312,200) |
| 4942<sub>(4,9,18,20)</sub> | (231,200) |
| 4968<sub>(4,10,13,16)</sub> | (312,010) |
| 4999<sub>(4,10,19,20)</sub> | (231,010) |
| 5020<sub>(4,11,14,16)</sub> | (312,120) |
| 5039<sub>(4,11,17,20)</sub> | (231,120) |
| 5239<sub>(5,6,13,17)</sub> | (123,020) |
| 5246<sub>(5,6,14,17)</sub> | (213,000) |
| 5253<sub>(5,6,15,18)</sub> | (213,110) |
| 5254<sub>(5,6,15,19)</sub> | (123,210) |
| 5332<sub>(5,7,13,19)</sub> | (213,220) |
| 5337<sub>(5,7,14,17)</sub> | (213,000) |
| 5338<sub>(5,7,14,18)</sub> | (123,100) |
| 5345<sub>(5,7,15,19)</sub> | (123,210) |
| 5372<sub>(5,8,9,19)</sub> | (132,020) |
| 5379<sub>(5,8,10,15)</sub> | (321,100) |
| 5468<sub>(5,9,12,19)</sub> | (231,210) |
| 5519<sub>(5,10,12,15)</sub> | (312,210) |
| 5622<sub>(5,12,15,16)</sub> | (312,210) |
| 5640<sub>(5,12,19,20)</sub> | (231,210) |
| 5685<sub>(5,14,17,21)</sub> | (213,000) |
| 5705<sub>(5,15,19,21)</sub> | (123,210) |
| 5785<sub>(6,7,13,17)</sub> | (123,020) |
| 5787<sub>(6,7,13,19)</sub> | (213,220) |
| 5793<sub>(6,7,14,18)</sub> | (123,100) |
| 5799<sub>(6,7,15,18)</sub> | (213,110) |
| 5836<sub>(6,8,10,17)</sub> | (132,100) |
| 5842<sub>(6,8,11,13)</sub> | (321,210) |
| 5976<sub>(6,10,12,17)</sub> | (231,020) |
| 6017<sub>(6,11,12,13)</sub> | (312,020) |
| 6064<sub>(6,12,13,16)</sub> | (312,020) |
| 6090<sub>(6,12,17,20)</sub> | (231,020) |
| 6119<sub>(6,13,17,21)</sub> | (123,020) |
| 6158<sub>(6,15,18,21)</sub> | (213,110) |
| 6186<sub>(7,8,9,14)</sub> | (321,020) |
| 6211<sub>(7,8,11,18)</sub> | (132,210) |
| 6282<sub>(7,9,12,14)</sub> | (312,100) |
| 6386<sub>(7,11,12,18)</sub> | (231,100) |
| 6435<sub>(7,12,14,16)</sub> | (312,100) |
| 6457<sub>(7,12,18,20)</sub> | (231,100) |
| 6488<sub>(7,13,19,21)</sub> | (213,220) |
| 6507<sub>(7,14,18,21)</sub> | (123,100) |
| 6585<sub>(8,9,14,16)</sub> | (321,020) |
| 6609<sub>(8,9,19,20)</sub> | (132,020) |
| 6646<sub>(8,10,15,16)</sub> | (321,100) |
| 6659<sub>(8,10,17,20)</sub> | (132,100) |
| 6678<sub>(8,11,13,16)</sub> | (321,210) |
| 6707<sub>(8,11,18,20)</sub> | (132,210) |
| 6856<sub>(9,10,13,19)</sub> | (123,010) |
| 6863<sub>(9,10,14,19)</sub> | (213,020) |
| 6867<sub>(9,10,15,17)</sub> | (213,100) |
| 6868<sub>(9,10,15,18)</sub> | (123,200) |
| 6900<sub>(9,11,13,18)</sub> | (213,210) |
| 6906<sub>(9,11,14,17)</sub> | (123,120) |
| 6908<sub>(9,11,14,19)</sub> | (213,020) |
| 6913<sub>(9,11,15,18)</sub> | (123,200) |
| 7015<sub>(9,14,19,21)</sub> | (213,020) |
| 7028<sub>(9,15,18,21)</sub> | (123,200) |
| 7065<sub>(10,11,13,18)</sub> | (213,210) |
| 7066<sub>(10,11,13,19)</sub> | (123,010) |
| 7071<sub>(10,11,14,17)</sub> | (123,120) |
| 7077<sub>(10,11,15,17)</sub> | (213,100) |
| 7159<sub>(10,13,19,21)</sub> | (123,010) |
| 7190<sub>(10,15,17,21)</sub> | (213,100) |
| 7277<sub>(11,13,18,21)</sub> | (213,210) |
| 7295<sub>(11,14,17,21)</sub> | (123,120) |
| 7667<sub>(1,2,3,13,17)</sub> | (213,200) |
| 7668<sub>(1,2,3,13,18)</sub> | (123,000) |
| 7675<sub>(1,2,3,14,18)</sub> | (213,010) |
| 7676<sub>(1,2,3,14,19)</sub> | (123,110) |
| 7680<sub>(1,2,3,15,17)</sub> | (123,220) |
| 7682<sub>(1,2,3,15,19)</sub> | (213,120) |
| 7803<sub>(1,2,4,13,17)</sub> | (213,200) |
| 7804<sub>(1,2,4,13,18)</sub> | (123,000) |
| 7811<sub>(1,2,4,14,18)</sub> | (213,010) |
| 7812<sub>(1,2,4,14,19)</sub> | (123,110) |
| 7816<sub>(1,2,4,15,17)</sub> | (123,220) |
| 7818<sub>(1,2,4,15,19)</sub> | (213,120) |
| 8453<sub>(1,2,13,17,21)</sub> | (213,200) |
| 8456<sub>(1,2,13,18,21)</sub> | (123,000) |
| 8477<sub>(1,2,14,18,21)</sub> | (213,010) |
| 8479<sub>(1,2,14,19,21)</sub> | (123,110) |
| 8489<sub>(1,2,15,17,21)</sub> | (123,220) |
| 8494<sub>(1,2,15,19,21)</sub> | (213,120) |
| 8619<sub>(1,3,4,13,17)</sub> | (213,200) |
| 8620<sub>(1,3,4,13,18)</sub> | (123,000) |
| 8627<sub>(1,3,4,14,18)</sub> | (213,010) |
| 8628<sub>(1,3,4,14,19)</sub> | (123,110) |
| 8632<sub>(1,3,4,15,17)</sub> | (123,220) |
| 8634<sub>(1,3,4,15,19)</sub> | (213,120) |
| 9269<sub>(1,3,13,17,21)</sub> | (213,200) |
| 9272<sub>(1,3,13,18,21)</sub> | (123,000) |
| 9293<sub>(1,3,14,18,21)</sub> | (213,010) |
| 9295<sub>(1,3,14,19,21)</sub> | (123,110) |
| 9305<sub>(1,3,15,17,21)</sub> | (123,220) |
| 9310<sub>(1,3,15,19,21)</sub> | (213,120) |
| 9381<sub>(1,4,5,9,17)</sub> | (132,000) |
| 9382<sub>(1,4,5,9,18)</sub> | (231,200) |
| 9419<sub>(1,4,5,13,17)</sub> | (132,000) |
| 9420<sub>(1,4,5,13,18)</sub> | (231,200) |
| 9444<sub>(1,4,5,17,20)</sub> | (132,000) |
| 9447<sub>(1,4,5,18,20)</sub> | (231,200) |
| 9504<sub>(1,4,6,11,14)</sub> | (312,120) |
| 9505<sub>(1,4,6,11,15)</sub> | (321,110) |
| 9530<sub>(1,4,6,14,16)</sub> | (312,120) |
| 9533<sub>(1,4,6,14,19)</sub> | (312,120) |
| 9536<sub>(1,4,6,15,16)</sub> | (321,110) |
| 9539<sub>(1,4,6,15,19)</sub> | (321,110) |
| 9759<sub>(1,4,9,13,17)</sub> | (132,000) |
| 9760<sub>(1,4,9,13,18)</sub> | (231,200) |
| 9784<sub>(1,4,9,17,20)</sub> | (132,000) |
| 9787<sub>(1,4,9,18,20)</sub> | (231,200) |
| 9865<sub>(1,4,11,14,16)</sub> | (312,120) |
| 9868<sub>(1,4,11,14,19)</sub> | (312,120) |
| 9871<sub>(1,4,11,15,16)</sub> | (321,110) |
| 9874<sub>(1,4,11,15,19)</sub> | (321,110) |
| 9948<sub>(1,4,13,17,20)</sub> | (132,000) |
| 9949<sub>(1,4,13,17,21)</sub> | (213,200) |
| 9951<sub>(1,4,13,18,20)</sub> | (231,200) |
| 9952<sub>(1,4,13,18,21)</sub> | (123,000) |
| 9964<sub>(1,4,14,16,19)</sub> | (312,120) |
| 9973<sub>(1,4,14,18,21)</sub> | (213,010) |
| 9975<sub>(1,4,14,19,21)</sub> | (123,110) |
| 9979<sub>(1,4,15,16,19)</sub> | (321,110) |
| 9985<sub>(1,4,15,17,21)</sub> | (123,220) |
| 9990<sub>(1,4,15,19,21)</sub> | (213,120) |
| 10215<sub>(1,5,8,9,17)</sub> | (231,220) |
| 10217<sub>(1,5,8,9,19)</sub> | (132,020) |
| 10253<sub>(1,5,8,13,17)</sub> | (231,220) |
| 10255<sub>(1,5,8,13,19)</sub> | (132,020) |
| 10278<sub>(1,5,8,17,20)</sub> | (231,220) |
| 10283<sub>(1,5,8,19,20)</sub> | (132,020) |
| 10312<sub>(1,5,9,12,18)</sub> | (132,010) |
| 10313<sub>(1,5,9,12,19)</sub> | (231,210) |
| 10456<sub>(1,5,12,13,18)</sub> | (132,010) |
| 10457<sub>(1,5,12,13,19)</sub> | (231,210) |
| 10483<sub>(1,5,12,18,20)</sub> | (132,010) |
| 10485<sub>(1,5,12,19,20)</sub> | (231,210) |
| 10687<sub>(1,6,8,11,13)</sub> | (321,210) |
| 10689<sub>(1,6,8,11,15)</sub> | (312,220) |
| 10707<sub>(1,6,8,13,16)</sub> | (321,210) |
| 10710<sub>(1,6,8,13,19)</sub> | (321,210) |
| 10720<sub>(1,6,8,15,16)</sub> | (312,220) |
| 10723<sub>(1,6,8,15,19)</sub> | (312,220) |
| 10862<sub>(1,6,11,12,13)</sub> | (312,020) |
| 10863<sub>(1,6,11,12,14)</sub> | (321,010) |
| 10909<sub>(1,6,12,13,16)</sub> | (312,020) |
| 10912<sub>(1,6,12,13,19)</sub> | (312,020) |
| 10916<sub>(1,6,12,14,16)</sub> | (321,010) |
| 10919<sub>(1,6,12,14,19)</sub> | (321,010) |
| 11424<sub>(1,8,9,13,17)</sub> | (231,220) |
| 11426<sub>(1,8,9,13,19)</sub> | (132,020) |
| 11449<sub>(1,8,9,17,20)</sub> | (231,220) |
| 11454<sub>(1,8,9,19,20)</sub> | (132,020) |
| 11523<sub>(1,8,11,13,16)</sub> | (321,210) |
| 11526<sub>(1,8,11,13,19)</sub> | (321,210) |
| 11536<sub>(1,8,11,15,16)</sub> | (312,220) |
| 11539<sub>(1,8,11,15,19)</sub> | (312,220) |
| 11608<sub>(1,8,13,16,19)</sub> | (321,210) |
| 11613<sub>(1,8,13,17,20)</sub> | (231,220) |
| 11618<sub>(1,8,13,19,20)</sub> | (132,020) |
| 11644<sub>(1,8,15,16,19)</sub> | (312,220) |
| 11781<sub>(1,9,12,13,18)</sub> | (132,010) |
| 11782<sub>(1,9,12,13,19)</sub> | (231,210) |
| 11808<sub>(1,9,12,18,20)</sub> | (132,010) |
| 11810<sub>(1,9,12,19,20)</sub> | (231,210) |
| 12064<sub>(1,11,12,13,16)</sub> | (312,020) |
| 12067<sub>(1,11,12,13,19)</sub> | (312,020) |
| 12071<sub>(1,11,12,14,16)</sub> | (321,010) |
| 12074<sub>(1,11,12,14,19)</sub> | (321,010) |
| 12197<sub>(1,12,13,16,19)</sub> | (312,020) |
| 12205<sub>(1,12,13,18,20)</sub> | (132,010) |
| 12207<sub>(1,12,13,19,20)</sub> | (231,210) |
| 12218<sub>(1,12,14,16,19)</sub> | (321,010) |
| 12495<sub>(2,3,4,13,17)</sub> | (213,200) |
| 12496<sub>(2,3,4,13,18)</sub> | (123,000) |
| 12503<sub>(2,3,4,14,18)</sub> | (213,010) |
| 12504<sub>(2,3,4,14,19)</sub> | (123,110) |
| 12508<sub>(2,3,4,15,17)</sub> | (123,220) |
| 12510<sub>(2,3,4,15,19)</sub> | (213,120) |
| 13145<sub>(2,3,13,17,21)</sub> | (213,200) |
| 13148<sub>(2,3,13,18,21)</sub> | (123,000) |
| 13169<sub>(2,3,14,18,21)</sub> | (213,010) |
| 13171<sub>(2,3,14,19,21)</sub> | (123,110) |
| 13181<sub>(2,3,15,17,21)</sub> | (123,220) |
| 13186<sub>(2,3,15,19,21)</sub> | (213,120) |
| 13374<sub>(2,4,6,10,18)</sub> | (132,110) |
| 13375<sub>(2,4,6,10,19)</sub> | (231,010) |
| 13408<sub>(2,4,6,14,18)</sub> | (132,110) |
| 13409<sub>(2,4,6,14,19)</sub> | (231,010) |
| 13428<sub>(2,4,6,18,20)</sub> | (132,110) |
| 13430<sub>(2,4,6,19,20)</sub> | (231,010) |
| 13449<sub>(2,4,7,9,13)</sub> | (321,220) |
| 13451<sub>(2,4,7,9,15)</sub> | (312,200) |
| 13490<sub>(2,4,7,13,16)</sub> | (321,220) |
| 13491<sub>(2,4,7,13,17)</sub> | (321,220) |
| 13503<sub>(2,4,7,15,16)</sub> | (312,200) |
| 13504<sub>(2,4,7,15,17)</sub> | (312,200) |
| 13634<sub>(2,4,9,13,16)</sub> | (321,220) |
| 13635<sub>(2,4,9,13,17)</sub> | (321,220) |
| 13647<sub>(2,4,9,15,16)</sub> | (312,200) |
| 13648<sub>(2,4,9,15,17)</sub> | (312,200) |
| 13698<sub>(2,4,10,14,18)</sub> | (132,110) |
| 13699<sub>(2,4,10,14,19)</sub> | (231,010) |
| 13718<sub>(2,4,10,18,20)</sub> | (132,110) |
| 13720<sub>(2,4,10,19,20)</sub> | (231,010) |
| 13817<sub>(2,4,13,16,17)</sub> | (321,220) |
| 13825<sub>(2,4,13,17,21)</sub> | (213,200) |
| 13828<sub>(2,4,13,18,21)</sub> | (123,000) |
| 13848<sub>(2,4,14,18,20)</sub> | (132,110) |
| 13849<sub>(2,4,14,18,21)</sub> | (213,010) |
| 13850<sub>(2,4,14,19,20)</sub> | (231,010) |
| 13851<sub>(2,4,14,19,21)</sub> | (123,110) |
| 13853<sub>(2,4,15,16,17)</sub> | (312,200) |
| 13861<sub>(2,4,15,17,21)</sub> | (123,220) |
| 13866<sub>(2,4,15,19,21)</sub> | (213,120) |
| 14557<sub>(2,6,8,10,17)</sub> | (132,100) |
| 14558<sub>(2,6,8,10,18)</sub> | (231,000) |
| 14591<sub>(2,6,8,14,17)</sub> | (132,100) |
| 14592<sub>(2,6,8,14,18)</sub> | (231,000) |
| 14609<sub>(2,6,8,17,20)</sub> | (132,100) |
| 14612<sub>(2,6,8,18,20)</sub> | (231,000) |
| 14697<sub>(2,6,10,12,17)</sub> | (231,020) |
| 14699<sub>(2,6,10,12,19)</sub> | (132,120) |
| 14793<sub>(2,6,12,14,17)</sub> | (231,020) |
| 14795<sub>(2,6,12,14,19)</sub> | (132,120) |
| 14811<sub>(2,6,12,17,20)</sub> | (231,020) |
| 14816<sub>(2,6,12,19,20)</sub> | (132,120) |
| 14906<sub>(2,7,8,9,13)</sub> | (312,000) |
| 14907<sub>(2,7,8,9,14)</sub> | (321,020) |
| 14947<sub>(2,7,8,13,16)</sub> | (312,000) |
| 14948<sub>(2,7,8,13,17)</sub> | (312,000) |
| 14954<sub>(2,7,8,14,16)</sub> | (321,020) |
| 14955<sub>(2,7,8,14,17)</sub> | (321,020) |
| 15003<sub>(2,7,9,12,14)</sub> | (312,100) |
| 15004<sub>(2,7,9,12,15)</sub> | (321,120) |
| 15156<sub>(2,7,12,14,16)</sub> | (312,100) |
| 15157<sub>(2,7,12,14,17)</sub> | (312,100) |
| 15162<sub>(2,7,12,15,16)</sub> | (321,120) |
| 15163<sub>(2,7,12,15,17)</sub> | (321,120) |
| 15299<sub>(2,8,9,13,16)</sub> | (312,000) |
| 15300<sub>(2,8,9,13,17)</sub> | (312,000) |
| 15306<sub>(2,8,9,14,16)</sub> | (321,020) |
| 15307<sub>(2,8,9,14,17)</sub> | (321,020) |
| 15362<sub>(2,8,10,14,17)</sub> | (132,100) |
| 15363<sub>(2,8,10,14,18)</sub> | (231,000) |
| 15380<sub>(2,8,10,17,20)</sub> | (132,100) |
| 15383<sub>(2,8,10,18,20)</sub> | (231,000) |
| 15482<sub>(2,8,13,16,17)</sub> | (312,000) |
| 15503<sub>(2,8,14,16,17)</sub> | (321,020) |
| 15510<sub>(2,8,14,17,20)</sub> | (132,100) |
| 15513<sub>(2,8,14,18,20)</sub> | (231,000) |
| 15662<sub>(2,9,12,14,16)</sub> | (312,100) |
| 15663<sub>(2,9,12,14,17)</sub> | (312,100) |
| 15668<sub>(2,9,12,15,16)</sub> | (321,120) |
| 15669<sub>(2,9,12,15,17)</sub> | (321,120) |
| 15828<sub>(2,10,12,14,17)</sub> | (231,020) |
| 15830<sub>(2,10,12,14,19)</sub> | (132,120) |
| 15846<sub>(2,10,12,17,20)</sub> | (231,020) |
| 15851<sub>(2,10,12,19,20)</sub> | (132,120) |
| 16092<sub>(2,12,14,16,17)</sub> | (312,100) |
| 16099<sub>(2,12,14,17,20)</sub> | (231,020) |
| 16104<sub>(2,12,14,19,20)</sub> | (132,120) |
| 16107<sub>(2,12,15,16,17)</sub> | (321,120) |
| 16324<sub>(3,4,5,10,13)</sub> | (312,010) |
| 16325<sub>(3,4,5,10,14)</sub> | (321,000) |
| 16354<sub>(3,4,5,13,16)</sub> | (312,010) |
| 16356<sub>(3,4,5,13,18)</sub> | (312,010) |
| 16361<sub>(3,4,5,14,16)</sub> | (321,000) |
| 16363<sub>(3,4,5,14,18)</sub> | (321,000) |
| 16534<sub>(3,4,7,11,17)</sub> | (231,120) |
| 16536<sub>(3,4,7,11,19)</sub> | (132,220) |
| 16564<sub>(3,4,7,15,17)</sub> | (231,120) |
| 16566<sub>(3,4,7,15,19)</sub> | (132,220) |
| 16576<sub>(3,4,7,17,20)</sub> | (231,120) |
| 16581<sub>(3,4,7,19,20)</sub> | (132,220) |
| 16749<sub>(3,4,10,13,16)</sub> | (312,010) |
| 16751<sub>(3,4,10,13,18)</sub> | (312,010) |
| 16756<sub>(3,4,10,14,16)</sub> | (321,000) |
| 16758<sub>(3,4,10,14,18)</sub> | (321,000) |
| 16808<sub>(3,4,11,15,17)</sub> | (231,120) |
| 16810<sub>(3,4,11,15,19)</sub> | (132,220) |
| 16820<sub>(3,4,11,17,20)</sub> | (231,120) |
| 16825<sub>(3,4,11,19,20)</sub> | (132,220) |
| 16878<sub>(3,4,13,16,18)</sub> | (312,010) |
| 16885<sub>(3,4,13,17,21)</sub> | (213,200) |
| 16888<sub>(3,4,13,18,21)</sub> | (123,000) |
| 16899<sub>(3,4,14,16,18)</sub> | (321,000) |
| 16909<sub>(3,4,14,18,21)</sub> | (213,010) |
| 16911<sub>(3,4,14,19,21)</sub> | (123,110) |
| 16920<sub>(3,4,15,17,20)</sub> | (231,120) |
| 16921<sub>(3,4,15,17,21)</sub> | (123,220) |
| 16925<sub>(3,4,15,19,20)</sub> | (132,220) |
| 16926<sub>(3,4,15,19,21)</sub> | (213,120) |
| 17159<sub>(3,5,8,10,14)</sub> | (312,110) |
| 17160<sub>(3,5,8,10,15)</sub> | (321,100) |
| 17195<sub>(3,5,8,14,16)</sub> | (312,110) |
| 17197<sub>(3,5,8,14,18)</sub> | (312,110) |
| 17201<sub>(3,5,8,15,16)</sub> | (321,100) |
| 17203<sub>(3,5,8,15,18)</sub> | (321,100) |
| 17298<sub>(3,5,10,12,13)</sub> | (321,200) |
| 17300<sub>(3,5,10,12,15)</sub> | (312,210) |
| 17390<sub>(3,5,12,13,16)</sub> | (321,200) |
| 17392<sub>(3,5,12,13,18)</sub> | (321,200) |
| 17403<sub>(3,5,12,15,16)</sub> | (312,210) |
| 17405<sub>(3,5,12,15,18)</sub> | (312,210) |
| 17992<sub>(3,7,8,11,18)</sub> | (132,210) |
| 17993<sub>(3,7,8,11,19)</sub> | (231,110) |
| 18022<sub>(3,7,8,15,18)</sub> | (132,210) |
| 18023<sub>(3,7,8,15,19)</sub> | (231,110) |
| 18036<sub>(3,7,8,18,20)</sub> | (132,210) |
| 18038<sub>(3,7,8,19,20)</sub> | (231,110) |
| 18166<sub>(3,7,11,12,17)</sub> | (132,200) |
| 18167<sub>(3,7,11,12,18)</sub> | (231,100) |
| 18223<sub>(3,7,12,15,17)</sub> | (132,200) |
| 18224<sub>(3,7,12,15,18)</sub> | (231,100) |
| 18235<sub>(3,7,12,17,20)</sub> | (132,200) |
| 18238<sub>(3,7,12,18,20)</sub> | (231,100) |
| 18421<sub>(3,8,10,14,16)</sub> | (312,110) |
| 18423<sub>(3,8,10,14,18)</sub> | (312,110) |
| 18427<sub>(3,8,10,15,16)</sub> | (321,100) |
| 18429<sub>(3,8,10,15,18)</sub> | (321,100) |
| 18474<sub>(3,8,11,15,18)</sub> | (132,210) |
| 18475<sub>(3,8,11,15,19)</sub> | (231,110) |
| 18488<sub>(3,8,11,18,20)</sub> | (132,210) |
| 18490<sub>(3,8,11,19,20)</sub> | (231,110) |
| 18564<sub>(3,8,14,16,18)</sub> | (312,110) |
| 18579<sub>(3,8,15,16,18)</sub> | (321,100) |
| 18588<sub>(3,8,15,18,20)</sub> | (132,210) |
| 18590<sub>(3,8,15,19,20)</sub> | (231,110) |
| 18880<sub>(3,10,12,13,16)</sub> | (321,200) |
| 18882<sub>(3,10,12,13,18)</sub> | (321,200) |
| 18893<sub>(3,10,12,15,16)</sub> | (312,210) |
| 18895<sub>(3,10,12,15,18)</sub> | (312,210) |
| 19014<sub>(3,11,12,15,17)</sub> | (132,200) |
| 19015<sub>(3,11,12,15,18)</sub> | (231,100) |
| 19026<sub>(3,11,12,17,20)</sub> | (132,200) |
| 19029<sub>(3,11,12,18,20)</sub> | (231,100) |
| 19132<sub>(3,12,13,16,18)</sub> | (321,200) |
| 19168<sub>(3,12,15,16,18)</sub> | (312,210) |
| 19174<sub>(3,12,15,17,20)</sub> | (132,200) |
| 19177<sub>(3,12,15,18,20)</sub> | (231,100) |
| 19635<sub>(4,5,9,13,17)</sub> | (132,000) |
| 19636<sub>(4,5,9,13,18)</sub> | (231,200) |
| 19660<sub>(4,5,9,17,20)</sub> | (132,000) |
| 19663<sub>(4,5,9,18,20)</sub> | (231,200) |
| 19689<sub>(4,5,10,13,16)</sub> | (312,010) |
| 19691<sub>(4,5,10,13,18)</sub> | (312,010) |
| 19696<sub>(4,5,10,14,16)</sub> | (321,000) |
| 19698<sub>(4,5,10,14,18)</sub> | (321,000) |
| 19818<sub>(4,5,13,16,18)</sub> | (312,010) |
| 19824<sub>(4,5,13,17,20)</sub> | (132,000) |
| 19827<sub>(4,5,13,18,20)</sub> | (231,200) |
| 19839<sub>(4,5,14,16,18)</sub> | (321,000) |
| 20153<sub>(4,6,10,14,18)</sub> | (132,110) |
| 20154<sub>(4,6,10,14,19)</sub> | (231,010) |
| 20173<sub>(4,6,10,18,20)</sub> | (132,110) |
| 20175<sub>(4,6,10,19,20)</sub> | (231,010) |
| 20196<sub>(4,6,11,14,16)</sub> | (312,120) |
| 20199<sub>(4,6,11,14,19)</sub> | (312,120) |
| 20202<sub>(4,6,11,15,16)</sub> | (321,110) |
| 20205<sub>(4,6,11,15,19)</sub> | (321,110) |
| 20295<sub>(4,6,14,16,19)</sub> | (312,120) |
| 20303<sub>(4,6,14,18,20)</sub> | (132,110) |
| 20305<sub>(4,6,14,19,20)</sub> | (231,010) |
| 20310<sub>(4,6,15,16,19)</sub> | (321,110) |
| 20453<sub>(4,7,9,13,16)</sub> | (321,220) |
| 20454<sub>(4,7,9,13,17)</sub> | (321,220) |
| 20466<sub>(4,7,9,15,16)</sub> | (312,200) |
| 20467<sub>(4,7,9,15,17)</sub> | (312,200) |
| 20567<sub>(4,7,11,15,17)</sub> | (231,120) |
| 20569<sub>(4,7,11,15,19)</sub> | (132,220) |
| 20579<sub>(4,7,11,17,20)</sub> | (231,120) |
| 20584<sub>(4,7,11,19,20)</sub> | (132,220) |
| 20636<sub>(4,7,13,16,17)</sub> | (321,220) |
| 20672<sub>(4,7,15,16,17)</sub> | (312,200) |
| 20679<sub>(4,7,15,17,20)</sub> | (231,120) |
| 20684<sub>(4,7,15,19,20)</sub> | (132,220) |
| 21142<sub>(4,9,13,16,17)</sub> | (321,220) |
| 21149<sub>(4,9,13,17,20)</sub> | (132,000) |
| 21152<sub>(4,9,13,18,20)</sub> | (231,200) |
| 21178<sub>(4,9,15,16,17)</sub> | (312,200) |
| 21308<sub>(4,10,13,16,18)</sub> | (312,010) |
| 21329<sub>(4,10,14,16,18)</sub> | (321,000) |
| 21338<sub>(4,10,14,18,20)</sub> | (132,110) |
| 21340<sub>(4,10,14,19,20)</sub> | (231,010) |
| 21450<sub>(4,11,14,16,19)</sub> | (312,120) |
| 21465<sub>(4,11,15,16,19)</sub> | (321,110) |
| 21470<sub>(4,11,15,17,20)</sub> | (231,120) |
| 21475<sub>(4,11,15,19,20)</sub> | (132,220) |
| 21766<sub>(5,6,7,13,17)</sub> | (123,020) |
| 21768<sub>(5,6,7,13,19)</sub> | (213,220) |
| 21773<sub>(5,6,7,14,17)</sub> | (213,000) |
| 21774<sub>(5,6,7,14,18)</sub> | (123,100) |
| 21780<sub>(5,6,7,15,18)</sub> | (213,110) |
| 21781<sub>(5,6,7,15,19)</sub> | (123,210) |
| 21844<sub>(5,6,8,13,17)</sub> | (123,020) |
| 21846<sub>(5,6,8,13,19)</sub> | (213,220) |
| 21851<sub>(5,6,8,14,17)</sub> | (213,000) |
| 21852<sub>(5,6,8,14,18)</sub> | (123,100) |
| 21858<sub>(5,6,8,15,18)</sub> | (213,110) |
| 21859<sub>(5,6,8,15,19)</sub> | (123,210) |
| 22100<sub>(5,6,13,17,21)</sub> | (123,020) |
| 22105<sub>(5,6,13,19,21)</sub> | (213,220) |
| 22121<sub>(5,6,14,17,21)</sub> | (213,000) |
| 22124<sub>(5,6,14,18,21)</sub> | (123,100) |
| 22139<sub>(5,6,15,18,21)</sub> | (213,110) |
| 22141<sub>(5,6,15,19,21)</sub> | (123,210) |
| 22208<sub>(5,7,8,13,17)</sub> | (123,020) |
| 22210<sub>(5,7,8,13,19)</sub> | (213,220) |
| 22215<sub>(5,7,8,14,17)</sub> | (213,000) |
| 22216<sub>(5,7,8,14,18)</sub> | (123,100) |
| 22222<sub>(5,7,8,15,18)</sub> | (213,110) |
| 22223<sub>(5,7,8,15,19)</sub> | (123,210) |
| 22464<sub>(5,7,13,17,21)</sub> | (123,020) |
| 22469<sub>(5,7,13,19,21)</sub> | (213,220) |
| 22485<sub>(5,7,14,17,21)</sub> | (213,000) |
| 22488<sub>(5,7,14,18,21)</sub> | (123,100) |
| 22503<sub>(5,7,15,18,21)</sub> | (213,110) |
| 22505<sub>(5,7,15,19,21)</sub> | (123,210) |
| 22560<sub>(5,8,9,13,17)</sub> | (231,220) |
| 22562<sub>(5,8,9,13,19)</sub> | (132,020) |
| 22585<sub>(5,8,9,17,20)</sub> | (231,220) |
| 22590<sub>(5,8,9,19,20)</sub> | (132,020) |
| 22621<sub>(5,8,10,14,16)</sub> | (312,110) |
| 22623<sub>(5,8,10,14,18)</sub> | (312,110) |
| 22627<sub>(5,8,10,15,16)</sub> | (321,100) |
| 22629<sub>(5,8,10,15,18)</sub> | (321,100) |
| 22749<sub>(5,8,13,17,20)</sub> | (231,220) |
| 22750<sub>(5,8,13,17,21)</sub> | (123,020) |
| 22754<sub>(5,8,13,19,20)</sub> | (132,020) |
| 22755<sub>(5,8,13,19,21)</sub> | (213,220) |
| 22764<sub>(5,8,14,16,18)</sub> | (312,110) |
| 22771<sub>(5,8,14,17,21)</sub> | (213,000) |
| 22774<sub>(5,8,14,18,21)</sub> | (123,100) |
| 22779<sub>(5,8,15,16,18)</sub> | (321,100) |
| 22789<sub>(5,8,15,18,21)</sub> | (213,110) |
| 22791<sub>(5,8,15,19,21)</sub> | (123,210) |
| 22917<sub>(5,9,12,13,18)</sub> | (132,010) |
| 22918<sub>(5,9,12,13,19)</sub> | (231,210) |
| 22944<sub>(5,9,12,18,20)</sub> | (132,010) |
| 22946<sub>(5,9,12,19,20)</sub> | (231,210) |
| 23080<sub>(5,10,12,13,16)</sub> | (321,200) |
| 23082<sub>(5,10,12,13,18)</sub> | (321,200) |
| 23093<sub>(5,10,12,15,16)</sub> | (312,210) |
| 23095<sub>(5,10,12,15,18)</sub> | (312,210) |
| 23332<sub>(5,12,13,16,18)</sub> | (321,200) |
| 23341<sub>(5,12,13,18,20)</sub> | (132,010) |
| 23343<sub>(5,12,13,19,20)</sub> | (231,210) |
| 23368<sub>(5,12,15,16,18)</sub> | (312,210) |
| 23573<sub>(6,7,8,13,17)</sub> | (123,020) |
| 23575<sub>(6,7,8,13,19)</sub> | (213,220) |
| 23580<sub>(6,7,8,14,17)</sub> | (213,000) |
| 23581<sub>(6,7,8,14,18)</sub> | (123,100) |
| 23587<sub>(6,7,8,15,18)</sub> | (213,110) |
| 23588<sub>(6,7,8,15,19)</sub> | (123,210) |
| 23829<sub>(6,7,13,17,21)</sub> | (123,020) |
| 23834<sub>(6,7,13,19,21)</sub> | (213,220) |
| 23850<sub>(6,7,14,17,21)</sub> | (213,000) |
| 23853<sub>(6,7,14,18,21)</sub> | (123,100) |
| 23868<sub>(6,7,15,18,21)</sub> | (213,110) |
| 23870<sub>(6,7,15,19,21)</sub> | (123,210) |
| 23987<sub>(6,8,10,14,17)</sub> | (132,100) |
| 23988<sub>(6,8,10,14,18)</sub> | (231,000) |
| 24005<sub>(6,8,10,17,20)</sub> | (132,100) |
| 24008<sub>(6,8,10,18,20)</sub> | (231,000) |
| 24024<sub>(6,8,11,13,16)</sub> | (321,210) |
| 24027<sub>(6,8,11,13,19)</sub> | (321,210) |
| 24037<sub>(6,8,11,15,16)</sub> | (312,220) |
| 24040<sub>(6,8,11,15,19)</sub> | (312,220) |
| 24109<sub>(6,8,13,16,19)</sub> | (321,210) |
| 24115<sub>(6,8,13,17,21)</sub> | (123,020) |
| 24120<sub>(6,8,13,19,21)</sub> | (213,220) |
| 24135<sub>(6,8,14,17,20)</sub> | (132,100) |
| 24136<sub>(6,8,14,17,21)</sub> | (213,000) |
| 24138<sub>(6,8,14,18,20)</sub> | (231,000) |
| 24139<sub>(6,8,14,18,21)</sub> | (123,100) |
| 24145<sub>(6,8,15,16,19)</sub> | (312,220) |
| 24154<sub>(6,8,15,18,21)</sub> | (213,110) |
| 24156<sub>(6,8,15,19,21)</sub> | (123,210) |
| 24453<sub>(6,10,12,14,17)</sub> | (231,020) |
| 24455<sub>(6,10,12,14,19)</sub> | (132,120) |
| 24471<sub>(6,10,12,17,20)</sub> | (231,020) |
| 24476<sub>(6,10,12,19,20)</sub> | (132,120) |
| 24565<sub>(6,11,12,13,16)</sub> | (312,020) |
| 24568<sub>(6,11,12,13,19)</sub> | (312,020) |
| 24572<sub>(6,11,12,14,16)</sub> | (321,010) |
| 24575<sub>(6,11,12,14,19)</sub> | (321,010) |
| 24698<sub>(6,12,13,16,19)</sub> | (312,020) |
| 24719<sub>(6,12,14,16,19)</sub> | (321,010) |
| 24724<sub>(6,12,14,17,20)</sub> | (231,020) |
| 24729<sub>(6,12,14,19,20)</sub> | (132,120) |
| 24925<sub>(7,8,9,13,16)</sub> | (312,000) |
| 24926<sub>(7,8,9,13,17)</sub> | (312,000) |
| 24932<sub>(7,8,9,14,16)</sub> | (321,020) |
| 24933<sub>(7,8,9,14,17)</sub> | (321,020) |
| 25040<sub>(7,8,11,15,18)</sub> | (132,210) |
| 25041<sub>(7,8,11,15,19)</sub> | (231,110) |
| 25054<sub>(7,8,11,18,20)</sub> | (132,210) |
| 25056<sub>(7,8,11,19,20)</sub> | (231,110) |
| 25108<sub>(7,8,13,16,17)</sub> | (312,000) |
| 25116<sub>(7,8,13,17,21)</sub> | (123,020) |
| 25121<sub>(7,8,13,19,21)</sub> | (213,220) |
| 25129<sub>(7,8,14,16,17)</sub> | (321,020) |
| 25137<sub>(7,8,14,17,21)</sub> | (213,000) |
| 25140<sub>(7,8,14,18,21)</sub> | (123,100) |
| 25154<sub>(7,8,15,18,20)</sub> | (132,210) |
| 25155<sub>(7,8,15,18,21)</sub> | (213,110) |
| 25156<sub>(7,8,15,19,20)</sub> | (231,110) |
| 25157<sub>(7,8,15,19,21)</sub> | (123,210) |
| 25288<sub>(7,9,12,14,16)</sub> | (312,100) |
| 25289<sub>(7,9,12,14,17)</sub> | (312,100) |
| 25294<sub>(7,9,12,15,16)</sub> | (321,120) |
| 25295<sub>(7,9,12,15,17)</sub> | (321,120) |
| 25580<sub>(7,11,12,15,17)</sub> | (132,200) |
| 25581<sub>(7,11,12,15,18)</sub> | (231,100) |
| 25592<sub>(7,11,12,17,20)</sub> | (132,200) |
| 25595<sub>(7,11,12,18,20)</sub> | (231,100) |
| 25718<sub>(7,12,14,16,17)</sub> | (312,100) |
| 25733<sub>(7,12,15,16,17)</sub> | (321,120) |
| 25740<sub>(7,12,15,17,20)</sub> | (132,200) |
| 25743<sub>(7,12,15,18,20)</sub> | (231,100) |
| 26043<sub>(8,9,13,16,17)</sub> | (312,000) |
| 26050<sub>(8,9,13,17,20)</sub> | (231,220) |
| 26055<sub>(8,9,13,19,20)</sub> | (132,020) |
| 26064<sub>(8,9,14,16,17)</sub> | (321,020) |
| 26230<sub>(8,10,14,16,18)</sub> | (312,110) |
| 26236<sub>(8,10,14,17,20)</sub> | (132,100) |
| 26239<sub>(8,10,14,18,20)</sub> | (231,000) |
| 26245<sub>(8,10,15,16,18)</sub> | (321,100) |
| 26330<sub>(8,11,13,16,19)</sub> | (321,210) |
| 26366<sub>(8,11,15,16,19)</sub> | (312,220) |
| 26374<sub>(8,11,15,18,20)</sub> | (132,210) |
| 26376<sub>(8,11,15,19,20)</sub> | (231,110) |
| 26622<sub>(9,10,11,13,18)</sub> | (213,210) |
| 26623<sub>(9,10,11,13,19)</sub> | (123,010) |
| 26628<sub>(9,10,11,14,17)</sub> | (123,120) |
| 26630<sub>(9,10,11,14,19)</sub> | (213,020) |
| 26634<sub>(9,10,11,15,17)</sub> | (213,100) |
| 26635<sub>(9,10,11,15,18)</sub> | (123,200) |
| 26658<sub>(9,10,12,13,18)</sub> | (213,210) |
| 26659<sub>(9,10,12,13,19)</sub> | (123,010) |
| 26664<sub>(9,10,12,14,17)</sub> | (123,120) |
| 26666<sub>(9,10,12,14,19)</sub> | (213,020) |
| 26670<sub>(9,10,12,15,17)</sub> | (213,100) |
| 26671<sub>(9,10,12,15,18)</sub> | (123,200) |
| 26714<sub>(9,10,13,18,21)</sub> | (213,210) |
| 26716<sub>(9,10,13,19,21)</sub> | (123,010) |
| 26732<sub>(9,10,14,17,21)</sub> | (123,120) |
| 26737<sub>(9,10,14,19,21)</sub> | (213,020) |
| 26747<sub>(9,10,15,17,21)</sub> | (213,100) |
| 26750<sub>(9,10,15,18,21)</sub> | (123,200) |
| 26778<sub>(9,11,12,13,18)</sub> | (213,210) |
| 26779<sub>(9,11,12,13,19)</sub> | (123,010) |
| 26784<sub>(9,11,12,14,17)</sub> | (123,120) |
| 26786<sub>(9,11,12,14,19)</sub> | (213,020) |
| 26790<sub>(9,11,12,15,17)</sub> | (213,100) |
| 26791<sub>(9,11,12,15,18)</sub> | (123,200) |
| 26834<sub>(9,11,13,18,21)</sub> | (213,210) |
| 26836<sub>(9,11,13,19,21)</sub> | (123,010) |
| 26852<sub>(9,11,14,17,21)</sub> | (123,120) |
| 26857<sub>(9,11,14,19,21)</sub> | (213,020) |
| 26867<sub>(9,11,15,17,21)</sub> | (213,100) |
| 26870<sub>(9,11,15,18,21)</sub> | (123,200) |
| 26917<sub>(9,12,13,18,20)</sub> | (132,010) |
| 26918<sub>(9,12,13,18,21)</sub> | (213,210) |
| 26919<sub>(9,12,13,19,20)</sub> | (231,210) |
| 26920<sub>(9,12,13,19,21)</sub> | (123,010) |
| 26928<sub>(9,12,14,16,17)</sub> | (312,100) |
| 26936<sub>(9,12,14,17,21)</sub> | (123,120) |
| 26941<sub>(9,12,14,19,21)</sub> | (213,020) |
| 26943<sub>(9,12,15,16,17)</sub> | (321,120) |
| 26951<sub>(9,12,15,17,21)</sub> | (213,100) |
| 26954<sub>(9,12,15,18,21)</sub> | (123,200) |
| 27108<sub>(10,11,12,13,18)</sub> | (213,210) |
| 27109<sub>(10,11,12,13,19)</sub> | (123,010) |
| 27114<sub>(10,11,12,14,17)</sub> | (123,120) |
| 27116<sub>(10,11,12,14,19)</sub> | (213,020) |
| 27120<sub>(10,11,12,15,17)</sub> | (213,100) |
| 27121<sub>(10,11,12,15,18)</sub> | (123,200) |
| 27164<sub>(10,11,13,18,21)</sub> | (213,210) |
| 27166<sub>(10,11,13,19,21)</sub> | (123,010) |
| 27182<sub>(10,11,14,17,21)</sub> | (123,120) |
| 27187<sub>(10,11,14,19,21)</sub> | (213,020) |
| 27197<sub>(10,11,15,17,21)</sub> | (213,100) |
| 27200<sub>(10,11,15,18,21)</sub> | (123,200) |
| 27238<sub>(10,12,13,16,18)</sub> | (321,200) |
| 27248<sub>(10,12,13,18,21)</sub> | (213,210) |
| 27250<sub>(10,12,13,19,21)</sub> | (123,010) |
| 27265<sub>(10,12,14,17,20)</sub> | (231,020) |
| 27266<sub>(10,12,14,17,21)</sub> | (123,120) |
| 27270<sub>(10,12,14,19,20)</sub> | (132,120) |
| 27271<sub>(10,12,14,19,21)</sub> | (213,020) |
| 27274<sub>(10,12,15,16,18)</sub> | (312,210) |
| 27281<sub>(10,12,15,17,21)</sub> | (213,100) |
| 27284<sub>(10,12,15,18,21)</sub> | (123,200) |
| 27449<sub>(11,12,13,16,19)</sub> | (312,020) |
| 27458<sub>(11,12,13,18,21)</sub> | (213,210) |
| 27460<sub>(11,12,13,19,21)</sub> | (123,010) |
| 27470<sub>(11,12,14,16,19)</sub> | (321,010) |
| 27476<sub>(11,12,14,17,21)</sub> | (123,120) |
| 27481<sub>(11,12,14,19,21)</sub> | (213,020) |
| 27490<sub>(11,12,15,17,20)</sub> | (132,200) |
| 27491<sub>(11,12,15,17,21)</sub> | (213,100) |
| 27493<sub>(11,12,15,18,20)</sub> | (231,100) |
| 27494<sub>(11,12,15,18,21)</sub> | (123,200) |
| 27999<sub>(1,2,3,4,13,17)</sub> | (213,200) |
| 28000<sub>(1,2,3,4,13,18)</sub> | (123,000) |
| 28007<sub>(1,2,3,4,14,18)</sub> | (213,010) |
| 28008<sub>(1,2,3,4,14,19)</sub> | (123,110) |
| 28012<sub>(1,2,3,4,15,17)</sub> | (123,220) |
| 28014<sub>(1,2,3,4,15,19)</sub> | (213,120) |
| 28649<sub>(1,2,3,13,17,21)</sub> | (213,200) |
| 28652<sub>(1,2,3,13,18,21)</sub> | (123,000) |
| 28673<sub>(1,2,3,14,18,21)</sub> | (213,010) |
| 28675<sub>(1,2,3,14,19,21)</sub> | (123,110) |
| 28685<sub>(1,2,3,15,17,21)</sub> | (123,220) |
| 28690<sub>(1,2,3,15,19,21)</sub> | (213,120) |
| 29329<sub>(1,2,4,13,17,21)</sub> | (213,200) |
| 29332<sub>(1,2,4,13,18,21)</sub> | (123,000) |
| 29353<sub>(1,2,4,14,18,21)</sub> | (213,010) |
| 29355<sub>(1,2,4,14,19,21)</sub> | (123,110) |
| 29365<sub>(1,2,4,15,17,21)</sub> | (123,220) |
| 29370<sub>(1,2,4,15,19,21)</sub> | (213,120) |
| 32389<sub>(1,3,4,13,17,21)</sub> | (213,200) |
| 32392<sub>(1,3,4,13,18,21)</sub> | (123,000) |
| 32413<sub>(1,3,4,14,18,21)</sub> | (213,010) |
| 32415<sub>(1,3,4,14,19,21)</sub> | (123,110) |
| 32425<sub>(1,3,4,15,17,21)</sub> | (123,220) |
| 32430<sub>(1,3,4,15,19,21)</sub> | (213,120) |
| 35139<sub>(1,4,5,9,13,17)</sub> | (132,000) |
| 35140<sub>(1,4,5,9,13,18)</sub> | (231,200) |
| 35164<sub>(1,4,5,9,17,20)</sub> | (132,000) |
| 35167<sub>(1,4,5,9,18,20)</sub> | (231,200) |
| 35328<sub>(1,4,5,13,17,20)</sub> | (132,000) |
| 35331<sub>(1,4,5,13,18,20)</sub> | (231,200) |
| 35700<sub>(1,4,6,11,14,16)</sub> | (312,120) |
| 35703<sub>(1,4,6,11,14,19)</sub> | (312,120) |
| 35706<sub>(1,4,6,11,15,16)</sub> | (321,110) |
| 35709<sub>(1,4,6,11,15,19)</sub> | (321,110) |
| 35799<sub>(1,4,6,14,16,19)</sub> | (312,120) |
| 35814<sub>(1,4,6,15,16,19)</sub> | (321,110) |
| 36653<sub>(1,4,9,13,17,20)</sub> | (132,000) |
| 36656<sub>(1,4,9,13,18,20)</sub> | (231,200) |
| 36954<sub>(1,4,11,14,16,19)</sub> | (312,120) |
| 36969<sub>(1,4,11,15,16,19)</sub> | (321,110) |
| 38064<sub>(1,5,8,9,13,17)</sub> | (231,220) |
| 38066<sub>(1,5,8,9,13,19)</sub> | (132,020) |
| 38089<sub>(1,5,8,9,17,20)</sub> | (231,220) |
| 38094<sub>(1,5,8,9,19,20)</sub> | (132,020) |
| 38253<sub>(1,5,8,13,17,20)</sub> | (231,220) |
| 38258<sub>(1,5,8,13,19,20)</sub> | (132,020) |
| 38421<sub>(1,5,9,12,13,18)</sub> | (132,010) |
| 38422<sub>(1,5,9,12,13,19)</sub> | (231,210) |
| 38448<sub>(1,5,9,12,18,20)</sub> | (132,010) |
| 38450<sub>(1,5,9,12,19,20)</sub> | (231,210) |
| 38845<sub>(1,5,12,13,18,20)</sub> | (132,010) |
| 38847<sub>(1,5,12,13,19,20)</sub> | (231,210) |
| 39528<sub>(1,6,8,11,13,16)</sub> | (321,210) |
| 39531<sub>(1,6,8,11,13,19)</sub> | (321,210) |
| 39541<sub>(1,6,8,11,15,16)</sub> | (312,220) |
| 39544<sub>(1,6,8,11,15,19)</sub> | (312,220) |
| 39613<sub>(1,6,8,13,16,19)</sub> | (321,210) |
| 39649<sub>(1,6,8,15,16,19)</sub> | (312,220) |
| 40069<sub>(1,6,11,12,13,16)</sub> | (312,020) |
| 40072<sub>(1,6,11,12,13,19)</sub> | (312,020) |
| 40076<sub>(1,6,11,12,14,16)</sub> | (321,010) |
| 40079<sub>(1,6,11,12,14,19)</sub> | (321,010) |
| 40202<sub>(1,6,12,13,16,19)</sub> | (312,020) |
| 40223<sub>(1,6,12,14,16,19)</sub> | (321,010) |
| 41554<sub>(1,8,9,13,17,20)</sub> | (231,220) |
| 41559<sub>(1,8,9,13,19,20)</sub> | (132,020) |
| 41834<sub>(1,8,11,13,16,19)</sub> | (321,210) |
| 41870<sub>(1,8,11,15,16,19)</sub> | (312,220) |
| 42421<sub>(1,9,12,13,18,20)</sub> | (132,010) |
| 42423<sub>(1,9,12,13,19,20)</sub> | (231,210) |
| 42953<sub>(1,11,12,13,16,19)</sub> | (312,020) |
| 42974<sub>(1,11,12,14,16,19)</sub> | (321,010) |
| 44017<sub>(2,3,4,13,17,21)</sub> | (213,200) |
| 44020<sub>(2,3,4,13,18,21)</sub> | (123,000) |
| 44041<sub>(2,3,4,14,18,21)</sub> | (213,010) |
| 44043<sub>(2,3,4,14,19,21)</sub> | (123,110) |
| 44053<sub>(2,3,4,15,17,21)</sub> | (123,220) |
| 44058<sub>(2,3,4,15,19,21)</sub> | (213,120) |
| 47285<sub>(2,4,6,10,14,18)</sub> | (132,110) |
| 47286<sub>(2,4,6,10,14,19)</sub> | (231,010) |
| 47305<sub>(2,4,6,10,18,20)</sub> | (132,110) |
| 47307<sub>(2,4,6,10,19,20)</sub> | (231,010) |
| 47435<sub>(2,4,6,14,18,20)</sub> | (132,110) |
| 47437<sub>(2,4,6,14,19,20)</sub> | (231,010) |
| 47585<sub>(2,4,7,9,13,16)</sub> | (321,220) |
| 47586<sub>(2,4,7,9,13,17)</sub> | (321,220) |
| 47598<sub>(2,4,7,9,15,16)</sub> | (312,200) |
| 47599<sub>(2,4,7,9,15,17)</sub> | (312,200) |
| 47768<sub>(2,4,7,13,16,17)</sub> | (321,220) |
| 47804<sub>(2,4,7,15,16,17)</sub> | (312,200) |
| 48274<sub>(2,4,9,13,16,17)</sub> | (321,220) |
| 48310<sub>(2,4,9,15,16,17)</sub> | (312,200) |
| 48470<sub>(2,4,10,14,18,20)</sub> | (132,110) |
| 48472<sub>(2,4,10,14,19,20)</sub> | (231,010) |
| 51119<sub>(2,6,8,10,14,17)</sub> | (132,100) |
| 51120<sub>(2,6,8,10,14,18)</sub> | (231,000) |
| 51137<sub>(2,6,8,10,17,20)</sub> | (132,100) |
| 51140<sub>(2,6,8,10,18,20)</sub> | (231,000) |
| 51267<sub>(2,6,8,14,17,20)</sub> | (132,100) |
| 51270<sub>(2,6,8,14,18,20)</sub> | (231,000) |
| 51585<sub>(2,6,10,12,14,17)</sub> | (231,020) |
| 51587<sub>(2,6,10,12,14,19)</sub> | (132,120) |
| 51603<sub>(2,6,10,12,17,20)</sub> | (231,020) |
| 51608<sub>(2,6,10,12,19,20)</sub> | (132,120) |
| 51856<sub>(2,6,12,14,17,20)</sub> | (231,020) |
| 51861<sub>(2,6,12,14,19,20)</sub> | (132,120) |
| 52057<sub>(2,7,8,9,13,16)</sub> | (312,000) |
| 52058<sub>(2,7,8,9,13,17)</sub> | (312,000) |
| 52064<sub>(2,7,8,9,14,16)</sub> | (321,020) |
| 52065<sub>(2,7,8,9,14,17)</sub> | (321,020) |
| 52240<sub>(2,7,8,13,16,17)</sub> | (312,000) |
| 52261<sub>(2,7,8,14,16,17)</sub> | (321,020) |
| 52420<sub>(2,7,9,12,14,16)</sub> | (312,100) |
| 52421<sub>(2,7,9,12,14,17)</sub> | (312,100) |
| 52426<sub>(2,7,9,12,15,16)</sub> | (321,120) |
| 52427<sub>(2,7,9,12,15,17)</sub> | (321,120) |
| 52850<sub>(2,7,12,14,16,17)</sub> | (312,100) |
| 52865<sub>(2,7,12,15,16,17)</sub> | (321,120) |
| 53175<sub>(2,8,9,13,16,17)</sub> | (312,000) |
| 53196<sub>(2,8,9,14,16,17)</sub> | (321,020) |
| 53368<sub>(2,8,10,14,17,20)</sub> | (132,100) |
| 53371<sub>(2,8,10,14,18,20)</sub> | (231,000) |
| 54060<sub>(2,9,12,14,16,17)</sub> | (312,100) |
| 54075<sub>(2,9,12,15,16,17)</sub> | (321,120) |
| 54397<sub>(2,10,12,14,17,20)</sub> | (231,020) |
| 54402<sub>(2,10,12,14,19,20)</sub> | (132,120) |
| 55389<sub>(3,4,5,10,13,16)</sub> | (312,010) |
| 55391<sub>(3,4,5,10,13,18)</sub> | (312,010) |
| 55396<sub>(3,4,5,10,14,16)</sub> | (321,000) |
| 55398<sub>(3,4,5,10,14,18)</sub> | (321,000) |
| 55518<sub>(3,4,5,13,16,18)</sub> | (312,010) |
| 55539<sub>(3,4,5,14,16,18)</sub> | (321,000) |
| 56267<sub>(3,4,7,11,15,17)</sub> | (231,120) |
| 56269<sub>(3,4,7,11,15,19)</sub> | (132,220) |
| 56279<sub>(3,4,7,11,17,20)</sub> | (231,120) |
| 56284<sub>(3,4,7,11,19,20)</sub> | (132,220) |
| 56379<sub>(3,4,7,15,17,20)</sub> | (231,120) |
| 56384<sub>(3,4,7,15,19,20)</sub> | (132,220) |
| 57008<sub>(3,4,10,13,16,18)</sub> | (312,010) |
| 57029<sub>(3,4,10,14,16,18)</sub> | (321,000) |
| 57170<sub>(3,4,11,15,17,20)</sub> | (231,120) |
| 57175<sub>(3,4,11,15,19,20)</sub> | (132,220) |
| 58321<sub>(3,5,8,10,14,16)</sub> | (312,110) |
| 58323<sub>(3,5,8,10,14,18)</sub> | (312,110) |
| 58327<sub>(3,5,8,10,15,16)</sub> | (321,100) |
| 58329<sub>(3,5,8,10,15,18)</sub> | (321,100) |
| 58464<sub>(3,5,8,14,16,18)</sub> | (312,110) |
| 58479<sub>(3,5,8,15,16,18)</sub> | (321,100) |
| 58780<sub>(3,5,10,12,13,16)</sub> | (321,200) |
| 58782<sub>(3,5,10,12,13,18)</sub> | (321,200) |
| 58793<sub>(3,5,10,12,15,16)</sub> | (312,210) |
| 58795<sub>(3,5,10,12,15,18)</sub> | (312,210) |
| 59032<sub>(3,5,12,13,16,18)</sub> | (321,200) |
| 59068<sub>(3,5,12,15,16,18)</sub> | (312,210) |
| 60740<sub>(3,7,8,11,15,18)</sub> | (132,210) |
| 60741<sub>(3,7,8,11,15,19)</sub> | (231,110) |
| 60754<sub>(3,7,8,11,18,20)</sub> | (132,210) |
| 60756<sub>(3,7,8,11,19,20)</sub> | (231,110) |
| 60854<sub>(3,7,8,15,18,20)</sub> | (132,210) |
| 60856<sub>(3,7,8,15,19,20)</sub> | (231,110) |
| 61280<sub>(3,7,11,12,15,17)</sub> | (132,200) |
| 61281<sub>(3,7,11,12,15,18)</sub> | (231,100) |
| 61292<sub>(3,7,11,12,17,20)</sub> | (132,200) |
| 61295<sub>(3,7,11,12,18,20)</sub> | (231,100) |
| 61440<sub>(3,7,12,15,17,20)</sub> | (132,200) |
| 61443<sub>(3,7,12,15,18,20)</sub> | (231,100) |
| 61930<sub>(3,8,10,14,16,18)</sub> | (312,110) |
| 61945<sub>(3,8,10,15,16,18)</sub> | (321,100) |
| 62074<sub>(3,8,11,15,18,20)</sub> | (132,210) |
| 62076<sub>(3,8,11,15,19,20)</sub> | (231,110) |
| 62938<sub>(3,10,12,13,16,18)</sub> | (321,200) |
| 62974<sub>(3,10,12,15,16,18)</sub> | (312,210) |
| 63190<sub>(3,11,12,15,17,20)</sub> | (132,200) |
| 63193<sub>(3,11,12,15,18,20)</sub> | (231,100) |
| 64857<sub>(4,5,9,13,17,20)</sub> | (132,000) |
| 64860<sub>(4,5,9,13,18,20)</sub> | (231,200) |
| 65016<sub>(4,5,10,13,16,18)</sub> | (312,010) |
| 65037<sub>(4,5,10,14,16,18)</sub> | (321,000) |
| 66411<sub>(4,6,10,14,18,20)</sub> | (132,110) |
| 66413<sub>(4,6,10,14,19,20)</sub> | (231,010) |
| 66523<sub>(4,6,11,14,16,19)</sub> | (312,120) |
| 66538<sub>(4,6,11,15,16,19)</sub> | (321,110) |
| 67216<sub>(4,7,9,13,16,17)</sub> | (321,220) |
| 67252<sub>(4,7,9,15,16,17)</sub> | (312,200) |
| 67544<sub>(4,7,11,15,17,20)</sub> | (231,120) |
| 67549<sub>(4,7,11,15,19,20)</sub> | (132,220) |
| 69829<sub>(5,6,7,8,13,17)</sub> | (123,020) |
| 69831<sub>(5,6,7,8,13,19)</sub> | (213,220) |
| 69836<sub>(5,6,7,8,14,17)</sub> | (213,000) |
| 69837<sub>(5,6,7,8,14,18)</sub> | (123,100) |
| 69843<sub>(5,6,7,8,15,18)</sub> | (213,110) |
| 69844<sub>(5,6,7,8,15,19)</sub> | (123,210) |
| 70085<sub>(5,6,7,13,17,21)</sub> | (123,020) |
| 70090<sub>(5,6,7,13,19,21)</sub> | (213,220) |
| 70106<sub>(5,6,7,14,17,21)</sub> | (213,000) |
| 70109<sub>(5,6,7,14,18,21)</sub> | (123,100) |
| 70124<sub>(5,6,7,15,18,21)</sub> | (213,110) |
| 70126<sub>(5,6,7,15,19,21)</sub> | (123,210) |
| 70371<sub>(5,6,8,13,17,21)</sub> | (123,020) |
| 70376<sub>(5,6,8,13,19,21)</sub> | (213,220) |
| 70392<sub>(5,6,8,14,17,21)</sub> | (213,000) |
| 70395<sub>(5,6,8,14,18,21)</sub> | (123,100) |
| 70410<sub>(5,6,8,15,18,21)</sub> | (213,110) |
| 70412<sub>(5,6,8,15,19,21)</sub> | (123,210) |
| 71372<sub>(5,7,8,13,17,21)</sub> | (123,020) |
| 71377<sub>(5,7,8,13,19,21)</sub> | (213,220) |
| 71393<sub>(5,7,8,14,17,21)</sub> | (213,000) |
| 71396<sub>(5,7,8,14,18,21)</sub> | (123,100) |
| 71411<sub>(5,7,8,15,18,21)</sub> | (213,110) |
| 71413<sub>(5,7,8,15,19,21)</sub> | (123,210) |
| 72306<sub>(5,8,9,13,17,20)</sub> | (231,220) |
| 72311<sub>(5,8,9,13,19,20)</sub> | (132,020) |
| 72486<sub>(5,8,10,14,16,18)</sub> | (312,110) |
| 72501<sub>(5,8,10,15,16,18)</sub> | (321,100) |
| 73173<sub>(5,9,12,13,18,20)</sub> | (132,010) |
| 73175<sub>(5,9,12,13,19,20)</sub> | (231,210) |
| 73494<sub>(5,10,12,13,16,18)</sub> | (321,200) |
| 73530<sub>(5,10,12,15,16,18)</sub> | (312,210) |
| 74375<sub>(6,7,8,13,17,21)</sub> | (123,020) |
| 74380<sub>(6,7,8,13,19,21)</sub> | (213,220) |
| 74396<sub>(6,7,8,14,17,21)</sub> | (213,000) |
| 74399<sub>(6,7,8,14,18,21)</sub> | (123,100) |
| 74414<sub>(6,7,8,15,18,21)</sub> | (213,110) |
| 74416<sub>(6,7,8,15,19,21)</sub> | (123,210) |
| 75495<sub>(6,8,10,14,17,20)</sub> | (132,100) |
| 75498<sub>(6,8,10,14,18,20)</sub> | (231,000) |
| 75589<sub>(6,8,11,13,16,19)</sub> | (321,210) |
| 75625<sub>(6,8,11,15,16,19)</sub> | (312,220) |
| 76524<sub>(6,10,12,14,17,20)</sub> | (231,020) |
| 76529<sub>(6,10,12,14,19,20)</sub> | (132,120) |
| 76708<sub>(6,11,12,13,16,19)</sub> | (312,020) |
| 76729<sub>(6,11,12,14,16,19)</sub> | (321,010) |
| 77304<sub>(7,8,9,13,16,17)</sub> | (312,000) |
| 77325<sub>(7,8,9,14,16,17)</sub> | (321,020) |
| 77635<sub>(7,8,11,15,18,20)</sub> | (132,210) |
| 77637<sub>(7,8,11,15,19,20)</sub> | (231,110) |
| 78189<sub>(7,9,12,14,16,17)</sub> | (312,100) |
| 78204<sub>(7,9,12,15,16,17)</sub> | (321,120) |
| 78751<sub>(7,11,12,15,17,20)</sub> | (132,200) |
| 78754<sub>(7,11,12,15,18,20)</sub> | (231,100) |
| 80448<sub>(9,10,11,12,13,18)</sub> | (213,210) |
| 80449<sub>(9,10,11,12,13,19)</sub> | (123,010) |
| 80454<sub>(9,10,11,12,14,17)</sub> | (123,120) |
| 80456<sub>(9,10,11,12,14,19)</sub> | (213,020) |
| 80460<sub>(9,10,11,12,15,17)</sub> | (213,100) |
| 80461<sub>(9,10,11,12,15,18)</sub> | (123,200) |
| 80504<sub>(9,10,11,13,18,21)</sub> | (213,210) |
| 80506<sub>(9,10,11,13,19,21)</sub> | (123,010) |
| 80522<sub>(9,10,11,14,17,21)</sub> | (123,120) |
| 80527<sub>(9,10,11,14,19,21)</sub> | (213,020) |
| 80537<sub>(9,10,11,15,17,21)</sub> | (213,100) |
| 80540<sub>(9,10,11,15,18,21)</sub> | (123,200) |
| 80588<sub>(9,10,12,13,18,21)</sub> | (213,210) |
| 80590<sub>(9,10,12,13,19,21)</sub> | (123,010) |
| 80606<sub>(9,10,12,14,17,21)</sub> | (123,120) |
| 80611<sub>(9,10,12,14,19,21)</sub> | (213,020) |
| 80621<sub>(9,10,12,15,17,21)</sub> | (213,100) |
| 80624<sub>(9,10,12,15,18,21)</sub> | (123,200) |
| 80798<sub>(9,11,12,13,18,21)</sub> | (213,210) |
| 80800<sub>(9,11,12,13,19,21)</sub> | (123,010) |
| 80816<sub>(9,11,12,14,17,21)</sub> | (123,120) |
| 80821<sub>(9,11,12,14,19,21)</sub> | (213,020) |
| 80831<sub>(9,11,12,15,17,21)</sub> | (213,100) |
| 80834<sub>(9,11,12,15,18,21)</sub> | (123,200) |
| 81260<sub>(10,11,12,13,18,21)</sub> | (213,210) |
| 81262<sub>(10,11,12,13,19,21)</sub> | (123,010) |
| 81278<sub>(10,11,12,14,17,21)</sub> | (123,120) |
| 81283<sub>(10,11,12,14,19,21)</sub> | (213,020) |
| 81293<sub>(10,11,12,15,17,21)</sub> | (213,100) |
| 81296<sub>(10,11,12,15,18,21)</sub> | (123,200) |
| 82777<sub>(1,2,3,4,13,17,21)</sub> | (213,200) |
| 82780<sub>(1,2,3,4,13,18,21)</sub> | (123,000) |
| 82801<sub>(1,2,3,4,14,18,21)</sub> | (213,010) |
| 82803<sub>(1,2,3,4,14,19,21)</sub> | (123,110) |
| 82813<sub>(1,2,3,4,15,17,21)</sub> | (123,220) |
| 82818<sub>(1,2,3,4,15,19,21)</sub> | (213,120) |
| 103617<sub>(1,4,5,9,13,17,20)</sub> | (132,000) |
| 103620<sub>(1,4,5,9,13,18,20)</sub> | (231,200) |
| 105283<sub>(1,4,6,11,14,16,19)</sub> | (312,120) |
| 105298<sub>(1,4,6,11,15,16,19)</sub> | (321,110) |
| 111066<sub>(1,5,8,9,13,17,20)</sub> | (231,220) |
| 111071<sub>(1,5,8,9,13,19,20)</sub> | (132,020) |
| 111933<sub>(1,5,9,12,13,18,20)</sub> | (132,010) |
| 111935<sub>(1,5,9,12,13,19,20)</sub> | (231,210) |
| 114349<sub>(1,6,8,11,13,16,19)</sub> | (321,210) |
| 114385<sub>(1,6,8,11,15,16,19)</sub> | (312,220) |
| 115468<sub>(1,6,11,12,13,16,19)</sub> | (312,020) |
| 115489<sub>(1,6,11,12,14,16,19)</sub> | (321,010) |
| 132303<sub>(2,4,6,10,14,18,20)</sub> | (132,110) |
| 132305<sub>(2,4,6,10,14,19,20)</sub> | (231,010) |
| 133108<sub>(2,4,7,9,13,16,17)</sub> | (321,220) |
| 133144<sub>(2,4,7,9,15,16,17)</sub> | (312,200) |
| 141387<sub>(2,6,8,10,14,17,20)</sub> | (132,100) |
| 141390<sub>(2,6,8,10,14,18,20)</sub> | (231,000) |
| 142416<sub>(2,6,10,12,14,17,20)</sub> | (231,020) |
| 142421<sub>(2,6,10,12,14,19,20)</sub> | (132,120) |
| 143196<sub>(2,7,8,9,13,16,17)</sub> | (312,000) |
| 143217<sub>(2,7,8,9,14,16,17)</sub> | (321,020) |
| 144081<sub>(2,7,9,12,14,16,17)</sub> | (312,100) |
| 144096<sub>(2,7,9,12,15,16,17)</sub> | (321,120) |
| 149472<sub>(3,4,5,10,13,16,18)</sub> | (312,010) |
| 149493<sub>(3,4,5,10,14,16,18)</sub> | (321,000) |
| 152000<sub>(3,4,7,11,15,17,20)</sub> | (231,120) |
| 152005<sub>(3,4,7,11,15,19,20)</sub> | (132,220) |
| 156942<sub>(3,5,8,10,14,16,18)</sub> | (312,110) |
| 156957<sub>(3,5,8,10,15,16,18)</sub> | (321,100) |
| 157950<sub>(3,5,10,12,13,16,18)</sub> | (321,200) |
| 157986<sub>(3,5,10,12,15,16,18)</sub> | (312,210) |
| 162091<sub>(3,7,8,11,15,18,20)</sub> | (132,210) |
| 162093<sub>(3,7,8,11,15,19,20)</sub> | (231,110) |
| 163207<sub>(3,7,11,12,15,17,20)</sub> | (132,200) |
| 163210<sub>(3,7,11,12,15,18,20)</sub> | (231,100) |
| 179215<sub>(5,6,7,8,13,17,21)</sub> | (123,020) |
| 179220<sub>(5,6,7,8,13,19,21)</sub> | (213,220) |
| 179236<sub>(5,6,7,8,14,17,21)</sub> | (213,000) |
| 179239<sub>(5,6,7,8,14,18,21)</sub> | (123,100) |
| 179254<sub>(5,6,7,8,15,18,21)</sub> | (213,110) |
| 179256<sub>(5,6,7,8,15,19,21)</sub> | (123,210) |
| 196748<sub>(9,10,11,12,13,18,21)</sub> | (213,210) |
| 196750<sub>(9,10,11,12,13,19,21)</sub> | (123,010) |
| 196766<sub>(9,10,11,12,14,17,21)</sub> | (123,120) |
| 196771<sub>(9,10,11,12,14,19,21)</sub> | (213,020) |
| 196781<sub>(9,10,11,12,15,17,21)</sub> | (213,100) |
| 196784<sub>(9,10,11,12,15,18,21)</sub> | (123,200) |

</details>

### Group 64\*

**Representative** $1705_{(1,2,14,15)}$

The admissible coefficient vectors are

- $(-1,-1-2\omega,1+\omega),\quad (-2/3-1/3\omega,-\omega,2/3+1/3\omega),\quad (-1/3+1/3\omega,\omega^2,1/3+2/3\omega)$,
- $(-1/3-2/3\omega,1,-2/3-1/3\omega),\quad (1/3+2/3\omega,-1,-1/3-2/3\omega),\quad (-\omega,2+\omega,-1)$,
- $(1/3-1/3\omega,1+\omega,-1/3+1/3\omega),\quad (2/3+1/3\omega,\omega,1/3-1/3\omega),\quad (1+\omega,-1+\omega,-\omega)$.

<details>
<summary>Show 53 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 1723<sub>(1,2,17,18)</sub> | (213,120) |
| 1850<sub>(1,3,13,14)</sub> | (123,220) |
| 1877<sub>(1,3,17,19)</sub> | (213,010) |
| 1907<sub>(1,4,6,12)</sub> | (312,220) |
| 1931<sub>(1,4,8,9)</sub> | (132,010) |
| 2054<sub>(1,5,8,12)</sub> | (132,000) |
| 2132<sub>(1,5,17,18)</sub> | (231,210) |
| 2212<sub>(1,6,13,15)</sub> | (321,010) |
| 2361<sub>(1,8,11,12)</sub> | (312,120) |
| 2476<sub>(1,9,18,19)</sub> | (231,220) |
| 2554<sub>(1,11,14,15)</sub> | (321,210) |
| 2820<sub>(2,3,13,15)</sub> | (123,110) |
| 2849<sub>(2,3,18,19)</sub> | (213,200) |
| 2890<sub>(2,4,7,12)</sub> | (312,000) |
| 2901<sub>(2,4,8,10)</sub> | (132,120) |
| 3128<sub>(2,6,8,12)</sub> | (132,110) |
| 3210<sub>(2,6,18,19)</sub> | (231,020) |
| 3271<sub>(2,7,13,14)</sub> | (321,120) |
| 3309<sub>(2,8,9,12)</sub> | (312,200) |
| 3416<sub>(2,9,13,15)</sub> | (321,020) |
| 3497<sub>(2,10,17,19)</sub> | (231,000) |
| 3677<sub>(3,4,5,12)</sub> | (312,110) |
| 3718<sub>(3,4,8,11)</sub> | (132,200) |
| 3899<sub>(3,5,14,15)</sub> | (321,200) |
| 4035<sub>(3,7,8,12)</sub> | (132,220) |
| 4114<sub>(3,7,17,19)</sub> | (231,100) |
| 4136<sub>(3,8,10,12)</sub> | (312,010) |
| 4286<sub>(3,10,13,14)</sub> | (321,100) |
| 4357<sub>(3,11,17,18)</sub> | (231,110) |
| 4517<sub>(4,5,8,10)</sub> | (312,210) |
| 4531<sub>(4,5,9,12)</sub> | (132,020) |
| 4623<sub>(4,6,8,11)</sub> | (312,020) |
| 4647<sub>(4,6,10,12)</sub> | (132,100) |
| 4712<sub>(4,7,8,9)</sub> | (312,100) |
| 4748<sub>(4,7,11,12)</sub> | (132,210) |
| 5244<sub>(5,6,14,15)</sub> | (123,020) |
| 5263<sub>(5,6,17,19)</sub> | (213,110) |
| 5327<sub>(5,7,13,14)</sub> | (123,210) |
| 5357<sub>(5,7,18,19)</sub> | (213,000) |
| 5498<sub>(5,9,17,19)</sub> | (231,200) |
| 5527<sub>(5,10,13,15)</sub> | (321,000) |
| 5783<sub>(6,7,13,15)</sub> | (123,100) |
| 5808<sub>(6,7,17,18)</sub> | (213,220) |
| 6007<sub>(6,10,17,18)</sub> | (231,010) |
| 6026<sub>(6,11,13,14)</sub> | (321,110) |
| 6298<sub>(7,9,14,15)</sub> | (321,220) |
| 6420<sub>(7,11,18,19)</sub> | (231,120) |
| 6859<sub>(9,10,14,15)</sub> | (123,010) |
| 6881<sub>(9,10,18,19)</sub> | (213,100) |
| 6896<sub>(9,11,13,14)</sub> | (123,200) |
| 6922<sub>(9,11,17,18)</sub> | (213,020) |
| 7062<sub>(10,11,13,15)</sub> | (123,120) |
| 7088<sub>(10,11,17,19)</sub> | (213,210) |

</details>

### Group 65\*

**Representative** $1712_{(1,2,15,16)}$

```math
F(\{1,2,15,16\})=\{(\omega^2,-2\omega,1+\omega),\,(\omega,-2,-\omega),\,(1,2+2\omega,-1)\}.
```

<details>
<summary>Show 53 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 1728<sub>(1,2,18,20)</sub> | (213,120) |
| 1859<sub>(1,3,14,16)</sub> | (123,220) |
| 1878<sub>(1,3,17,20)</sub> | (213,010) |
| 2100<sub>(1,5,12,16)</sub> | (132,000) |
| 2135<sub>(1,5,17,21)</sub> | (231,210) |
| 2209<sub>(1,6,12,20)</sub> | (312,220) |
| 2231<sub>(1,6,15,21)</sub> | (321,010) |
| 2344<sub>(1,8,9,16)</sub> | (132,010) |
| 2369<sub>(1,8,11,20)</sub> | (312,120) |
| 2478<sub>(1,9,18,21)</sub> | (231,220) |
| 2560<sub>(1,11,14,21)</sub> | (321,210) |
| 2821<sub>(2,3,13,16)</sub> | (123,110) |
| 2852<sub>(2,3,19,20)</sub> | (213,200) |
| 3174<sub>(2,6,12,16)</sub> | (132,110) |
| 3212<sub>(2,6,18,21)</sub> | (231,020) |
| 3269<sub>(2,7,12,20)</sub> | (312,000) |
| 3278<sub>(2,7,13,21)</sub> | (321,120) |
| 3317<sub>(2,8,9,20)</sub> | (312,200) |
| 3324<sub>(2,8,10,16)</sub> | (132,120) |
| 3435<sub>(2,9,15,21)</sub> | (321,020) |
| 3504<sub>(2,10,19,21)</sub> | (231,000) |
| 3889<sub>(3,5,12,20)</sub> | (312,110) |
| 3905<sub>(3,5,14,21)</sub> | (321,200) |
| 4081<sub>(3,7,12,16)</sub> | (132,220) |
| 4121<sub>(3,7,19,21)</sub> | (231,100) |
| 4144<sub>(3,8,10,20)</sub> | (312,010) |
| 4150<sub>(3,8,11,16)</sub> | (132,200) |
| 4293<sub>(3,10,13,21)</sub> | (321,100) |
| 4360<sub>(3,11,17,21)</sub> | (231,110) |
| 4535<sub>(4,5,9,16)</sub> | (132,020) |
| 4550<sub>(4,5,10,20)</sub> | (312,210) |
| 4651<sub>(4,6,10,16)</sub> | (132,100) |
| 4665<sub>(4,6,11,20)</sub> | (312,020) |
| 4735<sub>(4,7,9,20)</sub> | (312,100) |
| 4752<sub>(4,7,11,16)</sub> | (132,210) |
| 5251<sub>(5,6,15,16)</sub> | (123,020) |
| 5264<sub>(5,6,17,20)</sub> | (213,110) |
| 5336<sub>(5,7,14,16)</sub> | (123,210) |
| 5360<sub>(5,7,19,20)</sub> | (213,000) |
| 5505<sub>(5,9,19,21)</sub> | (231,200) |
| 5546<sub>(5,10,15,21)</sub> | (321,000) |
| 5784<sub>(6,7,13,16)</sub> | (123,100) |
| 5813<sub>(6,7,18,20)</sub> | (213,220) |
| 6010<sub>(6,10,17,21)</sub> | (231,010) |
| 6033<sub>(6,11,13,21)</sub> | (321,110) |
| 6304<sub>(7,9,14,21)</sub> | (321,220) |
| 6422<sub>(7,11,18,21)</sub> | (231,120) |
| 6866<sub>(9,10,15,16)</sub> | (123,010) |
| 6884<sub>(9,10,19,20)</sub> | (213,100) |
| 6905<sub>(9,11,14,16)</sub> | (123,200) |
| 6927<sub>(9,11,18,20)</sub> | (213,020) |
| 7063<sub>(10,11,13,16)</sub> | (123,120) |
| 7089<sub>(10,11,17,20)</sub> | (213,210) |

</details>

### Group 66\*

**Representative** $1716_{(1,2,15,20)}$

The admissible coefficient vectors are

- $(-4/3-2/3\omega,\omega^2,1/3-1/3\omega),\quad (-1,\omega^2,1),\quad (-2/3+2/3\omega,\omega^2,2/3+1/3\omega)$,
- $(-2/3-1/3\omega,\omega^2,-1/3-2/3\omega),\quad (-1/3+1/3\omega,\omega^2,1/3+2/3\omega),\quad (-2/3-4/3\omega,1,-1/3+1/3\omega)$,
- $(-1/3-2/3\omega,1,-2/3-1/3\omega),\quad (1/3+2/3\omega,\omega,-1/3+1/3\omega),\quad (2/3+4/3\omega,\omega,-2/3-1/3\omega)$,
- $(-\omega,1,\omega),\quad (1/3-1/3\omega,1,2/3+1/3\omega),\quad (2/3+1/3\omega,\omega,1/3-1/3\omega)$,
- $(1+\omega,\omega,\omega^2),\quad (2/3-2/3\omega,1,1/3+2/3\omega),\quad (4/3+2/3\omega,\omega,-1/3-2/3\omega)$.

<details>
<summary>Show 53 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 1719<sub>(1,2,16,18)</sub> | (213,120) |
| 1863<sub>(1,3,14,20)</sub> | (123,220) |
| 1871<sub>(1,3,16,17)</sub> | (213,010) |
| 2105<sub>(1,5,12,21)</sub> | (132,000) |
| 2127<sub>(1,5,16,17)</sub> | (231,210) |
| 2210<sub>(1,6,12,21)</sub> | (312,220) |
| 2230<sub>(1,6,15,20)</sub> | (321,010) |
| 2349<sub>(1,8,9,21)</sub> | (132,010) |
| 2370<sub>(1,8,11,21)</sub> | (312,120) |
| 2468<sub>(1,9,16,18)</sub> | (231,220) |
| 2559<sub>(1,11,14,20)</sub> | (321,210) |
| 2825<sub>(2,3,13,20)</sub> | (123,110) |
| 2842<sub>(2,3,16,19)</sub> | (213,200) |
| 3179<sub>(2,6,12,21)</sub> | (132,110) |
| 3202<sub>(2,6,16,18)</sub> | (231,020) |
| 3270<sub>(2,7,12,21)</sub> | (312,000) |
| 3277<sub>(2,7,13,20)</sub> | (321,120) |
| 3318<sub>(2,8,9,21)</sub> | (312,200) |
| 3329<sub>(2,8,10,21)</sub> | (132,120) |
| 3434<sub>(2,9,15,20)</sub> | (321,020) |
| 3493<sub>(2,10,16,19)</sub> | (231,000) |
| 3890<sub>(3,5,12,21)</sub> | (312,110) |
| 3904<sub>(3,5,14,20)</sub> | (321,200) |
| 4086<sub>(3,7,12,21)</sub> | (132,220) |
| 4110<sub>(3,7,16,19)</sub> | (231,100) |
| 4145<sub>(3,8,10,21)</sub> | (312,010) |
| 4155<sub>(3,8,11,21)</sub> | (132,200) |
| 4292<sub>(3,10,13,20)</sub> | (321,100) |
| 4352<sub>(3,11,16,17)</sub> | (231,110) |
| 4540<sub>(4,5,9,21)</sub> | (132,020) |
| 4551<sub>(4,5,10,21)</sub> | (312,210) |
| 4656<sub>(4,6,10,21)</sub> | (132,100) |
| 4666<sub>(4,6,11,21)</sub> | (312,020) |
| 4736<sub>(4,7,9,21)</sub> | (312,100) |
| 4757<sub>(4,7,11,21)</sub> | (132,210) |
| 5255<sub>(5,6,15,20)</sub> | (123,020) |
| 5257<sub>(5,6,16,17)</sub> | (213,110) |
| 5340<sub>(5,7,14,20)</sub> | (123,210) |
| 5350<sub>(5,7,16,19)</sub> | (213,000) |
| 5494<sub>(5,9,16,19)</sub> | (231,200) |
| 5545<sub>(5,10,15,20)</sub> | (321,000) |
| 5788<sub>(6,7,13,20)</sub> | (123,100) |
| 5804<sub>(6,7,16,18)</sub> | (213,220) |
| 6002<sub>(6,10,16,17)</sub> | (231,010) |
| 6032<sub>(6,11,13,20)</sub> | (321,110) |
| 6303<sub>(7,9,14,20)</sub> | (321,220) |
| 6412<sub>(7,11,16,18)</sub> | (231,120) |
| 6870<sub>(9,10,15,20)</sub> | (123,010) |
| 6874<sub>(9,10,16,19)</sub> | (213,100) |
| 6909<sub>(9,11,14,20)</sub> | (123,200) |
| 6918<sub>(9,11,16,18)</sub> | (213,020) |
| 7067<sub>(10,11,13,20)</sub> | (123,120) |
| 7082<sub>(10,11,16,17)</sub> | (213,210) |

</details>

### Group 67\*

**Representative** $1721_{(1,2,16,20)}$

The admissible coefficient vectors are

- $(\omega^2,\omega^2,-\omega),\quad (\omega^2,1,-1),\quad (\omega,\omega^2,1+\omega)$,
- $(\omega,\omega,-1),\quad (1,\omega,-\omega),\quad (1,1,1+\omega)$.

| Member | $\tau$ |
|:---|:---:|
| 1874<sub>(1,3,16,20)</sub> | (123,220) |
| 2131<sub>(1,5,16,21)</sub> | (132,000) |
| 2246<sub>(1,6,20,21)</sub> | (312,220) |
| 2471<sub>(1,9,16,21)</sub> | (132,010) |
| 2581<sub>(1,11,20,21)</sub> | (312,120) |
| 2843<sub>(2,3,16,20)</sub> | (123,110) |
| 3205<sub>(2,6,16,21)</sub> | (132,110) |
| 3306<sub>(2,7,20,21)</sub> | (312,000) |
| 3450<sub>(2,9,20,21)</sub> | (312,200) |
| 3495<sub>(2,10,16,21)</sub> | (132,120) |
| 3926<sub>(3,5,20,21)</sub> | (312,110) |
| 4112<sub>(3,7,16,21)</sub> | (132,220) |
| 4321<sub>(3,10,20,21)</sub> | (312,010) |
| 4356<sub>(3,11,16,21)</sub> | (132,200) |
| 5260<sub>(5,6,16,20)</sub> | (123,020) |
| 5351<sub>(5,7,16,20)</sub> | (123,210) |
| 5496<sub>(5,9,16,21)</sub> | (132,020) |
| 5561<sub>(5,10,20,21)</sub> | (312,210) |
| 5806<sub>(6,7,16,20)</sub> | (123,100) |
| 6006<sub>(6,10,16,21)</sub> | (132,100) |
| 6061<sub>(6,11,20,21)</sub> | (312,020) |
| 6325<sub>(7,9,20,21)</sub> | (312,100) |
| 6415<sub>(7,11,16,21)</sub> | (132,210) |
| 6875<sub>(9,10,16,20)</sub> | (123,010) |
| 6920<sub>(9,11,16,20)</sub> | (123,200) |
| 7085<sub>(10,11,16,20)</sub> | (123,120) |

### Group 68\*

**Representative** $1917_{(1,4,7,8)}$

The admissible coefficient vectors are

- $(-1,-1,-1-2\omega),\quad (-1,-1,-\omega),\quad (-1,-1,1-\omega)$,
- $(-\omega,-\omega,1+2\omega),\quad (-\omega,-\omega,1+\omega),\quad (-\omega,-\omega,2+\omega)$,
- $(1+\omega,1+\omega,-2-\omega),\quad (1+\omega,1+\omega,-1+\omega),\quad (1+\omega,1+\omega,-1)$.

| Member | $\tau$ |
|:---|:---:|
| 1957<sub>(1,4,10,12)</sub> | (123,120) |
| 2303<sub>(1,7,13,15)</sub> | (132,210) |
| 2329<sub>(1,7,17,19)</sub> | (312,120) |
| 2501<sub>(1,10,13,14)</sub> | (132,000) |
| 2531<sub>(1,10,18,19)</sub> | (312,210) |
| 2857<sub>(2,4,5,8)</sub> | (123,110) |
| 2936<sub>(2,4,11,12)</sub> | (123,200) |
| 3075<sub>(2,5,13,14)</sub> | (132,020) |
| 3101<sub>(2,5,17,18)</sub> | (312,200) |
| 3523<sub>(2,11,14,15)</sub> | (132,110) |
| 3542<sub>(2,11,17,19)</sub> | (312,020) |
| 3688<sub>(3,4,6,8)</sub> | (123,220) |
| 3731<sub>(3,4,9,12)</sub> | (123,010) |
| 4004<sub>(3,6,14,15)</sub> | (132,100) |
| 4026<sub>(3,6,18,19)</sub> | (312,010) |
| 4232<sub>(3,9,13,15)</sub> | (132,220) |
| 4257<sub>(3,9,17,18)</sub> | (312,100) |
| 5386<sub>(5,8,11,12)</sub> | (123,020) |
| 5572<sub>(5,11,13,15)</sub> | (132,200) |
| 5601<sub>(5,11,18,19)</sub> | (312,110) |
| 5820<sub>(6,8,9,12)</sub> | (123,100) |
| 5926<sub>(6,9,13,14)</sub> | (132,010) |
| 5953<sub>(6,9,17,19)</sub> | (312,220) |
| 6195<sub>(7,8,10,12)</sub> | (123,210) |
| 6353<sub>(7,10,14,15)</sub> | (132,120) |
| 6371<sub>(7,10,17,18)</sub> | (312,000) |

### Group 69\*

**Representative** $1922_{(1,4,7,13)}$

```math
F(\{1,4,7,13\})=\{(-1,-1,-\omega),\,(-\omega,-\omega,1+\omega),\,(1+\omega,1+\omega,-1)\}.
```

<details>
<summary>Show 1,160 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 1928<sub>(1,4,7,19)</sub> | (123,000) |
| 1935<sub>(1,4,8,13)</sub> | (123,000) |
| 1937<sub>(1,4,8,15)</sub> | (123,000) |
| 1939<sub>(1,4,8,17)</sub> | (123,000) |
| 1941<sub>(1,4,8,19)</sub> | (123,000) |
| 1958<sub>(1,4,10,13)</sub> | (123,120) |
| 1964<sub>(1,4,10,19)</sub> | (123,120) |
| 1977<sub>(1,4,12,13)</sub> | (123,120) |
| 1978<sub>(1,4,12,14)</sub> | (123,120) |
| 1982<sub>(1,4,12,18)</sub> | (123,120) |
| 1983<sub>(1,4,12,19)</sub> | (123,120) |
| 1986<sub>(1,4,13,14)</sub> | (123,120) |
| 1987<sub>(1,4,13,15)</sub> | (123,000) |
| 2013<sub>(1,4,17,19)</sub> | (123,000) |
| 2016<sub>(1,4,18,19)</sub> | (123,120) |
| 2253<sub>(1,7,8,15)</sub> | (123,000) |
| 2255<sub>(1,7,8,17)</sub> | (123,000) |
| 2307<sub>(1,7,13,19)</sub> | (123,000) |
| 2318<sub>(1,7,15,17)</sub> | (123,000) |
| 2381<sub>(1,8,13,15)</sub> | (123,000) |
| 2407<sub>(1,8,17,19)</sub> | (123,000) |
| 2493<sub>(1,10,12,14)</sub> | (123,120) |
| 2497<sub>(1,10,12,18)</sub> | (123,120) |
| 2506<sub>(1,10,13,19)</sub> | (123,120) |
| 2512<sub>(1,10,14,18)</sub> | (123,120) |
| 2582<sub>(1,12,13,14)</sub> | (123,120) |
| 2612<sub>(1,12,18,19)</sub> | (123,120) |
| 2621<sub>(1,13,14,18)</sub> | (123,120) |
| 2622<sub>(1,13,14,19)</sub> | (123,120) |
| 2626<sub>(1,13,15,17)</sub> | (123,000) |
| 2628<sub>(1,13,15,19)</sub> | (123,000) |
| 2637<sub>(1,13,17,19)</sub> | (123,000) |
| 2640<sub>(1,13,18,19)</sub> | (123,120) |
| 2661<sub>(1,14,18,19)</sub> | (123,120) |
| 2673<sub>(1,15,17,19)</sub> | (123,000) |
| 2863<sub>(2,4,5,14)</sub> | (123,110) |
| 2866<sub>(2,4,5,17)</sub> | (123,110) |
| 2904<sub>(2,4,8,13)</sub> | (123,110) |
| 2905<sub>(2,4,8,14)</sub> | (123,110) |
| 2908<sub>(2,4,8,17)</sub> | (123,110) |
| 2909<sub>(2,4,8,18)</sub> | (123,110) |
| 2938<sub>(2,4,11,14)</sub> | (123,200) |
| 2941<sub>(2,4,11,17)</sub> | (123,200) |
| 2947<sub>(2,4,12,14)</sub> | (123,200) |
| 2948<sub>(2,4,12,15)</sub> | (123,200) |
| 2950<sub>(2,4,12,17)</sub> | (123,200) |
| 2952<sub>(2,4,12,19)</sub> | (123,200) |
| 2955<sub>(2,4,13,14)</sub> | (123,110) |
| 2963<sub>(2,4,14,15)</sub> | (123,200) |
| 2981<sub>(2,4,17,18)</sub> | (123,110) |
| 2982<sub>(2,4,17,19)</sub> | (123,200) |
| 3024<sub>(2,5,8,13)</sub> | (123,110) |
| 3029<sub>(2,5,8,18)</sub> | (123,110) |
| 3079<sub>(2,5,13,18)</sub> | (123,110) |
| 3085<sub>(2,5,14,17)</sub> | (123,110) |
| 3349<sub>(2,8,13,14)</sub> | (123,110) |
| 3375<sub>(2,8,17,18)</sub> | (123,110) |
| 3508<sub>(2,11,12,15)</sub> | (123,200) |
| 3512<sub>(2,11,12,19)</sub> | (123,200) |
| 3525<sub>(2,11,14,17)</sub> | (123,200) |
| 3533<sub>(2,11,15,19)</sub> | (123,200) |
| 3559<sub>(2,12,14,15)</sub> | (123,200) |
| 3578<sub>(2,12,17,19)</sub> | (123,200) |
| 3589<sub>(2,13,14,17)</sub> | (123,110) |
| 3590<sub>(2,13,14,18)</sub> | (123,110) |
| 3605<sub>(2,13,17,18)</sub> | (123,110) |
| 3616<sub>(2,14,15,17)</sub> | (123,200) |
| 3618<sub>(2,14,15,19)</sub> | (123,200) |
| 3626<sub>(2,14,17,18)</sub> | (123,110) |
| 3627<sub>(2,14,17,19)</sub> | (123,200) |
| 3642<sub>(2,15,17,19)</sub> | (123,200) |
| 3695<sub>(3,4,6,15)</sub> | (123,220) |
| 3698<sub>(3,4,6,18)</sub> | (123,220) |
| 3721<sub>(3,4,8,14)</sub> | (123,220) |
| 3722<sub>(3,4,8,15)</sub> | (123,220) |
| 3725<sub>(3,4,8,18)</sub> | (123,220) |
| 3726<sub>(3,4,8,19)</sub> | (123,220) |
| 3734<sub>(3,4,9,15)</sub> | (123,010) |
| 3737<sub>(3,4,9,18)</sub> | (123,010) |
| 3762<sub>(3,4,12,13)</sub> | (123,010) |
| 3764<sub>(3,4,12,15)</sub> | (123,010) |
| 3766<sub>(3,4,12,17)</sub> | (123,010) |
| 3767<sub>(3,4,12,18)</sub> | (123,010) |
| 3772<sub>(3,4,13,15)</sub> | (123,010) |
| 3779<sub>(3,4,14,15)</sub> | (123,220) |
| 3797<sub>(3,4,17,18)</sub> | (123,010) |
| 3801<sub>(3,4,18,19)</sub> | (123,220) |
| 3946<sub>(3,6,8,14)</sub> | (123,220) |
| 3951<sub>(3,6,8,19)</sub> | (123,220) |
| 4008<sub>(3,6,14,19)</sub> | (123,220) |
| 4013<sub>(3,6,15,18)</sub> | (123,220) |
| 4173<sub>(3,8,14,15)</sub> | (123,220) |
| 4195<sub>(3,8,18,19)</sub> | (123,220) |
| 4222<sub>(3,9,12,13)</sub> | (123,010) |
| 4226<sub>(3,9,12,17)</sub> | (123,010) |
| 4234<sub>(3,9,13,17)</sub> | (123,010) |
| 4248<sub>(3,9,15,18)</sub> | (123,010) |
| 4368<sub>(3,12,13,15)</sub> | (123,010) |
| 4393<sub>(3,12,17,18)</sub> | (123,010) |
| 4411<sub>(3,13,15,17)</sub> | (123,010) |
| 4412<sub>(3,13,15,18)</sub> | (123,010) |
| 4421<sub>(3,13,17,18)</sub> | (123,010) |
| 4433<sub>(3,14,15,18)</sub> | (123,220) |
| 4434<sub>(3,14,15,19)</sub> | (123,220) |
| 4446<sub>(3,14,18,19)</sub> | (123,220) |
| 4457<sub>(3,15,17,18)</sub> | (123,010) |
| 4461<sub>(3,15,18,19)</sub> | (123,220) |
| 4520<sub>(4,5,8,13)</sub> | (123,110) |
| 4521<sub>(4,5,8,14)</sub> | (123,110) |
| 4524<sub>(4,5,8,17)</sub> | (123,110) |
| 4525<sub>(4,5,8,18)</sub> | (123,110) |
| 4571<sub>(4,5,13,14)</sub> | (123,110) |
| 4597<sub>(4,5,17,18)</sub> | (123,110) |
| 4626<sub>(4,6,8,14)</sub> | (123,220) |
| 4627<sub>(4,6,8,15)</sub> | (123,220) |
| 4630<sub>(4,6,8,18)</sub> | (123,220) |
| 4631<sub>(4,6,8,19)</sub> | (123,220) |
| 4684<sub>(4,6,14,15)</sub> | (123,220) |
| 4706<sub>(4,6,18,19)</sub> | (123,220) |
| 4716<sub>(4,7,8,13)</sub> | (123,000) |
| 4718<sub>(4,7,8,15)</sub> | (123,000) |
| 4720<sub>(4,7,8,17)</sub> | (123,000) |
| 4722<sub>(4,7,8,19)</sub> | (123,000) |
| 4768<sub>(4,7,13,15)</sub> | (123,000) |
| 4794<sub>(4,7,17,19)</sub> | (123,000) |
| 4849<sub>(4,8,13,18)</sub> | (123,110) |
| 4850<sub>(4,8,13,19)</sub> | (123,000) |
| 4855<sub>(4,8,14,17)</sub> | (123,110) |
| 4857<sub>(4,8,14,19)</sub> | (123,220) |
| 4861<sub>(4,8,15,17)</sub> | (123,000) |
| 4862<sub>(4,8,15,18)</sub> | (123,220) |
| 4902<sub>(4,9,12,13)</sub> | (123,010) |
| 4904<sub>(4,9,12,15)</sub> | (123,010) |
| 4906<sub>(4,9,12,17)</sub> | (123,010) |
| 4907<sub>(4,9,12,18)</sub> | (123,010) |
| 4912<sub>(4,9,13,15)</sub> | (123,010) |
| 4937<sub>(4,9,17,18)</sub> | (123,010) |
| 4957<sub>(4,10,12,13)</sub> | (123,120) |
| 4958<sub>(4,10,12,14)</sub> | (123,120) |
| 4962<sub>(4,10,12,18)</sub> | (123,120) |
| 4963<sub>(4,10,12,19)</sub> | (123,120) |
| 4966<sub>(4,10,13,14)</sub> | (123,120) |
| 4996<sub>(4,10,18,19)</sub> | (123,120) |
| 5003<sub>(4,11,12,14)</sub> | (123,200) |
| 5004<sub>(4,11,12,15)</sub> | (123,200) |
| 5006<sub>(4,11,12,17)</sub> | (123,200) |
| 5008<sub>(4,11,12,19)</sub> | (123,200) |
| 5019<sub>(4,11,14,15)</sub> | (123,200) |
| 5038<sub>(4,11,17,19)</sub> | (123,200) |
| 5050<sub>(4,12,13,17)</sub> | (123,010) |
| 5052<sub>(4,12,13,19)</sub> | (123,120) |
| 5057<sub>(4,12,14,17)</sub> | (123,200) |
| 5058<sub>(4,12,14,18)</sub> | (123,120) |
| 5064<sub>(4,12,15,18)</sub> | (123,010) |
| 5065<sub>(4,12,15,19)</sub> | (123,200) |
| 5085<sub>(4,13,14,17)</sub> | (123,110) |
| 5087<sub>(4,13,14,19)</sub> | (123,120) |
| 5092<sub>(4,13,15,18)</sub> | (123,010) |
| 5093<sub>(4,13,15,19)</sub> | (123,000) |
| 5102<sub>(4,13,17,19)</sub> | (123,000) |
| 5105<sub>(4,13,18,19)</sub> | (123,120) |
| 5112<sub>(4,14,15,17)</sub> | (123,200) |
| 5113<sub>(4,14,15,18)</sub> | (123,220) |
| 5122<sub>(4,14,17,18)</sub> | (123,110) |
| 5123<sub>(4,14,17,19)</sub> | (123,200) |
| 5137<sub>(4,15,17,18)</sub> | (123,010) |
| 5141<sub>(4,15,18,19)</sub> | (123,220) |
| 5387<sub>(5,8,11,13)</sub> | (123,020) |
| 5392<sub>(5,8,11,18)</sub> | (123,020) |
| 5396<sub>(5,8,12,13)</sub> | (123,020) |
| 5398<sub>(5,8,12,15)</sub> | (123,020) |
| 5401<sub>(5,8,12,18)</sub> | (123,020) |
| 5402<sub>(5,8,12,19)</sub> | (123,020) |
| 5405<sub>(5,8,13,14)</sub> | (123,110) |
| 5406<sub>(5,8,13,15)</sub> | (123,020) |
| 5431<sub>(5,8,17,18)</sub> | (123,110) |
| 5435<sub>(5,8,18,19)</sub> | (123,020) |
| 5564<sub>(5,11,12,15)</sub> | (123,020) |
| 5568<sub>(5,11,12,19)</sub> | (123,020) |
| 5575<sub>(5,11,13,18)</sub> | (123,020) |
| 5589<sub>(5,11,15,19)</sub> | (123,020) |
| 5608<sub>(5,12,13,15)</sub> | (123,020) |
| 5637<sub>(5,12,18,19)</sub> | (123,020) |
| 5645<sub>(5,13,14,17)</sub> | (123,110) |
| 5646<sub>(5,13,14,18)</sub> | (123,110) |
| 5652<sub>(5,13,15,18)</sub> | (123,020) |
| 5653<sub>(5,13,15,19)</sub> | (123,020) |
| 5661<sub>(5,13,17,18)</sub> | (123,110) |
| 5665<sub>(5,13,18,19)</sub> | (123,020) |
| 5682<sub>(5,14,17,18)</sub> | (123,110) |
| 5701<sub>(5,15,18,19)</sub> | (123,020) |
| 5822<sub>(6,8,9,14)</sub> | (123,100) |
| 5827<sub>(6,8,9,19)</sub> | (123,100) |
| 5851<sub>(6,8,12,13)</sub> | (123,100) |
| 5852<sub>(6,8,12,14)</sub> | (123,100) |
| 5855<sub>(6,8,12,17)</sub> | (123,100) |
| 5857<sub>(6,8,12,19)</sub> | (123,100) |
| 5860<sub>(6,8,13,14)</sub> | (123,100) |
| 5868<sub>(6,8,14,15)</sub> | (123,220) |
| 5887<sub>(6,8,17,19)</sub> | (123,100) |
| 5890<sub>(6,8,18,19)</sub> | (123,220) |
| 5917<sub>(6,9,12,13)</sub> | (123,100) |
| 5921<sub>(6,9,12,17)</sub> | (123,100) |
| 5929<sub>(6,9,13,17)</sub> | (123,100) |
| 5938<sub>(6,9,14,19)</sub> | (123,100) |
| 6062<sub>(6,12,13,14)</sub> | (123,100) |
| 6089<sub>(6,12,17,19)</sub> | (123,100) |
| 6100<sub>(6,13,14,17)</sub> | (123,100) |
| 6102<sub>(6,13,14,19)</sub> | (123,100) |
| 6117<sub>(6,13,17,19)</sub> | (123,100) |
| 6128<sub>(6,14,15,18)</sub> | (123,220) |
| 6129<sub>(6,14,15,19)</sub> | (123,220) |
| 6138<sub>(6,14,17,19)</sub> | (123,100) |
| 6141<sub>(6,14,18,19)</sub> | (123,220) |
| 6156<sub>(6,15,18,19)</sub> | (123,220) |
| 6198<sub>(7,8,10,15)</sub> | (123,210) |
| 6200<sub>(7,8,10,17)</sub> | (123,210) |
| 6216<sub>(7,8,12,14)</sub> | (123,210) |
| 6217<sub>(7,8,12,15)</sub> | (123,210) |
| 6219<sub>(7,8,12,17)</sub> | (123,210) |
| 6220<sub>(7,8,12,18)</sub> | (123,210) |
| 6225<sub>(7,8,13,15)</sub> | (123,000) |
| 6232<sub>(7,8,14,15)</sub> | (123,210) |
| 6250<sub>(7,8,17,18)</sub> | (123,210) |
| 6251<sub>(7,8,17,19)</sub> | (123,000) |
| 6337<sub>(7,10,12,14)</sub> | (123,210) |
| 6341<sub>(7,10,12,18)</sub> | (123,210) |
| 6356<sub>(7,10,14,18)</sub> | (123,210) |
| 6361<sub>(7,10,15,17)</sub> | (123,210) |
| 6434<sub>(7,12,14,15)</sub> | (123,210) |
| 6452<sub>(7,12,17,18)</sub> | (123,210) |
| 6470<sub>(7,13,15,17)</sub> | (123,000) |
| 6472<sub>(7,13,15,19)</sub> | (123,000) |
| 6481<sub>(7,13,17,19)</sub> | (123,000) |
| 6491<sub>(7,14,15,17)</sub> | (123,210) |
| 6492<sub>(7,14,15,18)</sub> | (123,210) |
| 6501<sub>(7,14,17,18)</sub> | (123,210) |
| 6516<sub>(7,15,17,18)</sub> | (123,210) |
| 6517<sub>(7,15,17,19)</sub> | (123,000) |
| 6567<sub>(8,9,12,13)</sub> | (123,100) |
| 6568<sub>(8,9,12,14)</sub> | (123,100) |
| 6571<sub>(8,9,12,17)</sub> | (123,100) |
| 6573<sub>(8,9,12,19)</sub> | (123,100) |
| 6576<sub>(8,9,13,14)</sub> | (123,100) |
| 6603<sub>(8,9,17,19)</sub> | (123,100) |
| 6623<sub>(8,10,12,14)</sub> | (123,210) |
| 6624<sub>(8,10,12,15)</sub> | (123,210) |
| 6626<sub>(8,10,12,17)</sub> | (123,210) |
| 6627<sub>(8,10,12,18)</sub> | (123,210) |
| 6639<sub>(8,10,14,15)</sub> | (123,210) |
| 6657<sub>(8,10,17,18)</sub> | (123,210) |
| 6667<sub>(8,11,12,13)</sub> | (123,020) |
| 6669<sub>(8,11,12,15)</sub> | (123,020) |
| 6672<sub>(8,11,12,18)</sub> | (123,020) |
| 6673<sub>(8,11,12,19)</sub> | (123,020) |
| 6677<sub>(8,11,13,15)</sub> | (123,020) |
| 6706<sub>(8,11,18,19)</sub> | (123,020) |
| 6715<sub>(8,12,13,17)</sub> | (123,100) |
| 6716<sub>(8,12,13,18)</sub> | (123,020) |
| 6723<sub>(8,12,14,18)</sub> | (123,210) |
| 6724<sub>(8,12,14,19)</sub> | (123,100) |
| 6728<sub>(8,12,15,17)</sub> | (123,210) |
| 6730<sub>(8,12,15,19)</sub> | (123,020) |
| 6751<sub>(8,13,14,18)</sub> | (123,110) |
| 6752<sub>(8,13,14,19)</sub> | (123,100) |
| 6756<sub>(8,13,15,17)</sub> | (123,000) |
| 6757<sub>(8,13,15,18)</sub> | (123,020) |
| 6766<sub>(8,13,17,18)</sub> | (123,110) |
| 6770<sub>(8,13,18,19)</sub> | (123,020) |
| 6777<sub>(8,14,15,17)</sub> | (123,210) |
| 6779<sub>(8,14,15,19)</sub> | (123,220) |
| 6788<sub>(8,14,17,19)</sub> | (123,100) |
| 6791<sub>(8,14,18,19)</sub> | (123,220) |
| 6802<sub>(8,15,17,18)</sub> | (123,210) |
| 6803<sub>(8,15,17,19)</sub> | (123,000) |
| 6932<sub>(9,12,13,14)</sub> | (123,100) |
| 6933<sub>(9,12,13,15)</sub> | (123,010) |
| 6958<sub>(9,12,17,18)</sub> | (123,010) |
| 6959<sub>(9,12,17,19)</sub> | (123,100) |
| 6970<sub>(9,13,14,17)</sub> | (123,100) |
| 6972<sub>(9,13,14,19)</sub> | (123,100) |
| 6976<sub>(9,13,15,17)</sub> | (123,010) |
| 6977<sub>(9,13,15,18)</sub> | (123,010) |
| 6986<sub>(9,13,17,18)</sub> | (123,010) |
| 6987<sub>(9,13,17,19)</sub> | (123,100) |
| 7008<sub>(9,14,17,19)</sub> | (123,100) |
| 7022<sub>(9,15,17,18)</sub> | (123,010) |
| 7097<sub>(10,12,13,14)</sub> | (123,120) |
| 7105<sub>(10,12,14,15)</sub> | (123,210) |
| 7123<sub>(10,12,17,18)</sub> | (123,210) |
| 7127<sub>(10,12,18,19)</sub> | (123,120) |
| 7136<sub>(10,13,14,18)</sub> | (123,120) |
| 7137<sub>(10,13,14,19)</sub> | (123,120) |
| 7155<sub>(10,13,18,19)</sub> | (123,120) |
| 7162<sub>(10,14,15,17)</sub> | (123,210) |
| 7163<sub>(10,14,15,18)</sub> | (123,210) |
| 7172<sub>(10,14,17,18)</sub> | (123,210) |
| 7176<sub>(10,14,18,19)</sub> | (123,120) |
| 7187<sub>(10,15,17,18)</sub> | (123,210) |
| 7218<sub>(11,12,13,15)</sub> | (123,020) |
| 7225<sub>(11,12,14,15)</sub> | (123,200) |
| 7244<sub>(11,12,17,19)</sub> | (123,200) |
| 7247<sub>(11,12,18,19)</sub> | (123,020) |
| 7262<sub>(11,13,15,18)</sub> | (123,020) |
| 7263<sub>(11,13,15,19)</sub> | (123,020) |
| 7275<sub>(11,13,18,19)</sub> | (123,020) |
| 7282<sub>(11,14,15,17)</sub> | (123,200) |
| 7284<sub>(11,14,15,19)</sub> | (123,200) |
| 7293<sub>(11,14,17,19)</sub> | (123,200) |
| 7308<sub>(11,15,17,19)</sub> | (123,200) |
| 7311<sub>(11,15,18,19)</sub> | (123,020) |
| 7339<sub>(12,13,14,17)</sub> | (123,100) |
| 7340<sub>(12,13,14,18)</sub> | (123,120) |
| 7345<sub>(12,13,15,17)</sub> | (123,010) |
| 7347<sub>(12,13,15,19)</sub> | (123,020) |
| 7355<sub>(12,13,17,18)</sub> | (123,010) |
| 7356<sub>(12,13,17,19)</sub> | (123,100) |
| 7367<sub>(12,14,15,18)</sub> | (123,210) |
| 7368<sub>(12,14,15,19)</sub> | (123,200) |
| 7376<sub>(12,14,17,18)</sub> | (123,210) |
| 7380<sub>(12,14,18,19)</sub> | (123,120) |
| 7392<sub>(12,15,17,19)</sub> | (123,200) |
| 7395<sub>(12,15,18,19)</sub> | (123,020) |
| 9561<sub>(1,4,7,8,13)</sub> | (123,000) |
| 9563<sub>(1,4,7,8,15)</sub> | (123,000) |
| 9565<sub>(1,4,7,8,17)</sub> | (123,000) |
| 9567<sub>(1,4,7,8,19)</sub> | (123,000) |
| 9613<sub>(1,4,7,13,15)</sub> | (123,000) |
| 9615<sub>(1,4,7,13,17)</sub> | (123,000) |
| 9617<sub>(1,4,7,13,19)</sub> | (123,000) |
| 9628<sub>(1,4,7,15,17)</sub> | (123,000) |
| 9630<sub>(1,4,7,15,19)</sub> | (123,000) |
| 9639<sub>(1,4,7,17,19)</sub> | (123,000) |
| 9691<sub>(1,4,8,13,15)</sub> | (123,000) |
| 9693<sub>(1,4,8,13,17)</sub> | (123,000) |
| 9695<sub>(1,4,8,13,19)</sub> | (123,000) |
| 9706<sub>(1,4,8,15,17)</sub> | (123,000) |
| 9708<sub>(1,4,8,15,19)</sub> | (123,000) |
| 9717<sub>(1,4,8,17,19)</sub> | (123,000) |
| 9802<sub>(1,4,10,12,13)</sub> | (123,120) |
| 9803<sub>(1,4,10,12,14)</sub> | (123,120) |
| 9807<sub>(1,4,10,12,18)</sub> | (123,120) |
| 9808<sub>(1,4,10,12,19)</sub> | (123,120) |
| 9811<sub>(1,4,10,13,14)</sub> | (123,120) |
| 9815<sub>(1,4,10,13,18)</sub> | (123,120) |
| 9816<sub>(1,4,10,13,19)</sub> | (123,120) |
| 9822<sub>(1,4,10,14,18)</sub> | (123,120) |
| 9823<sub>(1,4,10,14,19)</sub> | (123,120) |
| 9841<sub>(1,4,10,18,19)</sub> | (123,120) |
| 9892<sub>(1,4,12,13,14)</sub> | (123,120) |
| 9896<sub>(1,4,12,13,18)</sub> | (123,120) |
| 9897<sub>(1,4,12,13,19)</sub> | (123,120) |
| 9903<sub>(1,4,12,14,18)</sub> | (123,120) |
| 9904<sub>(1,4,12,14,19)</sub> | (123,120) |
| 9922<sub>(1,4,12,18,19)</sub> | (123,120) |
| 9931<sub>(1,4,13,14,18)</sub> | (123,120) |
| 9932<sub>(1,4,13,14,19)</sub> | (123,120) |
| 9936<sub>(1,4,13,15,17)</sub> | (123,000) |
| 9938<sub>(1,4,13,15,19)</sub> | (123,000) |
| 9947<sub>(1,4,13,17,19)</sub> | (123,000) |
| 9950<sub>(1,4,13,18,19)</sub> | (123,120) |
| 9971<sub>(1,4,14,18,19)</sub> | (123,120) |
| 9983<sub>(1,4,15,17,19)</sub> | (123,000) |
| 11070<sub>(1,7,8,13,15)</sub> | (123,000) |
| 11072<sub>(1,7,8,13,17)</sub> | (123,000) |
| 11074<sub>(1,7,8,13,19)</sub> | (123,000) |
| 11085<sub>(1,7,8,15,17)</sub> | (123,000) |
| 11087<sub>(1,7,8,15,19)</sub> | (123,000) |
| 11096<sub>(1,7,8,17,19)</sub> | (123,000) |
| 11315<sub>(1,7,13,15,17)</sub> | (123,000) |
| 11317<sub>(1,7,13,15,19)</sub> | (123,000) |
| 11326<sub>(1,7,13,17,19)</sub> | (123,000) |
| 11362<sub>(1,7,15,17,19)</sub> | (123,000) |
| 11601<sub>(1,8,13,15,17)</sub> | (123,000) |
| 11603<sub>(1,8,13,15,19)</sub> | (123,000) |
| 11612<sub>(1,8,13,17,19)</sub> | (123,000) |
| 11648<sub>(1,8,15,17,19)</sub> | (123,000) |
| 11942<sub>(1,10,12,13,14)</sub> | (123,120) |
| 11946<sub>(1,10,12,13,18)</sub> | (123,120) |
| 11947<sub>(1,10,12,13,19)</sub> | (123,120) |
| 11953<sub>(1,10,12,14,18)</sub> | (123,120) |
| 11954<sub>(1,10,12,14,19)</sub> | (123,120) |
| 11972<sub>(1,10,12,18,19)</sub> | (123,120) |
| 11981<sub>(1,10,13,14,18)</sub> | (123,120) |
| 11982<sub>(1,10,13,14,19)</sub> | (123,120) |
| 12000<sub>(1,10,13,18,19)</sub> | (123,120) |
| 12021<sub>(1,10,14,18,19)</sub> | (123,120) |
| 12185<sub>(1,12,13,14,18)</sub> | (123,120) |
| 12186<sub>(1,12,13,14,19)</sub> | (123,120) |
| 12204<sub>(1,12,13,18,19)</sub> | (123,120) |
| 12225<sub>(1,12,14,18,19)</sub> | (123,120) |
| 12281<sub>(1,13,14,18,19)</sub> | (123,120) |
| 12293<sub>(1,13,15,17,19)</sub> | (123,000) |
| 13241<sub>(2,4,5,8,13)</sub> | (123,110) |
| 13242<sub>(2,4,5,8,14)</sub> | (123,110) |
| 13245<sub>(2,4,5,8,17)</sub> | (123,110) |
| 13246<sub>(2,4,5,8,18)</sub> | (123,110) |
| 13292<sub>(2,4,5,13,14)</sub> | (123,110) |
| 13295<sub>(2,4,5,13,17)</sub> | (123,110) |
| 13296<sub>(2,4,5,13,18)</sub> | (123,110) |
| 13302<sub>(2,4,5,14,17)</sub> | (123,110) |
| 13303<sub>(2,4,5,14,18)</sub> | (123,110) |
| 13318<sub>(2,4,5,17,18)</sub> | (123,110) |
| 13566<sub>(2,4,8,13,14)</sub> | (123,110) |
| 13569<sub>(2,4,8,13,17)</sub> | (123,110) |
| 13570<sub>(2,4,8,13,18)</sub> | (123,110) |
| 13576<sub>(2,4,8,14,17)</sub> | (123,110) |
| 13577<sub>(2,4,8,14,18)</sub> | (123,110) |
| 13592<sub>(2,4,8,17,18)</sub> | (123,110) |
| 13724<sub>(2,4,11,12,14)</sub> | (123,200) |
| 13725<sub>(2,4,11,12,15)</sub> | (123,200) |
| 13727<sub>(2,4,11,12,17)</sub> | (123,200) |
| 13729<sub>(2,4,11,12,19)</sub> | (123,200) |
| 13740<sub>(2,4,11,14,15)</sub> | (123,200) |
| 13742<sub>(2,4,11,14,17)</sub> | (123,200) |
| 13744<sub>(2,4,11,14,19)</sub> | (123,200) |
| 13748<sub>(2,4,11,15,17)</sub> | (123,200) |
| 13750<sub>(2,4,11,15,19)</sub> | (123,200) |
| 13759<sub>(2,4,11,17,19)</sub> | (123,200) |
| 13776<sub>(2,4,12,14,15)</sub> | (123,200) |
| 13778<sub>(2,4,12,14,17)</sub> | (123,200) |
| 13780<sub>(2,4,12,14,19)</sub> | (123,200) |
| 13784<sub>(2,4,12,15,17)</sub> | (123,200) |
| 13786<sub>(2,4,12,15,19)</sub> | (123,200) |
| 13795<sub>(2,4,12,17,19)</sub> | (123,200) |
| 13806<sub>(2,4,13,14,17)</sub> | (123,110) |
| 13807<sub>(2,4,13,14,18)</sub> | (123,110) |
| 13822<sub>(2,4,13,17,18)</sub> | (123,110) |
| 13833<sub>(2,4,14,15,17)</sub> | (123,200) |
| 13835<sub>(2,4,14,15,19)</sub> | (123,200) |
| 13843<sub>(2,4,14,17,18)</sub> | (123,110) |
| 13844<sub>(2,4,14,17,19)</sub> | (123,200) |
| 13859<sub>(2,4,15,17,19)</sub> | (123,200) |
| 14126<sub>(2,5,8,13,14)</sub> | (123,110) |
| 14129<sub>(2,5,8,13,17)</sub> | (123,110) |
| 14130<sub>(2,5,8,13,18)</sub> | (123,110) |
| 14136<sub>(2,5,8,14,17)</sub> | (123,110) |
| 14137<sub>(2,5,8,14,18)</sub> | (123,110) |
| 14152<sub>(2,5,8,17,18)</sub> | (123,110) |
| 14366<sub>(2,5,13,14,17)</sub> | (123,110) |
| 14367<sub>(2,5,13,14,18)</sub> | (123,110) |
| 14382<sub>(2,5,13,17,18)</sub> | (123,110) |
| 14403<sub>(2,5,14,17,18)</sub> | (123,110) |
| 15471<sub>(2,8,13,14,17)</sub> | (123,110) |
| 15472<sub>(2,8,13,14,18)</sub> | (123,110) |
| 15487<sub>(2,8,13,17,18)</sub> | (123,110) |
| 15508<sub>(2,8,14,17,18)</sub> | (123,110) |
| 15946<sub>(2,11,12,14,15)</sub> | (123,200) |
| 15948<sub>(2,11,12,14,17)</sub> | (123,200) |
| 15950<sub>(2,11,12,14,19)</sub> | (123,200) |
| 15954<sub>(2,11,12,15,17)</sub> | (123,200) |
| 15956<sub>(2,11,12,15,19)</sub> | (123,200) |
| 15965<sub>(2,11,12,17,19)</sub> | (123,200) |
| 16003<sub>(2,11,14,15,17)</sub> | (123,200) |
| 16005<sub>(2,11,14,15,19)</sub> | (123,200) |
| 16014<sub>(2,11,14,17,19)</sub> | (123,200) |
| 16029<sub>(2,11,15,17,19)</sub> | (123,200) |
| 16087<sub>(2,12,14,15,17)</sub> | (123,200) |
| 16089<sub>(2,12,14,15,19)</sub> | (123,200) |
| 16098<sub>(2,12,14,17,19)</sub> | (123,200) |
| 16113<sub>(2,12,15,17,19)</sub> | (123,200) |
| 16153<sub>(2,13,14,17,18)</sub> | (123,110) |
| 16204<sub>(2,14,15,17,19)</sub> | (123,200) |
| 16407<sub>(3,4,6,8,14)</sub> | (123,220) |
| 16408<sub>(3,4,6,8,15)</sub> | (123,220) |
| 16411<sub>(3,4,6,8,18)</sub> | (123,220) |
| 16412<sub>(3,4,6,8,19)</sub> | (123,220) |
| 16465<sub>(3,4,6,14,15)</sub> | (123,220) |
| 16468<sub>(3,4,6,14,18)</sub> | (123,220) |
| 16469<sub>(3,4,6,14,19)</sub> | (123,220) |
| 16474<sub>(3,4,6,15,18)</sub> | (123,220) |
| 16475<sub>(3,4,6,15,19)</sub> | (123,220) |
| 16487<sub>(3,4,6,18,19)</sub> | (123,220) |
| 16634<sub>(3,4,8,14,15)</sub> | (123,220) |
| 16637<sub>(3,4,8,14,18)</sub> | (123,220) |
| 16638<sub>(3,4,8,14,19)</sub> | (123,220) |
| 16643<sub>(3,4,8,15,18)</sub> | (123,220) |
| 16644<sub>(3,4,8,15,19)</sub> | (123,220) |
| 16656<sub>(3,4,8,18,19)</sub> | (123,220) |
| 16683<sub>(3,4,9,12,13)</sub> | (123,010) |
| 16685<sub>(3,4,9,12,15)</sub> | (123,010) |
| 16687<sub>(3,4,9,12,17)</sub> | (123,010) |
| 16688<sub>(3,4,9,12,18)</sub> | (123,010) |
| 16693<sub>(3,4,9,13,15)</sub> | (123,010) |
| 16695<sub>(3,4,9,13,17)</sub> | (123,010) |
| 16696<sub>(3,4,9,13,18)</sub> | (123,010) |
| 16708<sub>(3,4,9,15,17)</sub> | (123,010) |
| 16709<sub>(3,4,9,15,18)</sub> | (123,010) |
| 16718<sub>(3,4,9,17,18)</sub> | (123,010) |
| 16829<sub>(3,4,12,13,15)</sub> | (123,010) |
| 16831<sub>(3,4,12,13,17)</sub> | (123,010) |
| 16832<sub>(3,4,12,13,18)</sub> | (123,010) |
| 16844<sub>(3,4,12,15,17)</sub> | (123,010) |
| 16845<sub>(3,4,12,15,18)</sub> | (123,010) |
| 16854<sub>(3,4,12,17,18)</sub> | (123,010) |
| 16872<sub>(3,4,13,15,17)</sub> | (123,010) |
| 16873<sub>(3,4,13,15,18)</sub> | (123,010) |
| 16882<sub>(3,4,13,17,18)</sub> | (123,010) |
| 16894<sub>(3,4,14,15,18)</sub> | (123,220) |
| 16895<sub>(3,4,14,15,19)</sub> | (123,220) |
| 16907<sub>(3,4,14,18,19)</sub> | (123,220) |
| 16918<sub>(3,4,15,17,18)</sub> | (123,010) |
| 16922<sub>(3,4,15,18,19)</sub> | (123,220) |
| 17649<sub>(3,6,8,14,15)</sub> | (123,220) |
| 17652<sub>(3,6,8,14,18)</sub> | (123,220) |
| 17653<sub>(3,6,8,14,19)</sub> | (123,220) |
| 17658<sub>(3,6,8,15,18)</sub> | (123,220) |
| 17659<sub>(3,6,8,15,19)</sub> | (123,220) |
| 17671<sub>(3,6,8,18,19)</sub> | (123,220) |
| 17909<sub>(3,6,14,15,18)</sub> | (123,220) |
| 17910<sub>(3,6,14,15,19)</sub> | (123,220) |
| 17922<sub>(3,6,14,18,19)</sub> | (123,220) |
| 17937<sub>(3,6,15,18,19)</sub> | (123,220) |
| 18559<sub>(3,8,14,15,18)</sub> | (123,220) |
| 18560<sub>(3,8,14,15,19)</sub> | (123,220) |
| 18572<sub>(3,8,14,18,19)</sub> | (123,220) |
| 18587<sub>(3,8,15,18,19)</sub> | (123,220) |
| 18714<sub>(3,9,12,13,15)</sub> | (123,010) |
| 18716<sub>(3,9,12,13,17)</sub> | (123,010) |
| 18717<sub>(3,9,12,13,18)</sub> | (123,010) |
| 18729<sub>(3,9,12,15,17)</sub> | (123,010) |
| 18730<sub>(3,9,12,15,18)</sub> | (123,010) |
| 18739<sub>(3,9,12,17,18)</sub> | (123,010) |
| 18757<sub>(3,9,13,15,17)</sub> | (123,010) |
| 18758<sub>(3,9,13,15,18)</sub> | (123,010) |
| 18767<sub>(3,9,13,17,18)</sub> | (123,010) |
| 18803<sub>(3,9,15,17,18)</sub> | (123,010) |
| 19126<sub>(3,12,13,15,17)</sub> | (123,010) |
| 19127<sub>(3,12,13,15,18)</sub> | (123,010) |
| 19136<sub>(3,12,13,17,18)</sub> | (123,010) |
| 19172<sub>(3,12,15,17,18)</sub> | (123,010) |
| 19228<sub>(3,13,15,17,18)</sub> | (123,010) |
| 19267<sub>(3,14,15,18,19)</sub> | (123,220) |
| 19566<sub>(4,5,8,13,14)</sub> | (123,110) |
| 19569<sub>(4,5,8,13,17)</sub> | (123,110) |
| 19570<sub>(4,5,8,13,18)</sub> | (123,110) |
| 19576<sub>(4,5,8,14,17)</sub> | (123,110) |
| 19577<sub>(4,5,8,14,18)</sub> | (123,110) |
| 19592<sub>(4,5,8,17,18)</sub> | (123,110) |
| 19806<sub>(4,5,13,14,17)</sub> | (123,110) |
| 19807<sub>(4,5,13,14,18)</sub> | (123,110) |
| 19822<sub>(4,5,13,17,18)</sub> | (123,110) |
| 19843<sub>(4,5,14,17,18)</sub> | (123,110) |
| 20029<sub>(4,6,8,14,15)</sub> | (123,220) |
| 20032<sub>(4,6,8,14,18)</sub> | (123,220) |
| 20033<sub>(4,6,8,14,19)</sub> | (123,220) |
| 20038<sub>(4,6,8,15,18)</sub> | (123,220) |
| 20039<sub>(4,6,8,15,19)</sub> | (123,220) |
| 20051<sub>(4,6,8,18,19)</sub> | (123,220) |
| 20289<sub>(4,6,14,15,18)</sub> | (123,220) |
| 20290<sub>(4,6,14,15,19)</sub> | (123,220) |
| 20302<sub>(4,6,14,18,19)</sub> | (123,220) |
| 20317<sub>(4,6,15,18,19)</sub> | (123,220) |
| 20386<sub>(4,7,8,13,15)</sub> | (123,000) |
| 20388<sub>(4,7,8,13,17)</sub> | (123,000) |
| 20390<sub>(4,7,8,13,19)</sub> | (123,000) |
| 20401<sub>(4,7,8,15,17)</sub> | (123,000) |
| 20403<sub>(4,7,8,15,19)</sub> | (123,000) |
| 20412<sub>(4,7,8,17,19)</sub> | (123,000) |
| 20631<sub>(4,7,13,15,17)</sub> | (123,000) |
| 20633<sub>(4,7,13,15,19)</sub> | (123,000) |
| 20642<sub>(4,7,13,17,19)</sub> | (123,000) |
| 20678<sub>(4,7,15,17,19)</sub> | (123,000) |
| 20911<sub>(4,8,13,14,17)</sub> | (123,110) |
| 20912<sub>(4,8,13,14,18)</sub> | (123,110) |
| 20917<sub>(4,8,13,15,17)</sub> | (123,000) |
| 20919<sub>(4,8,13,15,19)</sub> | (123,000) |
| 20927<sub>(4,8,13,17,18)</sub> | (123,110) |
| 20928<sub>(4,8,13,17,19)</sub> | (123,000) |
| 20939<sub>(4,8,14,15,18)</sub> | (123,220) |
| 20940<sub>(4,8,14,15,19)</sub> | (123,220) |
| 20948<sub>(4,8,14,17,18)</sub> | (123,110) |
| 20952<sub>(4,8,14,18,19)</sub> | (123,220) |
| 20964<sub>(4,8,15,17,19)</sub> | (123,000) |
| 20967<sub>(4,8,15,18,19)</sub> | (123,220) |
| 21094<sub>(4,9,12,13,15)</sub> | (123,010) |
| 21096<sub>(4,9,12,13,17)</sub> | (123,010) |
| 21097<sub>(4,9,12,13,18)</sub> | (123,010) |
| 21109<sub>(4,9,12,15,17)</sub> | (123,010) |
| 21110<sub>(4,9,12,15,18)</sub> | (123,010) |
| 21119<sub>(4,9,12,17,18)</sub> | (123,010) |
| 21137<sub>(4,9,13,15,17)</sub> | (123,010) |
| 21138<sub>(4,9,13,15,18)</sub> | (123,010) |
| 21147<sub>(4,9,13,17,18)</sub> | (123,010) |
| 21183<sub>(4,9,15,17,18)</sub> | (123,010) |
| 21258<sub>(4,10,12,13,14)</sub> | (123,120) |
| 21262<sub>(4,10,12,13,18)</sub> | (123,120) |
| 21263<sub>(4,10,12,13,19)</sub> | (123,120) |
| 21269<sub>(4,10,12,14,18)</sub> | (123,120) |
| 21270<sub>(4,10,12,14,19)</sub> | (123,120) |
| 21288<sub>(4,10,12,18,19)</sub> | (123,120) |
| 21297<sub>(4,10,13,14,18)</sub> | (123,120) |
| 21298<sub>(4,10,13,14,19)</sub> | (123,120) |
| 21316<sub>(4,10,13,18,19)</sub> | (123,120) |
| 21337<sub>(4,10,14,18,19)</sub> | (123,120) |
| 21386<sub>(4,11,12,14,15)</sub> | (123,200) |
| 21388<sub>(4,11,12,14,17)</sub> | (123,200) |
| 21390<sub>(4,11,12,14,19)</sub> | (123,200) |
| 21394<sub>(4,11,12,15,17)</sub> | (123,200) |
| 21396<sub>(4,11,12,15,19)</sub> | (123,200) |
| 21405<sub>(4,11,12,17,19)</sub> | (123,200) |
| 21443<sub>(4,11,14,15,17)</sub> | (123,200) |
| 21445<sub>(4,11,14,15,19)</sub> | (123,200) |
| 21454<sub>(4,11,14,17,19)</sub> | (123,200) |
| 21469<sub>(4,11,15,17,19)</sub> | (123,200) |
| 21501<sub>(4,12,13,14,18)</sub> | (123,120) |
| 21502<sub>(4,12,13,14,19)</sub> | (123,120) |
| 21506<sub>(4,12,13,15,17)</sub> | (123,010) |
| 21507<sub>(4,12,13,15,18)</sub> | (123,010) |
| 21516<sub>(4,12,13,17,18)</sub> | (123,010) |
| 21520<sub>(4,12,13,18,19)</sub> | (123,120) |
| 21527<sub>(4,12,14,15,17)</sub> | (123,200) |
| 21529<sub>(4,12,14,15,19)</sub> | (123,200) |
| 21538<sub>(4,12,14,17,19)</sub> | (123,200) |
| 21541<sub>(4,12,14,18,19)</sub> | (123,120) |
| 21552<sub>(4,12,15,17,18)</sub> | (123,010) |
| 21553<sub>(4,12,15,17,19)</sub> | (123,200) |
| 21593<sub>(4,13,14,17,18)</sub> | (123,110) |
| 21597<sub>(4,13,14,18,19)</sub> | (123,120) |
| 21608<sub>(4,13,15,17,18)</sub> | (123,010) |
| 21609<sub>(4,13,15,17,19)</sub> | (123,000) |
| 21644<sub>(4,14,15,17,19)</sub> | (123,200) |
| 21647<sub>(4,14,15,18,19)</sub> | (123,220) |
| 22648<sub>(5,8,11,12,13)</sub> | (123,020) |
| 22650<sub>(5,8,11,12,15)</sub> | (123,020) |
| 22653<sub>(5,8,11,12,18)</sub> | (123,020) |
| 22654<sub>(5,8,11,12,19)</sub> | (123,020) |
| 22658<sub>(5,8,11,13,15)</sub> | (123,020) |
| 22661<sub>(5,8,11,13,18)</sub> | (123,020) |
| 22662<sub>(5,8,11,13,19)</sub> | (123,020) |
| 22674<sub>(5,8,11,15,18)</sub> | (123,020) |
| 22675<sub>(5,8,11,15,19)</sub> | (123,020) |
| 22687<sub>(5,8,11,18,19)</sub> | (123,020) |
| 22694<sub>(5,8,12,13,15)</sub> | (123,020) |
| 22697<sub>(5,8,12,13,18)</sub> | (123,020) |
| 22698<sub>(5,8,12,13,19)</sub> | (123,020) |
| 22710<sub>(5,8,12,15,18)</sub> | (123,020) |
| 22711<sub>(5,8,12,15,19)</sub> | (123,020) |
| 22723<sub>(5,8,12,18,19)</sub> | (123,020) |
| 22731<sub>(5,8,13,14,17)</sub> | (123,110) |
| 22732<sub>(5,8,13,14,18)</sub> | (123,110) |
| 22738<sub>(5,8,13,15,18)</sub> | (123,020) |
| 22739<sub>(5,8,13,15,19)</sub> | (123,020) |
| 22747<sub>(5,8,13,17,18)</sub> | (123,110) |
| 22751<sub>(5,8,13,18,19)</sub> | (123,020) |
| 22768<sub>(5,8,14,17,18)</sub> | (123,110) |
| 22787<sub>(5,8,15,18,19)</sub> | (123,020) |
| 23199<sub>(5,11,12,13,15)</sub> | (123,020) |
| 23202<sub>(5,11,12,13,18)</sub> | (123,020) |
| 23203<sub>(5,11,12,13,19)</sub> | (123,020) |
| 23215<sub>(5,11,12,15,18)</sub> | (123,020) |
| 23216<sub>(5,11,12,15,19)</sub> | (123,020) |
| 23228<sub>(5,11,12,18,19)</sub> | (123,020) |
| 23243<sub>(5,11,13,15,18)</sub> | (123,020) |
| 23244<sub>(5,11,13,15,19)</sub> | (123,020) |
| 23256<sub>(5,11,13,18,19)</sub> | (123,020) |
| 23292<sub>(5,11,15,18,19)</sub> | (123,020) |
| 23327<sub>(5,12,13,15,18)</sub> | (123,020) |
| 23328<sub>(5,12,13,15,19)</sub> | (123,020) |
| 23340<sub>(5,12,13,18,19)</sub> | (123,020) |
| 23376<sub>(5,12,15,18,19)</sub> | (123,020) |
| 23413<sub>(5,13,14,17,18)</sub> | (123,110) |
| 23432<sub>(5,13,15,18,19)</sub> | (123,020) |
| 23913<sub>(6,8,9,12,13)</sub> | (123,100) |
| 23914<sub>(6,8,9,12,14)</sub> | (123,100) |
| 23917<sub>(6,8,9,12,17)</sub> | (123,100) |
| 23919<sub>(6,8,9,12,19)</sub> | (123,100) |
| 23922<sub>(6,8,9,13,14)</sub> | (123,100) |
| 23925<sub>(6,8,9,13,17)</sub> | (123,100) |
| 23927<sub>(6,8,9,13,19)</sub> | (123,100) |
| 23932<sub>(6,8,9,14,17)</sub> | (123,100) |
| 23934<sub>(6,8,9,14,19)</sub> | (123,100) |
| 23949<sub>(6,8,9,17,19)</sub> | (123,100) |
| 24058<sub>(6,8,12,13,14)</sub> | (123,100) |
| 24061<sub>(6,8,12,13,17)</sub> | (123,100) |
| 24063<sub>(6,8,12,13,19)</sub> | (123,100) |
| 24068<sub>(6,8,12,14,17)</sub> | (123,100) |
| 24070<sub>(6,8,12,14,19)</sub> | (123,100) |
| 24085<sub>(6,8,12,17,19)</sub> | (123,100) |
| 24096<sub>(6,8,13,14,17)</sub> | (123,100) |
| 24098<sub>(6,8,13,14,19)</sub> | (123,100) |
| 24113<sub>(6,8,13,17,19)</sub> | (123,100) |
| 24124<sub>(6,8,14,15,18)</sub> | (123,220) |
| 24125<sub>(6,8,14,15,19)</sub> | (123,220) |
| 24134<sub>(6,8,14,17,19)</sub> | (123,100) |
| 24137<sub>(6,8,14,18,19)</sub> | (123,220) |
| 24152<sub>(6,8,15,18,19)</sub> | (123,220) |
| 24278<sub>(6,9,12,13,14)</sub> | (123,100) |
| 24281<sub>(6,9,12,13,17)</sub> | (123,100) |
| 24283<sub>(6,9,12,13,19)</sub> | (123,100) |
| 24288<sub>(6,9,12,14,17)</sub> | (123,100) |
| 24290<sub>(6,9,12,14,19)</sub> | (123,100) |
| 24305<sub>(6,9,12,17,19)</sub> | (123,100) |
| 24316<sub>(6,9,13,14,17)</sub> | (123,100) |
| 24318<sub>(6,9,13,14,19)</sub> | (123,100) |
| 24333<sub>(6,9,13,17,19)</sub> | (123,100) |
| 24354<sub>(6,9,14,17,19)</sub> | (123,100) |
| 24685<sub>(6,12,13,14,17)</sub> | (123,100) |
| 24687<sub>(6,12,13,14,19)</sub> | (123,100) |
| 24702<sub>(6,12,13,17,19)</sub> | (123,100) |
| 24723<sub>(6,12,14,17,19)</sub> | (123,100) |
| 24779<sub>(6,13,14,17,19)</sub> | (123,100) |
| 24832<sub>(6,14,15,18,19)</sub> | (123,220) |
| 24970<sub>(7,8,10,12,14)</sub> | (123,210) |
| 24971<sub>(7,8,10,12,15)</sub> | (123,210) |
| 24973<sub>(7,8,10,12,17)</sub> | (123,210) |
| 24974<sub>(7,8,10,12,18)</sub> | (123,210) |
| 24986<sub>(7,8,10,14,15)</sub> | (123,210) |
| 24988<sub>(7,8,10,14,17)</sub> | (123,210) |
| 24989<sub>(7,8,10,14,18)</sub> | (123,210) |
| 24994<sub>(7,8,10,15,17)</sub> | (123,210) |
| 24995<sub>(7,8,10,15,18)</sub> | (123,210) |
| 25004<sub>(7,8,10,17,18)</sub> | (123,210) |
| 25067<sub>(7,8,12,14,15)</sub> | (123,210) |
| 25069<sub>(7,8,12,14,17)</sub> | (123,210) |
| 25070<sub>(7,8,12,14,18)</sub> | (123,210) |
| 25075<sub>(7,8,12,15,17)</sub> | (123,210) |
| 25076<sub>(7,8,12,15,18)</sub> | (123,210) |
| 25085<sub>(7,8,12,17,18)</sub> | (123,210) |
| 25103<sub>(7,8,13,15,17)</sub> | (123,000) |
| 25105<sub>(7,8,13,15,19)</sub> | (123,000) |
| 25114<sub>(7,8,13,17,19)</sub> | (123,000) |
| 25124<sub>(7,8,14,15,17)</sub> | (123,210) |
| 25125<sub>(7,8,14,15,18)</sub> | (123,210) |
| 25134<sub>(7,8,14,17,18)</sub> | (123,210) |
| 25149<sub>(7,8,15,17,18)</sub> | (123,210) |
| 25150<sub>(7,8,15,17,19)</sub> | (123,000) |
| 25452<sub>(7,10,12,14,15)</sub> | (123,210) |
| 25454<sub>(7,10,12,14,17)</sub> | (123,210) |
| 25455<sub>(7,10,12,14,18)</sub> | (123,210) |
| 25460<sub>(7,10,12,15,17)</sub> | (123,210) |
| 25461<sub>(7,10,12,15,18)</sub> | (123,210) |
| 25470<sub>(7,10,12,17,18)</sub> | (123,210) |
| 25509<sub>(7,10,14,15,17)</sub> | (123,210) |
| 25510<sub>(7,10,14,15,18)</sub> | (123,210) |
| 25519<sub>(7,10,14,17,18)</sub> | (123,210) |
| 25534<sub>(7,10,15,17,18)</sub> | (123,210) |
| 25713<sub>(7,12,14,15,17)</sub> | (123,210) |
| 25714<sub>(7,12,14,15,18)</sub> | (123,210) |
| 25723<sub>(7,12,14,17,18)</sub> | (123,210) |
| 25738<sub>(7,12,15,17,18)</sub> | (123,210) |
| 25795<sub>(7,13,15,17,19)</sub> | (123,000) |
| 25829<sub>(7,14,15,17,18)</sub> | (123,210) |
| 25994<sub>(8,9,12,13,14)</sub> | (123,100) |
| 25997<sub>(8,9,12,13,17)</sub> | (123,100) |
| 25999<sub>(8,9,12,13,19)</sub> | (123,100) |
| 26004<sub>(8,9,12,14,17)</sub> | (123,100) |
| 26006<sub>(8,9,12,14,19)</sub> | (123,100) |
| 26021<sub>(8,9,12,17,19)</sub> | (123,100) |
| 26032<sub>(8,9,13,14,17)</sub> | (123,100) |
| 26034<sub>(8,9,13,14,19)</sub> | (123,100) |
| 26049<sub>(8,9,13,17,19)</sub> | (123,100) |
| 26070<sub>(8,9,14,17,19)</sub> | (123,100) |
| 26167<sub>(8,10,12,14,15)</sub> | (123,210) |
| 26169<sub>(8,10,12,14,17)</sub> | (123,210) |
| 26170<sub>(8,10,12,14,18)</sub> | (123,210) |
| 26175<sub>(8,10,12,15,17)</sub> | (123,210) |
| 26176<sub>(8,10,12,15,18)</sub> | (123,210) |
| 26185<sub>(8,10,12,17,18)</sub> | (123,210) |
| 26224<sub>(8,10,14,15,17)</sub> | (123,210) |
| 26225<sub>(8,10,14,15,18)</sub> | (123,210) |
| 26234<sub>(8,10,14,17,18)</sub> | (123,210) |
| 26249<sub>(8,10,15,17,18)</sub> | (123,210) |
| 26280<sub>(8,11,12,13,15)</sub> | (123,020) |
| 26283<sub>(8,11,12,13,18)</sub> | (123,020) |
| 26284<sub>(8,11,12,13,19)</sub> | (123,020) |
| 26296<sub>(8,11,12,15,18)</sub> | (123,020) |
| 26297<sub>(8,11,12,15,19)</sub> | (123,020) |
| 26309<sub>(8,11,12,18,19)</sub> | (123,020) |
| 26324<sub>(8,11,13,15,18)</sub> | (123,020) |
| 26325<sub>(8,11,13,15,19)</sub> | (123,020) |
| 26337<sub>(8,11,13,18,19)</sub> | (123,020) |
| 26373<sub>(8,11,15,18,19)</sub> | (123,020) |
| 26401<sub>(8,12,13,14,17)</sub> | (123,100) |
| 26403<sub>(8,12,13,14,19)</sub> | (123,100) |
| 26408<sub>(8,12,13,15,18)</sub> | (123,020) |
| 26409<sub>(8,12,13,15,19)</sub> | (123,020) |
| 26418<sub>(8,12,13,17,19)</sub> | (123,100) |
| 26421<sub>(8,12,13,18,19)</sub> | (123,020) |
| 26428<sub>(8,12,14,15,17)</sub> | (123,210) |
| 26429<sub>(8,12,14,15,18)</sub> | (123,210) |
| 26438<sub>(8,12,14,17,18)</sub> | (123,210) |
| 26439<sub>(8,12,14,17,19)</sub> | (123,100) |
| 26453<sub>(8,12,15,17,18)</sub> | (123,210) |
| 26457<sub>(8,12,15,18,19)</sub> | (123,020) |
| 26494<sub>(8,13,14,17,18)</sub> | (123,110) |
| 26495<sub>(8,13,14,17,19)</sub> | (123,100) |
| 26510<sub>(8,13,15,17,19)</sub> | (123,000) |
| 26513<sub>(8,13,15,18,19)</sub> | (123,020) |
| 26544<sub>(8,14,15,17,18)</sub> | (123,210) |
| 26548<sub>(8,14,15,18,19)</sub> | (123,220) |
| 26896<sub>(9,12,13,14,17)</sub> | (123,100) |
| 26898<sub>(9,12,13,14,19)</sub> | (123,100) |
| 26902<sub>(9,12,13,15,17)</sub> | (123,010) |
| 26903<sub>(9,12,13,15,18)</sub> | (123,010) |
| 26912<sub>(9,12,13,17,18)</sub> | (123,010) |
| 26913<sub>(9,12,13,17,19)</sub> | (123,100) |
| 26934<sub>(9,12,14,17,19)</sub> | (123,100) |
| 26948<sub>(9,12,15,17,18)</sub> | (123,010) |
| 26990<sub>(9,13,14,17,19)</sub> | (123,100) |
| 27004<sub>(9,13,15,17,18)</sub> | (123,010) |
| 27227<sub>(10,12,13,14,18)</sub> | (123,120) |
| 27228<sub>(10,12,13,14,19)</sub> | (123,120) |
| 27246<sub>(10,12,13,18,19)</sub> | (123,120) |
| 27253<sub>(10,12,14,15,17)</sub> | (123,210) |
| 27254<sub>(10,12,14,15,18)</sub> | (123,210) |
| 27263<sub>(10,12,14,17,18)</sub> | (123,210) |
| 27267<sub>(10,12,14,18,19)</sub> | (123,120) |
| 27278<sub>(10,12,15,17,18)</sub> | (123,210) |
| 27323<sub>(10,13,14,18,19)</sub> | (123,120) |
| 27369<sub>(10,14,15,17,18)</sub> | (123,210) |
| 27443<sub>(11,12,13,15,18)</sub> | (123,020) |
| 27444<sub>(11,12,13,15,19)</sub> | (123,020) |
| 27456<sub>(11,12,13,18,19)</sub> | (123,020) |
| 27463<sub>(11,12,14,15,17)</sub> | (123,200) |
| 27465<sub>(11,12,14,15,19)</sub> | (123,200) |
| 27474<sub>(11,12,14,17,19)</sub> | (123,200) |
| 27489<sub>(11,12,15,17,19)</sub> | (123,200) |
| 27492<sub>(11,12,15,18,19)</sub> | (123,020) |
| 27548<sub>(11,13,15,18,19)</sub> | (123,020) |
| 27580<sub>(11,14,15,17,19)</sub> | (123,200) |
| 27656<sub>(12,13,14,17,19)</sub> | (123,100) |
| 27659<sub>(12,13,14,18,19)</sub> | (123,120) |
| 27670<sub>(12,13,15,17,18)</sub> | (123,010) |
| 27674<sub>(12,13,15,18,19)</sub> | (123,020) |
| 27705<sub>(12,14,15,17,18)</sub> | (123,210) |
| 27706<sub>(12,14,15,17,19)</sub> | (123,200) |
| 35890<sub>(1,4,7,8,13,15)</sub> | (123,000) |
| 35892<sub>(1,4,7,8,13,17)</sub> | (123,000) |
| 35894<sub>(1,4,7,8,13,19)</sub> | (123,000) |
| 35905<sub>(1,4,7,8,15,17)</sub> | (123,000) |
| 35907<sub>(1,4,7,8,15,19)</sub> | (123,000) |
| 35916<sub>(1,4,7,8,17,19)</sub> | (123,000) |
| 36135<sub>(1,4,7,13,15,17)</sub> | (123,000) |
| 36137<sub>(1,4,7,13,15,19)</sub> | (123,000) |
| 36146<sub>(1,4,7,13,17,19)</sub> | (123,000) |
| 36182<sub>(1,4,7,15,17,19)</sub> | (123,000) |
| 36421<sub>(1,4,8,13,15,17)</sub> | (123,000) |
| 36423<sub>(1,4,8,13,15,19)</sub> | (123,000) |
| 36432<sub>(1,4,8,13,17,19)</sub> | (123,000) |
| 36468<sub>(1,4,8,15,17,19)</sub> | (123,000) |
| 36762<sub>(1,4,10,12,13,14)</sub> | (123,120) |
| 36766<sub>(1,4,10,12,13,18)</sub> | (123,120) |
| 36767<sub>(1,4,10,12,13,19)</sub> | (123,120) |
| 36773<sub>(1,4,10,12,14,18)</sub> | (123,120) |
| 36774<sub>(1,4,10,12,14,19)</sub> | (123,120) |
| 36792<sub>(1,4,10,12,18,19)</sub> | (123,120) |
| 36801<sub>(1,4,10,13,14,18)</sub> | (123,120) |
| 36802<sub>(1,4,10,13,14,19)</sub> | (123,120) |
| 36820<sub>(1,4,10,13,18,19)</sub> | (123,120) |
| 36841<sub>(1,4,10,14,18,19)</sub> | (123,120) |
| 37005<sub>(1,4,12,13,14,18)</sub> | (123,120) |
| 37006<sub>(1,4,12,13,14,19)</sub> | (123,120) |
| 37024<sub>(1,4,12,13,18,19)</sub> | (123,120) |
| 37045<sub>(1,4,12,14,18,19)</sub> | (123,120) |
| 37101<sub>(1,4,13,14,18,19)</sub> | (123,120) |
| 37113<sub>(1,4,13,15,17,19)</sub> | (123,000) |
| 40607<sub>(1,7,8,13,15,17)</sub> | (123,000) |
| 40609<sub>(1,7,8,13,15,19)</sub> | (123,000) |
| 40618<sub>(1,7,8,13,17,19)</sub> | (123,000) |
| 40654<sub>(1,7,8,15,17,19)</sub> | (123,000) |
| 41299<sub>(1,7,13,15,17,19)</sub> | (123,000) |
| 42014<sub>(1,8,13,15,17,19)</sub> | (123,000) |
| 42731<sub>(1,10,12,13,14,18)</sub> | (123,120) |
| 42732<sub>(1,10,12,13,14,19)</sub> | (123,120) |
| 42750<sub>(1,10,12,13,18,19)</sub> | (123,120) |
| 42771<sub>(1,10,12,14,18,19)</sub> | (123,120) |
| 42827<sub>(1,10,13,14,18,19)</sub> | (123,120) |
| 43163<sub>(1,12,13,14,18,19)</sub> | (123,120) |
| 46698<sub>(2,4,5,8,13,14)</sub> | (123,110) |
| 46701<sub>(2,4,5,8,13,17)</sub> | (123,110) |
| 46702<sub>(2,4,5,8,13,18)</sub> | (123,110) |
| 46708<sub>(2,4,5,8,14,17)</sub> | (123,110) |
| 46709<sub>(2,4,5,8,14,18)</sub> | (123,110) |
| 46724<sub>(2,4,5,8,17,18)</sub> | (123,110) |
| 46938<sub>(2,4,5,13,14,17)</sub> | (123,110) |
| 46939<sub>(2,4,5,13,14,18)</sub> | (123,110) |
| 46954<sub>(2,4,5,13,17,18)</sub> | (123,110) |
| 46975<sub>(2,4,5,14,17,18)</sub> | (123,110) |
| 48043<sub>(2,4,8,13,14,17)</sub> | (123,110) |
| 48044<sub>(2,4,8,13,14,18)</sub> | (123,110) |
| 48059<sub>(2,4,8,13,17,18)</sub> | (123,110) |
| 48080<sub>(2,4,8,14,17,18)</sub> | (123,110) |
| 48518<sub>(2,4,11,12,14,15)</sub> | (123,200) |
| 48520<sub>(2,4,11,12,14,17)</sub> | (123,200) |
| 48522<sub>(2,4,11,12,14,19)</sub> | (123,200) |
| 48526<sub>(2,4,11,12,15,17)</sub> | (123,200) |
| 48528<sub>(2,4,11,12,15,19)</sub> | (123,200) |
| 48537<sub>(2,4,11,12,17,19)</sub> | (123,200) |
| 48575<sub>(2,4,11,14,15,17)</sub> | (123,200) |
| 48577<sub>(2,4,11,14,15,19)</sub> | (123,200) |
| 48586<sub>(2,4,11,14,17,19)</sub> | (123,200) |
| 48601<sub>(2,4,11,15,17,19)</sub> | (123,200) |
| 48659<sub>(2,4,12,14,15,17)</sub> | (123,200) |
| 48661<sub>(2,4,12,14,15,19)</sub> | (123,200) |
| 48670<sub>(2,4,12,14,17,19)</sub> | (123,200) |
| 48685<sub>(2,4,12,15,17,19)</sub> | (123,200) |
| 48725<sub>(2,4,13,14,17,18)</sub> | (123,110) |
| 48776<sub>(2,4,14,15,17,19)</sub> | (123,200) |
| 49863<sub>(2,5,8,13,14,17)</sub> | (123,110) |
| 49864<sub>(2,5,8,13,14,18)</sub> | (123,110) |
| 49879<sub>(2,5,8,13,17,18)</sub> | (123,110) |
| 49900<sub>(2,5,8,14,17,18)</sub> | (123,110) |
| 50545<sub>(2,5,13,14,17,18)</sub> | (123,110) |
| 53626<sub>(2,8,13,14,17,18)</sub> | (123,110) |
| 54595<sub>(2,11,12,14,15,17)</sub> | (123,200) |
| 54597<sub>(2,11,12,14,15,19)</sub> | (123,200) |
| 54606<sub>(2,11,12,14,17,19)</sub> | (123,200) |
| 54621<sub>(2,11,12,15,17,19)</sub> | (123,200) |
| 54712<sub>(2,11,14,15,17,19)</sub> | (123,200) |
| 54838<sub>(2,12,14,15,17,19)</sub> | (123,200) |
| 55729<sub>(3,4,6,8,14,15)</sub> | (123,220) |
| 55732<sub>(3,4,6,8,14,18)</sub> | (123,220) |
| 55733<sub>(3,4,6,8,14,19)</sub> | (123,220) |
| 55738<sub>(3,4,6,8,15,18)</sub> | (123,220) |
| 55739<sub>(3,4,6,8,15,19)</sub> | (123,220) |
| 55751<sub>(3,4,6,8,18,19)</sub> | (123,220) |
| 55989<sub>(3,4,6,14,15,18)</sub> | (123,220) |
| 55990<sub>(3,4,6,14,15,19)</sub> | (123,220) |
| 56002<sub>(3,4,6,14,18,19)</sub> | (123,220) |
| 56017<sub>(3,4,6,15,18,19)</sub> | (123,220) |
| 56639<sub>(3,4,8,14,15,18)</sub> | (123,220) |
| 56640<sub>(3,4,8,14,15,19)</sub> | (123,220) |
| 56652<sub>(3,4,8,14,18,19)</sub> | (123,220) |
| 56667<sub>(3,4,8,15,18,19)</sub> | (123,220) |
| 56794<sub>(3,4,9,12,13,15)</sub> | (123,010) |
| 56796<sub>(3,4,9,12,13,17)</sub> | (123,010) |
| 56797<sub>(3,4,9,12,13,18)</sub> | (123,010) |
| 56809<sub>(3,4,9,12,15,17)</sub> | (123,010) |
| 56810<sub>(3,4,9,12,15,18)</sub> | (123,010) |
| 56819<sub>(3,4,9,12,17,18)</sub> | (123,010) |
| 56837<sub>(3,4,9,13,15,17)</sub> | (123,010) |
| 56838<sub>(3,4,9,13,15,18)</sub> | (123,010) |
| 56847<sub>(3,4,9,13,17,18)</sub> | (123,010) |
| 56883<sub>(3,4,9,15,17,18)</sub> | (123,010) |
| 57206<sub>(3,4,12,13,15,17)</sub> | (123,010) |
| 57207<sub>(3,4,12,13,15,18)</sub> | (123,010) |
| 57216<sub>(3,4,12,13,17,18)</sub> | (123,010) |
| 57252<sub>(3,4,12,15,17,18)</sub> | (123,010) |
| 57308<sub>(3,4,13,15,17,18)</sub> | (123,010) |
| 57347<sub>(3,4,14,15,18,19)</sub> | (123,220) |
| 59824<sub>(3,6,8,14,15,18)</sub> | (123,220) |
| 59825<sub>(3,6,8,14,15,19)</sub> | (123,220) |
| 59837<sub>(3,6,8,14,18,19)</sub> | (123,220) |
| 59852<sub>(3,6,8,15,18,19)</sub> | (123,220) |
| 60532<sub>(3,6,14,15,18,19)</sub> | (123,220) |
| 62248<sub>(3,8,14,15,18,19)</sub> | (123,220) |
| 62602<sub>(3,9,12,13,15,17)</sub> | (123,010) |
| 62603<sub>(3,9,12,13,15,18)</sub> | (123,010) |
| 62612<sub>(3,9,12,13,17,18)</sub> | (123,010) |
| 62648<sub>(3,9,12,15,17,18)</sub> | (123,010) |
| 62704<sub>(3,9,13,15,17,18)</sub> | (123,010) |
| 63370<sub>(3,12,13,15,17,18)</sub> | (123,010) |
| 64619<sub>(4,5,8,13,14,17)</sub> | (123,110) |
| 64620<sub>(4,5,8,13,14,18)</sub> | (123,110) |
| 64635<sub>(4,5,8,13,17,18)</sub> | (123,110) |
| 64656<sub>(4,5,8,14,17,18)</sub> | (123,110) |
| 65301<sub>(4,5,13,14,17,18)</sub> | (123,110) |
| 66012<sub>(4,6,8,14,15,18)</sub> | (123,220) |
| 66013<sub>(4,6,8,14,15,19)</sub> | (123,220) |
| 66025<sub>(4,6,8,14,18,19)</sub> | (123,220) |
| 66040<sub>(4,6,8,15,18,19)</sub> | (123,220) |
| 66720<sub>(4,6,14,15,18,19)</sub> | (123,220) |
| 66991<sub>(4,7,8,13,15,17)</sub> | (123,000) |
| 66993<sub>(4,7,8,13,15,19)</sub> | (123,000) |
| 67002<sub>(4,7,8,13,17,19)</sub> | (123,000) |
| 67038<sub>(4,7,8,15,17,19)</sub> | (123,000) |
| 67683<sub>(4,7,13,15,17,19)</sub> | (123,000) |
| 68382<sub>(4,8,13,14,17,18)</sub> | (123,110) |
| 68398<sub>(4,8,13,15,17,19)</sub> | (123,000) |
| 68436<sub>(4,8,14,15,18,19)</sub> | (123,220) |
| 68790<sub>(4,9,12,13,15,17)</sub> | (123,010) |
| 68791<sub>(4,9,12,13,15,18)</sub> | (123,010) |
| 68800<sub>(4,9,12,13,17,18)</sub> | (123,010) |
| 68836<sub>(4,9,12,15,17,18)</sub> | (123,010) |
| 68892<sub>(4,9,13,15,17,18)</sub> | (123,010) |
| 69115<sub>(4,10,12,13,14,18)</sub> | (123,120) |
| 69116<sub>(4,10,12,13,14,19)</sub> | (123,120) |
| 69134<sub>(4,10,12,13,18,19)</sub> | (123,120) |
| 69155<sub>(4,10,12,14,18,19)</sub> | (123,120) |
| 69211<sub>(4,10,13,14,18,19)</sub> | (123,120) |
| 69351<sub>(4,11,12,14,15,17)</sub> | (123,200) |
| 69353<sub>(4,11,12,14,15,19)</sub> | (123,200) |
| 69362<sub>(4,11,12,14,17,19)</sub> | (123,200) |
| 69377<sub>(4,11,12,15,17,19)</sub> | (123,200) |
| 69468<sub>(4,11,14,15,17,19)</sub> | (123,200) |
| 69547<sub>(4,12,13,14,18,19)</sub> | (123,120) |
| 69558<sub>(4,12,13,15,17,18)</sub> | (123,010) |
| 69594<sub>(4,12,14,15,17,19)</sub> | (123,200) |
| 72536<sub>(5,8,11,12,13,15)</sub> | (123,020) |
| 72539<sub>(5,8,11,12,13,18)</sub> | (123,020) |
| 72540<sub>(5,8,11,12,13,19)</sub> | (123,020) |
| 72552<sub>(5,8,11,12,15,18)</sub> | (123,020) |
| 72553<sub>(5,8,11,12,15,19)</sub> | (123,020) |
| 72565<sub>(5,8,11,12,18,19)</sub> | (123,020) |
| 72580<sub>(5,8,11,13,15,18)</sub> | (123,020) |
| 72581<sub>(5,8,11,13,15,19)</sub> | (123,020) |
| 72593<sub>(5,8,11,13,18,19)</sub> | (123,020) |
| 72629<sub>(5,8,11,15,18,19)</sub> | (123,020) |
| 72664<sub>(5,8,12,13,15,18)</sub> | (123,020) |
| 72665<sub>(5,8,12,13,15,19)</sub> | (123,020) |
| 72677<sub>(5,8,12,13,18,19)</sub> | (123,020) |
| 72713<sub>(5,8,12,15,18,19)</sub> | (123,020) |
| 72750<sub>(5,8,13,14,17,18)</sub> | (123,110) |
| 72769<sub>(5,8,13,15,18,19)</sub> | (123,020) |
| 73699<sub>(5,11,12,13,15,18)</sub> | (123,020) |
| 73700<sub>(5,11,12,13,15,19)</sub> | (123,020) |
| 73712<sub>(5,11,12,13,18,19)</sub> | (123,020) |
| 73748<sub>(5,11,12,15,18,19)</sub> | (123,020) |
| 73804<sub>(5,11,13,15,18,19)</sub> | (123,020) |
| 73930<sub>(5,12,13,15,18,19)</sub> | (123,020) |
| 75253<sub>(6,8,9,12,13,14)</sub> | (123,100) |
| 75256<sub>(6,8,9,12,13,17)</sub> | (123,100) |
| 75258<sub>(6,8,9,12,13,19)</sub> | (123,100) |
| 75263<sub>(6,8,9,12,14,17)</sub> | (123,100) |
| 75265<sub>(6,8,9,12,14,19)</sub> | (123,100) |
| 75280<sub>(6,8,9,12,17,19)</sub> | (123,100) |
| 75291<sub>(6,8,9,13,14,17)</sub> | (123,100) |
| 75293<sub>(6,8,9,13,14,19)</sub> | (123,100) |
| 75308<sub>(6,8,9,13,17,19)</sub> | (123,100) |
| 75329<sub>(6,8,9,14,17,19)</sub> | (123,100) |
| 75660<sub>(6,8,12,13,14,17)</sub> | (123,100) |
| 75662<sub>(6,8,12,13,14,19)</sub> | (123,100) |
| 75677<sub>(6,8,12,13,17,19)</sub> | (123,100) |
| 75698<sub>(6,8,12,14,17,19)</sub> | (123,100) |
| 75754<sub>(6,8,13,14,17,19)</sub> | (123,100) |
| 75807<sub>(6,8,14,15,18,19)</sub> | (123,220) |
| 76155<sub>(6,9,12,13,14,17)</sub> | (123,100) |
| 76157<sub>(6,9,12,13,14,19)</sub> | (123,100) |
| 76172<sub>(6,9,12,13,17,19)</sub> | (123,100) |
| 76193<sub>(6,9,12,14,17,19)</sub> | (123,100) |
| 76249<sub>(6,9,13,14,17,19)</sub> | (123,100) |
| 76915<sub>(6,12,13,14,17,19)</sub> | (123,100) |
| 77428<sub>(7,8,10,12,14,15)</sub> | (123,210) |
| 77430<sub>(7,8,10,12,14,17)</sub> | (123,210) |
| 77431<sub>(7,8,10,12,14,18)</sub> | (123,210) |
| 77436<sub>(7,8,10,12,15,17)</sub> | (123,210) |
| 77437<sub>(7,8,10,12,15,18)</sub> | (123,210) |
| 77446<sub>(7,8,10,12,17,18)</sub> | (123,210) |
| 77485<sub>(7,8,10,14,15,17)</sub> | (123,210) |
| 77486<sub>(7,8,10,14,15,18)</sub> | (123,210) |
| 77495<sub>(7,8,10,14,17,18)</sub> | (123,210) |
| 77510<sub>(7,8,10,15,17,18)</sub> | (123,210) |
| 77689<sub>(7,8,12,14,15,17)</sub> | (123,210) |
| 77690<sub>(7,8,12,14,15,18)</sub> | (123,210) |
| 77699<sub>(7,8,12,14,17,18)</sub> | (123,210) |
| 77714<sub>(7,8,12,15,17,18)</sub> | (123,210) |
| 77771<sub>(7,8,13,15,17,19)</sub> | (123,000) |
| 77805<sub>(7,8,14,15,17,18)</sub> | (123,210) |
| 78514<sub>(7,10,12,14,15,17)</sub> | (123,210) |
| 78515<sub>(7,10,12,14,15,18)</sub> | (123,210) |
| 78524<sub>(7,10,12,14,17,18)</sub> | (123,210) |
| 78539<sub>(7,10,12,15,17,18)</sub> | (123,210) |
| 78630<sub>(7,10,14,15,17,18)</sub> | (123,210) |
| 78966<sub>(7,12,14,15,17,18)</sub> | (123,210) |
| 79444<sub>(8,9,12,13,14,17)</sub> | (123,100) |
| 79446<sub>(8,9,12,13,14,19)</sub> | (123,100) |
| 79461<sub>(8,9,12,13,17,19)</sub> | (123,100) |
| 79482<sub>(8,9,12,14,17,19)</sub> | (123,100) |
| 79538<sub>(8,9,13,14,17,19)</sub> | (123,100) |
| 79801<sub>(8,10,12,14,15,17)</sub> | (123,210) |
| 79802<sub>(8,10,12,14,15,18)</sub> | (123,210) |
| 79811<sub>(8,10,12,14,17,18)</sub> | (123,210) |
| 79826<sub>(8,10,12,15,17,18)</sub> | (123,210) |
| 79917<sub>(8,10,14,15,17,18)</sub> | (123,210) |
| 79991<sub>(8,11,12,13,15,18)</sub> | (123,020) |
| 79992<sub>(8,11,12,13,15,19)</sub> | (123,020) |
| 80004<sub>(8,11,12,13,18,19)</sub> | (123,020) |
| 80040<sub>(8,11,12,15,18,19)</sub> | (123,020) |
| 80096<sub>(8,11,13,15,18,19)</sub> | (123,020) |
| 80204<sub>(8,12,13,14,17,19)</sub> | (123,100) |
| 80222<sub>(8,12,13,15,18,19)</sub> | (123,020) |
| 80253<sub>(8,12,14,15,17,18)</sub> | (123,210) |
| 80996<sub>(9,12,13,14,17,19)</sub> | (123,100) |
| 81010<sub>(9,12,13,15,17,18)</sub> | (123,010) |
| 81461<sub>(10,12,13,14,18,19)</sub> | (123,120) |
| 81507<sub>(10,12,14,15,17,18)</sub> | (123,210) |
| 81728<sub>(11,12,13,15,18,19)</sub> | (123,020) |
| 81760<sub>(11,12,14,15,17,19)</sub> | (123,200) |
| 105751<sub>(1,4,7,8,13,15,17)</sub> | (123,000) |
| 105753<sub>(1,4,7,8,13,15,19)</sub> | (123,000) |
| 105762<sub>(1,4,7,8,13,17,19)</sub> | (123,000) |
| 105798<sub>(1,4,7,8,15,17,19)</sub> | (123,000) |
| 106443<sub>(1,4,7,13,15,17,19)</sub> | (123,000) |
| 107158<sub>(1,4,8,13,15,17,19)</sub> | (123,000) |
| 107875<sub>(1,4,10,12,13,14,18)</sub> | (123,120) |
| 107876<sub>(1,4,10,12,13,14,19)</sub> | (123,120) |
| 107894<sub>(1,4,10,12,13,18,19)</sub> | (123,120) |
| 107915<sub>(1,4,10,12,14,18,19)</sub> | (123,120) |
| 107971<sub>(1,4,10,13,14,18,19)</sub> | (123,120) |
| 108307<sub>(1,4,12,13,14,18,19)</sub> | (123,120) |
| 116531<sub>(1,7,8,13,15,17,19)</sub> | (123,000) |
| 120221<sub>(1,10,12,13,14,18,19)</sub> | (123,120) |
| 130511<sub>(2,4,5,8,13,14,17)</sub> | (123,110) |
| 130512<sub>(2,4,5,8,13,14,18)</sub> | (123,110) |
| 130527<sub>(2,4,5,8,13,17,18)</sub> | (123,110) |
| 130548<sub>(2,4,5,8,14,17,18)</sub> | (123,110) |
| 131193<sub>(2,4,5,13,14,17,18)</sub> | (123,110) |
| 134274<sub>(2,4,8,13,14,17,18)</sub> | (123,110) |
| 135243<sub>(2,4,11,12,14,15,17)</sub> | (123,200) |
| 135245<sub>(2,4,11,12,14,15,19)</sub> | (123,200) |
| 135254<sub>(2,4,11,12,14,17,19)</sub> | (123,200) |
| 135269<sub>(2,4,11,12,15,17,19)</sub> | (123,200) |
| 135360<sub>(2,4,11,14,15,17,19)</sub> | (123,200) |
| 135486<sub>(2,4,12,14,15,17,19)</sub> | (123,200) |
| 138642<sub>(2,5,8,13,14,17,18)</sub> | (123,110) |
| 147652<sub>(2,11,12,14,15,17,19)</sub> | (123,200) |
| 150468<sub>(3,4,6,8,14,15,18)</sub> | (123,220) |
| 150469<sub>(3,4,6,8,14,15,19)</sub> | (123,220) |
| 150481<sub>(3,4,6,8,14,18,19)</sub> | (123,220) |
| 150496<sub>(3,4,6,8,15,18,19)</sub> | (123,220) |
| 151176<sub>(3,4,6,14,15,18,19)</sub> | (123,220) |
| 152892<sub>(3,4,8,14,15,18,19)</sub> | (123,220) |
| 153246<sub>(3,4,9,12,13,15,17)</sub> | (123,010) |
| 153247<sub>(3,4,9,12,13,15,18)</sub> | (123,010) |
| 153256<sub>(3,4,9,12,13,17,18)</sub> | (123,010) |
| 153292<sub>(3,4,9,12,15,17,18)</sub> | (123,010) |
| 153348<sub>(3,4,9,13,15,17,18)</sub> | (123,010) |
| 154014<sub>(3,4,12,13,15,17,18)</sub> | (123,010) |
| 160263<sub>(3,6,8,14,15,18,19)</sub> | (123,220) |
| 165466<sub>(3,9,12,13,15,17,18)</sub> | (123,010) |
| 169582<sub>(4,5,8,13,14,17,18)</sub> | (123,110) |
| 172639<sub>(4,6,8,14,15,18,19)</sub> | (123,220) |
| 174603<sub>(4,7,8,13,15,17,19)</sub> | (123,000) |
| 177842<sub>(4,9,12,13,15,17,18)</sub> | (123,010) |
| 178293<sub>(4,10,12,13,14,18,19)</sub> | (123,120) |
| 178592<sub>(4,11,12,14,15,17,19)</sub> | (123,200) |
| 184831<sub>(5,8,11,12,13,15,18)</sub> | (123,020) |
| 184832<sub>(5,8,11,12,13,15,19)</sub> | (123,020) |
| 184844<sub>(5,8,11,12,13,18,19)</sub> | (123,020) |
| 184880<sub>(5,8,11,12,15,18,19)</sub> | (123,020) |
| 184936<sub>(5,8,11,13,15,18,19)</sub> | (123,020) |
| 185062<sub>(5,8,12,13,15,18,19)</sub> | (123,020) |
| 186568<sub>(5,11,12,13,15,18,19)</sub> | (123,020) |
| 189289<sub>(6,8,9,12,13,14,17)</sub> | (123,100) |
| 189291<sub>(6,8,9,12,13,14,19)</sub> | (123,100) |
| 189306<sub>(6,8,9,12,13,17,19)</sub> | (123,100) |
| 189327<sub>(6,8,9,12,14,17,19)</sub> | (123,100) |
| 189383<sub>(6,8,9,13,14,17,19)</sub> | (123,100) |
| 190049<sub>(6,8,12,13,14,17,19)</sub> | (123,100) |
| 190841<sub>(6,9,12,13,14,17,19)</sub> | (123,100) |
| 192649<sub>(7,8,10,12,14,15,17)</sub> | (123,210) |
| 192650<sub>(7,8,10,12,14,15,18)</sub> | (123,210) |
| 192659<sub>(7,8,10,12,14,17,18)</sub> | (123,210) |
| 192674<sub>(7,8,10,12,15,17,18)</sub> | (123,210) |
| 192765<sub>(7,8,10,14,15,17,18)</sub> | (123,210) |
| 193101<sub>(7,8,12,14,15,17,18)</sub> | (123,210) |
| 194355<sub>(7,10,12,14,15,17,18)</sub> | (123,210) |
| 195560<sub>(8,9,12,13,14,17,19)</sub> | (123,100) |
| 196071<sub>(8,10,12,14,15,17,18)</sub> | (123,210) |
| 196292<sub>(8,11,12,13,15,18,19)</sub> | (123,020) |
| 252123<sub>(1,4,7,8,13,15,17,19)</sub> | (123,000) |
| 255813<sub>(1,4,10,12,13,14,18,19)</sub> | (123,120) |
| 297490<sub>(2,4,5,8,13,14,17,18)</sub> | (123,110) |
| 306500<sub>(2,4,11,12,14,15,17,19)</sub> | (123,200) |
| 332371<sub>(3,4,6,8,14,15,18,19)</sub> | (123,220) |
| 337574<sub>(3,4,9,12,13,15,17,18)</sub> | (123,010) |
| 386912<sub>(5,8,11,12,13,15,18,19)</sub> | (123,020) |
| 392615<sub>(6,8,9,12,13,14,17,19)</sub> | (123,100) |
| 396558<sub>(7,8,10,12,14,15,17,18)</sub> | (123,210) |

</details>

### Group 70\*

**Representative** $1924_{(1,4,7,15)}$

The admissible coefficient vectors are

- $(-2,-2-\omega,1-\omega),\quad (-1,-1,-\omega),\quad (-1,\omega^2,1)$,
- $(\omega^2,-1-2\omega,2+\omega),\quad (\omega,-1+\omega,-1-2\omega),\quad (-\omega,-\omega,1+\omega)$,
- $(-\omega,1,\omega),\quad (1+\omega,\omega,\omega^2),\quad (1+\omega,1+\omega,-1)$,
- $(-2\omega,1-\omega,1+2\omega),\quad (1,2+\omega,-1+\omega),\quad (2+2\omega,1+2\omega,-2-\omega)$.

| Member | $\tau$ |
|:---|:---:|
| 1963<sub>(1,4,10,18)</sub> | (213,120) |
| 2257<sub>(1,7,8,19)</sub> | (213,000) |
| 2305<sub>(1,7,13,17)</sub> | (231,210) |
| 2492<sub>(1,10,12,13)</sub> | (123,120) |
| 2513<sub>(1,10,14,19)</sub> | (231,000) |
| 2862<sub>(2,4,5,13)</sub> | (123,110) |
| 2943<sub>(2,4,11,19)</sub> | (213,200) |
| 3028<sub>(2,5,8,17)</sub> | (213,110) |
| 3086<sub>(2,5,14,18)</sub> | (231,020) |
| 3507<sub>(2,11,12,14)</sub> | (123,200) |
| 3531<sub>(2,11,15,17)</sub> | (231,110) |
| 3694<sub>(3,4,6,14)</sub> | (123,220) |
| 3736<sub>(3,4,9,17)</sub> | (213,010) |
| 3950<sub>(3,6,8,18)</sub> | (213,220) |
| 4014<sub>(3,6,15,19)</sub> | (231,100) |
| 4224<sub>(3,9,12,15)</sub> | (123,010) |
| 4235<sub>(3,9,13,18)</sub> | (231,220) |
| 5389<sub>(5,8,11,15)</sub> | (123,020) |
| 5567<sub>(5,11,12,18)</sub> | (213,020) |
| 5576<sub>(5,11,13,19)</sub> | (231,200) |
| 5821<sub>(6,8,9,13)</sub> | (123,100) |
| 5923<sub>(6,9,12,19)</sub> | (213,100) |
| 5936<sub>(6,9,14,17)</sub> | (231,010) |
| 6197<sub>(7,8,10,14)</sub> | (123,210) |
| 6340<sub>(7,10,12,17)</sub> | (213,210) |
| 6362<sub>(7,10,15,18)</sub> | (231,120) |

### Group 71\*

**Representative** $1925_{(1,4,7,16)}$

The admissible coefficient vectors are

- $(\omega^2,-1-2\omega,2+\omega),\quad (\omega^2,-\omega,1),\quad (\omega,-1+\omega,-1-2\omega)$,
- $(\omega,-1,\omega^2),\quad (1,1+\omega,\omega),\quad (1,2+\omega,-1+\omega)$.

<details>
<summary>Show 53 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 1965<sub>(1,4,10,20)</sub> | (213,120) |
| 2258<sub>(1,7,8,20)</sub> | (213,000) |
| 2309<sub>(1,7,13,21)</sub> | (231,210) |
| 2317<sub>(1,7,15,16)</sub> | (132,210) |
| 2331<sub>(1,7,17,21)</sub> | (321,120) |
| 2335<sub>(1,7,19,20)</sub> | (312,120) |
| 2495<sub>(1,10,12,16)</sub> | (123,120) |
| 2503<sub>(1,10,13,16)</sub> | (132,000) |
| 2515<sub>(1,10,14,21)</sub> | (231,000) |
| 2532<sub>(1,10,18,20)</sub> | (312,210) |
| 2535<sub>(1,10,19,21)</sub> | (321,210) |
| 2865<sub>(2,4,5,16)</sub> | (123,110) |
| 2944<sub>(2,4,11,20)</sub> | (213,200) |
| 3031<sub>(2,5,8,20)</sub> | (213,110) |
| 3077<sub>(2,5,13,16)</sub> | (132,020) |
| 3089<sub>(2,5,14,21)</sub> | (231,020) |
| 3103<sub>(2,5,17,20)</sub> | (312,200) |
| 3107<sub>(2,5,18,21)</sub> | (321,200) |
| 3509<sub>(2,11,12,16)</sub> | (123,200) |
| 3524<sub>(2,11,14,16)</sub> | (132,110) |
| 3535<sub>(2,11,15,21)</sub> | (231,110) |
| 3544<sub>(2,11,17,21)</sub> | (321,020) |
| 3548<sub>(2,11,19,20)</sub> | (312,020) |
| 3696<sub>(3,4,6,16)</sub> | (123,220) |
| 3739<sub>(3,4,9,20)</sub> | (213,010) |
| 3952<sub>(3,6,8,20)</sub> | (213,220) |
| 4005<sub>(3,6,14,16)</sub> | (132,100) |
| 4016<sub>(3,6,15,21)</sub> | (231,100) |
| 4027<sub>(3,6,18,20)</sub> | (312,010) |
| 4030<sub>(3,6,19,21)</sub> | (321,010) |
| 4225<sub>(3,9,12,16)</sub> | (123,010) |
| 4238<sub>(3,9,13,21)</sub> | (231,220) |
| 4246<sub>(3,9,15,16)</sub> | (132,220) |
| 4259<sub>(3,9,17,20)</sub> | (312,100) |
| 4263<sub>(3,9,18,21)</sub> | (321,100) |
| 5390<sub>(5,8,11,16)</sub> | (123,020) |
| 5569<sub>(5,11,12,20)</sub> | (213,020) |
| 5578<sub>(5,11,13,21)</sub> | (231,200) |
| 5586<sub>(5,11,15,16)</sub> | (132,200) |
| 5602<sub>(5,11,18,20)</sub> | (312,110) |
| 5605<sub>(5,11,19,21)</sub> | (321,110) |
| 5824<sub>(6,8,9,16)</sub> | (123,100) |
| 5924<sub>(6,9,12,20)</sub> | (213,100) |
| 5928<sub>(6,9,13,16)</sub> | (132,010) |
| 5940<sub>(6,9,14,21)</sub> | (231,010) |
| 5955<sub>(6,9,17,21)</sub> | (321,220) |
| 5959<sub>(6,9,19,20)</sub> | (312,220) |
| 6199<sub>(7,8,10,16)</sub> | (123,210) |
| 6343<sub>(7,10,12,20)</sub> | (213,210) |
| 6354<sub>(7,10,14,16)</sub> | (132,120) |
| 6365<sub>(7,10,15,21)</sub> | (231,120) |
| 6373<sub>(7,10,17,20)</sub> | (312,000) |
| 6377<sub>(7,10,18,21)</sub> | (321,000) |

</details>

### Group 72\*

**Representative** $1926_{(1,4,7,17)}$

The admissible coefficient vectors are

- $(-2-\omega,\omega^2,1-\omega),\quad (-1+\omega,-2,-1-2\omega),\quad (-1,-1,-\omega)$,
- $(\omega^2,-\omega,1),\quad (\omega,-1,\omega^2),\quad (-1-2\omega,-2\omega,2+\omega)$,
- $(1+2\omega,\omega,-2-\omega),\quad (-\omega,-\omega,1+\omega),\quad (1+\omega,1+\omega,-1)$,
- $(1,1+\omega,\omega),\quad (1-\omega,1,1+2\omega),\quad (2+\omega,2+2\omega,-1+\omega)$.

| Member | $\tau$ |
|:---|:---:|
| 1959<sub>(1,4,10,14)</sub> | (213,120) |
| 2251<sub>(1,7,8,13)</sub> | (213,000) |
| 2320<sub>(1,7,15,19)</sub> | (132,210) |
| 2498<sub>(1,10,12,19)</sub> | (123,120) |
| 2505<sub>(1,10,13,18)</sub> | (132,000) |
| 2867<sub>(2,4,5,18)</sub> | (123,110) |
| 2939<sub>(2,4,11,15)</sub> | (213,200) |
| 3025<sub>(2,5,8,14)</sub> | (213,110) |
| 3078<sub>(2,5,13,17)</sub> | (132,020) |
| 3510<sub>(2,11,12,17)</sub> | (123,200) |
| 3527<sub>(2,11,14,19)</sub> | (132,110) |
| 3699<sub>(3,4,6,19)</sub> | (123,220) |
| 3732<sub>(3,4,9,13)</sub> | (213,010) |
| 3947<sub>(3,6,8,15)</sub> | (213,220) |
| 4007<sub>(3,6,14,18)</sub> | (132,100) |
| 4227<sub>(3,9,12,18)</sub> | (123,010) |
| 4247<sub>(3,9,15,17)</sub> | (132,220) |
| 5393<sub>(5,8,11,19)</sub> | (123,020) |
| 5562<sub>(5,11,12,13)</sub> | (213,020) |
| 5588<sub>(5,11,15,18)</sub> | (132,200) |
| 5825<sub>(6,8,9,17)</sub> | (123,100) |
| 5918<sub>(6,9,12,14)</sub> | (213,100) |
| 5931<sub>(6,9,13,19)</sub> | (132,010) |
| 6201<sub>(7,8,10,18)</sub> | (123,210) |
| 6338<sub>(7,10,12,15)</sub> | (213,210) |
| 6355<sub>(7,10,14,17)</sub> | (132,120) |

### Group 73\*

**Representative** $1929_{(1,4,7,20)}$

The admissible coefficient vectors are

- $(-2-\omega,\omega^2,1-\omega),\quad (-1,\omega^2,1),\quad (1+2\omega,\omega,-2-\omega)$,
- $(-\omega,1,\omega),\quad (1+\omega,\omega,\omega^2),\quad (1-\omega,1,1+2\omega)$.

<details>
<summary>Show 53 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 1961<sub>(1,4,10,16)</sub> | (213,120) |
| 2254<sub>(1,7,8,16)</sub> | (213,000) |
| 2304<sub>(1,7,13,16)</sub> | (231,210) |
| 2322<sub>(1,7,15,21)</sub> | (132,210) |
| 2330<sub>(1,7,17,20)</sub> | (321,120) |
| 2336<sub>(1,7,19,21)</sub> | (312,120) |
| 2499<sub>(1,10,12,20)</sub> | (123,120) |
| 2508<sub>(1,10,13,21)</sub> | (132,000) |
| 2510<sub>(1,10,14,16)</sub> | (231,000) |
| 2533<sub>(1,10,18,21)</sub> | (312,210) |
| 2534<sub>(1,10,19,20)</sub> | (321,210) |
| 2869<sub>(2,4,5,20)</sub> | (123,110) |
| 2940<sub>(2,4,11,16)</sub> | (213,200) |
| 3027<sub>(2,5,8,16)</sub> | (213,110) |
| 3082<sub>(2,5,13,21)</sub> | (132,020) |
| 3084<sub>(2,5,14,16)</sub> | (231,020) |
| 3104<sub>(2,5,17,21)</sub> | (312,200) |
| 3106<sub>(2,5,18,20)</sub> | (321,200) |
| 3513<sub>(2,11,12,20)</sub> | (123,200) |
| 3529<sub>(2,11,14,21)</sub> | (132,110) |
| 3530<sub>(2,11,15,16)</sub> | (231,110) |
| 3543<sub>(2,11,17,20)</sub> | (321,020) |
| 3549<sub>(2,11,19,21)</sub> | (312,020) |
| 3700<sub>(3,4,6,20)</sub> | (123,220) |
| 3735<sub>(3,4,9,16)</sub> | (213,010) |
| 3948<sub>(3,6,8,16)</sub> | (213,220) |
| 4010<sub>(3,6,14,21)</sub> | (132,100) |
| 4011<sub>(3,6,15,16)</sub> | (231,100) |
| 4028<sub>(3,6,18,21)</sub> | (312,010) |
| 4029<sub>(3,6,19,20)</sub> | (321,010) |
| 4229<sub>(3,9,12,20)</sub> | (123,010) |
| 4233<sub>(3,9,13,16)</sub> | (231,220) |
| 4251<sub>(3,9,15,21)</sub> | (132,220) |
| 4260<sub>(3,9,17,21)</sub> | (312,100) |
| 4262<sub>(3,9,18,20)</sub> | (321,100) |
| 5394<sub>(5,8,11,20)</sub> | (123,020) |
| 5565<sub>(5,11,12,16)</sub> | (213,020) |
| 5573<sub>(5,11,13,16)</sub> | (231,200) |
| 5591<sub>(5,11,15,21)</sub> | (132,200) |
| 5603<sub>(5,11,18,21)</sub> | (312,110) |
| 5604<sub>(5,11,19,20)</sub> | (321,110) |
| 5828<sub>(6,8,9,20)</sub> | (123,100) |
| 5920<sub>(6,9,12,16)</sub> | (213,100) |
| 5933<sub>(6,9,13,21)</sub> | (132,010) |
| 5935<sub>(6,9,14,16)</sub> | (231,010) |
| 5954<sub>(6,9,17,20)</sub> | (321,220) |
| 5960<sub>(6,9,19,21)</sub> | (312,220) |
| 6203<sub>(7,8,10,20)</sub> | (123,210) |
| 6339<sub>(7,10,12,16)</sub> | (213,210) |
| 6359<sub>(7,10,14,21)</sub> | (132,120) |
| 6360<sub>(7,10,15,16)</sub> | (231,120) |
| 6374<sub>(7,10,17,21)</sub> | (312,000) |
| 6376<sub>(7,10,18,20)</sub> | (321,000) |

</details>

### Group 74\*

**Representative** $1989_{(1,4,13,17)}$

The admissible coefficient vectors are

- $(-2,-2-\omega,-1-2\omega),\quad (-2-\omega,\omega^2,-1-2\omega),\quad (-1+\omega,-2-\omega,\omega^2)$,
- $(-2-2\omega,-\omega,-\omega),\quad (-1,-1,-\omega),\quad (2\omega,-1,-1)$,
- $(-1-2\omega,1-\omega,1),\quad (1+2\omega,\omega,-1+\omega),\quad (-\omega,-\omega,1+\omega)$,
- $(1+\omega,1+\omega,-1),\quad (-2\omega,1-\omega,2+\omega),\quad (2+2\omega,1+2\omega,-1+\omega)$,
- $(1-\omega,1,2+\omega),\quad (2+\omega,1+2\omega,\omega),\quad (2,1+\omega,1+\omega)$.

<details>
<summary>Show 53 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 1990<sub>(1,4,13,18)</sub> | (132,000) |
| 1998<sub>(1,4,14,19)</sub> | (213,120) |
| 2004<sub>(1,4,15,19)</sub> | (312,120) |
| 2385<sub>(1,8,13,19)</sub> | (231,210) |
| 2587<sub>(1,12,13,19)</sub> | (321,210) |
| 2958<sub>(2,4,13,17)</sub> | (312,200) |
| 2966<sub>(2,4,14,18)</sub> | (123,110) |
| 2967<sub>(2,4,14,19)</sub> | (132,110) |
| 2971<sub>(2,4,15,17)</sub> | (213,200) |
| 3359<sub>(2,8,14,17)</sub> | (231,020) |
| 3561<sub>(2,12,14,17)</sub> | (321,020) |
| 3775<sub>(3,4,13,18)</sub> | (213,010) |
| 3782<sub>(3,4,14,18)</sub> | (312,010) |
| 3787<sub>(3,4,15,17)</sub> | (132,220) |
| 3789<sub>(3,4,15,19)</sub> | (123,220) |
| 4182<sub>(3,8,15,18)</sub> | (231,100) |
| 4384<sub>(3,12,15,18)</sub> | (321,100) |
| 4575<sub>(4,5,13,18)</sub> | (321,200) |
| 4688<sub>(4,6,14,19)</sub> | (321,010) |
| 4783<sub>(4,7,15,17)</sub> | (321,120) |
| 4914<sub>(4,9,13,17)</sub> | (231,220) |
| 4977<sub>(4,10,14,18)</sub> | (231,000) |
| 5029<sub>(4,11,15,19)</sub> | (231,110) |
| 5408<sub>(5,8,13,17)</sub> | (132,020) |
| 5410<sub>(5,8,13,19)</sub> | (123,020) |
| 5416<sub>(5,8,14,18)</sub> | (213,110) |
| 5422<sub>(5,8,15,18)</sub> | (312,110) |
| 5611<sub>(5,12,13,18)</sub> | (231,200) |
| 5865<sub>(6,8,13,19)</sub> | (312,220) |
| 5870<sub>(6,8,14,17)</sub> | (123,100) |
| 5871<sub>(6,8,14,18)</sub> | (132,100) |
| 5878<sub>(6,8,15,19)</sub> | (213,220) |
| 6074<sub>(6,12,14,19)</sub> | (231,010) |
| 6227<sub>(7,8,13,17)</sub> | (213,000) |
| 6234<sub>(7,8,14,17)</sub> | (312,000) |
| 6241<sub>(7,8,15,18)</sub> | (123,210) |
| 6242<sub>(7,8,15,19)</sub> | (132,210) |
| 6442<sub>(7,12,15,17)</sub> | (231,120) |
| 6579<sub>(8,9,13,17)</sub> | (321,220) |
| 6642<sub>(8,10,14,18)</sub> | (321,000) |
| 6694<sub>(8,11,15,19)</sub> | (321,110) |
| 6936<sub>(9,12,13,18)</sub> | (123,010) |
| 6937<sub>(9,12,13,19)</sub> | (132,010) |
| 6942<sub>(9,12,14,17)</sub> | (213,100) |
| 6948<sub>(9,12,15,17)</sub> | (312,100) |
| 7101<sub>(10,12,13,18)</sub> | (312,210) |
| 7107<sub>(10,12,14,17)</sub> | (132,120) |
| 7109<sub>(10,12,14,19)</sub> | (123,120) |
| 7114<sub>(10,12,15,18)</sub> | (213,210) |
| 7222<sub>(11,12,13,19)</sub> | (213,020) |
| 7229<sub>(11,12,14,19)</sub> | (312,020) |
| 7233<sub>(11,12,15,17)</sub> | (123,200) |
| 7234<sub>(11,12,15,18)</sub> | (132,200) |

</details>

### Group 75\*

**Representative** $1991_{(1,4,13,19)}$

The admissible coefficient vectors are

- $(-1,-1,-\omega),\quad (-1,-\omega,-1),\quad (-\omega,-\omega,1+\omega)$,
- $(-\omega,1+\omega,-\omega),\quad (1+\omega,-1,1+\omega),\quad (1+\omega,1+\omega,-1)$.

| Member | $\tau$ |
|:---|:---:|
| 2965<sub>(2,4,14,17)</sub> | (123,110) |
| 3788<sub>(3,4,15,18)</sub> | (123,220) |
| 5409<sub>(5,8,13,18)</sub> | (123,020) |
| 5872<sub>(6,8,14,19)</sub> | (123,100) |
| 6240<sub>(7,8,15,17)</sub> | (123,210) |
| 6935<sub>(9,12,13,17)</sub> | (123,010) |
| 7108<sub>(10,12,14,18)</sub> | (123,120) |
| 7235<sub>(11,12,15,19)</sub> | (123,200) |

### Group 76\*

**Representative** $1994_{(1,4,14,15)}$

```math
F(\{1,4,14,15\})=\{(-1,-2-2\omega,1+\omega),\,(-\omega,2,-1),\,(1+\omega,2\omega,-\omega)\}.
```

<details>
<summary>Show 80 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 2012<sub>(1,4,17,18)</sub> | (213,120) |
| 2371<sub>(1,8,12,13)</sub> | (132,000) |
| 2377<sub>(1,8,12,19)</sub> | (132,000) |
| 2636<sub>(1,13,17,18)</sub> | (213,120) |
| 2649<sub>(1,14,15,19)</sub> | (123,000) |
| 2956<sub>(2,4,13,15)</sub> | (123,110) |
| 2985<sub>(2,4,18,19)</sub> | (213,200) |
| 3341<sub>(2,8,12,14)</sub> | (132,110) |
| 3344<sub>(2,8,12,17)</sub> | (132,110) |
| 3595<sub>(2,13,15,17)</sub> | (123,110) |
| 3630<sub>(2,14,18,19)</sub> | (213,200) |
| 3771<sub>(3,4,13,14)</sub> | (123,220) |
| 3798<sub>(3,4,17,19)</sub> | (213,010) |
| 4158<sub>(3,8,12,15)</sub> | (132,220) |
| 4161<sub>(3,8,12,18)</sub> | (132,220) |
| 4406<sub>(3,13,14,18)</sub> | (123,220) |
| 4458<sub>(3,15,17,19)</sub> | (213,010) |
| 4562<sub>(4,5,12,13)</sub> | (132,020) |
| 4567<sub>(4,5,12,18)</sub> | (132,020) |
| 4668<sub>(4,6,12,14)</sub> | (132,100) |
| 4673<sub>(4,6,12,19)</sub> | (132,100) |
| 4760<sub>(4,7,12,15)</sub> | (132,210) |
| 4762<sub>(4,7,12,17)</sub> | (132,210) |
| 4806<sub>(4,8,9,13)</sub> | (132,010) |
| 4810<sub>(4,8,9,17)</sub> | (132,010) |
| 4818<sub>(4,8,10,14)</sub> | (132,120) |
| 4822<sub>(4,8,10,18)</sub> | (132,120) |
| 4829<sub>(4,8,11,15)</sub> | (132,200) |
| 4833<sub>(4,8,11,19)</sub> | (132,200) |
| 5413<sub>(5,8,14,15)</sub> | (123,020) |
| 5432<sub>(5,8,17,19)</sub> | (213,110) |
| 5662<sub>(5,13,17,19)</sub> | (213,110) |
| 5673<sub>(5,14,15,18)</sub> | (123,020) |
| 5861<sub>(6,8,13,15)</sub> | (123,100) |
| 5886<sub>(6,8,17,18)</sub> | (213,220) |
| 6108<sub>(6,13,15,19)</sub> | (123,100) |
| 6137<sub>(6,14,17,18)</sub> | (213,220) |
| 6224<sub>(7,8,13,14)</sub> | (123,210) |
| 6254<sub>(7,8,18,19)</sub> | (213,000) |
| 6464<sub>(7,13,14,17)</sub> | (123,210) |
| 6520<sub>(7,15,18,19)</sub> | (213,000) |
| 6940<sub>(9,12,14,15)</sub> | (123,010) |
| 6962<sub>(9,12,18,19)</sub> | (213,100) |
| 6990<sub>(9,13,18,19)</sub> | (213,100) |
| 6997<sub>(9,14,15,17)</sub> | (123,010) |
| 7098<sub>(10,12,13,15)</sub> | (123,120) |
| 7124<sub>(10,12,17,19)</sub> | (213,210) |
| 7142<sub>(10,13,15,18)</sub> | (123,120) |
| 7173<sub>(10,14,17,19)</sub> | (213,210) |
| 7217<sub>(11,12,13,14)</sub> | (123,200) |
| 7243<sub>(11,12,17,18)</sub> | (213,020) |
| 7257<sub>(11,13,14,19)</sub> | (123,200) |
| 7307<sub>(11,15,17,18)</sub> | (213,020) |
| 9946<sub>(1,4,13,17,18)</sub> | (213,120) |
| 9959<sub>(1,4,14,15,19)</sub> | (123,000) |
| 11562<sub>(1,8,12,13,19)</sub> | (132,000) |
| 13812<sub>(2,4,13,15,17)</sub> | (123,110) |
| 13847<sub>(2,4,14,18,19)</sub> | (213,200) |
| 15443<sub>(2,8,12,14,17)</sub> | (132,110) |
| 16867<sub>(3,4,13,14,18)</sub> | (123,220) |
| 16919<sub>(3,4,15,17,19)</sub> | (213,010) |
| 18510<sub>(3,8,12,15,18)</sub> | (132,220) |
| 19772<sub>(4,5,12,13,18)</sub> | (132,020) |
| 20235<sub>(4,6,12,14,19)</sub> | (132,100) |
| 20603<sub>(4,7,12,15,17)</sub> | (132,210) |
| 20740<sub>(4,8,9,13,17)</sub> | (132,010) |
| 20803<sub>(4,8,10,14,18)</sub> | (132,120) |
| 20855<sub>(4,8,11,15,19)</sub> | (132,200) |
| 22748<sub>(5,8,13,17,19)</sub> | (213,110) |
| 22759<sub>(5,8,14,15,18)</sub> | (123,020) |
| 24104<sub>(6,8,13,15,19)</sub> | (123,100) |
| 24133<sub>(6,8,14,17,18)</sub> | (213,220) |
| 25097<sub>(7,8,13,14,17)</sub> | (123,210) |
| 25153<sub>(7,8,15,18,19)</sub> | (213,000) |
| 26916<sub>(9,12,13,18,19)</sub> | (213,100) |
| 26923<sub>(9,12,14,15,17)</sub> | (123,010) |
| 27233<sub>(10,12,13,15,18)</sub> | (123,120) |
| 27264<sub>(10,12,14,17,19)</sub> | (213,210) |
| 27438<sub>(11,12,13,14,19)</sub> | (123,200) |
| 27488<sub>(11,12,15,17,18)</sub> | (213,020) |

</details>

### Group 77\*

**Representative** $1995_{(1,4,14,16)}$

The admissible coefficient vectors are

- $(\omega^2,1-\omega,-2-\omega),\quad (\omega^2,1-\omega,-1+\omega),\quad (\omega^2,1-\omega,-1)$,
- $(\omega,-2-\omega,1+2\omega),\quad (\omega,-2-\omega,1+\omega),\quad (\omega,-2-\omega,2+\omega)$,
- $(1,1+2\omega,-1-2\omega),\quad (1,1+2\omega,-\omega),\quad (1,1+2\omega,1-\omega)$.

<details>
<summary>Show 53 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 2014<sub>(1,4,17,20)</sub> | (213,120) |
| 2382<sub>(1,8,13,16)</sub> | (132,000) |
| 2615<sub>(1,12,19,20)</sub> | (312,120) |
| 2642<sub>(1,13,18,21)</sub> | (231,210) |
| 2680<sub>(1,15,19,21)</sub> | (321,210) |
| 2970<sub>(2,4,15,16)</sub> | (123,110) |
| 2986<sub>(2,4,18,20)</sub> | (213,200) |
| 3358<sub>(2,8,14,16)</sub> | (132,110) |
| 3579<sub>(2,12,17,20)</sub> | (312,200) |
| 3608<sub>(2,13,17,21)</sub> | (321,020) |
| 3634<sub>(2,14,19,21)</sub> | (231,020) |
| 3773<sub>(3,4,13,16)</sub> | (123,220) |
| 3804<sub>(3,4,19,20)</sub> | (213,010) |
| 4180<sub>(3,8,15,16)</sub> | (132,220) |
| 4398<sub>(3,12,18,20)</sub> | (312,010) |
| 4448<sub>(3,14,18,21)</sub> | (321,100) |
| 4460<sub>(3,15,17,21)</sub> | (231,100) |
| 4602<sub>(4,5,18,20)</sub> | (312,110) |
| 4709<sub>(4,6,19,20)</sub> | (312,220) |
| 4795<sub>(4,7,17,20)</sub> | (312,000) |
| 4913<sub>(4,9,13,16)</sub> | (132,010) |
| 4975<sub>(4,10,14,16)</sub> | (132,120) |
| 5026<sub>(4,11,15,16)</sub> | (132,200) |
| 5414<sub>(5,8,14,16)</sub> | (123,020) |
| 5438<sub>(5,8,19,20)</sub> | (213,110) |
| 5609<sub>(5,12,13,16)</sub> | (132,020) |
| 5664<sub>(5,13,17,21)</sub> | (231,200) |
| 5703<sub>(5,15,18,21)</sub> | (321,200) |
| 5875<sub>(6,8,15,16)</sub> | (123,100) |
| 5888<sub>(6,8,17,20)</sub> | (213,220) |
| 6071<sub>(6,12,14,16)</sub> | (132,100) |
| 6124<sub>(6,13,19,21)</sub> | (321,010) |
| 6143<sub>(6,14,18,21)</sub> | (231,010) |
| 6226<sub>(7,8,13,16)</sub> | (123,210) |
| 6255<sub>(7,8,18,20)</sub> | (213,000) |
| 6441<sub>(7,12,15,16)</sub> | (132,210) |
| 6504<sub>(7,14,17,21)</sub> | (321,120) |
| 6524<sub>(7,15,19,21)</sub> | (231,120) |
| 6604<sub>(8,9,17,20)</sub> | (312,100) |
| 6662<sub>(8,10,18,20)</sub> | (312,210) |
| 6709<sub>(8,11,19,20)</sub> | (312,020) |
| 6941<sub>(9,12,14,16)</sub> | (123,010) |
| 6963<sub>(9,12,18,20)</sub> | (213,100) |
| 6994<sub>(9,13,19,21)</sub> | (231,220) |
| 7025<sub>(9,15,17,21)</sub> | (321,220) |
| 7112<sub>(10,12,15,16)</sub> | (123,120) |
| 7130<sub>(10,12,19,20)</sub> | (213,210) |
| 7157<sub>(10,13,18,21)</sub> | (321,000) |
| 7175<sub>(10,14,17,21)</sub> | (231,000) |
| 7219<sub>(11,12,13,16)</sub> | (123,200) |
| 7245<sub>(11,12,17,20)</sub> | (213,020) |
| 7300<sub>(11,14,19,21)</sub> | (321,110) |
| 7313<sub>(11,15,18,21)</sub> | (231,110) |

</details>

### Group 78\*

**Representative** $1997_{(1,4,14,18)}$

The admissible coefficient vectors are

- $(-1+\omega,-2-\omega,\omega),\quad (-1,-\omega,-1),\quad (-1-2\omega,1-\omega,\omega^2)$,
- $(-\omega,1+\omega,-\omega),\quad (1+\omega,-1,1+\omega),\quad (2+\omega,1+2\omega,1)$.

<details>
<summary>Show 53 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 2002<sub>(1,4,15,17)</sub> | (213,120) |
| 2383<sub>(1,8,13,17)</sub> | (132,000) |
| 2398<sub>(1,8,15,19)</sub> | (321,210) |
| 2586<sub>(1,12,13,18)</sub> | (231,210) |
| 2594<sub>(1,12,14,19)</sub> | (312,120) |
| 2959<sub>(2,4,13,18)</sub> | (213,200) |
| 2973<sub>(2,4,15,19)</sub> | (123,110) |
| 3352<sub>(2,8,13,17)</sub> | (321,020) |
| 3360<sub>(2,8,14,18)</sub> | (132,110) |
| 3563<sub>(2,12,14,19)</sub> | (231,020) |
| 3567<sub>(2,12,15,17)</sub> | (312,200) |
| 3774<sub>(3,4,13,17)</sub> | (123,220) |
| 3783<sub>(3,4,14,19)</sub> | (213,010) |
| 4176<sub>(3,8,14,18)</sub> | (321,100) |
| 4183<sub>(3,8,15,19)</sub> | (132,220) |
| 4371<sub>(3,12,13,18)</sub> | (312,010) |
| 4383<sub>(3,12,15,17)</sub> | (231,100) |
| 4574<sub>(4,5,13,17)</sub> | (231,200) |
| 4582<sub>(4,5,14,18)</sub> | (312,110) |
| 4687<sub>(4,6,14,18)</sub> | (231,010) |
| 4694<sub>(4,6,15,19)</sub> | (312,220) |
| 4770<sub>(4,7,13,17)</sub> | (312,000) |
| 4785<sub>(4,7,15,19)</sub> | (231,120) |
| 4915<sub>(4,9,13,18)</sub> | (132,010) |
| 4927<sub>(4,9,15,17)</sub> | (321,220) |
| 4970<sub>(4,10,13,18)</sub> | (321,000) |
| 4978<sub>(4,10,14,19)</sub> | (132,120) |
| 5023<sub>(4,11,14,19)</sub> | (321,110) |
| 5027<sub>(4,11,15,17)</sub> | (132,200) |
| 5415<sub>(5,8,14,17)</sub> | (123,020) |
| 5423<sub>(5,8,15,19)</sub> | (213,110) |
| 5612<sub>(5,12,13,19)</sub> | (132,020) |
| 5624<sub>(5,12,15,18)</sub> | (321,200) |
| 5863<sub>(6,8,13,17)</sub> | (213,220) |
| 5877<sub>(6,8,15,18)</sub> | (123,100) |
| 6067<sub>(6,12,13,19)</sub> | (321,010) |
| 6072<sub>(6,12,14,17)</sub> | (132,100) |
| 6229<sub>(7,8,13,19)</sub> | (123,210) |
| 6235<sub>(7,8,14,18)</sub> | (213,000) |
| 6436<sub>(7,12,14,17)</sub> | (321,120) |
| 6443<sub>(7,12,15,18)</sub> | (132,210) |
| 6581<sub>(8,9,13,19)</sub> | (231,220) |
| 6586<sub>(8,9,14,17)</sub> | (312,100) |
| 6641<sub>(8,10,14,17)</sub> | (231,000) |
| 6648<sub>(8,10,15,18)</sub> | (312,210) |
| 6681<sub>(8,11,13,19)</sub> | (312,020) |
| 6693<sub>(8,11,15,18)</sub> | (231,110) |
| 6944<sub>(9,12,14,19)</sub> | (123,010) |
| 6949<sub>(9,12,15,18)</sub> | (213,100) |
| 7102<sub>(10,12,13,19)</sub> | (213,210) |
| 7113<sub>(10,12,15,17)</sub> | (123,120) |
| 7221<sub>(11,12,13,18)</sub> | (123,200) |
| 7227<sub>(11,12,14,17)</sub> | (213,020) |

</details>

### Group 79\*

**Representative** $2001_{(1,4,15,16)}$

The admissible coefficient vectors are

- $(\omega^2,-1-2\omega,1+2\omega),\quad (\omega^2,-1-2\omega,1+\omega),\quad (\omega^2,-1-2\omega,2+\omega)$,
- $(\omega,-1+\omega,-1-2\omega),\quad (\omega,-1+\omega,-\omega),\quad (\omega,-1+\omega,1-\omega)$,
- $(1,2+\omega,-2-\omega),\quad (1,2+\omega,-1+\omega),\quad (1,2+\omega,-1)$.

<details>
<summary>Show 53 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 2017<sub>(1,4,18,20)</sub> | (213,120) |
| 2413<sub>(1,8,19,20)</sub> | (312,120) |
| 2584<sub>(1,12,13,16)</sub> | (132,000) |
| 2639<sub>(1,13,17,21)</sub> | (231,210) |
| 2665<sub>(1,14,19,21)</sub> | (321,210) |
| 2957<sub>(2,4,13,16)</sub> | (123,110) |
| 2988<sub>(2,4,19,20)</sub> | (213,200) |
| 3377<sub>(2,8,17,20)</sub> | (312,200) |
| 3560<sub>(2,12,14,16)</sub> | (132,110) |
| 3632<sub>(2,14,18,21)</sub> | (231,020) |
| 3644<sub>(2,15,17,21)</sub> | (321,020) |
| 3780<sub>(3,4,14,16)</sub> | (123,220) |
| 3799<sub>(3,4,17,20)</sub> | (213,010) |
| 4196<sub>(3,8,18,20)</sub> | (312,010) |
| 4382<sub>(3,12,15,16)</sub> | (132,220) |
| 4427<sub>(3,13,18,21)</sub> | (321,100) |
| 4465<sub>(3,15,19,21)</sub> | (231,100) |
| 4573<sub>(4,5,13,16)</sub> | (132,020) |
| 4685<sub>(4,6,14,16)</sub> | (132,100) |
| 4782<sub>(4,7,15,16)</sub> | (132,210) |
| 4939<sub>(4,9,17,20)</sub> | (312,100) |
| 4997<sub>(4,10,18,20)</sub> | (312,210) |
| 5044<sub>(4,11,19,20)</sub> | (312,020) |
| 5420<sub>(5,8,15,16)</sub> | (123,020) |
| 5433<sub>(5,8,17,20)</sub> | (213,110) |
| 5638<sub>(5,12,18,20)</sub> | (312,110) |
| 5669<sub>(5,13,19,21)</sub> | (231,200) |
| 5688<sub>(5,14,18,21)</sub> | (321,200) |
| 5862<sub>(6,8,13,16)</sub> | (123,100) |
| 5891<sub>(6,8,18,20)</sub> | (213,220) |
| 6095<sub>(6,12,19,20)</sub> | (312,220) |
| 6140<sub>(6,14,17,21)</sub> | (231,010) |
| 6160<sub>(6,15,19,21)</sub> | (321,010) |
| 6233<sub>(7,8,14,16)</sub> | (123,210) |
| 6257<sub>(7,8,19,20)</sub> | (213,000) |
| 6454<sub>(7,12,17,20)</sub> | (312,000) |
| 6483<sub>(7,13,17,21)</sub> | (321,120) |
| 6522<sub>(7,15,18,21)</sub> | (231,120) |
| 6578<sub>(8,9,13,16)</sub> | (132,010) |
| 6640<sub>(8,10,14,16)</sub> | (132,120) |
| 6691<sub>(8,11,15,16)</sub> | (132,200) |
| 6947<sub>(9,12,15,16)</sub> | (123,010) |
| 6965<sub>(9,12,19,20)</sub> | (213,100) |
| 6992<sub>(9,13,18,21)</sub> | (231,220) |
| 7010<sub>(9,14,17,21)</sub> | (321,220) |
| 7099<sub>(10,12,13,16)</sub> | (123,120) |
| 7125<sub>(10,12,17,20)</sub> | (213,210) |
| 7180<sub>(10,14,19,21)</sub> | (231,000) |
| 7193<sub>(10,15,18,21)</sub> | (321,000) |
| 7226<sub>(11,12,14,16)</sub> | (123,200) |
| 7248<sub>(11,12,18,20)</sub> | (213,020) |
| 7279<sub>(11,13,19,21)</sub> | (321,110) |
| 7310<sub>(11,15,17,21)</sub> | (231,110) |

</details>

### Group 80\*

**Representative** $2294_{(1,7,12,14)}$

The admissible coefficient vectors are

- $(-1/2,-1/2-\omega,1+1/2\omega),\quad (-1/2,1/2+\omega,-1-1/2\omega),\quad (-1/2-1/2\omega,-1/2-1/2\omega,1/2)$,
- $(-1/2-1/2\omega,1/2+1/2\omega,-1/2),\quad (1/2\omega,1/2\omega,-1/2-1/2\omega),\quad (1/2\omega,-1/2\omega,1/2+1/2\omega)$,
- $(-1/2\omega,-1-1/2\omega,1/2-1/2\omega),\quad (-1/2\omega,1+1/2\omega,-1/2+1/2\omega),\quad (1/2+1/2\omega,-1/2+1/2\omega,-1/2-\omega)$,
- $(1/2+1/2\omega,1/2-1/2\omega,1/2+\omega),\quad (1/2,-1/2,-1/2\omega),\quad (1/2,1/2,1/2\omega)$.

| Member | $\tau$ |
|:---|:---:|
| 2298<sub>(1,7,12,18)</sub> | (213,000) |
| 2313<sub>(1,7,14,18)</sub> | (231,210) |
| 2354<sub>(1,8,10,15)</sub> | (123,120) |
| 2356<sub>(1,8,10,17)</sub> | (213,120) |
| 2517<sub>(1,10,15,17)</sub> | (231,000) |
| 3068<sub>(2,5,12,15)</sub> | (123,110) |
| 3072<sub>(2,5,12,19)</sub> | (213,110) |
| 3093<sub>(2,5,15,19)</sub> | (231,020) |
| 3331<sub>(2,8,11,13)</sub> | (123,200) |
| 3336<sub>(2,8,11,18)</sub> | (213,200) |
| 3519<sub>(2,11,13,18)</sub> | (231,110) |
| 3987<sub>(3,6,12,13)</sub> | (123,220) |
| 3991<sub>(3,6,12,17)</sub> | (213,220) |
| 3999<sub>(3,6,13,17)</sub> | (231,100) |
| 4127<sub>(3,8,9,14)</sub> | (123,010) |
| 4132<sub>(3,8,9,19)</sub> | (213,010) |
| 4243<sub>(3,9,14,19)</sub> | (231,220) |
| 4554<sub>(4,5,11,14)</sub> | (123,020) |
| 4557<sub>(4,5,11,17)</sub> | (213,020) |
| 4639<sub>(4,6,9,15)</sub> | (123,100) |
| 4642<sub>(4,6,9,18)</sub> | (213,100) |
| 4739<sub>(4,7,10,13)</sub> | (123,210) |
| 4745<sub>(4,7,10,19)</sub> | (213,210) |
| 5581<sub>(5,11,14,17)</sub> | (231,200) |
| 5943<sub>(6,9,15,18)</sub> | (231,010) |
| 6350<sub>(7,10,13,19)</sub> | (231,120) |

### Group 81\*

**Representative** $2301_{(1,7,12,21)}$

The admissible coefficient vectors are

- $(-2/3-1/3\omega,-1/3-2/3\omega,1),\quad (-1/3+1/3\omega,1/3+2/3\omega,\omega^2),\quad (-1/3-2/3\omega,-2/3-1/3\omega,1)$,
- $(1/3+2/3\omega,-1/3+1/3\omega,\omega^2),\quad (1/3-1/3\omega,2/3+1/3\omega,\omega),\quad (2/3+1/3\omega,1/3-1/3\omega,\omega)$.

| Member | $\tau$ |
|:---|:---:|
| 2315<sub>(1,7,14,20)</sub> | (132,210) |
| 2324<sub>(1,7,16,18)</sub> | (312,120) |
| 2360<sub>(1,8,10,21)</sub> | (123,120) |
| 2520<sub>(1,10,15,20)</sub> | (132,000) |
| 2522<sub>(1,10,16,17)</sub> | (312,210) |
| 3074<sub>(2,5,12,21)</sub> | (123,110) |
| 3094<sub>(2,5,15,20)</sub> | (132,020) |
| 3098<sub>(2,5,16,19)</sub> | (312,200) |
| 3339<sub>(2,8,11,21)</sub> | (123,200) |
| 3521<sub>(2,11,13,20)</sub> | (132,110) |
| 3537<sub>(2,11,16,18)</sub> | (312,020) |
| 3995<sub>(3,6,12,21)</sub> | (123,220) |
| 4002<sub>(3,6,13,20)</sub> | (132,100) |
| 4017<sub>(3,6,16,17)</sub> | (312,010) |
| 4134<sub>(3,8,9,21)</sub> | (123,010) |
| 4244<sub>(3,9,14,20)</sub> | (132,220) |
| 4254<sub>(3,9,16,19)</sub> | (312,100) |
| 4561<sub>(4,5,11,21)</sub> | (123,020) |
| 4645<sub>(4,6,9,21)</sub> | (123,100) |
| 4747<sub>(4,7,10,21)</sub> | (123,210) |
| 5584<sub>(5,11,14,20)</sub> | (132,200) |
| 5592<sub>(5,11,16,17)</sub> | (312,110) |
| 5945<sub>(6,9,15,20)</sub> | (132,010) |
| 5948<sub>(6,9,16,18)</sub> | (312,220) |
| 6351<sub>(7,10,13,20)</sub> | (132,120) |
| 6368<sub>(7,10,16,19)</sub> | (312,000) |

### Group 82\*

**Representative** $2326_{(1,7,16,20)}$

The admissible coefficient vectors are

- $(\omega^2,\omega^2,-\omega),\quad (\omega^2,\omega^2,1+\omega),\quad (\omega^2,\omega^2,1)$,
- $(\omega^2,\omega^2,2),\quad (\omega,\omega,-2-2\omega),\quad (\omega,\omega,-1)$,
- $(\omega,\omega,\omega^2),\quad (\omega,\omega,-\omega),\quad (1,1,-1)$,
- $(1,1,2\omega),\quad (1,1,\omega),\quad (1,1,1+\omega)$.

| Member | $\tau$ |
|:---|:---:|
| 2327<sub>(1,7,16,21)</sub> | (132,210) |
| 2337<sub>(1,7,20,21)</sub> | (312,120) |
| 2525<sub>(1,10,16,20)</sub> | (123,120) |
| 2526<sub>(1,10,16,21)</sub> | (132,000) |
| 2536<sub>(1,10,20,21)</sub> | (312,210) |
| 3099<sub>(2,5,16,20)</sub> | (123,110) |
| 3100<sub>(2,5,16,21)</sub> | (132,020) |
| 3110<sub>(2,5,20,21)</sub> | (312,200) |
| 3539<sub>(2,11,16,20)</sub> | (123,200) |
| 3540<sub>(2,11,16,21)</sub> | (132,110) |
| 3550<sub>(2,11,20,21)</sub> | (312,020) |
| 4020<sub>(3,6,16,20)</sub> | (123,220) |
| 4021<sub>(3,6,16,21)</sub> | (132,100) |
| 4031<sub>(3,6,20,21)</sub> | (312,010) |
| 4255<sub>(3,9,16,20)</sub> | (123,010) |
| 4256<sub>(3,9,16,21)</sub> | (132,220) |
| 4266<sub>(3,9,20,21)</sub> | (312,100) |
| 5595<sub>(5,11,16,20)</sub> | (123,020) |
| 5596<sub>(5,11,16,21)</sub> | (132,200) |
| 5606<sub>(5,11,20,21)</sub> | (312,110) |
| 5950<sub>(6,9,16,20)</sub> | (123,100) |
| 5951<sub>(6,9,16,21)</sub> | (132,010) |
| 5961<sub>(6,9,20,21)</sub> | (312,220) |
| 6369<sub>(7,10,16,20)</sub> | (123,210) |
| 6370<sub>(7,10,16,21)</sub> | (132,120) |
| 6380<sub>(7,10,20,21)</sub> | (312,000) |

### Group 83\*

**Representative** $2379_{(1,8,12,21)}$

The admissible coefficient vectors are

- $(-2/3-1/3\omega,2/3+1/3\omega,\omega^2),\quad (-1/3+1/3\omega,1/3+2/3\omega,\omega^2),\quad (-1/3-2/3\omega,-2/3-1/3\omega,1)$,
- $(1/3+2/3\omega,-1/3-2/3\omega,\omega),\quad (1/3-1/3\omega,-1/3+1/3\omega,1),\quad (2/3+1/3\omega,1/3-1/3\omega,\omega)$.

| Member | $\tau$ |
|:---|:---:|
| 2650<sub>(1,14,15,20)</sub> | (132,000) |
| 2682<sub>(1,16,17,18)</sub> | (312,120) |
| 3348<sub>(2,8,12,21)</sub> | (123,110) |
| 3598<sub>(2,13,15,20)</sub> | (132,110) |
| 3655<sub>(2,16,18,19)</sub> | (312,200) |
| 4164<sub>(3,8,12,21)</sub> | (123,220) |
| 4408<sub>(3,13,14,20)</sub> | (132,220) |
| 4468<sub>(3,16,17,19)</sub> | (312,010) |
| 4570<sub>(4,5,12,21)</sub> | (123,020) |
| 4675<sub>(4,6,12,21)</sub> | (123,100) |
| 4766<sub>(4,7,12,21)</sub> | (123,210) |
| 4814<sub>(4,8,9,21)</sub> | (123,010) |
| 4825<sub>(4,8,10,21)</sub> | (123,120) |
| 4835<sub>(4,8,11,21)</sub> | (123,200) |
| 5675<sub>(5,14,15,20)</sub> | (132,020) |
| 5708<sub>(5,16,17,19)</sub> | (312,110) |
| 6109<sub>(6,13,15,20)</sub> | (132,100) |
| 6162<sub>(6,16,17,18)</sub> | (312,220) |
| 6467<sub>(7,13,14,20)</sub> | (132,210) |
| 6530<sub>(7,16,18,19)</sub> | (312,000) |
| 7000<sub>(9,14,15,20)</sub> | (132,010) |
| 7036<sub>(9,16,18,19)</sub> | (312,100) |
| 7144<sub>(10,13,15,20)</sub> | (132,120) |
| 7198<sub>(10,16,17,19)</sub> | (312,210) |
| 7258<sub>(11,13,14,20)</sub> | (132,200) |
| 7317<sub>(11,16,17,18)</sub> | (312,020) |

### Group 84\*

**Representative** $2396_{(1,8,15,17)}$

The admissible coefficient vectors are

- $(-1,-1,-\omega),\quad (-1-1/2\omega,-1/2+1/2\omega,-1/2\omega),\quad (-1/2+1/2\omega,-1/2,1/2-1/2\omega)$,
- $(-1/2,-1-1/2\omega,-1/2-\omega),\quad (-1/2-1/2\omega,1/2,-1/2-1/2\omega),\quad (1/2\omega,-1/2-1/2\omega,1/2\omega)$,
- $(-1/2-\omega,-1/2\omega,1/2+\omega),\quad (1/2+\omega,1+1/2\omega,-1/2),\quad (-1/2\omega,1/2-1/2\omega,1+1/2\omega)$,
- $(1/2+1/2\omega,1/2+\omega,-1/2+1/2\omega),\quad (-\omega,-\omega,1+\omega),\quad (1/2,1/2\omega,1/2)$,
- $(1+\omega,1+\omega,-1),\quad (1/2-1/2\omega,-1/2-\omega,1/2+1/2\omega),\quad (1+1/2\omega,1/2+1/2\omega,-1-1/2\omega)$.

| Member | $\tau$ |
|:---|:---:|
| 2593<sub>(1,12,14,18)</sub> | (132,000) |
| 3353<sub>(2,8,13,18)</sub> | (123,110) |
| 3569<sub>(2,12,15,19)</sub> | (132,110) |
| 4177<sub>(3,8,14,19)</sub> | (123,220) |
| 4370<sub>(3,12,13,17)</sub> | (132,220) |
| 4581<sub>(4,5,14,17)</sub> | (132,020) |
| 4693<sub>(4,6,15,18)</sub> | (132,100) |
| 4772<sub>(4,7,13,19)</sub> | (132,210) |
| 4928<sub>(4,9,15,18)</sub> | (123,010) |
| 4971<sub>(4,10,13,19)</sub> | (123,120) |
| 5021<sub>(4,11,14,17)</sub> | (123,200) |
| 5625<sub>(5,12,15,19)</sub> | (123,020) |
| 6065<sub>(6,12,13,17)</sub> | (123,100) |
| 6437<sub>(7,12,14,18)</sub> | (123,210) |
| 6588<sub>(8,9,14,19)</sub> | (132,010) |
| 6647<sub>(8,10,15,17)</sub> | (132,120) |
| 6680<sub>(8,11,13,18)</sub> | (132,200) |

### Group 85\*

**Representative** $2691_{(1,16,20,21)}$

The admissible coefficient vectors are

- $(\omega^2,\omega^2,1),\quad (\omega^2,1,\omega^2),\quad (\omega,\omega^2,\omega)$,
- $(\omega,\omega,\omega^2),\quad (1,\omega,1),\quad (1,1,\omega)$.

| Member | $\tau$ |
|:---|:---:|
| 3660<sub>(2,16,20,21)</sub> | (123,110) |
| 4476<sub>(3,16,20,21)</sub> | (123,220) |
| 5716<sub>(5,16,20,21)</sub> | (123,020) |
| 6171<sub>(6,16,20,21)</sub> | (123,100) |
| 6535<sub>(7,16,20,21)</sub> | (123,210) |
| 7041<sub>(9,16,20,21)</sub> | (123,010) |
| 7206<sub>(10,16,20,21)</sub> | (123,120) |
| 7326<sub>(11,16,20,21)</sub> | (123,200) |

### Group 86\*

**Representative** $4845_{(4,8,13,14)}$

The admissible coefficient vectors are

- $(-1,-1,-1),\quad (-2/3-1/3\omega,-1/3+1/3\omega,-1/3+1/3\omega),\quad (-1/3+1/3\omega,-2/3-1/3\omega,-2/3-1/3\omega)$,
- $(-1/3-2/3\omega,1/3-1/3\omega,1/3-1/3\omega),\quad (1/3+2/3\omega,2/3+1/3\omega,2/3+1/3\omega),\quad (-\omega,-\omega,-\omega)$,
- $(1/3-1/3\omega,-1/3-2/3\omega,-1/3-2/3\omega),\quad (2/3+1/3\omega,1/3+2/3\omega,1/3+2/3\omega),\quad (1+\omega,1+\omega,1+\omega)$.

| Member | $\tau$ |
|:---|:---:|
| 4846<sub>(4,8,13,15)</sub> | (123,220) |
| 4853<sub>(4,8,14,15)</sub> | (123,110) |
| 4871<sub>(4,8,17,18)</sub> | (213,000) |
| 4872<sub>(4,8,17,19)</sub> | (213,220) |
| 4875<sub>(4,8,18,19)</sub> | (213,110) |
| 5047<sub>(4,12,13,14)</sub> | (123,010) |
| 5048<sub>(4,12,13,15)</sub> | (123,200) |
| 5055<sub>(4,12,14,15)</sub> | (123,120) |
| 5073<sub>(4,12,17,18)</sub> | (213,200) |
| 5074<sub>(4,12,17,19)</sub> | (213,120) |
| 5077<sub>(4,12,18,19)</sub> | (213,010) |
| 6712<sub>(8,12,13,14)</sub> | (123,020) |
| 6713<sub>(8,12,13,15)</sub> | (123,210) |
| 6720<sub>(8,12,14,15)</sub> | (123,100) |
| 6738<sub>(8,12,17,18)</sub> | (213,100) |
| 6739<sub>(8,12,17,19)</sub> | (213,020) |
| 6742<sub>(8,12,18,19)</sub> | (213,210) |
| 7432<sub>(13,14,17,18)</sub> | (231,000) |
| 7433<sub>(13,14,17,19)</sub> | (231,020) |
| 7436<sub>(13,14,18,19)</sub> | (231,010) |
| 7447<sub>(13,15,17,18)</sub> | (231,200) |
| 7448<sub>(13,15,17,19)</sub> | (231,220) |
| 7451<sub>(13,15,18,19)</sub> | (231,210) |
| 7482<sub>(14,15,17,18)</sub> | (231,100) |
| 7483<sub>(14,15,17,19)</sub> | (231,120) |
| 7486<sub>(14,15,18,19)</sub> | (231,110) |

### Group 87\*

**Representative** $4848_{(4,8,13,17)}$

The admissible coefficient vectors are

- $(-1,-1,-2-2\omega),\quad (-1,-1,-1),\quad (-1,-1,\omega^2)$,
- $(-1,-1,-\omega),\quad (-\omega,-\omega,-\omega),\quad (-\omega,-\omega,1+\omega)$,
- $(-\omega,-\omega,1),\quad (-\omega,-\omega,2),\quad (1+\omega,1+\omega,-1)$,
- $(1+\omega,1+\omega,2\omega),\quad (1+\omega,1+\omega,\omega),\quad (1+\omega,1+\omega,1+\omega)$.

| Member | $\tau$ |
|:---|:---:|
| 4856<sub>(4,8,14,18)</sub> | (123,110) |
| 4863<sub>(4,8,15,19)</sub> | (123,220) |
| 5051<sub>(4,12,13,18)</sub> | (123,010) |
| 5059<sub>(4,12,14,19)</sub> | (123,120) |
| 5063<sub>(4,12,15,17)</sub> | (123,200) |
| 5086<sub>(4,13,14,18)</sub> | (132,000) |
| 5091<sub>(4,13,15,17)</sub> | (132,220) |
| 5101<sub>(4,13,17,18)</sub> | (312,200) |
| 5114<sub>(4,14,15,19)</sub> | (132,110) |
| 5126<sub>(4,14,18,19)</sub> | (312,010) |
| 5138<sub>(4,15,17,19)</sub> | (312,120) |
| 6717<sub>(8,12,13,19)</sub> | (123,020) |
| 6722<sub>(8,12,14,17)</sub> | (123,100) |
| 6729<sub>(8,12,15,18)</sub> | (123,210) |
| 6750<sub>(8,13,14,17)</sub> | (132,020) |
| 6758<sub>(8,13,15,19)</sub> | (132,210) |
| 6767<sub>(8,13,17,19)</sub> | (312,220) |
| 6778<sub>(8,14,15,18)</sub> | (132,100) |
| 6787<sub>(8,14,17,18)</sub> | (312,000) |
| 6806<sub>(8,15,18,19)</sub> | (312,110) |
| 7341<sub>(12,13,14,19)</sub> | (132,010) |
| 7346<sub>(12,13,15,18)</sub> | (132,200) |
| 7359<sub>(12,13,18,19)</sub> | (312,210) |
| 7366<sub>(12,14,15,17)</sub> | (132,120) |
| 7377<sub>(12,14,17,19)</sub> | (312,020) |
| 7391<sub>(12,15,17,18)</sub> | (312,100) |

### Group 88\*

**Representative** $4852_{(4,8,13,21)}$

```math
F(\{4,8,13,21\})=\{(-1,-1,\omega^2),\,(-\omega,-\omega,1),\,(1+\omega,1+\omega,\omega)\}.
```

<details>
<summary>Show 80 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 4859<sub>(4,8,14,21)</sub> | (123,110) |
| 4865<sub>(4,8,15,21)</sub> | (123,220) |
| 4874<sub>(4,8,17,21)</sub> | (123,000) |
| 4877<sub>(4,8,18,21)</sub> | (123,110) |
| 4879<sub>(4,8,19,21)</sub> | (123,220) |
| 5054<sub>(4,12,13,21)</sub> | (123,010) |
| 5061<sub>(4,12,14,21)</sub> | (123,120) |
| 5067<sub>(4,12,15,21)</sub> | (123,200) |
| 5076<sub>(4,12,17,21)</sub> | (123,200) |
| 5079<sub>(4,12,18,21)</sub> | (123,010) |
| 5081<sub>(4,12,19,21)</sub> | (123,120) |
| 5088<sub>(4,13,14,20)</sub> | (132,000) |
| 5094<sub>(4,13,15,20)</sub> | (132,220) |
| 5115<sub>(4,14,15,20)</sub> | (132,110) |
| 5147<sub>(4,16,17,18)</sub> | (312,200) |
| 5148<sub>(4,16,17,19)</sub> | (312,120) |
| 5151<sub>(4,16,18,19)</sub> | (312,010) |
| 6719<sub>(8,12,13,21)</sub> | (123,020) |
| 6726<sub>(8,12,14,21)</sub> | (123,100) |
| 6732<sub>(8,12,15,21)</sub> | (123,210) |
| 6741<sub>(8,12,17,21)</sub> | (123,100) |
| 6744<sub>(8,12,18,21)</sub> | (123,210) |
| 6746<sub>(8,12,19,21)</sub> | (123,020) |
| 6753<sub>(8,13,14,20)</sub> | (132,020) |
| 6759<sub>(8,13,15,20)</sub> | (132,210) |
| 6780<sub>(8,14,15,20)</sub> | (132,100) |
| 6812<sub>(8,16,17,18)</sub> | (312,000) |
| 6813<sub>(8,16,17,19)</sub> | (312,220) |
| 6816<sub>(8,16,18,19)</sub> | (312,110) |
| 7342<sub>(12,13,14,20)</sub> | (132,010) |
| 7348<sub>(12,13,15,20)</sub> | (132,200) |
| 7369<sub>(12,14,15,20)</sub> | (132,120) |
| 7401<sub>(12,16,17,18)</sub> | (312,100) |
| 7402<sub>(12,16,17,19)</sub> | (312,020) |
| 7405<sub>(12,16,18,19)</sub> | (312,210) |
| 7434<sub>(13,14,17,20)</sub> | (132,020) |
| 7437<sub>(13,14,18,20)</sub> | (132,000) |
| 7439<sub>(13,14,19,20)</sub> | (132,010) |
| 7449<sub>(13,15,17,20)</sub> | (132,220) |
| 7452<sub>(13,15,18,20)</sub> | (132,200) |
| 7454<sub>(13,15,19,20)</sub> | (132,210) |
| 7457<sub>(13,16,17,18)</sub> | (312,200) |
| 7458<sub>(13,16,17,19)</sub> | (312,220) |
| 7461<sub>(13,16,18,19)</sub> | (312,210) |
| 7484<sub>(14,15,17,20)</sub> | (132,120) |
| 7487<sub>(14,15,18,20)</sub> | (132,100) |
| 7489<sub>(14,15,19,20)</sub> | (132,110) |
| 7492<sub>(14,16,17,18)</sub> | (312,000) |
| 7493<sub>(14,16,17,19)</sub> | (312,020) |
| 7496<sub>(14,16,18,19)</sub> | (312,010) |
| 7512<sub>(15,16,17,18)</sub> | (312,100) |
| 7513<sub>(15,16,17,19)</sub> | (312,120) |
| 7516<sub>(15,16,18,19)</sub> | (312,110) |
| 20930<sub>(4,8,13,17,21)</sub> | (123,000) |
| 20954<sub>(4,8,14,18,21)</sub> | (123,110) |
| 20971<sub>(4,8,15,19,21)</sub> | (123,220) |
| 21522<sub>(4,12,13,18,21)</sub> | (123,010) |
| 21545<sub>(4,12,14,19,21)</sub> | (123,120) |
| 21555<sub>(4,12,15,17,21)</sub> | (123,200) |
| 21598<sub>(4,13,14,18,20)</sub> | (132,000) |
| 21610<sub>(4,13,15,17,20)</sub> | (132,220) |
| 21618<sub>(4,13,16,17,18)</sub> | (312,200) |
| 21650<sub>(4,14,15,19,20)</sub> | (132,110) |
| 21657<sub>(4,14,16,18,19)</sub> | (312,010) |
| 21674<sub>(4,15,16,17,19)</sub> | (312,120) |
| 26425<sub>(8,12,13,19,21)</sub> | (123,020) |
| 26441<sub>(8,12,14,17,21)</sub> | (123,100) |
| 26459<sub>(8,12,15,18,21)</sub> | (123,210) |
| 26496<sub>(8,13,14,17,20)</sub> | (132,020) |
| 26516<sub>(8,13,15,19,20)</sub> | (132,210) |
| 26520<sub>(8,13,16,17,19)</sub> | (312,220) |
| 26549<sub>(8,14,15,18,20)</sub> | (132,100) |
| 26554<sub>(8,14,16,17,18)</sub> | (312,000) |
| 26578<sub>(8,15,16,18,19)</sub> | (312,110) |
| 27662<sub>(12,13,14,19,20)</sub> | (132,010) |
| 27675<sub>(12,13,15,18,20)</sub> | (132,200) |
| 27684<sub>(12,13,16,18,19)</sub> | (312,210) |
| 27707<sub>(12,14,15,17,20)</sub> | (132,120) |
| 27716<sub>(12,14,16,17,19)</sub> | (312,020) |
| 27735<sub>(12,15,16,17,18)</sub> | (312,100) |

</details>

### Group 89\*

**Representative** $5096_{(4,13,16,17)}$

The admissible coefficient vectors are

- $(\omega^2,-1-2\omega,1-\omega),\quad (\omega^2,-\omega,-\omega),\quad (\omega,-1+\omega,-2-\omega)$,
- $(\omega,-1,-1),\quad (1,1+\omega,1+\omega),\quad (1,2+\omega,1+2\omega)$.

<details>
<summary>Show 53 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| 5097<sub>(4,13,16,18)</sub> | (132,000) |
| 5103<sub>(4,13,17,20)</sub> | (312,200) |
| 5104<sub>(4,13,17,21)</sub> | (231,220) |
| 5106<sub>(4,13,18,20)</sub> | (213,010) |
| 5107<sub>(4,13,18,21)</sub> | (321,200) |
| 5118<sub>(4,14,16,18)</sub> | (123,110) |
| 5119<sub>(4,14,16,19)</sub> | (132,110) |
| 5127<sub>(4,14,18,20)</sub> | (312,010) |
| 5128<sub>(4,14,18,21)</sub> | (231,000) |
| 5129<sub>(4,14,19,20)</sub> | (213,120) |
| 5130<sub>(4,14,19,21)</sub> | (321,010) |
| 5132<sub>(4,15,16,17)</sub> | (132,220) |
| 5134<sub>(4,15,16,19)</sub> | (123,220) |
| 5139<sub>(4,15,17,20)</sub> | (213,200) |
| 5140<sub>(4,15,17,21)</sub> | (321,120) |
| 5144<sub>(4,15,19,20)</sub> | (312,120) |
| 5145<sub>(4,15,19,21)</sub> | (231,110) |
| 6761<sub>(8,13,16,17)</sub> | (132,020) |
| 6763<sub>(8,13,16,19)</sub> | (123,020) |
| 6768<sub>(8,13,17,20)</sub> | (213,000) |
| 6769<sub>(8,13,17,21)</sub> | (321,220) |
| 6773<sub>(8,13,19,20)</sub> | (312,220) |
| 6774<sub>(8,13,19,21)</sub> | (231,210) |
| 6782<sub>(8,14,16,17)</sub> | (123,100) |
| 6783<sub>(8,14,16,18)</sub> | (132,100) |
| 6789<sub>(8,14,17,20)</sub> | (312,000) |
| 6790<sub>(8,14,17,21)</sub> | (231,020) |
| 6792<sub>(8,14,18,20)</sub> | (213,110) |
| 6793<sub>(8,14,18,21)</sub> | (321,000) |
| 6798<sub>(8,15,16,18)</sub> | (123,210) |
| 6799<sub>(8,15,16,19)</sub> | (132,210) |
| 6807<sub>(8,15,18,20)</sub> | (312,110) |
| 6808<sub>(8,15,18,21)</sub> | (231,100) |
| 6809<sub>(8,15,19,20)</sub> | (213,220) |
| 6810<sub>(8,15,19,21)</sub> | (321,110) |
| 7351<sub>(12,13,16,18)</sub> | (123,010) |
| 7352<sub>(12,13,16,19)</sub> | (132,010) |
| 7360<sub>(12,13,18,20)</sub> | (312,210) |
| 7361<sub>(12,13,18,21)</sub> | (231,200) |
| 7362<sub>(12,13,19,20)</sub> | (213,020) |
| 7363<sub>(12,13,19,21)</sub> | (321,210) |
| 7371<sub>(12,14,16,17)</sub> | (132,120) |
| 7373<sub>(12,14,16,19)</sub> | (123,120) |
| 7378<sub>(12,14,17,20)</sub> | (213,100) |
| 7379<sub>(12,14,17,21)</sub> | (321,020) |
| 7383<sub>(12,14,19,20)</sub> | (312,020) |
| 7384<sub>(12,14,19,21)</sub> | (231,010) |
| 7386<sub>(12,15,16,17)</sub> | (123,200) |
| 7387<sub>(12,15,16,18)</sub> | (132,200) |
| 7393<sub>(12,15,17,20)</sub> | (312,100) |
| 7394<sub>(12,15,17,21)</sub> | (231,120) |
| 7396<sub>(12,15,18,20)</sub> | (213,210) |
| 7397<sub>(12,15,18,21)</sub> | (321,100) |

</details>

### Group 90\*

**Representative** $5110_{(4,13,20,21)}$

The admissible coefficient vectors are

- $(-2-\omega,\omega^2,\omega^2),\quad (-1+\omega,\omega^2,\omega^2),\quad (-1,\omega^2,\omega^2)$,
- $(-1-2\omega,1,1),\quad (1+2\omega,\omega,\omega),\quad (-\omega,1,1)$,
- $(1+\omega,\omega,\omega),\quad (1-\omega,1,1),\quad (2+\omega,\omega,\omega)$.

| Member | $\tau$ |
|:---|:---:|
| 5131<sub>(4,14,20,21)</sub> | (123,110) |
| 5146<sub>(4,15,20,21)</sub> | (123,220) |
| 5150<sub>(4,16,17,21)</sub> | (213,200) |
| 5153<sub>(4,16,18,21)</sub> | (213,010) |
| 5155<sub>(4,16,19,21)</sub> | (213,120) |
| 6775<sub>(8,13,20,21)</sub> | (123,020) |
| 6796<sub>(8,14,20,21)</sub> | (123,100) |
| 6811<sub>(8,15,20,21)</sub> | (123,210) |
| 6815<sub>(8,16,17,21)</sub> | (213,000) |
| 6818<sub>(8,16,18,21)</sub> | (213,110) |
| 6820<sub>(8,16,19,21)</sub> | (213,220) |
| 7364<sub>(12,13,20,21)</sub> | (123,010) |
| 7385<sub>(12,14,20,21)</sub> | (123,120) |
| 7400<sub>(12,15,20,21)</sub> | (123,200) |
| 7404<sub>(12,16,17,21)</sub> | (213,100) |
| 7407<sub>(12,16,18,21)</sub> | (213,210) |
| 7409<sub>(12,16,19,21)</sub> | (213,020) |
| 7459<sub>(13,16,17,20)</sub> | (231,220) |
| 7462<sub>(13,16,18,20)</sub> | (231,200) |
| 7464<sub>(13,16,19,20)</sub> | (231,210) |
| 7494<sub>(14,16,17,20)</sub> | (231,020) |
| 7497<sub>(14,16,18,20)</sub> | (231,000) |
| 7499<sub>(14,16,19,20)</sub> | (231,010) |
| 7514<sub>(15,16,17,20)</sub> | (231,120) |
| 7517<sub>(15,16,18,20)</sub> | (231,100) |
| 7519<sub>(15,16,19,20)</sub> | (231,110) |

### Group 91\*

**Representative** $7853_{(1,2,5,7,10)}$

The admissible coefficient vectors are

- $(-1/3+1/3\omega,-1/3+1/3\omega,-1/3+1/3\omega),\quad (-1/3-2/3\omega,-1/3-2/3\omega,-1/3-2/3\omega),\quad (2/3+1/3\omega,2/3+1/3\omega,2/3+1/3\omega)$.

| Member | $\tau$ |
|:---|:---:|
| 8086<sub>(1,2,7,10,11)</sub> | (123,120) |
| 8773<sub>(1,3,6,7,9)</sub> | (123,220) |
| 8799<sub>(1,3,6,9,10)</sub> | (123,010) |
| 10142<sub>(1,5,7,10,11)</sub> | (123,210) |
| 12532<sub>(2,3,5,6,11)</sub> | (123,110) |
| 12571<sub>(2,3,5,9,11)</sub> | (123,200) |
| 13916<sub>(2,5,6,9,11)</sub> | (123,020) |
| 17521<sub>(3,6,7,9,10)</sub> | (123,100) |

### Group 92\*

**Representative** $7854_{(1,2,5,7,11)}$

The admissible coefficient vectors are

- $(-2/3-1/3\omega,-2/3-1/3\omega,1/3-1/3\omega),\quad (1/3+2/3\omega,1/3+2/3\omega,-2/3-1/3\omega),\quad (1/3-1/3\omega,1/3-1/3\omega,1/3+2/3\omega)$.

| Member | $\tau$ |
|:---|:---:|
| 7890<sub>(1,2,5,10,11)</sub> | (123,120) |
| 8774<sub>(1,3,6,7,10)</sub> | (123,220) |
| 8890<sub>(1,3,7,9,10)</sub> | (123,010) |
| 10585<sub>(1,6,7,9,10)</sub> | (123,100) |
| 12530<sub>(2,3,5,6,9)</sub> | (123,110) |
| 12676<sub>(2,3,6,9,11)</sub> | (123,200) |
| 14018<sub>(2,5,7,10,11)</sub> | (123,210) |
| 16976<sub>(3,5,6,9,11)</sub> | (123,020) |

### Group 93\*

**Representative** $7946_{(1,2,5,17,18)}$

```math
F(\{1,2,5,17,18\})=\{(-1+\omega,-1,-1),\,(-1-2\omega,-\omega,-\omega),\,(2+\omega,1+\omega,1+\omega)\}.
```

| Member | $\tau$ |
|:---|:---:|
| 8368<sub>(1,2,11,14,15)</sub> | (213,120) |
| 8959<sub>(1,3,7,17,19)</sub> | (123,220) |
| 9131<sub>(1,3,10,13,14)</sub> | (213,010) |
| 9492<sub>(1,4,6,10,12)</sub> | (231,010) |
| 9557<sub>(1,4,7,8,9)</sub> | (231,220) |
| 10231<sub>(1,5,8,11,12)</sub> | (231,210) |
| 10628<sub>(1,6,7,13,15)</sub> | (213,220) |
| 11726<sub>(1,9,10,18,19)</sub> | (123,010) |
| 12747<sub>(2,3,6,18,19)</sub> | (123,110) |
| 12953<sub>(2,3,9,13,15)</sub> | (213,200) |
| 13238<sub>(2,4,5,8,10)</sub> | (231,000) |
| 13469<sub>(2,4,7,11,12)</sub> | (231,120) |
| 14048<sub>(2,5,7,13,14)</sub> | (213,000) |
| 14541<sub>(2,6,8,9,12)</sub> | (231,020) |
| 15809<sub>(2,10,11,17,19)</sub> | (123,120) |
| 16312<sub>(3,4,5,9,12)</sub> | (231,200) |
| 16404<sub>(3,4,6,8,11)</sub> | (231,110) |
| 17025<sub>(3,5,6,14,15)</sub> | (213,110) |
| 17976<sub>(3,7,8,10,12)</sub> | (231,100) |
| 18703<sub>(3,9,11,17,18)</sub> | (123,200) |
| 21934<sub>(5,6,9,17,19)</sub> | (123,020) |
| 22401<sub>(5,7,11,18,19)</sub> | (123,210) |
| 23043<sub>(5,10,11,13,15)</sub> | (213,210) |
| 23717<sub>(6,7,10,17,18)</sub> | (123,100) |
| 24242<sub>(6,9,11,13,14)</sub> | (213,020) |
| 25206<sub>(7,9,10,14,15)</sub> | (213,100) |

### Group 94\*

**Representative** $8117_{(1,2,7,13,15)}$

```math
F(\{1,2,7,13,15\})=\{(-1,-2-\omega,-\omega),\,(-\omega,1-\omega,1+\omega),\,(1+\omega,1+2\omega,-1)\}.
```

| Member | $\tau$ |
|:---|:---:|
| 8345<sub>(1,2,10,18,19)</sub> | (213,120) |
| 8849<sub>(1,3,6,14,15)</sub> | (123,220) |
| 9102<sub>(1,3,9,17,18)</sub> | (213,010) |
| 9387<sub>(1,4,5,10,12)</sub> | (132,000) |
| 9559<sub>(1,4,7,8,11)</sub> | (132,210) |
| 10199<sub>(1,5,7,17,19)</sub> | (213,000) |
| 10665<sub>(1,6,8,9,12)</sub> | (132,010) |
| 11906<sub>(1,10,11,13,14)</sub> | (123,120) |
| 12612<sub>(2,3,5,13,14)</sub> | (123,110) |
| 13079<sub>(2,3,11,17,19)</sub> | (213,200) |
| 13237<sub>(2,4,5,8,9)</sub> | (132,020) |
| 13378<sub>(2,4,6,11,12)</sub> | (132,110) |
| 13983<sub>(2,5,6,17,18)</sub> | (213,110) |
| 14916<sub>(2,7,8,10,12)</sub> | (132,120) |
| 15625<sub>(2,9,11,14,15)</sub> | (123,200) |
| 16403<sub>(3,4,6,8,10)</sub> | (132,100) |
| 16508<sub>(3,4,7,9,12)</sub> | (132,220) |
| 17167<sub>(3,5,8,11,12)</sub> | (132,200) |
| 17593<sub>(3,6,7,18,19)</sub> | (213,220) |
| 18633<sub>(3,9,10,13,15)</sub> | (123,010) |
| 22008<sub>(5,6,11,13,15)</sub> | (123,020) |
| 22334<sub>(5,7,10,14,15)</sub> | (123,210) |
| 22907<sub>(5,9,11,18,19)</sub> | (213,020) |
| 23636<sub>(6,7,9,13,14)</sub> | (123,100) |
| 24224<sub>(6,9,10,17,19)</sub> | (213,100) |
| 25434<sub>(7,10,11,17,18)</sub> | (213,210) |

### Group 95\*

**Representative** $9627_{(1,4,7,15,16)}$

```math
F(\{1,4,7,15,16\})=\{(\omega^2,-1-2\omega,2+\omega),\,(\omega,-1+\omega,-1-2\omega),\,(1,2+\omega,-1+\omega)\}.
```

| Member | $\tau$ |
|:---|:---:|
| 9842<sub>(1,4,10,18,20)</sub> | (213,120) |
| 11102<sub>(1,7,8,19,20)</sub> | (213,000) |
| 11328<sub>(1,7,13,17,21)</sub> | (231,210) |
| 11944<sub>(1,10,12,13,16)</sub> | (123,120) |
| 12025<sub>(1,10,14,19,21)</sub> | (231,000) |
| 13294<sub>(2,4,5,13,16)</sub> | (123,110) |
| 13765<sub>(2,4,11,19,20)</sub> | (213,200) |
| 14154<sub>(2,5,8,17,20)</sub> | (213,110) |
| 14409<sub>(2,5,14,18,21)</sub> | (231,020) |
| 15947<sub>(2,11,12,14,16)</sub> | (123,200) |
| 16031<sub>(2,11,15,17,21)</sub> | (231,110) |
| 16466<sub>(3,4,6,14,16)</sub> | (123,220) |
| 16720<sub>(3,4,9,17,20)</sub> | (213,010) |
| 17672<sub>(3,6,8,18,20)</sub> | (213,220) |
| 17941<sub>(3,6,15,19,21)</sub> | (231,100) |
| 18728<sub>(3,9,12,15,16)</sub> | (123,010) |
| 18773<sub>(3,9,13,18,21)</sub> | (231,220) |
| 22672<sub>(5,8,11,15,16)</sub> | (123,020) |
| 23229<sub>(5,11,12,18,20)</sub> | (213,020) |
| 23260<sub>(5,11,13,19,21)</sub> | (231,200) |
| 23924<sub>(6,8,9,13,16)</sub> | (123,100) |
| 24311<sub>(6,9,12,19,20)</sub> | (213,100) |
| 24356<sub>(6,9,14,17,21)</sub> | (231,010) |
| 24987<sub>(7,8,10,14,16)</sub> | (123,210) |
| 25472<sub>(7,10,12,17,20)</sub> | (213,210) |
| 25540<sub>(7,10,15,18,21)</sub> | (231,120) |

### Group 96\*

**Representative** $9640_{(1,4,7,17,20)}$

```math
F(\{1,4,7,17,20\})=\{(-2-\omega,\omega^2,1-\omega),\,(1+2\omega,\omega,-2-\omega),\,(1-\omega,1,1+2\omega)\}.
```

| Member | $\tau$ |
|:---|:---:|
| 9820<sub>(1,4,10,14,16)</sub> | (213,120) |
| 11071<sub>(1,7,8,13,16)</sub> | (213,000) |
| 11369<sub>(1,7,15,19,21)</sub> | (132,210) |
| 11975<sub>(1,10,12,19,20)</sub> | (123,120) |
| 12002<sub>(1,10,13,18,21)</sub> | (132,000) |
| 13323<sub>(2,4,5,18,20)</sub> | (123,110) |
| 13747<sub>(2,4,11,15,16)</sub> | (213,200) |
| 14135<sub>(2,5,8,14,16)</sub> | (213,110) |
| 14385<sub>(2,5,13,17,21)</sub> | (132,020) |
| 15966<sub>(2,11,12,17,20)</sub> | (123,200) |
| 16021<sub>(2,11,14,19,21)</sub> | (132,110) |
| 16490<sub>(3,4,6,19,20)</sub> | (123,220) |
| 16694<sub>(3,4,9,13,16)</sub> | (213,010) |
| 17656<sub>(3,6,8,15,16)</sub> | (213,220) |
| 17924<sub>(3,6,14,18,21)</sub> | (132,100) |
| 18744<sub>(3,9,12,18,20)</sub> | (123,010) |
| 18806<sub>(3,9,15,17,21)</sub> | (132,220) |
| 22690<sub>(5,8,11,19,20)</sub> | (123,020) |
| 23200<sub>(5,11,12,13,16)</sub> | (213,020) |
| 23294<sub>(5,11,15,18,21)</sub> | (132,200) |
| 23950<sub>(6,8,9,17,20)</sub> | (123,100) |
| 24287<sub>(6,9,12,14,16)</sub> | (213,100) |
| 24340<sub>(6,9,13,19,21)</sub> | (132,010) |
| 25009<sub>(7,8,10,18,20)</sub> | (123,210) |
| 25459<sub>(7,10,12,15,16)</sub> | (213,210) |
| 25522<sub>(7,10,14,17,21)</sub> | (132,120) |

### Group 97\*

**Representative** $11282_{(1,7,12,14,18)}$

```math
F(\{1,7,12,14,18\})=\{(-1/2-1/2\omega,-1/2-1/2\omega,1/2),\,(1/2\omega,1/2\omega,-1/2-1/2\omega),\,(1/2,1/2,1/2\omega)\}.
```

| Member | $\tau$ |
|:---|:---:|
| 11492<sub>(1,8,10,15,17)</sub> | (123,120) |
| 14346<sub>(2,5,12,15,19)</sub> | (123,110) |
| 15401<sub>(2,8,11,13,18)</sub> | (123,200) |
| 17846<sub>(3,6,12,13,17)</sub> | (123,220) |
| 18369<sub>(3,8,9,14,19)</sub> | (123,010) |
| 19742<sub>(4,5,11,14,17)</sub> | (123,020) |
| 20104<sub>(4,6,9,15,18)</sub> | (123,100) |
| 20511<sub>(4,7,10,13,19)</sub> | (123,210) |

### Group 98\*

**Representative** $11380_{(1,7,16,20,21)}$

```math
F(\{1,7,16,20,21\})=\{(\omega^2,\omega^2,1),\,(\omega,\omega,\omega^2),\,(1,1,\omega)\}.
```

| Member | $\tau$ |
|:---|:---:|
| 12051<sub>(1,10,16,20,21)</sub> | (123,120) |
| 14437<sub>(2,5,16,20,21)</sub> | (123,110) |
| 16047<sub>(2,11,16,20,21)</sub> | (123,200) |
| 17952<sub>(3,6,16,20,21)</sub> | (123,220) |
| 18822<sub>(3,9,16,20,21)</sub> | (123,010) |
| 23307<sub>(5,11,16,20,21)</sub> | (123,020) |
| 24387<sub>(6,9,16,20,21)</sub> | (123,100) |
| 25553<sub>(7,10,16,20,21)</sub> | (123,210) |

## Statistics

<details>
<summary>System counts and group statistics</summary>

| Quantity | Count |
| :--- | ---: |
| One-row equations | 21 |
| All systems | 2,097,151 |
| Systems solved by RREF | 1,561 |
| Intersections | 16,185 |
| Feasible systems | 14,779 |
| Groups | 98 |
| Groups consisting entirely of overdetermined systems | 56 (57.14%) |
| Groups containing at least one overdetermined system | 57 (58.16%) |

Both percentages refer to all groups. The last count includes the preceding one.

</details>

## ZMC and NS

<details>
<summary>Systems with a zero column and systems with no admissible solution</summary>

See the [definitions of ZMC and NS](README.md#zmc-and-ns). The two sets may intersect.

### ZMC

90 zero-column systems. Ranges include both endpoints.

4, 8, 12–21, 82, 86, 90, 94, 144, 148, 152, 190, 194, 196–198, 203–205, 210–211, 216, 220–231, 794, 798, 802, 840, 844, 870, 1234, 1238, 1264, 1466, 1478–1479, 1484–1485, 1490, 1495, 1506, 1511, 1516, 1531, 1552–1561, 4839, 4843, 4869, 5071, 6736, 7421, 7426, 7431, 7446, 7481, 7542–7546, 20897, 27774, 27895.

### NS

<details>
<summary>Show all 2,082,372 infeasible systems by number</summary>

2,082,372 systems have no admissible solution. Ranges include both endpoints.

794, 798, 802, 840, 844, 870, 1234, 1238, 1264, 1466, 1478–1479, 1484–1485, 1490, 1495, 1506, 1511, 1516, 1531, 1552–1561, 1597, 1610, 1613, 1615, 1634, 1646–1653, 1655–1656, 1673, 1679, 1688–1695, 1697, 1702, 1707, 1714, 1724, 1750–1751, 1755, 1772, 1791, 1799–1806, 1809, 1817, 1820, 1824, 1841–1848, 1851,

1855, 1860, 1867, 1880, 1888, 1891, 1894–1895, 1899, 1903–1904, 1908, 1912–1913, 1919, 1923, 1927, 1934, 1936, 1938, 1940, 1942, 1946, 1948–1949, 1953, 1960, 1962, 1967–1968, 1972–1973, 1979–1981, 1984, 1988, 1996, 2003, 2010, 2019, 2025, 2047, 2052, 2056–2057, 2060, 2098–2099, 2101, 2115–2118, 2120–2124, 2126, 2136, 2148,

2157, 2161, 2164–2165, 2204, 2206–2207, 2211, 2214–2215, 2221–2222, 2227–2228, 2239–2240, 2242–2243, 2248, 2252, 2256, 2261–2262, 2273–2283, 2293, 2295–2297, 2299–2300, 2306, 2311–2312, 2314, 2316, 2319, 2333–2334, 2342–2343, 2346, 2352–2353, 2355, 2357–2359, 2363, 2366–2367, 2372–2376, 2378, 2380, 2384, 2388–2394, 2397, 2399–2402, 2404, 2406, 2409–2412, 2422, 2438–2439, 2441,

2455–2458, 2460–2464, 2466, 2473, 2485, 2494, 2496, 2504, 2511, 2516, 2518–2519, 2521, 2529–2530, 2539, 2541–2542, 2547, 2549–2550, 2556–2557, 2562–2563, 2574–2575, 2577–2578, 2583, 2585, 2590, 2592, 2595–2604, 2606, 2608–2611, 2614, 2618–2620, 2624–2625, 2627, 2630, 2635, 2644, 2646–2648, 2651–2653, 2656–2660, 2662, 2667–2668, 2671–2672, 2674, 2676–2678, 2692–2701, 2720,

2728, 2735, 2745, 2752, 2768–2775, 2777, 2781, 2789, 2806, 2810–2817, 2824, 2827, 2829, 2836, 2845, 2860, 2864, 2868, 2872–2873, 2877, 2879, 2881, 2886, 2888, 2892, 2896–2897, 2903, 2906–2907, 2910–2911, 2915, 2917, 2921–2922, 2926–2927, 2929, 2931, 2937, 2942, 2946, 2949, 2951, 2953, 2960, 2964, 2972, 2979,

2983, 3003, 3013, 3022, 3026, 3030, 3033, 3035, 3046, 3056–3067, 3069–3071, 3073, 3080, 3087, 3090–3092, 3095, 3108–3109, 3114, 3127, 3129, 3131, 3135, 3171, 3173, 3176, 3182–3185, 3187, 3195–3198, 3200, 3207, 3218, 3222, 3225–3226, 3262, 3267–3268, 3275–3276, 3279, 3282–3283, 3288–3289, 3302–3305, 3312, 3315–3316, 3321, 3323, 3327,

3332–3335, 3337–3338, 3340, 3342–3343, 3345–3347, 3350, 3354–3357, 3361, 3364–3369, 3371–3373, 3376, 3379, 3381–3383, 3397, 3406, 3411–3412, 3415, 3419–3420, 3426–3427, 3432–3433, 3446–3449, 3457, 3461, 3463, 3466, 3472–3475, 3477, 3485–3488, 3490, 3496, 3506, 3511, 3517–3518, 3520, 3522, 3526, 3532, 3546–3547, 3551–3558, 3562, 3568, 3570–3571, 3573–3575, 3577, 3581–3583,

3585, 3587–3588, 3591, 3593–3594, 3596–3597, 3599, 3601–3602, 3604, 3606, 3609–3610, 3612–3613, 3615, 3617, 3620, 3625, 3629, 3637–3638, 3640–3641, 3645–3648, 3661–3670, 3673, 3676, 3680, 3682, 3684, 3689, 3693, 3697, 3702, 3704, 3707–3708, 3712, 3719–3720, 3723–3724, 3727, 3733, 3738, 3742, 3745, 3747, 3749, 3752–3754, 3758, 3763, 3765,

3768–3769, 3776, 3781, 3786, 3795, 3802, 3813, 3823, 3836, 3840, 3844, 3846, 3883, 3886, 3888, 3892, 3894, 3896, 3901, 3903, 3907, 3909, 3919–3920, 3924–3925, 3936, 3941, 3945, 3949, 3956–3967, 3977, 3988–3990, 3992–3994, 3998, 4000–4001, 4003, 4006, 4012, 4024–4025, 4032, 4036–4037, 4040, 4078–4079, 4084, 4089–4092, 4094,

4096–4099, 4101, 4113, 4126, 4128–4131, 4133, 4137, 4141, 4143, 4147–4148, 4151, 4156–4157, 4159–4160, 4162–4163, 4165–4172, 4175, 4178–4179, 4181, 4186, 4188–4189, 4191–4194, 4199, 4204, 4219, 4223, 4228, 4236, 4240–4242, 4245, 4249, 4264–4265, 4278, 4281, 4283, 4289, 4291, 4294, 4296, 4298, 4302, 4304, 4314–4315, 4319–4320, 4322–4323, 4328,

4333–4336, 4338, 4340–4343, 4345, 4361, 4367, 4372–4381, 4385, 4388, 4390–4391, 4394, 4396–4397, 4400–4401, 4403–4405, 4407, 4409–4410, 4413, 4415–4416, 4418, 4420, 4422–4423, 4425, 4428–4429, 4431–4432, 4436–4437, 4439, 4441–4445, 4449, 4456, 4463, 4477–4486, 4493–4500, 4507–4514, 4519, 4522–4523, 4526–4527, 4533–4534, 4538, 4545, 4547, 4549, 4553, 4555–4556, 4558–4560, 4563–4566,

4568–4569, 4572, 4576, 4579, 4583–4592, 4594–4595, 4598, 4600–4601, 4604–4605, 4612–4619, 4624–4625, 4628–4629, 4632, 4637–4638, 4640–4641, 4643–4644, 4648, 4650, 4652, 4658, 4662–4663, 4667, 4669–4672, 4674, 4676–4683, 4686, 4692, 4695–4698, 4700, 4702–4705, 4708, 4715, 4717, 4719, 4721, 4723, 4729, 4733–4734, 4740–4744, 4746, 4749–4750, 4754, 4758–4759, 4761, 4763–4765,

4767, 4771, 4773–4781, 4784, 4789–4791, 4793, 4797–4799, 4801, 4805, 4807–4809, 4811–4813, 4816–4817, 4819–4821, 4823–4824, 4826–4828, 4830–4832, 4834, 4836–4844, 4847, 4851, 4854, 4858, 4860, 4864, 4866–4870, 4873, 4876, 4878, 4880, 4883–4890, 4893–4900, 4903, 4905, 4908–4909, 4911, 4916, 4919–4925, 4929–4931, 4933–4935, 4938, 4941, 4943–4945, 4948–4955, 4959–4961, 4964,

4967, 4969, 4972–4974, 4976, 4981–4987, 4989–4990, 4992–4995, 5000, 5002, 5005, 5007, 5009, 5011–5018, 5022, 5024–5025, 5028, 5032–5033, 5035, 5037, 5040–5043, 5049, 5053, 5056, 5060, 5062, 5066, 5068–5072, 5075, 5078, 5080, 5082–5084, 5089–5090, 5095, 5098–5100, 5108–5109, 5111, 5116–5117, 5120–5121, 5124–5125, 5133, 5135–5136, 5142–5143, 5149, 5152, 5154,

5156–5166, 5194, 5202, 5206, 5219, 5227–5234, 5236, 5240, 5248, 5252, 5266, 5285–5286, 5299, 5313, 5318–5325, 5328, 5331, 5339, 5343, 5353, 5365, 5367–5368, 5371, 5376–5377, 5381, 5383, 5388, 5391, 5397, 5399–5400, 5403, 5407, 5417, 5421, 5429, 5436, 5457, 5463–5464, 5466, 5480–5483, 5485–5489, 5491, 5497, 5509, 5518,

5521, 5523, 5526, 5529, 5531, 5536, 5538, 5542, 5544, 5554–5555, 5559–5560, 5563, 5566, 5574, 5580, 5582–5583, 5585, 5587, 5599–5600, 5607, 5610, 5615–5621, 5623, 5626–5628, 5630–5631, 5633–5636, 5641, 5643–5644, 5647, 5649–5651, 5655, 5660, 5667, 5671–5672, 5674, 5676–5677, 5679, 5681, 5683–5684, 5686, 5689–5690, 5692, 5694, 5696–5700, 5704,

5717–5726, 5741, 5745, 5752, 5760, 5773–5780, 5786, 5790, 5794, 5798, 5809, 5823, 5826, 5831–5832, 5834, 5838, 5841, 5843, 5846–5847, 5853–5854, 5856, 5858, 5864, 5869, 5876, 5884, 5893, 5903, 5910, 5919, 5922, 5930, 5937, 5941–5942, 5944, 5946, 5957–5958, 5972, 5974, 5977, 5983–5986, 5988, 5996–5999, 6001, 6011,

6019, 6021–6022, 6029–6030, 6034, 6036–6037, 6042–6043, 6054–6055, 6057–6058, 6063, 6066, 6068–6070, 6073, 6077–6084, 6086, 6088, 6091–6094, 6098–6099, 6101, 6104–6107, 6110–6112, 6115–6116, 6118, 6120–6122, 6126–6127, 6131, 6136, 6145, 6147–6148, 6151–6155, 6157, 6172–6181, 6184, 6187, 6190–6191, 6196, 6202, 6205–6207, 6210, 6215, 6218, 6221–6222, 6228, 6236, 6239, 6248,

6252, 6262, 6281, 6286–6287, 6291, 6294–6295, 6301–6302, 6307–6308, 6321–6324, 6333, 6336, 6342, 6347–6349, 6352, 6357, 6363, 6378–6379, 6381–6382, 6387, 6392–6395, 6397, 6399–6402, 6404, 6417, 6426–6433, 6438–6440, 6444, 6448–6450, 6453, 6456, 6458–6460, 6462–6463, 6465–6466, 6468–6469, 6471, 6474, 6476–6477, 6479–6480, 6484–6487, 6490, 6493, 6495, 6497–6498, 6500, 6502,

6505–6506, 6508–6509, 6515, 6519, 6536–6545, 6548–6555, 6558–6565, 6569–6570, 6572, 6574, 6577, 6580, 6584, 6587, 6589–6596, 6598–6600, 6602, 6606–6608, 6610, 6613–6620, 6622, 6625, 6628–6629, 6631–6638, 6643, 6649–6652, 6654–6655, 6658, 6660–6661, 6664–6665, 6668, 6670–6671, 6674, 6676, 6679, 6682–6690, 6692, 6697–6698, 6700, 6702–6705, 6708, 6714, 6718, 6721, 6725,

6727, 6731, 6733–6737, 6740, 6743, 6745, 6747–6749, 6754–6755, 6760, 6762, 6764–6765, 6771–6772, 6776, 6781, 6784–6786, 6794–6795, 6797, 6800–6801, 6804–6805, 6814, 6817, 6819, 6821–6831, 6851, 6854, 6862, 6869, 6877, 6897, 6899, 6907, 6914, 6923, 6934, 6943, 6950, 6956, 6960, 6968–6969, 6971, 6974–6975, 6978, 6980, 6985, 6989,

6996, 6998–6999, 7001, 7003–7004, 7006–7007, 7011–7014, 7018–7019, 7021, 7023, 7026–7027, 7029–7030, 7042–7051, 7064, 7069, 7072, 7079, 7091, 7100, 7106, 7115, 7121, 7128, 7133–7135, 7139–7141, 7143, 7145–7146, 7148, 7150–7154, 7158, 7161, 7164, 7166, 7171, 7178, 7182, 7184, 7186, 7188–7189, 7191, 7194–7195, 7207–7216, 7220, 7228, 7232, 7241,

7250, 7253–7256, 7259–7261, 7265–7267, 7270–7274, 7276, 7281, 7283, 7286–7288, 7291–7292, 7294, 7296–7298, 7306, 7315, 7327–7338, 7343–7344, 7349–7350, 7353–7354, 7357–7358, 7365, 7370, 7372, 7374–7375, 7381–7382, 7388–7390, 7398–7399, 7403, 7406, 7408, 7410–7431, 7435, 7438, 7440–7446, 7450, 7453, 7455–7456, 7460, 7463, 7465–7481, 7485, 7488, 7490–7491, 7495, 7498, 7500–7511,

7515, 7518, 7520–7546, 7564–7566, 7569, 7572–7573, 7575, 7577, 7580–7582, 7586, 7588, 7590–7591, 7595, 7597, 7600–7601, 7605–7606, 7612–7620, 7622–7624, 7626–7627, 7630–7631, 7634–7636, 7638, 7640, 7642, 7645–7647, 7650–7651, 7655–7662, 7664–7666, 7669, 7672–7674, 7679, 7681, 7688, 7690–7692, 7694–7695, 7697, 7700–7702, 7705, 7708–7709, 7711, 7713, 7716–7718, 7722, 7724, 7726–7727,

7731, 7733, 7736–7737, 7741–7742, 7748–7756, 7758–7760, 7762–7763, 7766–7767, 7770–7772, 7774, 7776, 7778, 7781–7783, 7786–7787, 7791–7798, 7800–7802, 7805, 7808–7810, 7815, 7817, 7824, 7826–7828, 7830–7831, 7833, 7836–7851, 7855, 7857–7858, 7861–7862, 7864–7880, 7882, 7886–7887, 7891–7894, 7896, 7898–7899, 7901–7918, 7920, 7924–7925, 7928–7938, 7940, 7943, 7947, 7949–7951, 7953–7954, 7956–7972, 7974–7994,

7996–7997, 8001–8002, 8006–8007, 8009, 8011, 8016–8023, 8025, 8027–8032, 8035–8036, 8040–8043, 8045–8046, 8052–8054, 8056–8057, 8061–8076, 8078–8079, 8083, 8087–8099, 8101–8104, 8107–8114, 8116, 8120–8121, 8123–8134, 8139, 8143, 8146–8150, 8152–8153, 8155–8162, 8164–8173, 8175–8183, 8185–8260, 8264–8265, 8269–8278, 8280, 8283, 8287, 8291–8294, 8296–8297, 8299, 8301–8302, 8305–8322, 8325–8326, 8330–8333, 8335–8336, 8341–8344, 8346,

8349, 8351–8367, 8370–8371, 8374–8378, 8381, 8386–8389, 8391–8392, 8396–8442, 8444, 8446–8447, 8449–8451, 8454–8455, 8457–8458, 8460–8463, 8465–8467, 8470–8476, 8481–8488, 8490–8493, 8497, 8501, 8505–8518, 8521, 8524–8525, 8527, 8529, 8532–8534, 8538, 8540, 8542–8543, 8547, 8549, 8552–8553, 8557–8558, 8564–8572, 8574–8576, 8578–8579, 8582–8583, 8586–8588, 8590, 8592, 8594, 8597–8599, 8602–8603, 8607–8614, 8616–8618,

8621, 8624–8626, 8631, 8633, 8640, 8642–8644, 8646–8647, 8649, 8652–8683, 8685–8693, 8695–8696, 8699, 8701, 8703, 8706–8707, 8709–8710, 8714, 8717–8734, 8737, 8739, 8741, 8745–8748, 8750–8756, 8759, 8764–8766, 8769–8770, 8772, 8776–8778, 8781–8782, 8785–8798, 8800–8813, 8815–8819, 8822–8824, 8828, 8832–8839, 8841–8848, 8850–8853, 8857–8858, 8861, 8863, 8867, 8869–8873, 8877–8889, 8891–8895, 8898–8900,

8902–8914, 8918–8919, 8923–8930, 8932–8939, 8941–8944, 8946, 8948–8949, 8954, 8958, 8960, 8962–8964, 8966, 8968–8978, 8980–8989, 8992–8999, 9001–9047, 9049–9050, 9052, 9054, 9056–9075, 9077, 9079, 9081, 9084–9088, 9090–9096, 9099, 9103–9104, 9106, 9108–9110, 9112–9130, 9132, 9134, 9136, 9138–9143, 9146–9151, 9154, 9158–9161, 9164–9165, 9167–9175, 9177–9183, 9185–9188, 9190, 9192–9193, 9198, 9204–9208,

9212–9252, 9254–9261, 9263, 9265–9268, 9270, 9273–9274, 9276–9279, 9281–9292, 9294, 9297–9298, 9301–9304, 9306–9308, 9314, 9316, 9321–9336, 9338–9376, 9378–9380, 9383, 9386, 9388–9390, 9392, 9394–9395, 9397–9414, 9416–9418, 9421, 9424–9437, 9439–9440, 9442–9443, 9445–9446, 9449–9450, 9452–9491, 9493, 9495–9499, 9502–9503, 9507–9508, 9510, 9512–9519, 9521–9529, 9531–9532, 9537–9538, 9540–9543, 9545, 9547–9554, 9558, 9560,

9562, 9564, 9566, 9568–9575, 9578–9580, 9582–9595, 9597–9600, 9603–9610, 9612, 9614, 9616, 9618–9626, 9629, 9634–9636, 9638, 9642–9646, 9648, 9650–9658, 9660–9669, 9671–9679, 9681–9690, 9692, 9694, 9696–9705, 9707, 9709–9716, 9718–9758, 9761, 9764–9776, 9778–9780, 9782–9783, 9786, 9788–9790, 9792–9801, 9804–9806, 9809–9810, 9812–9814, 9817–9819, 9821, 9826–9832, 9834–9835, 9837–9840, 9844–9845, 9847–9864, 9866–9867,

9869–9870, 9872–9873, 9877–9878, 9880, 9882–9889, 9893–9895, 9898–9902, 9905–9921, 9923–9930, 9933–9935, 9937, 9939–9945, 9953–9954, 9956–9958, 9960–9963, 9965–9970, 9972, 9974, 9977–9978, 9980–9982, 9984, 9986–9989, 9992–9994, 9996–9997, 9999, 10001–10011, 10014, 10018–10019, 10021–10022, 10027, 10031–10032, 10034–10035, 10039, 10041, 10043, 10046–10047, 10051–10062, 10064–10065, 10068, 10072–10079, 10081, 10084–10085, 10090–10099, 10101, 10103,

10109–10113, 10118, 10122–10123, 10125–10126, 10130–10132, 10135, 10138–10139, 10143–10156, 10158–10159, 10161, 10163–10170, 10173, 10176–10177, 10180–10184, 10186–10192, 10194, 10198, 10201–10205, 10208–10210, 10212–10214, 10216, 10220–10230, 10232–10234, 10236–10237, 10239, 10241–10248, 10250–10252, 10254, 10258–10272, 10274, 10276–10277, 10279–10282, 10289, 10292, 10294, 10300, 10302–10303, 10308–10311, 10324–10328, 10330–10334, 10336, 10341–10343, 10345–10346, 10348, 10350,

10354–10359, 10363–10368, 10371, 10374, 10376, 10379–10389, 10391, 10394, 10398–10401, 10404–10405, 10408–10413, 10417, 10419–10420, 10424–10428, 10430–10436, 10438, 10442, 10444–10448, 10452–10455, 10460–10482, 10484, 10486, 10488–10492, 10494–10498, 10500, 10505–10507, 10509–10510, 10512, 10514, 10516–10551, 10555–10556, 10561–10571, 10573, 10577–10578, 10580–10581, 10586–10587, 10589–10594, 10597–10610, 10613, 10618–10625, 10627, 10629–10632, 10635–10641, 10643–10644, 10647–10648,

10653–10656, 10658–10659, 10663–10664, 10667–10672, 10675–10686, 10688, 10691–10692, 10694, 10696–10703, 10705–10706, 10708–10709, 10713–10719, 10721–10722, 10724–10727, 10729, 10731–10738, 10743–10745, 10747–10748, 10750, 10754–10755, 10757, 10762–10764, 10766–10767, 10769, 10771, 10774–10775, 10779–10789, 10791–10792, 10797–10800, 10802–10803, 10808, 10810, 10813, 10817–10819, 10821–10822, 10824, 10826–10833, 10836–10837, 10841–10844, 10846, 10848, 10852, 10854–10858, 10864, 10866–10867,

10869, 10871–10872, 10874–10875, 10878–10879, 10881–10882, 10885, 10887–10888, 10891, 10897, 10899–10900, 10902–10903, 10906–10908, 10910–10911, 10913–10915, 10917–10918, 10920–10929, 10931, 10933–10940, 10942–10953, 10955–10957, 10960–10967, 10969, 10971–10974, 10976–10978, 10981–10988, 10990, 10992–10993, 10996–11003, 11005–11007, 11009–11010, 11012–11013, 11016–11029, 11031–11036, 11039–11053, 11055–11056, 11058, 11060–11067, 11069, 11073, 11077–11084, 11086, 11088–11091, 11093, 11095, 11097–11101,

11105–11134, 11136, 11139–11140, 11143–11147, 11149–11155, 11158, 11162, 11165–11169, 11171–11242, 11244–11247, 11249, 11251–11252, 11256, 11261–11264, 11266–11267, 11271–11281, 11283–11311, 11313–11314, 11316, 11318–11319, 11321–11322, 11324–11325, 11329–11333, 11335–11338, 11340–11357, 11360–11361, 11363–11367, 11372, 11376–11377, 11381–11390, 11393–11400, 11403–11410, 11412–11419, 11421–11423, 11425, 11429–11448, 11450–11453, 11455, 11458–11465, 11467–11474, 11476–11491, 11493–11519, 11521–11522, 11524–11525, 11527–11535,

11537–11538, 11540–11543, 11545, 11547–11554, 11556–11561, 11563–11600, 11602, 11604–11607, 11609–11611, 11614–11617, 11619, 11621–11643, 11645–11647, 11649–11664, 11666–11676, 11679–11680, 11682–11683, 11688–11689, 11691–11692, 11696, 11699, 11701, 11704–11714, 11716–11717, 11722–11725, 11728–11729, 11733–11734, 11736–11737, 11742, 11744–11745, 11750–11753, 11755–11762, 11768–11770, 11772–11773, 11777–11780, 11785–11799, 11801, 11803–11807, 11809, 11813–11817, 11819–11823, 11825, 11830–11832, 11834–11835, 11837,

11839, 11841–11876, 11878, 11883, 11886–11896, 11898–11899, 11901–11902, 11907–11911, 11914, 11916–11917, 11920–11926, 11928, 11932, 11934–11938, 11943, 11945, 11950–11952, 11955–11964, 11966, 11968–11971, 11973–11974, 11978–11980, 11983–11988, 11990–11991, 11993, 11995–11999, 12003–12004, 12006–12009, 12011–12013, 12016–12020, 12022–12023, 12027–12041, 12044–12046, 12052–12063, 12065–12066, 12070, 12072–12073, 12075–12084, 12086, 12088–12095, 12098–12102, 12104–12112, 12115–12122, 12124, 12126–12129,

12131–12133, 12136–12143, 12145–12148, 12151–12158, 12160, 12162, 12164–12165, 12167–12168, 12171–12184, 12187–12196, 12198–12203, 12206, 12208, 12210–12217, 12219–12224, 12226–12253, 12255–12280, 12282–12292, 12294–12303, 12305–12306, 12308, 12310–12343, 12345–12363, 12365–12394, 12397, 12400–12401, 12403, 12405, 12408–12410, 12414, 12416, 12418–12419, 12423, 12425, 12428–12429, 12433–12434, 12440–12448, 12450–12452, 12454–12455, 12458–12459, 12462–12464, 12466, 12468, 12470, 12473–12475,

12478–12479, 12483–12490, 12492–12494, 12497, 12500–12502, 12507, 12509, 12516, 12518–12520, 12522–12523, 12525, 12528–12529, 12533–12534, 12536, 12538, 12540, 12542–12570, 12572, 12574–12579, 12582–12584, 12586, 12588, 12593–12610, 12613–12617, 12620, 12622, 12624, 12626–12633, 12638–12641, 12645–12646, 12648–12675, 12677–12688, 12691, 12693, 12695, 12698–12701, 12703–12704, 12706, 12708–12715, 12718–12722, 12724–12725, 12727, 12729, 12732–12738, 12743–12746,

12749–12750, 12753–12755, 12757–12766, 12768–12770, 12774, 12778–12789, 12791, 12795–12796, 12799–12806, 12810–12813, 12815–12822, 12825–12826, 12830, 12834, 12839–12842, 12844–12854, 12856, 12858–12865, 12867–12875, 12877–12935, 12939–12940, 12942–12952, 12954–12957, 12960–12966, 12969–12970, 12972, 12974, 12978, 12982–12986, 12988–13006, 13009–13012, 13014–13015, 13017, 13019, 13022–13028, 13033, 13035–13036, 13040–13041, 13043–13052, 13054–13057, 13059–13066, 13069–13070, 13074, 13078, 13081–13085,

13088–13128, 13130–13134, 13136–13144, 13146–13147, 13149–13150, 13152–13158, 13160, 13162–13167, 13170, 13174–13175, 13177–13179, 13182–13185, 13188, 13195, 13197–13236, 13239–13240, 13243–13244, 13247–13252, 13254–13259, 13262–13266, 13268, 13270–13271, 13273–13290, 13293, 13297, 13300–13301, 13304–13313, 13315–13316, 13319–13322, 13325–13326, 13328–13331, 13333–13369, 13371–13373, 13379–13381, 13383–13384, 13386, 13388–13395, 13397–13407, 13412–13419, 13421, 13423–13427, 13429, 13433–13448, 13450, 13454–13456,

13458–13468, 13470–13471, 13473–13476, 13479–13486, 13488–13489, 13492–13502, 13505–13506, 13510–13512, 13514–13516, 13518–13522, 13525–13534, 13536–13545, 13547–13555, 13557–13565, 13567–13568, 13571–13575, 13578–13591, 13593–13633, 13636–13637, 13640–13646, 13649–13652, 13654–13656, 13658–13660, 13662–13666, 13668–13697, 13702–13708, 13710–13711, 13713–13717, 13721, 13723, 13726, 13728, 13730–13739, 13741, 13743, 13745–13746, 13749, 13753–13754, 13756, 13758, 13760–13764, 13768–13775, 13777, 13779, 13781–13783,

13785, 13787–13794, 13796–13805, 13808–13811, 13813–13816, 13818–13821, 13823–13824, 13826–13827, 13829–13830, 13832, 13834, 13836–13842, 13845–13846, 13854–13858, 13860, 13862–13865, 13868–13870, 13872–13873, 13875, 13877–13887, 13891, 13893, 13895, 13898–13899, 13904, 13906, 13908, 13911–13912, 13915, 13917–13920, 13923–13925, 13927–13929, 13933, 13935, 13938–13955, 13957–13964, 13967, 13969, 13972–13975, 13977, 13980, 13984–13985, 13987, 13989–13991, 13995,

13997, 13999, 14002–14003, 14006–14008, 14010–14011, 14014, 14019–14020, 14022–14026, 14029–14046, 14049, 14052–14053, 14055–14060, 14063–14068, 14070, 14074, 14078–14082, 14084–14089, 14092–14094, 14096–14098, 14100–14104, 14107–14124, 14127–14128, 14131–14134, 14138, 14141–14146, 14148–14150, 14153, 14156–14160, 14162–14192, 14196–14197, 14200–14210, 14212, 14214, 14218, 14222–14226, 14228–14254, 14257, 14259, 14262–14265, 14267–14268, 14273–14276, 14280–14281, 14283–14345, 14347–14365, 14368–14374,

14376, 14378–14379, 14381, 14383, 14386–14390, 14392–14395, 14397–14398, 14400, 14402, 14404–14407, 14410–14411, 14413–14428, 14435–14436, 14438–14447, 14450, 14452, 14454, 14457–14458, 14462–14464, 14466, 14470, 14473–14474, 14477, 14480–14481, 14484–14501, 14505–14508, 14510–14511, 14514–14515, 14518–14523, 14526, 14530, 14534–14537, 14539–14540, 14542–14544, 14547–14549, 14551–14553, 14555–14556, 14559, 14562–14579, 14581–14590, 14593, 14596–14601, 14603–14605, 14607–14608, 14611,

14613–14615, 14619, 14624–14625, 14629, 14631–14635, 14638, 14640–14644, 14647–14654, 14658–14659, 14662–14665, 14667, 14670, 14674, 14677–14681, 14686, 14688–14689, 14693, 14695–14696, 14698, 14703–14707, 14709, 14717–14720, 14722, 14727–14729, 14731–14732, 14734, 14736, 14738, 14740–14744, 14748–14752, 14754–14755, 14757–14758, 14762–14768, 14773–14776, 14778–14779, 14783–14792, 14794, 14798–14810, 14812–14815, 14817, 14819–14823, 14825–14850, 14852, 14857–14859, 14861–14862,

14864, 14866, 14868–14882, 14884, 14889, 14892–14905, 14908, 14911–14913, 14915, 14917, 14919–14923, 14926–14943, 14945–14946, 14949–14953, 14956–14957, 14960–14965, 14967–14969, 14971–14973, 14975–14979, 14983, 14985, 14988, 14993–14994, 14999, 15002, 15007–15009, 15011–15012, 15015–15016, 15018–15019, 15022–15023, 15025, 15028–15029, 15031, 15041–15046, 15048–15050, 15053–15055, 15057–15059, 15062–15064, 15067–15071, 15073–15074, 15077–15078, 15081–15086, 15088, 15092, 15096–15100,

15102–15104, 15107–15109, 15111, 15113–15116, 15118–15125, 15128–15129, 15134, 15138, 15141–15145, 15147–15155, 15158–15161, 15164–15167, 15169–15171, 15173–15175, 15177–15187, 15189–15193, 15195, 15197–15198, 15200–15202, 15204–15216, 15218–15219, 15221–15223, 15225–15230, 15233–15234, 15236–15238, 15240–15245, 15251–15266, 15269–15276, 15279–15286, 15288–15295, 15297–15298, 15301–15305, 15308–15317, 15319–15321, 15323–15325, 15327–15332, 15334–15341, 15343–15350, 15352–15361, 15364, 15367–15379, 15381–15382, 15384–15386, 15388–15395, 15397–15400,

15402–15442, 15444–15470, 15473–15481, 15483–15486, 15488–15502, 15504–15507, 15509, 15511–15512, 15514–15516, 15518–15535, 15537–15552, 15554, 15556, 15559–15560, 15563, 15565, 15568–15569, 15572, 15574–15579, 15583–15584, 15587–15590, 15592, 15594, 15598, 15603–15606, 15608, 15610, 15613–15614, 15617–15624, 15626–15629, 15634–15635, 15637, 15640, 15644, 15647–15651, 15653–15661, 15664–15665, 15670–15673, 15675–15677, 15679–15681, 15683–15687, 15689–15699, 15701, 15703–15704, 15706–15708,

15710–15715, 15717–15720, 15722, 15724–15725, 15727–15729, 15731–15736, 15739–15740, 15742–15744, 15746–15752, 15757–15773, 15775, 15778–15779, 15783–15787, 15789–15790, 15792–15793, 15797–15802, 15804, 15808, 15810, 15812–15814, 15816, 15818–15827, 15829, 15833–15838, 15840–15842, 15844–15845, 15848–15850, 15852, 15854–15858, 15860–15885, 15887, 15892–15894, 15896–15897, 15899, 15901, 15903–15918, 15926–15945, 15949, 15953, 15955, 15957–15958, 15960–15962, 15964, 15968–15972, 15974–15978,

15980–15984, 15986–16002, 16004, 16006–16009, 16012–16013, 16015–16019, 16024–16025, 16027–16028, 16032–16036, 16039, 16043–16044, 16048–16086, 16088, 16090–16091, 16093–16097, 16100–16103, 16105, 16108–16112, 16114–16124, 16126–16152, 16154–16179, 16181–16203, 16205–16214, 16216–16217, 16219, 16221–16234, 16236–16286, 16288–16311, 16314–16319, 16322–16323, 16326, 16328, 16330–16331, 16333–16350, 16352–16353, 16355, 16357, 16360, 16362, 16364–16373, 16375–16376, 16378–16383, 16385–16386, 16388–16402, 16405–16406,

16409–16410, 16413–16429, 16431–16435, 16438–16441, 16443–16444, 16446, 16448–16455, 16457–16464, 16467, 16472–16473, 16476–16479, 16481, 16483–16486, 16488–16489, 16493–16507, 16509–16511, 16514–16516, 16518–16531, 16533, 16535, 16539–16546, 16548–16563, 16565, 16570–16572, 16574–16575, 16578–16580, 16582, 16584–16594, 16597–16605, 16607–16615, 16617–16633, 16635–16636, 16639–16642, 16645–16655, 16657–16682, 16684, 16686, 16689–16692, 16697, 16700–16707, 16710–16712, 16714–16716, 16719, 16722–16726, 16728–16748,

16750, 16752–16755, 16757, 16759, 16762–16768, 16770–16771, 16773–16778, 16780–16781, 16783–16807, 16809, 16813–16814, 16816, 16818–16819, 16821–16824, 16828, 16830, 16833–16843, 16846–16853, 16855–16866, 16868–16871, 16874–16877, 16879–16881, 16883–16884, 16886–16887, 16889–16890, 16892–16893, 16896–16898, 16900–16906, 16908, 16910, 16913–16917, 16923–16924, 16928–16930, 16932–16933, 16935, 16937–16947, 16949, 16953–16954, 16957, 16959, 16962, 16966–16967, 16970, 16972, 16975,

16977–16989, 16991, 16995, 16998–17000, 17002–17005, 17008–17015, 17017–17024, 17027, 17029, 17031–17035, 17040, 17044–17047, 17050–17051, 17053, 17057–17058, 17061, 17063, 17066–17077, 17079–17081, 17084, 17089–17090, 17094, 17096, 17099–17106, 17109–17115, 17117–17120, 17122, 17124, 17126, 17129, 17134, 17136–17137, 17141–17142, 17144–17158, 17162, 17164–17165, 17168–17169, 17171–17174, 17177–17184, 17186–17194, 17196, 17198–17200, 17202, 17204, 17207,

17209–17210, 17212–17217, 17219–17220, 17225–17226, 17228, 17234–17236, 17238, 17240–17241, 17243–17245, 17247, 17249–17250, 17253, 17255, 17257, 17260–17264, 17266–17273, 17278–17281, 17285–17286, 17289–17290, 17295, 17299, 17302, 17304–17305, 17307–17308, 17310, 17312, 17314–17315, 17317, 17319, 17321, 17323, 17325, 17327, 17334–17336, 17340–17345, 17347, 17349–17350, 17352–17359, 17361–17364, 17366, 17368, 17370, 17375, 17379–17382, 17385–17386,

17388–17389, 17391, 17393–17402, 17404, 17406–17409, 17411–17412, 17414–17419, 17421–17428, 17430–17437, 17439, 17441–17446, 17448–17450, 17452–17455, 17457–17458, 17460, 17462–17467, 17469–17473, 17475, 17477–17482, 17484–17486, 17489–17491, 17495–17508, 17512–17513, 17516, 17518, 17522–17537, 17539, 17541–17542, 17544, 17546, 17549–17550, 17554–17561, 17563, 17565–17568, 17570–17577, 17579–17580, 17584, 17589–17592, 17594, 17597, 17599–17615, 17617, 17619–17620, 17622–17624, 17626–17629,

17632–17639, 17641–17648, 17650–17651, 17654–17655, 17657, 17662, 17664–17665, 17667–17670, 17674–17675, 17677–17761, 17763–17767, 17769–17770, 17772, 17774, 17777–17782, 17785, 17789–17792, 17795–17796, 17798–17807, 17809–17812, 17814–17821, 17823–17824, 17829, 17833, 17835–17839, 17843–17845, 17847–17883, 17885–17889, 17891–17908, 17911–17913, 17915, 17917–17921, 17925–17926, 17928–17929, 17932–17936, 17938–17939, 17945–17947, 17953–17975, 17977–17979, 17981, 17983–17984, 17986–17988, 17990–17991, 17996–18003, 18005–18021,

18026, 18028–18029, 18031–18035, 18039, 18043–18044, 18046–18049, 18053, 18058–18059, 18062–18063, 18065–18068, 18071–18078, 18080–18083, 18085, 18088–18089, 18093, 18097, 18101–18105, 18109, 18112, 18114, 18117–18118, 18120–18123, 18126, 18128–18131, 18133–18140, 18142, 18144, 18147, 18152–18155, 18159–18160, 18162–18163, 18165, 18168, 18171, 18173–18176, 18178, 18180–18183, 18185, 18196–18198, 18200–18201, 18203, 18205, 18207–18222, 18225, 18228–18234,

18236–18237, 18239–18241, 18243–18253, 18255–18274, 18276–18291, 18296–18298, 18300–18301, 18303, 18305, 18307, 18315–18326, 18329–18336, 18339–18346, 18348–18355, 18357–18368, 18370–18392, 18394–18401, 18403–18410, 18412–18420, 18422, 18424–18426, 18428, 18430–18433, 18435–18436, 18438–18443, 18445–18455, 18457–18473, 18478–18487, 18489, 18491, 18493–18509, 18511–18558, 18561–18563, 18565–18571, 18573–18578, 18580–18586, 18589, 18591, 18593–18598, 18600–18612, 18614–18615, 18618, 18620, 18623–18624, 18627,

18629, 18632, 18635, 18637, 18639–18650, 18653, 18658–18661, 18665–18666, 18668–18669, 18672, 18674, 18677–18684, 18686–18689, 18691, 18694–18695, 18700, 18704, 18706–18708, 18710–18711, 18713, 18715, 18718–18727, 18731, 18734, 18736–18737, 18740–18743, 18746–18747, 18749–18753, 18755–18756, 18759–18762, 18764, 18766, 18768–18771, 18774–18775, 18777–18780, 18782–18797, 18799–18800, 18802, 18804, 18807–18811, 18813, 18820–18821, 18823–18834, 18837, 18839,

18844–18847, 18849–18856, 18858, 18860, 18865, 18870–18872, 18875–18876, 18878–18879, 18881, 18883–18892, 18894, 18896, 18899, 18901–18902, 18904–18909, 18911–18912, 18914–18918, 18920–18924, 18926–18927, 18929, 18931–18936, 18938–18948, 18950, 18952–18957, 18959–18961, 18963, 18965, 18967–18972, 18974–18976, 18979–18981, 18985–19013, 19016, 19019, 19021–19022, 19024–19025, 19027–19028, 19031–19032, 19034–19044, 19046–19065, 19067–19082, 19087–19089, 19091–19092, 19094, 19096, 19101–19102,

19107–19125, 19128–19131, 19133–19135, 19137–19167, 19169–19171, 19173, 19175–19176, 19178–19180, 19182–19187, 19189–19227, 19229–19242, 19244–19266, 19268–19277, 19279–19294, 19296–19297, 19299, 19301–19327, 19332–19340, 19345–19353, 19355–19365, 19367, 19369–19376, 19378–19386, 19388–19432, 19436–19444, 19446–19447, 19449–19456, 19458–19467, 19469–19477, 19479–19523, 19525–19534, 19536–19545, 19547–19555, 19557–19565, 19567–19568, 19571–19575, 19578–19591, 19593–19601, 19604–19611, 19614–19621, 19623–19630, 19632–19634, 19637, 19640–19659, 19661–19662,

19664–19666, 19669–19676, 19678–19685, 19687–19688, 19690, 19692–19695, 19697, 19699–19708, 19710–19711, 19713–19718, 19720–19730, 19732–19741, 19743–19771, 19773–19805, 19808–19817, 19819–19821, 19823, 19825–19826, 19828–19830, 19832–19838, 19840–19842, 19844–19873, 19875–19887, 19891–19899, 19901–19911, 19913–19922, 19925–19932, 19934–19989, 19992–20000, 20002–20010, 20012–20028, 20030–20031, 20034–20037, 20040–20050, 20052–20056, 20059–20066, 20069–20076, 20078–20085, 20087–20103, 20105–20122, 20124–20131, 20133–20140, 20142–20152, 20157–20172, 20174,

20176, 20178–20185, 20187–20195, 20197–20198, 20200–20201, 20203–20204, 20206–20209, 20211, 20213–20220, 20222–20234, 20236–20288, 20291–20294, 20296–20301, 20304, 20306, 20308–20309, 20311–20316, 20318–20330, 20332–20343, 20345–20353, 20355–20364, 20366–20374, 20376–20385, 20387, 20389, 20391–20400, 20402, 20404–20411, 20413–20420, 20423–20430, 20433–20440, 20442–20449, 20451–20452, 20455–20465, 20468–20471, 20473–20475, 20477–20479, 20481–20486, 20488–20495, 20497–20504, 20506–20510, 20512–20549, 20551–20566, 20568, 20572–20578,

20580–20583, 20585, 20587–20602, 20604–20630, 20632, 20634–20635, 20637–20641, 20643–20671, 20673–20677, 20680–20683, 20685, 20687–20689, 20691–20739, 20741–20802, 20804–20854, 20856–20910, 20913–20916, 20918, 20920–20926, 20929, 20931–20938, 20941–20947, 20949–20951, 20953, 20955–20963, 20965–20966, 20968–20970, 20972–20992, 20994–21001, 21003–21010, 21012–21055, 21057–21093, 21095, 21098–21108, 21111–21118, 21120–21136, 21139–21141, 21143–21146, 21148, 21150–21151, 21153–21155, 21157–21177, 21179–21182, 21184–21195, 21197–21220,

21222–21257, 21259–21261, 21264–21268, 21271–21287, 21289–21296, 21299–21307, 21309–21315, 21317–21328, 21330–21336, 21339, 21341, 21343–21363, 21365–21385, 21387, 21389, 21391–21393, 21395, 21397–21404, 21406–21442, 21444, 21446–21449, 21451–21453, 21455–21464, 21466–21468, 21471–21474, 21476, 21478–21485, 21487–21500, 21503–21505, 21508–21515, 21517–21519, 21521, 21523–21526, 21528, 21530–21537, 21539–21540, 21542–21544, 21546–21551, 21554, 21556–21592, 21594–21596, 21599–21607, 21611–21617, 21619–21643, 21645–21646,

21648–21649, 21651–21656, 21658–21673, 21675–21707, 21721–21723, 21725–21726, 21729–21730, 21733–21735, 21737, 21739, 21741, 21744–21746, 21749–21750, 21754–21761, 21763–21765, 21767, 21771–21772, 21775, 21778–21779, 21787, 21789–21791, 21793–21794, 21796, 21799–21801, 21803–21804, 21807–21808, 21811–21813, 21815, 21817, 21819, 21822–21824, 21827–21828, 21832–21839, 21841–21843, 21845, 21849–21850, 21853, 21856–21857, 21865, 21867–21869, 21871–21872, 21874, 21877–21888, 21890–21891, 21893–21894,

21897–21907, 21910–21911, 21915–21925, 21927, 21929, 21933, 21935, 21937–21939, 21941, 21943–21962, 21964–21969, 21972, 21974, 21977–21980, 21982, 21985, 21990–21992, 21995–21996, 21998–22007, 22010–22011, 22014–22025, 22029, 22033, 22035–22039, 22043–22089, 22091–22093, 22096–22099, 22101–22103, 22107–22110, 22112–22113, 22115, 22117–22120, 22122, 22125–22126, 22128–22138, 22140, 22145, 22147, 22152–22165, 22167–22168, 22171–22172, 22175–22177, 22179, 22181, 22183,

22186–22188, 22191–22192, 22196–22203, 22205–22207, 22209, 22213–22214, 22217, 22220–22221, 22229, 22231–22233, 22235–22236, 22238, 22241–22270, 22272, 22275–22276, 22280–22283, 22285–22291, 22293, 22297, 22302–22305, 22307–22309, 22312, 22314, 22316–22333, 22335–22338, 22342, 22344, 22346–22347, 22352–22355, 22359–22360, 22362–22378, 22380–22383, 22385, 22387, 22389, 22392, 22397–22400, 22403–22404, 22407–22447, 22449–22455, 22457–22458, 22460–22462, 22465–22468, 22471–22474, 22476–22484,

22486–22487, 22489–22490, 22492, 22494, 22496–22501, 22504, 22507, 22514, 22516–22559, 22561, 22565–22577, 22579–22581, 22583–22584, 22587–22589, 22591, 22593–22620, 22622, 22624, 22628, 22630–22633, 22635–22636, 22638–22643, 22645–22646, 22649, 22651–22652, 22655–22657, 22659–22660, 22663–22671, 22673, 22678–22679, 22681, 22683–22686, 22688–22689, 22693, 22695–22696, 22699–22709, 22712–22722, 22724–22730, 22733–22737, 22740–22746, 22752–22753, 22757–22758, 22760–22763, 22765–22767, 22769–22770,

22772–22773, 22775–22776, 22778, 22780–22786, 22788, 22790, 22793–22795, 22797–22798, 22800, 22802–22812, 22815–22816, 22818, 22820, 22824–22825, 22827, 22829, 22832, 22835, 22837, 22841–22850, 22852–22853, 22858, 22860–22861, 22865–22866, 22869–22870, 22872, 22874, 22878, 22880–22881, 22885–22889, 22891–22898, 22903–22906, 22908, 22911, 22913–22916, 22921–22934, 22936–22937, 22939–22943, 22947, 22949–22953, 22955–22959, 22961, 22966–22968, 22970–22971, 22973,

22975, 22977–23013, 23021–23032, 23034–23035, 23037, 23039, 23042, 23044–23047, 23050–23056, 23058, 23060, 23062, 23065, 23069–23072, 23075–23076, 23078–23079, 23081, 23083, 23086–23092, 23094, 23096–23099, 23101–23102, 23104–23109, 23111–23112, 23114–23124, 23126–23127, 23129, 23131–23136, 23138–23140, 23142–23145, 23147–23148, 23150, 23152–23157, 23159–23161, 23163, 23165, 23167–23172, 23174–23177, 23179–23181, 23185–23198, 23201, 23206–23214, 23217–23219, 23221–23222, 23224–23227,

23231–23232, 23234–23238, 23240–23242, 23245–23248, 23251–23255, 23257–23258, 23262–23265, 23267–23283, 23285, 23287–23291, 23295–23296, 23300–23302, 23308–23326, 23329–23331, 23333–23339, 23342, 23344, 23346–23367, 23369–23375, 23377–23387, 23389–23412, 23414–23431, 23433–23439, 23441–23442, 23444, 23446–23477, 23479–23497, 23499–23530, 23532–23533, 23536–23537, 23540–23542, 23544, 23546, 23548, 23551–23553, 23556–23557, 23561–23568, 23570–23572, 23574, 23578–23579, 23582, 23585–23586, 23594, 23596–23598, 23600–23601,

23603, 23606–23608, 23610, 23613–23614, 23616–23635, 23637–23641, 23644, 23647–23648, 23650–23656, 23659, 23663, 23666–23670, 23672–23690, 23692–23696, 23698–23699, 23702–23703, 23706–23711, 23714, 23718, 23720–23722, 23724–23725, 23727–23735, 23738–23741, 23743–23750, 23752–23753, 23757, 23763–23765, 23767–23768, 23772–23812, 23814–23818, 23820–23828, 23830–23833, 23836–23841, 23843–23844, 23846–23848, 23851–23852, 23854–23855, 23857–23858, 23861–23867, 23873, 23877, 23881–23912, 23915–23916, 23918, 23920–23921,

23923, 23926, 23930–23931, 23933, 23935–23942, 23944–23946, 23948, 23952–23956, 23958–23986, 23989, 23992–23998, 24000–24001, 24003–24004, 24006–24007, 24010–24011, 24013–24023, 24025–24026, 24028–24036, 24038–24039, 24043–24044, 24046, 24048–24055, 24059–24060, 24062, 24064–24067, 24069, 24071–24084, 24086–24095, 24097, 24099–24103, 24105–24108, 24110–24112, 24114, 24116–24119, 24122–24123, 24126–24132, 24140–24141, 24143–24144, 24146–24151, 24153, 24155, 24158–24160, 24162–24163, 24165, 24167–24177,

24179, 24181, 24183–24184, 24188, 24190, 24192–24193, 24197–24204, 24208–24209, 24212–24215, 24217, 24219, 24223, 24226–24230, 24233, 24235, 24237–24238, 24243, 24245–24246, 24249–24254, 24257–24263, 24268–24271, 24273–24274, 24279–24280, 24282, 24284–24286, 24289, 24293–24300, 24302, 24304, 24306–24310, 24314–24315, 24317, 24319–24324, 24326–24328, 24331–24332, 24334–24338, 24342–24345, 24347, 24349–24350, 24352–24353, 24357–24361, 24363–24377, 24379, 24383–24384, 24388–24398,

24400, 24402–24403, 24409–24412, 24414–24415, 24417–24418, 24422–24427, 24429, 24435–24439, 24443–24452, 24454, 24458–24465, 24467, 24469–24470, 24472–24475, 24479–24483, 24485–24510, 24512, 24517–24519, 24521–24522, 24524, 24526, 24528–24542, 24546–24547, 24552–24564, 24566–24567, 24569–24571, 24573–24574, 24578–24585, 24587, 24589–24596, 24599–24603, 24605–24609, 24611–24613, 24616–24623, 24625–24634, 24637–24644, 24646, 24648–24649, 24652–24659, 24661, 24663, 24665–24666, 24668–24669, 24672–24684, 24686,

24688–24697, 24699–24701, 24703–24718, 24720–24722, 24725–24728, 24730, 24732–24754, 24756–24778, 24780–24809, 24811–24831, 24833–24839, 24841–24842, 24844, 24846–24864, 24866–24924, 24927–24928, 24931, 24934–24943, 24945–24947, 24949–24951, 24953–24957, 24959–24969, 24972, 24975–24985, 24990, 24993, 24996–24999, 25001–25002, 25005–25008, 25011–25012, 25014–25039, 25044–25045, 25047, 25049–25053, 25055, 25059–25066, 25068, 25071–25074, 25077–25084, 25086–25096, 25098–25102, 25104, 25106–25107, 25109–25113, 25115,

25117–25120, 25123, 25126–25128, 25130–25133, 25135–25136, 25138–25139, 25141–25142, 25144–25148, 25151–25152, 25159–25161, 25163–25164, 25166, 25168–25178, 25180–25181, 25185–25186, 25189–25190, 25194–25195, 25198–25205, 25209–25210, 25212–25216, 25220, 25224, 25228–25232, 25234–25235, 25239–25240, 25244–25250, 25252–25255, 25257, 25260–25261, 25266, 25270, 25274–25277, 25279–25287, 25290–25293, 25296–25297, 25301–25303, 25305–25307, 25309–25313, 25315–25319, 25321–25327, 25329–25330, 25332–25334, 25336–25341, 25343–25346, 25348,

25350–25351, 25353–25355, 25357–25363, 25365–25366, 25368–25370, 25372–25377, 25383–25400, 25404–25405, 25408, 25410–25413, 25415–25422, 25424, 25426, 25431, 25435–25436, 25438, 25440–25442, 25444–25451, 25453, 25456–25458, 25462, 25466–25468, 25471, 25474–25478, 25480–25484, 25486–25490, 25492–25508, 25511–25513, 25515–25516, 25518, 25520, 25523–25527, 25529, 25531, 25533, 25535–25538, 25541–25542, 25544, 25551–25552, 25554–25579, 25582, 25586–25588, 25590–25591, 25594, 25596–25598,

25600–25610, 25612–25631, 25633–25648, 25653–25655, 25657–25658, 25660, 25662, 25665, 25670, 25673–25712, 25715–25717, 25719–25722, 25724–25732, 25734–25737, 25739, 25741–25742, 25744–25746, 25748–25750, 25752–25794, 25796–25805, 25807–25828, 25830–25840, 25842–25860, 25862–25863, 25865, 25867–25893, 25895–25902, 25904–25911, 25913–25956, 25958–25993, 25995–25996, 25998, 26000–26003, 26005, 26007–26020, 26022–26031, 26033, 26035–26042, 26044–26048, 26051–26054, 26056, 26058–26063, 26065–26069, 26071–26096, 26098–26121,

26123–26166, 26168, 26171–26174, 26177–26184, 26186–26223, 26226–26229, 26231–26233, 26235, 26237–26238, 26240–26242, 26244, 26246–26248, 26250–26264, 26266–26279, 26281–26282, 26285–26295, 26298–26308, 26310–26323, 26326–26329, 26331–26336, 26338–26365, 26367–26372, 26375, 26377, 26379–26386, 26388–26400, 26402, 26404–26407, 26410–26417, 26419–26420, 26422–26424, 26426–26427, 26430–26437, 26440, 26442–26452, 26454–26456, 26458, 26460–26493, 26497–26509, 26511–26512, 26514–26515, 26517–26519, 26521–26543, 26545–26547, 26550–26553,

26555–26577, 26579–26608, 26618–26621, 26626–26627, 26629, 26633, 26636, 26642, 26644–26646, 26648–26649, 26651, 26654–26657, 26662–26663, 26665, 26669, 26672, 26678, 26680–26682, 26684–26685, 26687, 26690–26700, 26702–26703, 26705, 26707–26712, 26715, 26718–26721, 26723, 26725–26726, 26728–26730, 26733–26736, 26739–26746, 26748–26749, 26751–26752, 26754, 26761, 26763–26777, 26782–26783, 26785, 26789, 26792, 26798, 26800–26802, 26804–26805, 26807, 26810–26814,

26816–26824, 26827–26833, 26838–26841, 26843–26851, 26853–26856, 26860–26861, 26863–26865, 26868–26869, 26871–26872, 26875, 26879, 26883–26895, 26897, 26899–26901, 26904–26911, 26914–26915, 26922, 26924–26927, 26929–26933, 26935, 26937–26940, 26944–26947, 26949–26950, 26952–26953, 26955–26956, 26958–26960, 26962–26963, 26965, 26967–26989, 26991–27003, 27005–27015, 27017–27018, 27020, 27022–27050, 27052–27070, 27072–27107, 27112–27113, 27115, 27119, 27122, 27128, 27130–27132, 27134–27135, 27137, 27140–27144,

27146–27150, 27152–27163, 27165, 27168–27175, 27178–27181, 27183–27185, 27189, 27191, 27193–27196, 27198, 27201–27202, 27206, 27208, 27213–27226, 27229–27232, 27234–27237, 27239–27245, 27247, 27249, 27252, 27255–27262, 27268–27269, 27273, 27275–27277, 27279–27280, 27282–27283, 27285–27286, 27288–27290, 27292–27293, 27295, 27297–27322, 27324–27348, 27350–27368, 27370–27380, 27382–27383, 27385, 27387–27403, 27405–27437, 27439–27442, 27445–27448, 27450–27455, 27457, 27459, 27462, 27464,

27466–27469, 27471–27473, 27475, 27477–27480, 27483–27487, 27495–27496, 27498–27500, 27502–27503, 27505, 27507–27547, 27549–27560, 27562–27579, 27581–27595, 27597–27610, 27612–27613, 27615, 27617–27655, 27657–27658, 27660–27661, 27663–27669, 27671–27673, 27676–27683, 27685–27704, 27708–27715, 27717–27734, 27736–27898, 27901, 27904–27905, 27907, 27909, 27912–27914, 27918, 27920, 27922–27923, 27927, 27929, 27932–27933, 27937–27938, 27944–27952, 27954–27956, 27958–27959, 27962–27963, 27966–27968, 27970, 27972,

27974, 27977–27979, 27982–27983, 27987–27994, 27996–27998, 28001, 28004–28006, 28011, 28013, 28020, 28022–28024, 28026–28027, 28029, 28032–28076, 28078–28083, 28086–28090, 28092, 28094–28095, 28097–28114, 28116–28121, 28124–28137, 28139–28140, 28142–28147, 28149–28150, 28152–28193, 28195–28199, 28202–28205, 28207–28208, 28210, 28212–28219, 28221–28233, 28236–28243, 28245, 28247–28254, 28257–28275, 28278–28280, 28282–28295, 28297–28300, 28303–28310, 28312–28330, 28334–28336, 28338–28340, 28342–28346, 28348–28358, 28360–28369,

28371–28379, 28381–28461, 28464–28476, 28478–28480, 28482–28484, 28486–28490, 28492–28523, 28526–28532, 28534–28535, 28537–28542, 28544–28545, 28547–28574, 28577–28578, 28580, 28582–28589, 28592–28648, 28650–28651, 28653–28654, 28656–28672, 28674, 28677–28684, 28686–28689, 28692–28694, 28696–28697, 28699, 28701–28756, 28758–28763, 28766–28770, 28772, 28774–28775, 28777–28794, 28796–28801, 28804–28817, 28819–28820, 28822–28827, 28829–28830, 28832–28873, 28875–28879, 28882–28885, 28887–28888, 28890, 28892–28899, 28901–28913, 28916–28923, 28925,

28927–28934, 28937–28955, 28958–28960, 28962–28975, 28977–28980, 28983–28990, 28992–29010, 29014–29016, 29018–29020, 29022–29026, 29028–29038, 29040–29049, 29051–29059, 29061–29141, 29144–29156, 29158–29160, 29162–29164, 29166–29170, 29172–29203, 29206–29212, 29214–29215, 29217–29222, 29224–29225, 29227–29254, 29257–29258, 29260, 29262–29269, 29272–29328, 29330–29331, 29333–29334, 29336–29352, 29354, 29357–29364, 29366–29369, 29372–29374, 29376–29377, 29379, 29381–29512, 29514–29515, 29518–29519, 29521–29553, 29556–29557, 29559–29572, 29574–29575, 29577–29579,

29581–29696, 29700–29701, 29704–29714, 29716, 29718–29719, 29721–29723, 29725–29730, 29732–29772, 29774–29775, 29777–29782, 29784–29878, 29880, 29882–29883, 29885–29887, 29889–29894, 29896–29933, 29935–29937, 29939–30188, 30190, 30192–30193, 30196–30213, 30216–30217, 30221–30224, 30226–30228, 30231–30238, 30240, 30242–30259, 30261–30262, 30265–30272, 30277–30280, 30282–30283, 30286–30354, 30356–30358, 30361–30368, 30370, 30372–30390, 30392–30393, 30396–30516, 30519–30520, 30522–30535, 30538, 30542, 30545–30633, 30636–30649, 30651–30699,

30701–30702, 30704–30706, 30708–30749, 30752, 30755–31203, 31205, 31207–31208, 31210–31212, 31214–31219, 31221–31256, 31258, 31261–31294, 31296–31297, 31300–31308, 31311–31318, 31320–31389, 31391–31393, 31396–31403, 31405, 31407–31427, 31430–31513, 31516–31523, 31525–31540, 31542–31545, 31547–31548, 31551–31683, 31685–31723, 31725–31816, 31818–31823, 31826–31830, 31832, 31834–31835, 31837–31854, 31856–31861, 31864–31877, 31879–31880, 31882–31887, 31889–31890, 31892–31933, 31935–31939, 31942–31945, 31947–31948, 31950, 31952–31959, 31961–31973,

31976–31983, 31985, 31987–31994, 31997–32015, 32018–32020, 32022–32035, 32037–32040, 32043–32050, 32052–32070, 32074–32076, 32078–32080, 32082–32086, 32088–32098, 32100–32109, 32111–32119, 32121–32201, 32204–32216, 32218–32220, 32222–32224, 32226–32230, 32232–32263, 32266–32272, 32274–32275, 32277–32282, 32284–32285, 32287–32314, 32317–32318, 32320, 32322–32329, 32332–32388, 32390–32391, 32393–32394, 32396–32412, 32414, 32417–32424, 32426–32429, 32432–32434, 32436–32437, 32439, 32441–32727, 32729–32730, 32732, 32734, 32736–32755, 32757,

32759, 32761, 32764–32768, 32770–32777, 32779, 32781–32786, 32788–32790, 32792–32812, 32814, 32816, 32818–32831, 32834, 32838–32841, 32844–32932, 32934–32941, 32943, 32945–32950, 32952–32954, 32956–32991, 32993–32996, 32999–33050, 33053–33054, 33057–33081, 33083–33084, 33087–33089, 33092–33099, 33101–33278, 33281–33300, 33302–33325, 33327–33328, 33331, 33333, 33337, 33339–33343, 33346–33430, 33432–33433, 33436–33443, 33445–33447, 33449–33453, 33456–33595, 33597–33599, 33601–33603, 33605–33682, 33684–33687, 33689,

33691–33692, 33696–33697, 33700–33707, 33709, 33711–33778, 33780–33797, 33800–33807, 33809, 33811–33813, 33815–33817, 33819–34137, 34139, 34141, 34143–34157, 34159, 34161–34166, 34168–34257, 34259–34266, 34268, 34270–34275, 34277–34279, 34281–34319, 34321, 34323–34431, 34433, 34435–34440, 34442–34465, 34467–34481, 34483–34486, 34489–34569, 34571–34588, 34591–34598, 34600, 34602, 34604–34608, 34611–34746, 34748–34803, 34805–35138, 35141, 35144–35163, 35165–35166, 35168–35170, 35172–35212, 35214–35215, 35217–35222,

35224–35327, 35329–35330, 35332–35334, 35336–35377, 35379–35658, 35661–35680, 35682–35699, 35701–35702, 35704–35705, 35707–35708, 35710–35713, 35715, 35717–35724, 35726–35798, 35800–35810, 35812–35813, 35815–35834, 35836–35889, 35891, 35893, 35895–35904, 35906, 35908–35915, 35917–35975, 35977–35979, 35981–35983, 35985–36073, 36076–36089, 36091–36134, 36136, 36138–36145, 36147–36181, 36183–36189, 36191–36193, 36195–36420, 36422, 36424–36431, 36433–36467, 36469–36652, 36654–36655, 36657–36659, 36661–36699, 36701–36761, 36763–36765, 36768–36772,

36775–36791, 36793–36800, 36803–36819, 36821–36840, 36842–36845, 36847–36867, 36869–36953, 36955–36968, 36970–36980, 36982–36989, 36991–37004, 37007–37023, 37025–37044, 37046–37100, 37102–37112, 37114–37211, 37213, 37217–37218, 37220–37221, 37225–37227, 37229–37234, 37237–37251, 37253–37254, 37256, 37258–37265, 37267–37272, 37275–37289, 37291, 37293–37300, 37303–37305, 37307–37312, 37315–37329, 37331–37332, 37334, 37336–37343, 37345–37350, 37353–37367, 37369, 37371–37378, 37381–37392, 37394–37395, 37397–37398, 37401–37411, 37414–37415, 37419–37429,

37431–37433, 37436–37443, 37445, 37447–37512, 37514–37515, 37518–37531, 37533, 37537, 37539–37543, 37546–37593, 37595–37597, 37600–37607, 37609, 37611–37647, 37649–37653, 37656–37669, 37671–37676, 37679–37693, 37695–37696, 37698, 37700–37707, 37709–37714, 37717–37731, 37733, 37735–37742, 37745–37774, 37776, 37779–37780, 37783–37787, 37789–37795, 37797–37798, 37800–37802, 37804–37809, 37811–37897, 37899, 37901–37908, 37910–37951, 37953–37959, 37961–37962, 37964–37966, 37968–37973, 37975–38012, 38014–38018, 38020–38063, 38065,

38069–38088, 38090–38093, 38095, 38097–38183, 38185, 38187–38194, 38196–38252, 38254–38257, 38259, 38261–38304, 38306–38316, 38319–38324, 38328–38333, 38336, 38339, 38341, 38344–38354, 38356–38357, 38359, 38361–38366, 38368–38370, 38373–38378, 38382, 38384–38385, 38389–38393, 38395–38403, 38406–38413, 38415, 38417–38420, 38425–38447, 38449, 38451, 38453–38457, 38459–38463, 38465, 38470–38472, 38474–38475, 38477, 38479, 38481–38518, 38520–38521, 38523, 38525–38536, 38538–38543, 38546–38551,

38554–38580, 38582–38587, 38590–38616, 38618–38628, 38630–38631, 38633, 38635–38640, 38642–38644, 38646–38681, 38683–38686, 38689–38707, 38710–38736, 38738–38742, 38744–38752, 38755–38762, 38764, 38766–38802, 38804–38808, 38811–38844, 38846, 38848, 38850–38943, 38945–38946, 38948, 38950–39034, 39036–39041, 39044–39058, 39060–39061, 39063, 39065–39072, 39074–39079, 39082–39096, 39098, 39100–39107, 39110–39145, 39148–39174, 39176–39254, 39256–39257, 39260–39261, 39266–39269, 39271–39272, 39275–39338, 39340–39362, 39365–39372, 39374–39379,

39381–39382, 39385–39431, 39434–39460, 39462–39527, 39529–39530, 39532–39540, 39542–39543, 39545–39548, 39550, 39552–39559, 39561–39612, 39614–39624, 39626–39648, 39650–39669, 39671–39681, 39683–39685, 39687–39688, 39690, 39692–39694, 39696–39697, 39699, 39701–39723, 39725, 39727–39734, 39736–39739, 39741–39742, 39744, 39746–39747, 39749–39750, 39753–39767, 39772–39775, 39777–39778, 39781–39804, 39806, 39808–39815, 39817–39828, 39830–39832, 39835–39842, 39844, 39846–39885, 39887–39888, 39891–39904, 39906–39907, 39909, 39911–39919,

39921–39922, 39925–39931, 39933, 39937, 39939–39943, 39946–39969, 39971, 39973–39980, 39982–40014, 40016–40018, 40021–40028, 40030, 40032–40047, 40049–40053, 40056–40068, 40070–40071, 40073–40075, 40077–40078, 40080–40089, 40091, 40093–40100, 40102–40117, 40120–40127, 40129–40138, 40141–40148, 40150–40153, 40156–40163, 40165–40167, 40169–40170, 40172–40173, 40176–40201, 40203–40222, 40224–40258, 40260–40313, 40315–40348, 40350–40368, 40370–40432, 40435–40461, 40463–40549, 40551, 40553–40560, 40562–40606, 40608, 40610–40617, 40619–40625,

40627–40653, 40655–40670, 40672–40823, 40825–40831, 40833–40834, 40836–40838, 40840–40845, 40847–40882, 40884, 40887–41135, 41137–41154, 41157–41164, 41166, 41168–41171, 41173–41174, 41177–41298, 41300–41309, 41311–41369, 41371–41397, 41399–41406, 41408–41415, 41417–41460, 41462–41553, 41555–41558, 41560, 41562–41625, 41627–41833, 41835–41869, 41871–41890, 41892–42013, 42015–42112, 42114–42115, 42117–42118, 42122–42127, 42130–42144, 42146, 42148–42155, 42158–42163, 42166–42180, 42182, 42184–42191, 42194–42204, 42206–42207, 42209, 42211–42216,

42218–42220, 42222–42262, 42264–42265, 42267–42283, 42286–42300, 42302, 42304–42311, 42314–42318, 42320–42328, 42331–42338, 42340, 42342–42381, 42383–42384, 42387–42420, 42422, 42424, 42426–42469, 42471–42519, 42521–42522, 42524, 42526–42613, 42616–42630, 42632, 42634–42641, 42644–42670, 42672–42679, 42682–42689, 42691–42708, 42710–42714, 42717–42730, 42733–42749, 42751–42754, 42756–42770, 42772–42799, 42801–42826, 42828–42852, 42854–42889, 42891–42952, 42954–42964, 42966–42973, 42975–43009, 43011–43064, 43066–43099, 43101–43119, 43121–43162,

43164–43444, 43446–43451, 43454–43458, 43460, 43462–43463, 43465–43482, 43484–43489, 43492–43505, 43507–43508, 43510–43515, 43517–43518, 43520–43561, 43563–43567, 43570–43573, 43575–43576, 43578, 43580–43587, 43589–43601, 43604–43611, 43613, 43615–43622, 43625–43643, 43646–43648, 43650–43663, 43665–43668, 43671–43678, 43680–43698, 43702–43704, 43706–43708, 43710–43714, 43716–43726, 43728–43737, 43739–43747, 43749–43829, 43832–43844, 43846–43848, 43850–43852, 43854–43858, 43860–43891, 43894–43900, 43902–43903, 43905–43910, 43912–43913, 43915–43942, 43945–43946,

43948, 43950–43957, 43960–44016, 44018–44019, 44021–44022, 44024–44040, 44042, 44045–44052, 44054–44057, 44060–44062, 44064–44065, 44067, 44069–44121, 44123, 44125, 44127, 44129–44157, 44159, 44161, 44163–44170, 44172, 44174–44179, 44181–44389, 44392–44418, 44420–44447, 44449, 44451, 44453–44460, 44465–44468, 44472–44582, 44584–44590, 44592, 44594–44599, 44601–44623, 44627–44893, 44895–44899, 44901–44902, 44904, 44906, 44909–44915, 44917, 44919–44924, 44926–44928, 44930–44961, 44963,

44965–44972, 44974–45015, 45017–45045, 45047, 45049–45054, 45056–45058, 45060–45079, 45081–45082, 45084–45186, 45190–45191, 45193–45217, 45220–45221, 45223, 45225, 45229, 45233–45303, 45305–45308, 45310–45317, 45320–45321, 45325–45326, 45328–45330, 45332–45337, 45339–45385, 45387–45423, 45425–45426, 45428–45430, 45432–45437, 45439, 45443–45823, 45826–45827, 45829, 45831–45832, 45834–45836, 45838–45907, 45909–45929, 45931–45932, 45934–45936, 45938–45945, 45949–46050, 46052–46080, 46082, 46084–46089, 46091–46093, 46095–46113, 46117–46176,

46178–46214, 46216–46217, 46219–46221, 46223–46228, 46230–46231, 46233–46237, 46239–46409, 46411–46426, 46428–46697, 46699–46700, 46703–46707, 46710–46723, 46725–46769, 46772–46798, 46800–46840, 46842–46843, 46845–46850, 46852–46937, 46940–46953, 46955–46962, 46964–46974, 46976–47005, 47007–47284, 47289–47304, 47306, 47308, 47310–47341, 47343, 47345–47352, 47354–47434, 47436, 47438, 47440–47462, 47464–47584, 47587–47597, 47600–47603, 47605–47607, 47609–47611, 47613–47701, 47704–47717, 47719–47767, 47769–47803, 47805–47817, 47819–47821, 47823–48042,

48045–48058, 48060–48079, 48081–48273, 48275–48287, 48289–48309, 48311–48327, 48329–48469, 48471, 48473, 48475–48495, 48497–48517, 48519, 48521, 48523–48525, 48527, 48529–48536, 48538–48574, 48576, 48578–48585, 48587–48600, 48602–48608, 48610–48617, 48619–48658, 48660, 48662–48669, 48671–48684, 48686–48724, 48726–48775, 48777–48839, 48842, 48844, 48846, 48849–48850, 48853–48858, 48861–48863, 48865–48867, 48869–48873, 48876–48893, 48895–48907, 48910–48915, 48917–48919, 48921–48923, 48925–48929, 48931–48936, 48939–48941,

48943–48945, 48947–48951, 48954–48971, 48973–48985, 48988–48993, 48995–48997, 48999–49001, 49003–49007, 49009–49059, 49061–49063, 49065–49067, 49069–49101, 49104, 49106, 49109–49112, 49114–49115, 49117, 49119–49124, 49126–49128, 49130–49242, 49244–49245, 49247, 49249–49254, 49256–49258, 49260–49277, 49279, 49281–49300, 49303–49305, 49307–49309, 49311–49315, 49318–49335, 49337–49349, 49352–49357, 49359–49361, 49363–49365, 49367–49371, 49373–49404, 49407–49408, 49410–49423, 49425, 49429, 49433–49470, 49473–49492, 49494–49587, 49589–49590,

49592–49594, 49596–49622, 49624–49639, 49643–49709, 49711–49713, 49715–49717, 49719–49756, 49759–49778, 49780–49862, 49865–49878, 49880–49899, 49901–49908, 49910–49927, 49929–50091, 50093, 50095–50096, 50098–50100, 50102–50107, 50109–50145, 50149–50277, 50279–50280, 50282, 50284–50289, 50291–50293, 50295–50313, 50317–50544, 50546–50571, 50573–50609, 50611–50665, 50668–50670, 50672–50674, 50676–50680, 50683–50700, 50702–50714, 50717–50722, 50724–50726, 50728–50730, 50732–50736, 50738–50740, 50742, 50745–50746, 50748–50776, 50779–50780, 50782–50788, 50791,

50795, 50798–50822, 50824–50828, 50830–50831, 50834–50835, 50838–50843, 50845–50846, 50848–50850, 50852–50857, 50859–50944, 50946–50973, 50975–50976, 50978–50980, 50982–50987, 50989–51003, 51005, 51008–51074, 51076–51078, 51080–51082, 51084–51118, 51121, 51124–51136, 51138–51139, 51141–51143, 51145–51266, 51268–51269, 51271–51273, 51275–51292, 51294–51309, 51311, 51313–51317, 51320, 51322–51326, 51329–51336, 51340–51341, 51344–51347, 51349, 51351–51352, 51354–51356, 51358–51363, 51365, 51367–51371, 51374–51386, 51389–51408, 51410–51422,

51425–51444, 51446–51477, 51479, 51481–51482, 51484–51486, 51488–51493, 51495–51509, 51511, 51514–51530, 51532–51536, 51540–51544, 51546–51547, 51549–51550, 51554–51561, 51564–51571, 51573, 51575–51584, 51586, 51590–51602, 51604–51607, 51609, 51611–51615, 51617–51642, 51644, 51649–51651, 51653–51654, 51656, 51658, 51660–51676, 51678–51679, 51681, 51683–51707, 51710–51729, 51731–51735, 51737–51766, 51769–51776, 51778, 51780–51798, 51800–51801, 51804–51855, 51857–51860, 51862, 51864–51971, 51973–51974, 51976,

51978–52056, 52059–52063, 52066–52075, 52077–52079, 52081–52083, 52085–52122, 52125–52144, 52146–52239, 52241–52260, 52262–52274, 52276–52293, 52295–52310, 52312–52314, 52317–52319, 52321–52323, 52326–52328, 52330–52338, 52341–52342, 52344–52350, 52352, 52356, 52360–52368, 52371–52373, 52375–52389, 52392–52393, 52395, 52398, 52402, 52405–52419, 52422–52425, 52428–52431, 52433–52435, 52437–52439, 52441–52459, 52461–52462, 52464–52466, 52468–52480, 52482–52483, 52485–52487, 52489–52495, 52497–52498, 52500–52502, 52504–52510, 52515–52533, 52536–52538,

52540–52560, 52562–52564, 52566–52568, 52570–52596, 52598–52600, 52602–52604, 52606–52616, 52618–52645, 52647–52648, 52650–52652, 52654–52659, 52661–52676, 52680–52716, 52718–52720, 52722–52724, 52726–52742, 52744–52780, 52782–52783, 52785–52787, 52789–52794, 52797, 52800–52849, 52851–52864, 52866–52882, 52884–52937, 52939–52972, 52974–52992, 52994–53025, 53027–53034, 53036–53043, 53045–53088, 53090–53174, 53176–53195, 53197–53228, 53230–53253, 53255–53367, 53369–53370, 53372–53374, 53376–53625, 53627–53741, 53743, 53746–53747, 53750–53762, 53765–53770, 53772–53774,

53776–53778, 53780–53784, 53786–53798, 53801–53806, 53808–53810, 53812–53814, 53816–53820, 53822–53853, 53855, 53857–53858, 53860–53862, 53864–53869, 53871–53886, 53890–53918, 53921–53926, 53928–53930, 53932–53934, 53936–53940, 53942–53989, 53992–53993, 53995–53997, 53999–54005, 54007, 54010–54059, 54061–54073, 54076–54092, 54094–54147, 54149–54182, 54184–54202, 54204–54248, 54251–54256, 54258–54260, 54262–54264, 54266–54270, 54272–54276, 54278–54307, 54310–54317, 54319, 54321–54338, 54340–54342, 54344–54396, 54398–54401, 54403, 54405–54422, 54424–54512,

54514–54515, 54517, 54519–54594, 54596, 54598–54605, 54607–54613, 54615–54620, 54622–54632, 54634–54711, 54713–54727, 54729–54742, 54744–54837, 54839–55337, 55340–55366, 55368–55388, 55390, 55392–55395, 55397, 55399–55408, 55410–55411, 55413–55418, 55420–55517, 55519–55530, 55532–55538, 55540–55573, 55575–55728, 55730–55731, 55734–55737, 55740–55750, 55752–55854, 55857–55876, 55878–55909, 55911, 55913–55920, 55922–55988, 55991–56001, 56003–56006, 56008–56016, 56018–56030, 56032–56171, 56173–56175, 56177–56179, 56181–56266, 56268, 56272–56278,

56280–56283, 56285, 56287–56378, 56380–56383, 56385, 56387–56389, 56391–56638, 56641–56651, 56653–56666, 56668–56793, 56795, 56798–56808, 56811–56818, 56820–56836, 56839–56846, 56848–56855, 56857–56882, 56884–56895, 56897–57007, 57009–57028, 57030–57041, 57043–57063, 57065–57169, 57171–57174, 57176, 57178–57185, 57187–57205, 57208–57215, 57217–57251, 57253–57307, 57309–57346, 57348–57408, 57412–57413, 57416, 57418, 57421–57437, 57439, 57441–57442, 57444–57446, 57448–57451, 57454–57461, 57463–57481, 57484, 57486–57487, 57489–57494,

57496–57497, 57499–57515, 57517, 57519–57520, 57522–57524, 57526–57529, 57532–57539, 57541–57559, 57562, 57564–57565, 57567–57572, 57574–57575, 57577–57670, 57672, 57674, 57676–57682, 57685, 57689–57692, 57695–57725, 57728–57741, 57743–57813, 57815, 57817–57822, 57824–57841, 57844–57847, 57850–57879, 57881, 57883–57884, 57886–57888, 57890–57893, 57896–57903, 57905–57923, 57926, 57928–57929, 57931–57936, 57938–57939, 57941–58009, 58012, 58014, 58016–58040, 58042, 58044, 58046–58047, 58052–58055, 58059–58078,

58080–58083, 58085, 58087, 58089, 58092, 58094, 58096–58101, 58103–58105, 58107–58174, 58176–58192, 58194, 58196–58201, 58203–58205, 58207–58210, 58214–58320, 58322, 58324–58326, 58328, 58330–58333, 58335–58336, 58338–58343, 58345–58375, 58378–58391, 58393–58463, 58465–58478, 58480–58491, 58493–58498, 58500–58512, 58514–58516, 58518, 58520–58521, 58523–58525, 58527, 58529–58530, 58532–58533, 58535, 58537, 58539–58553, 58558–58561, 58565–58570, 58572, 58574–58575, 58577–58598, 58600–58601, 58603–58608,

58610–58634, 58636–58637, 58639–58644, 58646–58653, 58655–58662, 58664, 58666–58671, 58673–58675, 58677–58716, 58720–58735, 58737, 58739–58740, 58742–58756, 58758, 58760, 58762, 58765, 58769–58772, 58775–58779, 58781, 58783–58792, 58794, 58796–58799, 58801–58802, 58804–58809, 58811–58827, 58829, 58831–58836, 58838–58848, 58850, 58852–58857, 58859–58863, 58865, 58867–58872, 58874–58877, 58879–58881, 58885–58919, 58921–58922, 58924–58929, 58931–58965, 58967–58983, 58985, 58987–58992, 58994–58996, 58999–59002,

59005–59031, 59033–59067, 59069–59087, 59089–59142, 59144–59177, 59179–59197, 59199–59244, 59246, 59248–59249, 59251–59253, 59255–59258, 59261–59268, 59270–59288, 59291, 59293–59294, 59296–59301, 59303–59304, 59306–59412, 59414–59415, 59417–59422, 59424–59436, 59438–59441, 59443–59450, 59452–59453, 59457–59458, 59461–59468, 59470, 59472–59518, 59520–59558, 59561–59568, 59570, 59572–59577, 59580–59698, 59700–59701, 59703–59708, 59710–59740, 59743–59756, 59758–59823, 59826–59836, 59838–59851, 59853–59856, 59858–59863, 59865–60183, 60185–60213, 60215,

60217–60222, 60224–60226, 60228–60242, 60244–60247, 60250–60309, 60311–60349, 60352–60359, 60361, 60363, 60365–60369, 60372–60531, 60533–60542, 60544–60564, 60566–60699, 60701–60702, 60704–60709, 60711–60739, 60744–60753, 60755, 60757, 60759–60853, 60855, 60857, 60859–60864, 60866–60878, 60880–60881, 60883–60886, 60889–60890, 60892–60895, 60898–60916, 60919–60932, 60934–60935, 60937–60940, 60943–60950, 60952–60955, 60957, 60960–60961, 60965–60966, 60968–60970, 60972–60977, 60979–60997, 61000–61013, 61015–61046, 61048–61063, 61065–61066,

61068–61070, 61072–61077, 61079, 61083–61100, 61102–61105, 61108, 61110–61113, 61115–61122, 61124, 61126, 61129, 61131, 61133–61138, 61140–61142, 61144–61162, 61165–61178, 61180–61190, 61192–61229, 61231, 61233–61238, 61240–61242, 61244–61247, 61251–61279, 61282, 61285–61291, 61293–61294, 61296–61298, 61300–61310, 61312–61331, 61333–61348, 61353–61355, 61357–61358, 61360, 61362, 61364–61365, 61367–61368, 61370, 61372–61439, 61441–61442, 61444–61446, 61448–61560, 61562–61563, 61565, 61567–61593, 61595–61602,

61604–61611, 61613–61656, 61658–61821, 61823–61929, 61931–61944, 61946–61964, 61966–62073, 62075, 62077, 62079–62247, 62249–62310, 62313, 62315, 62318–62336, 62339, 62341–62342, 62344–62349, 62351–62352, 62354–62372, 62375, 62377–62378, 62380–62385, 62387–62388, 62390–62403, 62405, 62407–62412, 62414–62452, 62454–62457, 62461–62492, 62495, 62497–62498, 62500–62505, 62507–62508, 62510–62541, 62543–62558, 62560–62561, 62563–62565, 62567–62572, 62574–62575, 62577–62579, 62581–62601, 62604–62611, 62613–62647, 62649–62656, 62658–62663,

62665–62703, 62705–62718, 62720–62770, 62772–62822, 62825, 62827–62828, 62830–62835, 62837–62838, 62840–62850, 62852–62889, 62891, 62893–62898, 62900–62902, 62905–62908, 62911–62937, 62939–62973, 62975–62986, 62988–62993, 62995–63048, 63050–63083, 63085–63103, 63105–63189, 63191–63192, 63194–63196, 63198–63203, 63205–63310, 63312–63313, 63315, 63317–63369, 63371–63595, 63599–63607, 63609–63619, 63621–63630, 63632–63640, 63642–63697, 63699–63708, 63710–63718, 63720–64061, 64063–64072, 64074–64082, 64084–64618, 64621–64634, 64636–64655, 64657–64700, 64702–64709,

64711–64718, 64720–64763, 64765–64856, 64858–64859, 64861–64863, 64865–64928, 64930–65015, 65017–65036, 65038–65071, 65073–65300, 65302–65426, 65428–65437, 65439–65447, 65449–66011, 66014–66024, 66026–66039, 66041–66065, 66067–66074, 66076–66083, 66085–66128, 66130–66293, 66295–66410, 66412, 66414, 66416–66522, 66524–66537, 66539–66558, 66560–66719, 66721–66990, 66992, 66994–67001, 67003–67037, 67039–67066, 67068–67075, 67077–67084, 67086–67129, 67131–67215, 67217–67251, 67253–67269, 67271–67294, 67296–67543, 67545–67548, 67550, 67552–67682, 67684–68381,

68383–68397, 68399–68435, 68437–68504, 68506–68789, 68792–68799, 68801–68835, 68837–68891, 68893–69114, 69117–69133, 69135–69154, 69156–69210, 69212–69350, 69352, 69354–69361, 69363–69376, 69378–69467, 69469–69546, 69548–69557, 69559–69593, 69595–69786, 69788–69789, 69792–69793, 69796–69798, 69800, 69802, 69804, 69807–69809, 69812–69813, 69817–69824, 69826–69828, 69830, 69834–69835, 69838, 69841–69842, 69850, 69852–69854, 69856–69857, 69859, 69862–69897, 69900–69912, 69914–69916, 69918–69920, 69922–69926, 69928–69959, 69962–69968,

69970–69971, 69973–69978, 69980–69981, 69983–70010, 70013–70014, 70016, 70018–70025, 70028–70084, 70086–70089, 70092–70105, 70107–70108, 70110–70111, 70113–70123, 70125, 70128–70130, 70132–70133, 70135, 70137–70183, 70186–70198, 70200–70202, 70204–70206, 70208–70212, 70214–70245, 70248–70254, 70256–70257, 70259–70264, 70266–70267, 70269–70296, 70299–70300, 70302, 70304–70311, 70314–70370, 70372–70375, 70378–70391, 70393–70394, 70396–70397, 70399–70409, 70411, 70414–70416, 70418–70419, 70421, 70423–70499, 70501–70502, 70505–70520, 70523–70530,

70532–70580, 70582–70584, 70587–70594, 70596, 70598–70636, 70638–70640, 70642–70766, 70768–70769, 70771, 70773–70778, 70780–70782, 70784–70798, 70800–70803, 70806–70869, 70872–70879, 70881–70917, 70919, 70921–70925, 70928–71065, 71067–71098, 71100–71184, 71187–71199, 71201–71203, 71205–71207, 71209–71213, 71215–71246, 71249–71255, 71257–71258, 71260–71265, 71267–71268, 71270–71297, 71300–71301, 71303, 71305–71312, 71315–71371, 71373–71376, 71379–71392, 71394–71395, 71397–71398, 71400–71410, 71412, 71415–71417, 71419–71420, 71422, 71424–71575,

71577–71583, 71585–71586, 71588–71590, 71592–71597, 71599–71635, 71639–71678, 71680, 71682, 71684–71685, 71687, 71689–71694, 71696–71783, 71785, 71787, 71789–71794, 71796–71803, 71807–71887, 71889–71905, 71907, 71909–71914, 71916–71918, 71920–71924, 71926–71927, 71929–72061, 72063–72119, 72121–72305, 72307–72310, 72312, 72314–72352, 72354–72485, 72487–72498, 72500, 72502–72520, 72522–72535, 72537–72538, 72541–72551, 72554–72564, 72566–72579, 72582–72592, 72594–72628, 72630–72633, 72635–72642, 72644–72663, 72666–72676, 72678–72712,

72714–72749, 72751–72768, 72770–72864, 72866–72867, 72869, 72871, 72874–72879, 72882–72895, 72897–72898, 72900–72905, 72907–72908, 72910–72915, 72918–72931, 72933–72934, 72936–72941, 72943–72944, 72946–72956, 72958–72959, 72961, 72963–72968, 72970–72972, 72974–73013, 73017–73035, 73038–73051, 73053–73054, 73056–73061, 73063–73064, 73066–73070, 73072–73080, 73083–73090, 73092, 73094–73135, 73138–73172, 73174, 73176, 73178–73219, 73221–73271, 73273–73274, 73276, 73278–73365, 73368–73381, 73383–73384, 73386–73391, 73393–73394, 73396–73422,

73424–73445, 73447, 73449–73454, 73456–73459, 73461–73464, 73467–73493, 73495–73506, 73508–73529, 73531–73549, 73551–73604, 73606–73639, 73641–73659, 73661–73698, 73701–73711, 73713–73716, 73718–73747, 73749–73759, 73761–73803, 73805–73816, 73818–73869, 73871–73929, 73931–74187, 74190–74202, 74204–74206, 74208–74210, 74212–74216, 74218–74249, 74252–74258, 74260–74261, 74263–74268, 74270–74271, 74273–74300, 74303–74304, 74306, 74308–74315, 74318–74374, 74376–74379, 74382–74395, 74397–74398, 74400–74401, 74403–74413, 74415, 74418–74420, 74422–74423, 74425,

74427–74465, 74468–74469, 74471–74477, 74479–74480, 74482–74484, 74486–74600, 74602–74607, 74609–74610, 74612–74614, 74616–74637, 74639, 74642–74743, 74745–74772, 74774–74775, 74777–74779, 74781–74786, 74788–74804, 74806–74808, 74810–74869, 74871–74909, 74912–74919, 74921, 74923–74926, 74928–74929, 74932–75099, 75101–75124, 75126–75252, 75254–75255, 75257, 75259–75262, 75264, 75266–75279, 75281–75290, 75292, 75294–75307, 75309–75315, 75317–75328, 75330–75355, 75357–75494, 75496–75497, 75499–75501, 75503–75523, 75525–75588, 75590–75624, 75626–75636,

75638–75645, 75647–75659, 75661, 75663–75676, 75678–75697, 75699–75753, 75755–75806, 75808–75868, 75870, 75872–75873, 75877–75889, 75892–75899, 75901, 75903–75910, 75913–75925, 75928–75935, 75937, 75939–75946, 75949–75980, 75982, 75984–75985, 75987–75989, 75991–75996, 75998–76014, 76016–76020, 76022–76045, 76048–76055, 76057, 76059–76066, 76069–76083, 76086–76093, 76095–76116, 76118–76136, 76138–76139, 76142–76154, 76156, 76158–76171, 76173–76192, 76194–76200, 76202–76224, 76226–76248, 76250–76279, 76281–76309, 76311–76375, 76378–76385,

76387, 76389–76396, 76399–76403, 76405–76434, 76437–76444, 76446, 76448–76463, 76465–76469, 76472–76523, 76525–76528, 76530, 76532–76554, 76556–76639, 76641–76642, 76644, 76646–76707, 76709–76728, 76730–76740, 76742–76764, 76766–76819, 76821–76854, 76856–76874, 76876–76914, 76916–77303, 77305–77317, 77319–77324, 77326–77357, 77359–77427, 77429, 77432–77435, 77438–77445, 77447–77484, 77487–77494, 77496–77503, 77505–77509, 77511–77525, 77527–77634, 77636, 77638, 77640–77647, 77649–77688, 77691–77698, 77700–77713, 77715–77770, 77772–77804,

77806–77871, 77875–77876, 77879–77897, 77901–77903, 77905–77907, 77909–77913, 77915–77933, 77937–77939, 77941–77943, 77945–77949, 77951–77984, 77986–77987, 77989–77991, 77993–78013, 78015, 78019–78053, 78057–78059, 78061–78063, 78065–78069, 78071–78102, 78104–78119, 78121–78122, 78124–78126, 78128–78133, 78136, 78139–78188, 78190–78203, 78205–78217, 78219–78221, 78223–78276, 78278–78311, 78313–78331, 78333–78383, 78387–78389, 78391–78393, 78395–78399, 78401–78411, 78413–78450, 78452, 78454–78459, 78461–78463, 78465–78467, 78469, 78471–78513, 78516–78523,

78525–78538, 78540–78547, 78549–78551, 78553–78629, 78631–78641, 78643–78664, 78666–78750, 78752–78753, 78755–78757, 78759–78761, 78763–78871, 78873–78874, 78876, 78878–78965, 78967–79164, 79166–79443, 79445, 79447–79460, 79462–79481, 79483–79537, 79539–79800, 79803–79810, 79812–79825, 79827–79916, 79918–79990, 79993–80003, 80005–80039, 80041–80095, 80097–80203, 80205–80221, 80223–80252, 80254–80447, 80452–80453, 80455, 80459, 80462, 80468, 80470–80472, 80474–80475, 80477, 80480–80503, 80505, 80508–80521, 80523–80526, 80529–80536,

80538–80539, 80541–80542, 80544–80546, 80548–80549, 80551, 80553–80587, 80589, 80592–80605, 80607–80610, 80613–80620, 80622–80623, 80625–80626, 80628–80630, 80632–80633, 80635, 80637–80688, 80690–80720, 80722–80797, 80799, 80802–80815, 80817–80820, 80823–80830, 80832–80833, 80835–80836, 80838–80840, 80842–80843, 80845, 80847–80900, 80902–80950, 80952–80995, 80997–81009, 81011–81259, 81261, 81264–81277, 81279–81282, 81285–81292, 81294–81295, 81297–81298, 81300–81302, 81304–81305, 81307, 81309–81397, 81399–81415, 81417–81460, 81462–81506,

81508–81727, 81729–81759, 81761–82204, 82206–82211, 82214–82218, 82220, 82222–82223, 82225–82242, 82244–82249, 82252–82265, 82267–82268, 82270–82275, 82277–82278, 82280–82321, 82323–82327, 82330–82333, 82335–82336, 82338, 82340–82347, 82349–82361, 82364–82371, 82373, 82375–82382, 82385–82403, 82406–82408, 82410–82423, 82425–82428, 82431–82438, 82440–82458, 82462–82464, 82466–82468, 82470–82474, 82476–82486, 82488–82497, 82499–82507, 82509–82589, 82592–82604, 82606–82608, 82610–82612, 82614–82618, 82620–82651, 82654–82660, 82662–82663, 82665–82670, 82672–82673,

82675–82702, 82705–82706, 82708, 82710–82717, 82720–82776, 82778–82779, 82781–82782, 82784–82800, 82802, 82805–82812, 82814–82817, 82820–82822, 82824–82825, 82827, 82829–83149, 83152–83178, 83180–83220, 83222–83223, 83225–83230, 83232–83342, 83344–83385, 83387–83666, 83669–83688, 83690–83721, 83723, 83725–83732, 83734–83818, 83820–83842, 83844–83983, 83985–83987, 83989–83991, 83993–84081, 84084–84097, 84099–84197, 84199–84201, 84203–84667, 84669–84707, 84709–84853, 84855–84875, 84877–84988, 84990–84997, 84999–85529, 85532–85558, 85560–85600, 85602–85603,

85605–85610, 85612–85722, 85724–85765, 85767–86046, 86049–86068, 86070–86101, 86103, 86105–86112, 86114–86198, 86200–86222, 86224–86363, 86365–86367, 86369–86371, 86373–86461, 86464–86477, 86479–86577, 86579–86581, 86583–87047, 87049–87087, 87089–87233, 87235–87255, 87257–87368, 87370–87377, 87379–88164, 88167–88168, 88170–88183, 88185–88186, 88188–88190, 88192–88347, 88349–88350, 88352–88354, 88356–88400, 88402–88851, 88853, 88855–88856, 88858–88860, 88862–88867, 88869–88906, 88908–89075, 89077–89331, 89333–90307, 90309–90310, 90313–90321, 90324–90331, 90333–90402,

90404–90406, 90409–90416, 90418, 90420–90441, 90443–90526, 90529–90536, 90538–90558, 90560–90561, 90564–90736, 90738–91219, 91221–91222, 91224–91226, 91228–91270, 91272, 91275–91554, 91556–91697, 91699–92907, 92909–93067, 93070–93077, 93079–93102, 93104–93277, 93279–93487, 93489–94097, 94100–94126, 94128–94168, 94170–94171, 94173–94178, 94180–94290, 94292–94333, 94335–94614, 94617–94636, 94638–94669, 94671, 94673–94680, 94682–94766, 94768–94790, 94792–94931, 94933–94935, 94937–94939, 94941–95029, 95032–95045, 95047–95145, 95147–95149, 95151–95615, 95617–95655,

95657–95801, 95803–95823, 95825–95936, 95938–95945, 95947–97293, 97295, 97297, 97299–97313, 97315, 97317–97322, 97324–97413, 97415–97422, 97424, 97426–97431, 97433–97435, 97437–97477, 97479–97587, 97589, 97591–97596, 97598–97637, 97639–97642, 97645–97902, 97904–98210, 98212–98213, 98216–98218, 98221–98228, 98230–98318, 98321–98328, 98330–98338, 98340–98986, 98988–99109, 99112–99119, 99121–99123, 99125–99129, 99132–99324, 99326–99841, 99843–100091, 100093–100110, 100113–100120, 100122, 100124–100130, 100132–100325, 100327–101163, 101165, 101167–101172,

101174–101218, 101220–101478, 101480–101808, 101810–102075, 102077–103616, 103618–103619, 103621–103623, 103625–103831, 103833–105174, 105176–105282, 105284–105297, 105299–105318, 105320–105750, 105752, 105754–105761, 105763–105797, 105799–106029, 106031–106310, 106312–106442, 106444–107157, 107159–107874, 107877–107893, 107895–107914, 107916–107970, 107972–108306, 108308–108546, 108548–108553, 108556–108570, 108572–108573, 108575, 108577–108584, 108586–108591, 108594–108608, 108610, 108612–108619, 108622–108657, 108660–108686, 108688–108774, 108776, 108778–108785, 108787–108850, 108852–108895, 108897–108943, 108946–108972, 108974–109060,

109062, 109064–109071, 109073–109136, 109138–109181, 109183–109259, 109261–109262, 109265–109280, 109283–109290, 109292–109340, 109342–109344, 109347–109354, 109356, 109358–109400, 109402–109629, 109632–109639, 109641–109679, 109681–109685, 109688–109825, 109827–109944, 109947–109973, 109975–110061, 110063, 110065–110072, 110074–110137, 110139–110182, 110184–110335, 110337–110343, 110345–110346, 110348–110350, 110352–110357, 110359–110396, 110398–110687, 110689–110821, 110823–111065, 111067–111070, 111072, 111074–111402, 111404–111624, 111626–111631, 111634–111639, 111642–111668, 111670–111675, 111678–111704, 111706–111716, 111718–111719,

111721, 111723–111728, 111730–111732, 111734–111774, 111776–111795, 111798–111824, 111826–111830, 111832–111840, 111843–111850, 111852, 111854–111896, 111898–111932, 111934, 111936, 111938–112031, 112033–112034, 112036, 112038–112125, 112128–112154, 112156–112182, 112184–112266, 112268–112364, 112366–112476, 112478–112576, 112578–112947, 112950–112976, 112978–113064, 113066, 113068–113075, 113077–113140, 113142–113185, 113187–113360, 113362–113669, 113672–113679, 113681–113686, 113688–113689, 113692–113884, 113886–114075, 114077–114348, 114350–114384, 114386–114405, 114407–114630, 114632–114633, 114635, 114637–114659,

114661, 114663–114670, 114672–114695, 114697, 114699–114706, 114708–114780, 114782–114815, 114817, 114819–114826, 114828–114843, 114846–114853, 114855–114896, 114898–114899, 114902–114984, 114986–115039, 115041–115145, 115147, 115149–115156, 115158–115194, 115197–115204, 115206–115223, 115225–115229, 115232–115314, 115316–115404, 115406–115467, 115469–115488, 115490–115524, 115526–115579, 115581–115614, 115616–115634, 115636–116077, 116079–116407, 116409–116530, 116532–117036, 117038–117636, 117638–117924, 117926–119209, 119212–119226, 119228, 119230–119237, 119240–119266, 119268–119311, 119313–119350, 119352–119395, 119397–119448,

119450–119560, 119562–119605, 119607–119660, 119662–120022, 120024–120067, 120069–120157, 120159–120220, 120222–121229, 121232–121258, 121260–121300, 121302–121303, 121305–121310, 121312–121422, 121424–121465, 121467–121746, 121749–121768, 121770–121801, 121803, 121805–121812, 121814–121898, 121900–121922, 121924–122063, 122065–122067, 122069–122071, 122073–122161, 122164–122177, 122179–122277, 122279–122281, 122283–122747, 122749–122787, 122789–122933, 122935–122955, 122957–123068, 123070–123077, 123079–123562, 123564, 123566, 123568–123575, 123577, 123579–123584, 123586–123705, 123707, 123709–123714, 123716–123739, 123741–124567,

124569–124740, 124742, 124744–124749, 124751–124773, 124777–125069, 125071–126075, 126077–126105, 126107, 126109–126114, 126116–126118, 126120–126139, 126141–126262, 126264–126434, 126436–126849, 126852–126853, 126855, 126857–126858, 126860–126862, 126864–126955, 126957–126958, 126960–126962, 126964–126971, 126975–127202, 127204–127240, 127242–127243, 127245–127247, 127249–127254, 127256–127257, 127259–127452, 127454–128450, 128452–128453, 128455–128457, 128459–128467, 128469–128662, 128664–128975, 128977–129202, 129204–130510, 130513–130526, 130528–130547, 130549–130755, 130757–130963, 130965–131192, 131194–132302, 132304, 132306,

132308–132450, 132452–133107, 133109–133143, 133145–133161, 133163–133442, 133444–134273, 134275–135242, 135244, 135246–135253, 135255–135268, 135270–135359, 135361–135485, 135487–135681, 135684–135686, 135688–135690, 135692–135696, 135699–135716, 135718–135730, 135733–135738, 135740–135742, 135744–135746, 135748–135752, 135754–135804, 135806–135808, 135810–135812, 135814–135851, 135854–135873, 135875–136003, 136005–136022, 136024–136090, 136092–136094, 136096–136098, 136100–136137, 136140–136159, 136161–136289, 136291–136308, 136310–136528, 136530–136658, 136660–136661, 136663, 136665–136670, 136672–136674, 136676–136695, 136697–136990, 136992–137091,

137093–137095, 137097–137099, 137101–137138, 137141–137160, 137162–137290, 137292–137309, 137311–137475, 137477–137478, 137480–137482, 137484–137527, 137531–137675, 137677–137953, 137955–138244, 138246–138390, 138392–138641, 138643–139163, 139165–139531, 139533–140094, 140096–140098, 140100–140102, 140104–140141, 140144–140163, 140165–140293, 140295–140312, 140314–140357, 140360–140361, 140363–140369, 140371–140372, 140374–140376, 140378–140499, 140501–140502, 140504–140506, 140508–140529, 140531, 140534–140635, 140637–140664, 140666–140667, 140669–140671, 140673–140678, 140680–140696, 140698–140991, 140993–141247, 141249–141386, 141388–141389, 141391–141393,

141395–141760, 141762–141766, 141769–141781, 141784–141803, 141805–141817, 141820–141839, 141841–141872, 141874, 141876–141877, 141879–141881, 141883–141888, 141890–141906, 141908–141937, 141940–141959, 141961–142008, 142010–142092, 142094–142201, 142203–142267, 142270–142289, 142291–142295, 142297–142326, 142329–142336, 142338, 142340–142361, 142363–142415, 142417–142420, 142422, 142424–142531, 142533–142534, 142536, 142538–142632, 142634–142746, 142748–143195, 143197–143216, 143218–143249, 143251–143395, 143397–143764, 143767–143769, 143771–143791, 143793–143795, 143797–143799, 143801–143827, 143829–143831, 143833–143835, 143837–143876,

143878–143879, 143881–143883, 143885–143907, 143911–143947, 143949–143951, 143953–143955, 143957–144011, 144013–144014, 144016–144018, 144020–144026, 144028, 144031–144080, 144082–144095, 144097–144113, 144115–144168, 144170–144203, 144205–144223, 144225–144277, 144279–144281, 144283–144285, 144287–144359, 144361–144443, 144445–144533, 144535–144653, 144655–144763, 144765–145056, 145058–146348, 146351–146356, 146358–146360, 146362–146364, 146366–146370, 146372–146419, 146421–146438, 146440–146503, 146505–146522, 146524–146612, 146614–146713, 146715–146732, 146734–146842, 146844–147175, 147177–147194, 147196–147289, 147291–147651, 147653–149319, 149321–149471,

149473–149492, 149494–149527, 149529–150467, 150470–150480, 150482–150495, 150497–150870, 150872–151014, 151016–151175, 151177–151725, 151727–151999, 152001–152004, 152006, 152008–152891, 152893–153245, 153248–153255, 153257–153291, 153293–153347, 153349–154013, 154015–154256, 154258, 154260–154261, 154263–154265, 154267–154270, 154273–154280, 154282–154300, 154303, 154305–154306, 154308–154313, 154315–154316, 154318–154424, 154426–154427, 154429–154434, 154436–154466, 154469–154482, 154484–154582, 154584–154589, 154591–154710, 154712–154713, 154715–154720, 154722–154752, 154755–154768, 154770–154868, 154870–154875, 154877–155225, 155227,

155229–155234, 155236–155254, 155256–155259, 155262–155373, 155375–155554, 155556–155711, 155713–155714, 155716–155721, 155723–155753, 155756–155769, 155771–155869, 155871–155876, 155878–156134, 156136, 156138, 156140–156141, 156143, 156145–156150, 156152–156241, 156243, 156245–156250, 156252–156259, 156263–156343, 156345–156361, 156363, 156365–156370, 156372–156374, 156376–156380, 156382–156575, 156577–156941, 156943–156956, 156958–156976, 156978–157089, 157091–157323, 157325, 157327–157328, 157330–157351, 157353–157354, 157356–157361, 157363–157387, 157389–157390, 157392–157397, 157399–157415, 157417, 157419–157424,

157426–157469, 157473–157507, 157509–157510, 157512–157517, 157519–157591, 157593–157675, 157677–157730, 157732–157837, 157839–157840, 157842–157847, 157849–157901, 157903, 157905–157910, 157912–157915, 157917–157920, 157923–157949, 157951–157985, 157987–158005, 158007–158060, 158062–158095, 158097–158115, 158117–158215, 158217–158325, 158327–158714, 158716–158717, 158719–158724, 158726–158756, 158759–158772, 158774–158872, 158874–158879, 158881–159264, 159266–159325, 159327–159365, 159368–159375, 159377, 159379–159385, 159387–159580, 159582–159979, 159981–160092, 160094–160262, 160264–161098, 161100–161330, 161332–161981, 161983–162090, 162092,

162094, 162096–162327, 162329–162332, 162335–162353, 162356–162369, 162371–162389, 162392–162405, 162407–162469, 162471–162509, 162512–162525, 162527–162558, 162560–162575, 162577–162578, 162580–162582, 162584–162589, 162591–162592, 162594–162673, 162675–162787, 162789–162839, 162842–162855, 162857–162867, 162869–162906, 162908, 162910–162915, 162917–162919, 162921–162925, 162927–163003, 163005–163120, 163122–163206, 163208–163209, 163211–163213, 163215–163327, 163329–163330, 163332, 163334–163620, 163622–164918, 164921, 164923–164924, 164926–164931, 164933–164934, 164936–164998, 165000–165005, 165007–165082, 165084–165089, 165091–165144,

165146–165292, 165294–165299, 165301–165406, 165408–165465, 165467–165754, 165756–165761, 165763–165871, 165873–166626, 166628–166637, 166639–166647, 166649–169581, 169583–169704, 169706–172638, 172640–172707, 172709–174602, 174604–174709, 174711–177841, 177843–178292, 178294–178591, 178593–179027, 179030–179042, 179044–179046, 179048–179050, 179052–179056, 179058–179089, 179092–179098, 179100–179101, 179103–179108, 179110–179111, 179113–179140, 179143–179144, 179146, 179148–179155, 179158–179214, 179216–179219, 179222–179235, 179237–179238, 179240–179241, 179243–179253, 179255, 179258–179260, 179262–179263, 179265, 179267–179440, 179442–179480,

179482–179626, 179628–179648, 179650–179761, 179763–179770, 179772–180155, 180157–180195, 180197–180341, 180343–180363, 180365–180476, 180478–180485, 180487–180923, 180926–180933, 180935–180979, 180981–181119, 181121–181482, 181484–181659, 181661–182157, 182159–182197, 182199–182343, 182345–182365, 182367–182478, 182480–182487, 182489–183116, 183118–183290, 183292, 183294–183299, 183301–183309, 183311–183504, 183506–183714, 183716–184830, 184833–184843, 184845–184879, 184881–184935, 184937–185061, 185063–185289, 185292–185305, 185307–185308, 185310–185315, 185317–185318, 185320–185346, 185348–185389, 185391–185430, 185432–185473, 185475–185528, 185530–185640,

185642–185683, 185685–185740, 185742–186102, 186104–186145, 186147–186255, 186257–186567, 186569–187162, 187164–187202, 187204–187348, 187350–187370, 187372–187483, 187485–187492, 187494–187829, 187831–187832, 187834–187836, 187838–187861, 187863–188156, 188158–188486, 188488–188721, 188723–189288, 189290, 189292–189305, 189307–189326, 189328–189382, 189384–190048, 190050–190301, 190304–190311, 190313, 190315–190322, 190325–190372, 190374–190396, 190398–190456, 190458–190480, 190482–190565, 190567–190666, 190668–190690, 190692–190745, 190747–190840, 190842–191128, 191130–191152, 191154–191242, 191244–192648, 192651–192658, 192660–192673, 192675–192764,

192766–193100, 193102–193310, 193314–193316, 193318–193320, 193322–193326, 193328–193390, 193392–193394, 193396–193474, 193476–193478, 193480–193568, 193570–193684, 193686–193688, 193690–193798, 193800–194146, 194148–194150, 194152–194263, 194265–194354, 194356–195559, 195561–196070, 196072–196291, 196293–196747, 196749, 196752–196765, 196767–196770, 196773–196780, 196782–196783, 196785–196786, 196788–196790, 196792–196793, 196795, 196797–198749, 198752–198778, 198780–198820, 198822–198823, 198825–198830, 198832–198942, 198944–198985, 198987–199266, 199269–199288, 199290–199321, 199323, 199325–199332, 199334–199418, 199420–199442, 199444–199583,

199585–199587, 199589–199591, 199593–199681, 199684–199697, 199699–199797, 199799–199801, 199803–200267, 200269–200307, 200309–200453, 200455–200475, 200477–200588, 200590–200597, 200599–202087, 202089–202295, 202297–203638, 203640–203782, 203784–204493, 204495–204774, 204776–208275, 208277–208483, 208485–209826, 209828–209970, 209972–210681, 210683–210962, 210964–214995, 214997–214998, 215000–215002, 215004–215048, 215050–215473, 215475–216683, 216685–219846, 219849–219856, 219858–219881, 219883–220056, 220058–220266, 220268–221688, 221690–224809, 224811–226839, 226841–227047, 227049–228390, 228392–228534, 228536–229245, 229247–229526, 229528–234935, 234937,

234939–234944, 234946–234990, 234992–235250, 235252–235580, 235582–236885, 236888–236895, 236897–236905, 236907–237100, 237102–238850, 238852–240852, 240854–242664, 242666–252122, 252124–255812, 255814–256547, 256550–256576, 256578–256664, 256666, 256668–256675, 256677–256740, 256742–256785, 256787–256960, 256962–257290, 257292–257675, 257677–258005, 258007–258443, 258446–258453, 258455–258499, 258501–258639, 258641–259179, 259181–259677, 259679–260007, 260009–260636, 260638–262809, 262812–262838, 262840–262866, 262868–262950, 262952–263048, 263050–263160, 263162–263260, 263262–263622, 263624–264682, 264684–265012, 265014–266241, 266243–267831, 267833,

267835–267842, 267844–267916, 267918–268000, 268002–268210, 268212–268265, 268267–268672, 268674–268762, 268764–274270, 274272–274315, 274317–277227, 277229–277435, 277437–278778, 278780–278922, 278924–279633, 279635–279914, 279916–283133, 283135, 283137–283142, 283144–283167, 283169–283462, 283464–286003, 286005–289006, 289008–290483, 290485–290486, 290488–290490, 290492–290500, 290502–290695, 290697–291235, 291237–293314, 293316–297489, 297491–306499, 306501–306950, 306952–306954, 306956–306958, 306960–306997, 307000–307019, 307021–307149, 307151–307168, 307170–307388, 307390–307534, 307536–308103, 308105–308249, 308251–309390, 309392–310105, 310107–310251,

310253–311024, 311026–315110, 315112–315256, 315258–315737, 315739–315740, 315742–315744, 315746–315769, 315771–316064, 316066–316394, 316396–318209, 318212–318231, 318233–318280, 318282–318364, 318366–318473, 318475–318574, 318576–319036, 319038–319150, 319152–321220, 321222–321224, 321226–321228, 321230–321302, 321304–321386, 321388–321476, 321478–321596, 321598–321706, 321708–322058, 322060–324679, 324681–324698, 324700–332370, 332372–337573, 337575–338830, 338832–338833, 338835–338840, 338842–338872, 338875–338888, 338890–338988, 338990–338995, 338997–339380, 339382–339493, 339495–340095, 340097–340208, 340210–341214, 341216–342097, 342099–342210, 342212–343022,

343024, 343026–343031, 343033–343041, 343043–343236, 343238–343446, 343448–345037, 345039–345040, 345042–345047, 345049–345121, 345123–345205, 345207–345260, 345262–345415, 345417–345877, 345879–345987, 345989–347102, 347104–347215, 347217–348453, 348455–353042, 353045–353058, 353060–353122, 353124–353206, 353208–353416, 353418–353530, 353532–353878, 353880–353995, 353997–356518, 356520–356525, 356527–377782, 377784–377822, 377824–377968, 377970–377990, 377992–378103, 378105–378112, 378114–381365, 381367–384883, 384885–386911, 386913–387370, 387372–387413, 387415–390623, 390625–392614, 392616–393826, 393828–393850, 393852–396557, 396559–397273, 397275–397277,

397279–403197, 403199–403405, 403407–404748, 404750–404892, 404894–405603, 405605–405884, 405886–436994, 436996–445120, 445122–471230, 471232–474423, 474425–503752, 503754–504082, 504084–507335, 507337–513340, 513342–519820, 519822–542766, 542768–555082, 555084–579374, 579376–579520, 579522–592175, 592177–595378, 595380–598829, 598831–623300, 623302–623413, 623415–630193, 630195–632723, 632725–642583, 642585–2097151.

</details>

</details>

## Julia implementation

[query.jl](../julia%20codes/query.jl) · [catalogue.jl](../julia%20codes/catalogue.jl)

[Main Results](README.md) · [Julia Implementation](../julia%20codes/README.md) · [Interactive Solver](https://emrekisi.github.io/CommutingMatrixSpectra.jl/)
