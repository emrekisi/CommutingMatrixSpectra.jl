# Quadripotency of linear combinations of two commuting quadripotent matrices

## Problem

Let $A_1,A_2\in\mathbb C^{n\times n}$ be nonzero commuting quadripotent matrices. We determine all $(c_1,c_2)\in(\mathbb C^\times)^2$ for which $c_1A_1+c_2A_2$ is quadripotent. For this purpose, we take $`\Lambda_1=\Lambda_2=\Gamma=\{\omega,\omega^2,1,0\}`$, where $\omega=e^{2\pi i/3}$.

## Results

Of the 15 feasible systems, two have a zero column. The remaining 13 systems form four groups. Every feasible system has at most two equations.

## Finding the solutions

Rows 4 and 5 give $c_1\in\Gamma$ and $c_2\in\Gamma$. Since both coefficients are nonzero, each can take the values $1,\omega,\omega^2$.

Run the following command from the `julia codes` directory.

~~~sh
julia query.jl 2_quadripotent 4 5
~~~

The program gives the nine admissible pairs for system $15_{(4,5)}$, the representative of [Group 4](#group-4).

[One-row equations](#one-row-equations) · [Groups](#groups) · [Statistics](#statistics) · [ZMC and NS](#zmc-and-ns) · [Julia implementation](#julia-implementation)

## One-row equations

Put $`U=\{1,\omega,\omega^2\}`$. Since $u\Gamma=\Gamma$ for every $u\in U$, the rows $r,\omega r,\omega^2r$ yield the same condition on the coefficients. The zero row imposes no restriction. We take the 5 rows whose first nonzero entry is 1 as representatives.

| $j$ | $r_j$ | Equation |
|---:|:---:|:---|
| 1 | $(1,\omega)$ | $c_1+\omega c_2\in\Gamma$ |
| 2 | $(1,\omega^2)$ | $c_1+\omega^2c_2\in\Gamma$ |
| 3 | $(1,1)$ | $c_1+c_2\in\Gamma$ |
| 4 | $(1,0)$ | $c_1\in\Gamma$ |
| 5 | $(0,1)$ | $c_2\in\Gamma$ |

Let $S$ be the set of indices $j$ for which $ur_j$ belongs to the joint support for some $u\in U$. The required condition holds if and only if the equations indexed by $S$ hold simultaneously. We denote the set of admissible coefficient vectors by $F(S)$.

## Groups

In Group 1, the representative is system 1. Multiplying its first coefficient by $\omega$ gives the solutions of system 2.

The 13 feasible systems with no zero column form four groups.

See the [results index](README.md#groups-and-transformations) for the notation.

### Group 1

**Representative** $1_{(1)}$

The solution set is the union of the following families.

- $(-1-\omega+(-\omega)t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad -1-\omega+(-\omega)t_{1}\ne0$.
- $(\omega+(-\omega)t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad \omega+(-\omega)t_{1}\ne0$.
- $((-\omega)t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad (-\omega)t_{1}\ne0$.
- $(1+(-\omega)t_{1}, t_{1}),\qquad t_1\in\mathbb C^\times,\quad 1+(-\omega)t_{1}\ne0$.

| Member | $\tau$ |
|:---|:---:|
| $2_{(2)}$ | $(12,10)$ |
| $3_{(3)}$ | $(12,20)$ |

### Group 2

**Representative** $6_{(1,2)}$

The admissible coefficient vectors are

- $(-1,-1)$, $(-2/3-1/3\omega,-1/3+1/3\omega)$, $(-1/3+1/3\omega,-2/3-1/3\omega)$,
- $(-1/3-2/3\omega,1/3-1/3\omega)$, $(1/3+2/3\omega,2/3+1/3\omega)$, $(-\omega,-\omega)$,
- $(1/3-1/3\omega,-1/3-2/3\omega)$, $(2/3+1/3\omega,1/3+2/3\omega)$, $(1+\omega,1+\omega)$.

| Member | $\tau$ |
|:---|:---:|
| $7_{(1,3)}$ | $(12,20)$ |
| $10_{(2,3)}$ | $(12,10)$ |

### Group 3

**Representative** $8_{(1,4)}$

The admissible coefficient vectors are

- $(-1-\omega,-1-2\omega)$, $(-1-\omega,-\omega)$, $(-1-\omega,1-\omega)$,
- $(\omega,-2-\omega)$, $(\omega,-1+\omega)$, $(\omega,-1)$,
- $(1,1+2\omega)$, $(1,1+\omega)$, $(1,2+\omega)$.

| Member | $\tau$ |
|:---|:---:|
| $9_{(1,5)}$ | $(21,20)$ |
| $11_{(2,4)}$ | $(12,10)$ |
| $12_{(2,5)}$ | $(21,00)$ |
| $13_{(3,4)}$ | $(12,20)$ |
| $14_{(3,5)}$ | $(21,10)$ |

### Group 4

**Representative** $15_{(4,5)}$

The admissible coefficient vectors are

- $(-1-\omega,-1-\omega)$, $(-1-\omega,\omega)$, $(-1-\omega,1)$,
- $(\omega,-1-\omega)$, $(\omega,\omega)$, $(\omega,1)$,
- $(1,-1-\omega)$, $(1,\omega)$, $(1,1)$.

## Statistics

<details>
<summary>System counts and group statistics</summary>

| Quantity | Count |
| :--- | ---: |
| One-row equations | 5 |
| All systems | 31 |
| Systems solved by RREF | 15 |
| Intersections | 10 |
| Feasible systems | 15 |
| Groups | 4 |
| Groups consisting entirely of overdetermined systems | 0 (0.00%) |
| Groups containing at least one overdetermined system | 0 (0.00%) |

Both percentages refer to all groups. The last count includes the preceding one.

</details>

## ZMC and NS

<details>
<summary>Systems with a zero column and systems with no admissible solution</summary>

See the [definitions of ZMC and NS](README.md#zmc-and-ns). The two sets may intersect.

### ZMC

The systems with a zero column are $4_{(4)}$ and $5_{(5)}$. Both are feasible, but they require $A_2=0$ and $A_1=0$, respectively.

### NS

Systems 16–31 have no admissible solution.

</details>

## Julia implementation

[query.jl](../julia%20codes/query.jl) · [catalogue.jl](../julia%20codes/catalogue.jl)

[Main Results](README.md) · [Julia Implementation](../julia%20codes/README.md) · [Interactive Solver](https://emrekisi.github.io/CommutingMatrixSpectra.jl/)
