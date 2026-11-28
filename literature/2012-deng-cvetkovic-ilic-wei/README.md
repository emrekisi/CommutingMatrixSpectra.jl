# R11 · Properties of the combinations of commutative idempotents

C. Deng, D. S. Cvetković-Ilić, Y. Wei. *Linear Algebra Appl. 436, 202–221* (2012). [Published paper](https://doi.org/10.1016/j.laa.2011.06.043)

**Coverage gaps in individual theorems.** Theorem 2.3 omits a disjoint sum already covered by 2.2(ii). The printed union in 2.4 also misses commuting cases.

## Theorems 2.2–2.4, especially pp. 208–209

The two-idempotent test recovers all three full-rank incidences of Theorem 2.2. For three distinct nonzero commuting idempotents, each of the 15 alternatives of Theorem 2.4 was tested. Its union misses 19 of 62 full-rank incidences. Nine of 12 admissible rank-two affine families have an uncovered subset.

Take $P=\operatorname{diag}(1,0)$ and $Q=\operatorname{diag}(0,1)$. At $(1,1)$ their sum is $I_2$. This case is absent from Theorem 2.3 but explicit in Theorem 2.2(ii) of the same paper. For Theorem 2.4, the joint rows $010,100,111$ with coefficient vector $(1,1,-2)$ give an idempotent missed by the 15-item list and covered by Theorem 2.1(iii). The matrix comparison uses finite-dimensional commuting sectors of the operator statements.

## Evidence

[Item-by-item comparison (67 records)](items.tsv) · [Julia verification](../../scripts/literature/projectors/projector_crosswalk.jl)

The [verification driver](../../scripts/literature/verify.jl) generates `projectors/projector_crosswalk.log`, `projectors/projector_incidences.tsv` under the chosen output directory.

Related comparisons include [R01 · Baksalary & Baksalary (2000)](../2000-baksalary-baksalary/) · [R07 · Baksalary & Benítez (2007)](../2007-baksalary-benitez/).

[All 20 publications](../README.md)
