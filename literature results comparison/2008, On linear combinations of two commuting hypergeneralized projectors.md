# On linear combinations of two commuting hypergeneralized projectors

O. M. Baksalary, J. Benítez. *Comput. Math. Appl. 56, 2481–2489* (2008). [Published paper](https://doi.org/10.1016/j.camwa.2008.05.019)

## Our solution

Let $H_1,H_2$ be commuting nonzero hypergeneralized projectors, neither a scalar multiple of the other. Put $H=aH_1+bH_2$, $ab\ne0$, $U=\{1,\omega,\omega^2\}$ and $D=U\cup\{0\}$, where $\omega=e^{2\pi i/3}$. Theorem 3.13 gives the quadripotent candidates. Keep exactly those for which $H^3$ is Hermitian. The rows are $(1,\omega),(1,\omega^2),(1,1),(1,0),(0,1)$. Write $r,s$ for different slopes in $U$. In the table $u,v\in D$ with $u\ne v$.

| Group | System and row indices | All solutions |
| --- | --- | --- |
| G2 | 6, 7, 10 · two slopes | $a=(su-rv)/(s-r),\ b=(v-u)/(s-r)$. Exclude $ab=0$. If $uv=0$ require $H_1^2H_2$ normal. If $uv\ne0$ no normality condition is needed †. |
| G3 | 8, 11, 13 · slope $r$ and row 4 | $a\in U,\ b=(v-a)/r,\ v\ne a$ |
| G3 | 9, 12, 14 · slope $r$ and row 5 | $b\in U,\ a=v-rb,\ v\ne rb$ |
| G4 | 15 · rows 4,5 | $a,b\in U$ |

## Comparison

| Published result · page | Group / system | Condition or comparison |
| --- | --- | --- |
| Theorem 3 (i) · 2484–2485 | G4 / 15 | $H_1H_2=0$ |
| 3 (ii) | G3 / 8,11,13 | $v=0$ |
| 3 (iii) | G3 / 9,12,14 | $v=0$ |
| 3 (iv) | G3 / 8,11,13 | $v\ne0$, $b^6=-27$ |
| 3 (v) | G3 / 9,12,14 | $v\ne0$, $a^6=-27$ |
| 3 (vi) | G2 / 6,7,10 | The normality hypothesis suffices. It is necessary when one value vanishes. |
| Theorem 1 · 2482 | Auxiliary | Unitary decomposition of an EP matrix. |
| Theorem 2 · 2483 | Outside scope | An estimate for approximately commuting matrices. |
| Corollary 1 · 2483 | Auxiliary | Block form under exact commutation. |
| Corollary 2 · 2483 | Auxiliary | Product formula for the Moore–Penrose inverse. |
| Corollary 3 · 2484 | G4 / 15 | Inverse formula on disjoint summands. |

## Verification

For a quadripotent $H$, the first two Penrose equations hold with $H^2$ in place of the inverse. The other two reduce to $(H^3)^*=H^3$. In G3 the cubes of the inputs are nested orthogonal projections. In G4 they are disjoint. In either case the selected spectral sum is Hermitian. On G2 both cubes equal the same orthogonal projection $E$. On its range the operator $H_1^2H_2$ has eigenvalues $r,s$. Selecting just one eigenspace requires the corresponding spectral projection to be orthogonal, equivalently normality of this operator. Selecting both gives $H^3=E$. Conversely solving the two row equations gives every displayed pair. The sixth powers in (iv),(v) follow from the difference of two distinct cube roots of unity.

† In system 7 take $H_1=I_2$, $H_2=\begin{pmatrix}1&\omega-1\\0&\omega\end{pmatrix}$ and $(a,b)=(1+\omega,-1)$. Both inputs have cube $I_2$, as does $H$, whose eigenvalues are $\omega,1$. The operator $H_1^2H_2=H_2$ is triangular with a nonzero off-diagonal entry and is not normal. Neither image vanishes, neither matrix vanishes and the two slopes preclude (iv),(v). This solution is absent from (i)–(vi).

[Comparison index](README.md)
