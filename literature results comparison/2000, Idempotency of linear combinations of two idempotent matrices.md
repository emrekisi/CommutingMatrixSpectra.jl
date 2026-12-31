# Idempotency of linear combinations of two idempotent matrices

J. K. Baksalary, O. M. Baksalary. *Linear Algebra and its Applications* **321** (2000), 3–7. [Published paper](https://doi.org/10.1016/S0024-3795(00)00225-1)

[Result](#result-of-the-comparison) · [Additional solutions](#additional-solutions-and-supports) · [Comparison](#comparison) · [Groups](#groups) · [Julia](#julia-implementation)

## Problem

Let $P_1,P_2\in\mathbb C^{n\times n}$ be nonzero commuting idempotent matrices. We determine all $(c_1,c_2)\in(\mathbb C^\times)^2$ for which

```math
P=c_1P_1+c_2P_2
```

is idempotent. For this purpose, we take

```math
\Lambda_1=\Lambda_2=\Gamma=\{1,0\}.
```

Baksalary and Baksalary assumed that $P_1\ne P_2$. We first obtain the complete catalogue and then impose this restriction. Since the authors considered matrices over an arbitrary field, we also examine the case of characteristic two.

## Result of the comparison

Over the complex numbers, we obtain the pairs given in part (a) of the theorem. A further joint support occurs in characteristic two.

## Additional solutions and supports

**System 7 †.** The pair $(1,1)$ already occurs in part (a)(i) for disjoint idempotents. In characteristic two the same pair also satisfies rows $(1,1)$, $(1,0)$ and $(0,1)$ simultaneously, since $1+1=0$. Part (a) does not include this joint support.

**System** $7_{(1,2,3)}$ †

Let $\mathbb F$ be a field of characteristic two. Since $1=-1$, we have

```math
\begin{aligned}
F_{\mathbb F}(\{1,2,3\})
&=F_{\mathbb F}(\{1,2\})\cap F_{\mathbb F}(\{1,3\})\\
&=\{(1,1)\}.
\end{aligned}
```

Thus, system 7 is also feasible. This support does not occur among the alternatives in part (a) of the published theorem.

### Example of the additional support

Let $\mathbb F$ be a field of characteristic two and take

```math
P_1=\mathrm{diag}(1,1,0),\qquad P_2=\mathrm{diag}(1,0,1).
```

Clearly, $P_1$ and $P_2$ are distinct nonzero commuting idempotent matrices. Moreover,

```math
P_1P_2=P_2P_1=\mathrm{diag}(1,0,0)\notin\{0,P_1,P_2\}.
```

However,

```math
P_1+P_2=\mathrm{diag}(0,1,1)
```

is idempotent. Hence none of the alternatives in the published theorem covers this example.

## Comparison

| Published result | Page | Group | System | Condition | Solution |
|:---|:---:|:---:|:---:|:---|:---:|
| Theorem (a)(i) | 4 | 3 | $6_{(2,3)}$ | $P_1P_2=P_2P_1=0$ | $(1,1)$ |
| Theorem (a)(ii) | 4 | 2 | $4_{(1,2)}$ | $P_1P_2=P_2P_1=P_2$ | $(1,-1)$ |
| Theorem (a)(iii) | 4 | 2 | $5_{(1,3)}$ | $P_1P_2=P_2P_1=P_1$ | $(-1,1)$ |
| Theorem (a) † | 4 | Additional support | $7_{(1,2,3)}$ | $`\mathrm{char}(\mathbb F)=2,\ P_1P_2=P_2P_1\notin\{0,P_1,P_2\}`$ | $(1,1)$ |
| Theorem (b) | 4 | Outside scope | — | $P_1P_2\ne P_2P_1$ | — |
| Corollary 1 | 6 | 2, 3 | 4, 5, 6 | Both products are idempotent. The same conclusion holds for system 7 in characteristic two. | — |
| Corollary 2 (i) | 6 | 3 | $6_{(2,3)}$ | $P_1P_2=P_2P_1=0$ | $(1,1)$ |
| Corollary 2 (ii) | 6 | 2 | $4_{(1,2)}$ | $P_1P_2=P_2P_1=P_2$ | $(1,-1)$ |
| Corollary 2 (iii) | 6 | 2 | $5_{(1,3)}$ | $P_1P_2=P_2P_1=P_1$ | $(-1,1)$ |

Corollary 2 additionally requires that the matrices be complex and that $P_1-P_2$ be Hermitian.

† The additional support is obtained by our method over a field of characteristic two. The coefficient pair itself already occurs in the published theorem.

## One-row equations

<details>
<summary>Show the rows and their equations</summary>

Let $\mathcal R$ denote the set of joint eigenvalue pairs of $P_1$ and $P_2$. Since the row $(0,0)$ imposes no restriction on the coefficients, we obtain the following three equations.

| $j$ | $r_j$ | Equation |
|---:|:---:|:---|
| 1 | $(1,1)$ | $c_1+c_2\in\Gamma$ |
| 2 | $(1,0)$ | $c_1\in\Gamma$ |
| 3 | $(0,1)$ | $c_2\in\Gamma$ |

Let $S$ be the set of indices $j$ for which $r_j\in\mathcal R$. Then $c_1P_1+c_2P_2$ is idempotent if and only if the equations indexed by $S$ hold simultaneously. We denote the set of admissible coefficient pairs by $F(S)$.

For instance, $4_{(1,2)}$ denotes system 4, consisting of equations 1 and 2.

</details>

## Groups

Over $\mathbb C$ the four feasible systems with no zero column form three groups.

### Group 1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(a-t,t)\mid a\in\Gamma,\ t\in\mathbb C\setminus\{0,a\}\}.
```

This group corresponds to $P_1=P_2$ and is excluded by the assumptions of the published paper.

### Group 2

**Representative** $4_{(1,2)}$

```math
F(\{1,2\})=\{(1,-1)\}.
```

| Member | $\tau$ |
|:---|:---:|
| $5_{(1,3)}$ | $(2,1)$ |

### Group 3

**Representative** $6_{(2,3)}$

```math
F(\{2,3\})=\{(1,1)\}.
```

## Statistics, ZMC and NS

<details>
<summary>Show the counts, systems with zero columns and systems with no solution</summary>

### Statistics

| Quantity | Count |
|:---|---:|
| One-row equations | 3 |
| All systems | 7 |
| Systems solved by RREF | 6 |
| Intersections | 1 |
| Feasible systems | 6 |
| Groups | 3 |
| Groups consisting entirely of overdetermined systems | 0 (0.00%) |
| Groups containing at least one overdetermined system | 0 (0.00%) |

The statistics refer to the complete catalogue over $\mathbb C$, prior to imposing the condition $P_1\ne P_2$.

### ZMC

The systems with a zero column are $2_{(2)}$ and $3_{(3)}$. Both are feasible, but they require $P_2=0$ and $P_1=0$, respectively.

### NS

The following system has no admissible solution over $\mathbb C$.

```math
7_{(1,2,3)}.
```

</details>

## Julia implementation

[catalogue.jl](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/catalogue.jl)

[Comparison index](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/README.md)
