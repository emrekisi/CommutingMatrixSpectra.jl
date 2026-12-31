# On linear combinations of two commuting hypergeneralized projectors

O. M. Baksalary, J. Benítez. *Computers & Mathematics with Applications* **56** (2008), 2481–2489. [Published paper](https://doi.org/10.1016/j.camwa.2008.05.019)

[Result](#result-of-the-comparison) · [Additional solutions](#additional-solutions-and-supports) · [Comparison](#comparison) · [Groups](#groups) · [Julia](#julia-implementation)

## Problem

Let $H_1,H_2$ be commuting nonzero hypergeneralized projectors, neither a scalar multiple of the other. For $ab\ne0$ put $H=aH_1+bH_2$. We first determine the pairs for which $H^4=H$. Among these pairs we retain precisely those for which $(H^3)^*=H^3$. On a row $(1,r)$ the value is $a+rb$. For two distinct slopes $r,s$, write $u=a+rb$ and $v=a+sb$.

## Result of the comparison

For the pairs satisfying $H^4=H$, it remains to determine when $H^3$ is Hermitian.

## Additional solutions and supports

**Group 2 † · Theorem 3(vi).** In systems 6, 7 and 10, let $u=a+rb$ and $v=a+sb$ denote the values on the two rows. If both values are nonzero, $H^3$ is Hermitian even when $H_1^2H_2$ is nonnormal. This is the additional case. If one value vanishes, the normality condition is necessary.

In Group 2 solve $a+rb=u$ and $a+sb=v$ with $r\ne s$. The coefficient pair is $((su-rv)/(s-r),(v-u)/(s-r))$. We discard zero coefficients. If $uv\ne0$, the two selected eigenspaces together give the common range of the orthogonal projections $H_1^3$ and $H_2^3$. Thus $H^3$ is Hermitian even when $H_1^2H_2$ is nonnormal. This case is absent from (vi). In Group 3 the symbol $v$ denotes the value on the slope row.

**Additional case †.** In system 7 the pair $(1+\omega,-1)$ gives $H^3=I_2$, although $H_1^2H_2$ is nonnormal.

### A nonnormal product

In system 7 take $H_1=I_2$ and

```math
H_2=\begin{pmatrix}1&\omega-1\\0&\omega\end{pmatrix},\qquad (a,b)=(1+\omega,-1).
```

Both inputs have cube $I_2$. The eigenvalues of $H$ are $\omega$ and 1, so $H^3=I_2$. However, $H_1^2H_2=H_2$ is nonnormal. The two slope values are nonzero, and none of the alternatives in Theorem 3 covers this pair.

## Comparison

| Published result | Page | Group | System | Condition | Solution |
| --- | --- | --- | --- | --- | --- |
| Theorem 3 (i) | 2484–2485 | G4 | $15_{(4,5)}$ | $H_1H_2=0$ | $a,b\in U$ |
| Theorem 3 (ii) | 2484–2485 | G3 | $8_{(1,4)}$, $11_{(2,4)}$, $13_{(3,4)}$ | $v=0$ | $a\in U,\ b=-a/r$ |
| Theorem 3 (iii) | 2484–2485 | G3 | $9_{(1,5)}$, $12_{(2,5)}$, $14_{(3,5)}$ | $v=0$ | $b\in U,\ a=-rb$ |
| Theorem 3 (iv) | 2484–2485 | G3 | $8_{(1,4)}$, $11_{(2,4)}$, $13_{(3,4)}$ | $v\ne0$, $b^6=-27$ | $b=(v-a)/r$ |
| Theorem 3 (v) | 2484–2485 | G3 | $9_{(1,5)}$, $12_{(2,5)}$, $14_{(3,5)}$ | $v\ne0$, $a^6=-27$ | $a=v-rb$ |
| Theorem 3 (vi) | 2484–2485 | G2 | $6_{(1,2)}$, $7_{(1,3)}$, $10_{(2,3)}$ | The normality hypothesis suffices. It is necessary when one value vanishes. | G2 with the normality test. |
| Theorem 1 | 2482 | Auxiliary | — | Unitary decomposition of an EP matrix. | — |
| Theorem 2 | 2483 | Outside scope | — | An estimate for approximately commuting matrices. | — |
| Corollary 1 | 2483 | Auxiliary | — | Block form under exact commutation. | — |
| Corollary 2 | 2483 | Auxiliary | — | Product formula for the Moore–Penrose inverse. | — |
| Corollary 3 | 2484 | G4 | $15_{(4,5)}$ | Inverse formula on disjoint summands. | — |

## One-row equations

<details>
<summary>Show the rows and their equations</summary>

Let $S$ consist of the indices of the joint eigenvalue rows that occur, after the indicated normalization. We write $F(S)$ for the set of all coefficient tuples with nonzero entries satisfying the equations indexed by $S$.

Take $`\Gamma=\{\omega,\omega^2,1,0\}`$. Put $`U=\{1,\omega,\omega^2\}`$, where $\omega=e^{2\pi i/3}$. Multiply each nonzero row by an element of $U$ so that its first nonzero entry is 1. The zero row imposes no condition.

| $j$ | $r_j$ | Equation |
| --- | --- | --- |
| 1 | $(1,\omega)$ | $a+\omega b\in\Gamma$ |
| 2 | $(1,\omega^2)$ | $a+\omega^2b\in\Gamma$ |
| 3 | $(1,1)$ | $a+b\in\Gamma$ |
| 4 | $(1,0)$ | $a\in\Gamma$ |
| 5 | $(0,1)$ | $b\in\Gamma$ |

</details>

## Groups

In the comparison table G denotes a group of this catalogue. We list all feasible systems with no zero column. The map $\tau$ takes the solution set of the representative onto that of the member.

A dagger † indicates a group with an additional solution, family or support. We identify the affected systems in each group.

For this comparison we retain systems 6–15.

### Group 1

**Representative** $1_{(1)}$

```math
F(\{1\})=\{(h-\omega t,t)\mid h\in\Gamma,\ t\ne0,\ h\ne\omega t\}.
```

| Member | $\tau$ |
| --- | --- |
| $2_{(2)}$ | $(\omega a,b)$ |
| $3_{(3)}$ | $(\omega^2 a,b)$ |

The paper’s assumptions exclude this group.

### Group 2 †

† Theorem 3(vi) omits the case of two nonzero slope values with a nonnormal $H_1^2H_2$.

**Representative** $6_{(1,2)}$

```math
F(\{1,2\})=\left\{\left(\frac{\omega^2 u-\omega v}{\omega^2-\omega},\frac{v-u}{\omega^2-\omega}\right)\ \middle|\ u,v\in\Gamma,\ u\ne v,\ \omega^2 u\ne\omega v\right\}.
```

| Member | $\tau$ |
| --- | --- |
| $7_{(1,3)}$ | $(\omega^2 a,b)$ |
| $10_{(2,3)}$ | $(\omega a,b)$ |

† If both slope values are nonzero, no normality condition is required. If one vanishes, $H_1^2H_2$ must be normal.

### Group 3

**Representative** $8_{(1,4)}$

```math
F(\{1,4\})=\{(u,(v-u)/\omega)\mid u\in U,\ v\in\Gamma,\ u\ne v\}.
```

| Member | $\tau$ |
| --- | --- |
| $9_{(1,5)}$ | $(\omega^2 b,a)$ |
| $11_{(2,4)}$ | $(\omega a,b)$ |
| $12_{(2,5)}$ | $(2,1)$ |
| $13_{(3,4)}$ | $(\omega^2 a,b)$ |
| $14_{(3,5)}$ | $(\omega b,a)$ |

### Group 4

**Representative** $15_{(4,5)}$

```math
F(\{4,5\})=U\times U.
```

## Statistics, ZMC and NS

<details>
<summary>Show the counts, systems with zero columns and systems with no solution</summary>

### Statistics

| Quantity | Count |
| --- | --- |
| One-row equations | 5 |
| All systems | 31 |
| Systems solved by RREF | 15 |
| Intersections | 10 |
| Feasible systems | 15 |
| Groups | 4 |
| Groups consisting entirely of overdetermined systems | 0 (0.00%) |
| Groups containing at least one overdetermined system | 0 (0.00%) |

The counts refer to the complete catalogue over $\mathbb C$ before the restrictions of the paper are imposed. Both percentages refer to all groups.

### ZMC

The following systems have a zero column. A zero column requires the corresponding input to vanish.

| Catalogue | System | Feasible systems |
| --- | --- | --- |
| G | $4_{(4)}$, $5_{(5)}$ | 4, 5 |

### NS

The following systems have no admissible solution.

| Catalogue | System |
| --- | --- |
| G | 16–31 |

</details>

## Julia implementation

[catalogue.jl](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/catalogue.jl)

[Comparison index](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/README.md)
