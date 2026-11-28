# R15 · On the idempotency, involution and nilpotency of a linear combination of two matrices

C. Xu. *Linear Multilinear Algebra 63, 1664–1677* (2015). [Published paper](https://doi.org/10.1080/03081087.2014.966646)

**Necessity fails.** The 11 alternatives miss 12 isolated target assignments in the commuting comparison.

## Theorem 2.4, pp. 1670–1671

The two-input calculation takes a nonzero tripotent $P$ and an involution $Q$, with an idempotent target. It gives 38 support–target families on 26 feasible commuting supports. Twelve isolated assignments lie outside all 11 printed alternatives. The item table also identifies sign and coefficient conventions affecting individual clauses.

Take $P=\operatorname{diag}(1,1,-1)$ and $Q=\operatorname{diag}(1,-1,1)$. Their mean is $\operatorname{diag}(1,0,0)$ and is idempotent. At $a=b=1/2$ a denominator used in the proof of (11) vanishes. The same example is covered in R09 Theorem 2.2(a2) and R16 Corollary 2.8(1)(c).

## Evidence

[Item-by-item comparison (42 records)](items.tsv) · [Julia verification](../../scripts/literature/quadratics/audit_quadratics.jl) · [Check of the eleven alternatives](../../docs/literature_comparison.tex#L98)

The [verification driver](../../scripts/literature/verify.jl) generates `quadratics/quadratic_counts.tsv`, `quadratics/quadratic_families.tsv` under the chosen output directory.

Related comparisons include [R09 · Sarduvan & Özdemir (2008)](../2008-sarduvan-ozdemir/) · [R16 · Uç, Özdemir & Özban (2015)](../2015-uc-ozdemir-ozban/).

[All 20 publications](../README.md)
