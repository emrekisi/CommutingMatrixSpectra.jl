# R08 · On linear combinations of two commuting hypergeneralized projectors

O. M. Baksalary, J. Benítez. *Comput. Math. Appl. 56, 2481–2489* (2008). [Published paper](https://doi.org/10.1016/j.camwa.2008.05.019)

**Necessity fails on nonnormal inputs.** The six alternatives cover all 90 incidences in the joint orthogonal calculation. An invertible nonnormal pair gives an omitted solution.

## Theorem 3(i)–(vi)

For the finite comparison on joint orthogonal eigenspaces, the six alternatives account for 90 incidences on ten feasible full-rank supports. In the general commuting class the Moore–Penrose inverse and the normality condition must also be checked on the matrices.

Let $\omega=e^{2\pi i/3}$, $H_1=I_2$ and $H_2=\bigl(\begin{smallmatrix}1&\omega-1\\0&\omega\end{smallmatrix}\bigr)$. For $(c_1,c_2)=(1+\omega,-1)$ both $H_2$ and the combination are invertible with cube $I_2$, hence are hypergeneralized projectors. Both coefficients have cube $-1$. The normality test in (vi) fails since $(H_2H_2^*-H_2^*H_2)_{11}=3$.

## Evidence

[Item-by-item comparison (22 records)](items.tsv) · [Julia verification](../../scripts/literature/projectors/projector_crosswalk.jl) · [Matrices and the normality calculation](../../docs/literature_comparison.tex#L122-L130)

The [verification driver](../../scripts/literature/verify.jl) generates `projectors/projector_incidences.tsv`, `projectors/projector_crosswalk.log` under the chosen output directory.

[All 20 publications](../README.md)
