# R16 · On the quadraticity of linear combinations of quadratic matrices

M. Uç, H. Özdemir, A. Y. Özban. *Linear Multilinear Algebra 63, 1125–1137* (2015). [Published paper](https://doi.org/10.1080/03081087.2014.922967)

**Opposite-input families omitted in two corollaries.** For opposite nonscalar involutions the two corollaries miss coefficient lines already implied by the parent theorem.

## Theorem 2.3(2), Corollaries 2.8(1) and 2.9(1)

The commuting quadratic blocks in the parent theorem retain a singular branch. If $P$ is a nonscalar involution and $Q=-P$, the sum is $(a-b)P$. Its eigenvalues are $a-b$ and $b-a$. The idempotent target forces $a=b$, while the involutive target requires $a-b=\pm1$.

With $P=\operatorname{diag}(1,-1)$ and $Q=-P$, $(a,b)=(1,1)$ gives zero and $(2,1)$ gives $P$. These are missed by the respective corollaries. Both conditions follow from Theorem 2.3(2) of the same paper.

## Evidence

[Item-by-item comparison (40 records)](items.tsv) · [Julia verification](../../scripts/literature/quadratics/audit_quadratics.jl) · [Opposite-input calculation](../../docs/literature_comparison.tex#L100)

The [verification driver](../../scripts/literature/verify.jl) generates `quadratics/quadratic_counts.tsv`, `quadratics/quadratic_families.tsv` under the chosen output directory.

Related comparisons include [R09 · Sarduvan & Özdemir (2008)](../2008-sarduvan-ozdemir/) · [R15 · C. Xu (2015)](../2015-xu/).

[All 20 publications](../README.md)
