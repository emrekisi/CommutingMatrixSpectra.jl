# Tripotency of linear combinations of two commuting tripotent matrices

## Problem

Let $A_1,A_2\in\mathbb C^{n\times n}$ be nonzero commuting tripotent matrices. We determine all $(c_1,c_2)\in(\mathbb C^\times)^2$ for which $c_1A_1+c_2A_2$ is tripotent. For this purpose, we take $`\Lambda_1=\Lambda_2=\Gamma=\{1,0,-1\}`$.

## Results

Of the 12 feasible systems, two have a zero column. The remaining ten systems form five groups. Only Group 5 contains systems with more than two equations.

## Finding the solutions

For rows 1 and 2, we require $c_1+c_2\in\Gamma$ and $c_1\in\Gamma$.

Run the following command from the `julia codes` directory.

~~~sh
julia query.jl 2_tripotent 1 2
~~~

System $5_{(1,2)}$ represents [Group 2](#group-2). Its four solutions are $(-1,1)$, $(-1,2)$, $(1,-2)$ and $(1,-1)$.

[One-row equations](#one-row-equations) · [Groups](#groups) · [Statistics](#statistics) · [ZMC and NS](#zmc-and-ns) · [Julia implementation](#julia-implementation)

## One-row equations

Let $\mathcal R$ denote the set of joint eigenvalue pairs of $A_1$ and $A_2$. Since $\Gamma=-\Gamma$, opposite rows yield the same condition on the coefficients. The row $(0,0)$ imposes no restriction. Thus, the eight nonzero rows in $\Gamma^2$ yield the following four representatives.

| $j$ | $r_j$ | Equation |
|---:|:---:|:---|
| 1 | $(1,1)$ | $c_1+c_2\in\Gamma$ |
| 2 | $(1,0)$ | $c_1\in\Gamma$ |
| 3 | $(1,-1)$ | $c_1-c_2\in\Gamma$ |
| 4 | $(0,1)$ | $c_2\in\Gamma$ |

Let $S$ be the set of indices $j$ for which $r_j$ or $-r_j$ belongs to $\mathcal R$. Then $c_1A_1+c_2A_2$ is tripotent if and only if the equations indexed by $S$ hold simultaneously. We denote the set of admissible pairs by $F(S)$.

For instance, $5_{(1,2)}$ denotes system 5, consisting of equations 1 and 2.

## Groups

In Group 2, the transformation $\tau=(-2,1)$ takes the solution $(1,-2)$ of system 5 to the solution $(2,1)$ of system 10.

The 10 feasible systems with no zero column form five groups. An asterisk indicates that every system in the group is overdetermined.

### Group 1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(a-t,t)\mid a\in\Gamma,\ t\in\mathbb C\setminus\{0,a\}\}.
```

| Member | $\tau$ |
|:---|:---:|
| $3_{(3)}$ | $(-1,2)$ |

### Group 2

**Representative** $5_{(1,2)}$

```math
F(\{1,2\})=\{(-1,1),\,(-1,2),\,(1,-2),\,(1,-1)\}.
```

| Member | $\tau$ |
|:---|:---:|
| $7_{(1,4)}$ | $(2,1)$ |
| $8_{(2,3)}$ | $(-1,2)$ |
| $10_{(3,4)}$ | $(-2,1)$ |

### Group 3

**Representative** $6_{(1,3)}$

```math
F(\{1,3\})=
\left\{
\left(-\frac12,-\frac12\right),
\left(-\frac12,\frac12\right),
\left(\frac12,-\frac12\right),
\left(\frac12,\frac12\right)
\right\}.
```

### Group 4

**Representative** $9_{(2,4)}$

```math
F(\{2,4\})=\{(-1,-1),\,(-1,1),\,(1,-1),\,(1,1)\}.
```

### Group 5\*

**Representative** $12_{(1,2,4)}$

```math
F(\{1,2,4\})=\{(-1,1),\,(1,-1)\}.
```

| Member | $\tau$ |
|:---|:---:|
| $14_{(2,3,4)}$ | $(-1,2)$ |

## Statistics

<details>
<summary>System counts and group statistics</summary>

| Quantity | Count |
|:---|---:|
| One-row equations | 4 |
| All systems | 15 |
| Systems solved by RREF | 10 |
| Intersections | 4 |
| Feasible systems | 12 |
| Groups | 5 |
| Groups consisting entirely of overdetermined systems | 1 (20.00%) |
| Groups containing at least one overdetermined system | 1 (20.00%) |

Both percentages refer to the five groups. Only Group 5 contains overdetermined systems, and both of its members have three equations.

</details>

## ZMC and NS

<details>
<summary>Systems with a zero column and systems with no admissible solution</summary>

See the [definitions of ZMC and NS](README.md#zmc-and-ns). The two sets may intersect.

### ZMC

The systems with a zero column are $2_{(2)}$ and $4_{(4)}$. Both are feasible, but they require $A_2=0$ and $A_1=0$, respectively.

### NS

The following systems have no admissible solution.

```math
11_{(1,2,3)},\qquad 13_{(1,3,4)},\qquad 15_{(1,2,3,4)}.
```

</details>

## Julia implementation

[query.jl](../julia%20codes/query.jl) · [catalogue.jl](../julia%20codes/catalogue.jl)

[Main Results](README.md) · [Julia Implementation](../julia%20codes/README.md) · [Interactive Solver](https://emrekisi.github.io/CommutingMatrixSpectra.jl/)
