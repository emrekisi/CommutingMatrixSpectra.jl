# R19 · Notes on the quadraticity of linear combinations of a cubic matrix and a quadratic matrix that commute

T. Petik, H. Özdemir, B. T. Gökmen. *Turk. J. Math. 46, 3373–3390* (2022). [Published paper](https://doi.org/10.55730/1300-0098.3338)

**Omission at an unattained root.** All 28 indexed templates cover the attained-block problem. Fixed allowed roots can leave a valid quadratic sum unlisted.

## Theorem 2.7 and Corollary 2.11

The 15 alternatives of Theorem 2.7 yield 28 indexed templates for a commuting cubic and quadratic input. They cover the coefficient conditions when the distinguished cubic root and at least one other cubic root are actually attained. Corollary 2.11 has separate cases admitting invalid coefficients, recorded individually in the item table.

Let $A=4I_2$, $B=\operatorname{diag}(0,1)$ and $a=b=1$. The polynomial with allowed roots $1,2,4$ annihilates $A$. The sum has spectrum $\{4,5\}$, yet no ordering of those cubic roots satisfies a printed alternative. Changing the unused roots to give the ordering $(4,3,5)$ allows cases (a2) and (a4) for the same matrices. The permitted roots and the attained roots play different roles.

## Evidence

[Item-by-item comparison (154 records)](items.tsv) · [Julia verification](../../scripts/literature/cubicquadratic/r19_concordance.jl) · [Block-by-block comparison](comparison.md) · [Coefficient families](solutions.md) · [Proof for fixed allowed roots](../../docs/literature_comparison.tex#L120)

The [verification driver](../../scripts/literature/verify.jl) generates `cubicquadratic/r19_concordance.log` under the chosen output directory.

Related comparisons include [R20 · Demirkol & Ünlütürk (2025)](../2025%20-%20On%20Quadraticity%20of%20Linear%20Combinations%20of%20Two%20Essentially%20Cubic%20Matrices%20That%20Commute/).

[All 20 publications](../README.md)
