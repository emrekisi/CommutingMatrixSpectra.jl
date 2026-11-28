# R04 · A note on linear combinations of commuting tripotent matrices

J. K. Baksalary, O. M. Baksalary, H. Özdemir. *Linear Algebra Appl. 388, 45–51* (2004). [Published paper](https://doi.org/10.1016/j.laa.2004.01.011)

**Complete agreement in scope.** All seven cases reproduce 16 coefficient pairs and all 324 incidences on 108 supports.

## Main theorem (a)–(g), p. 47

For nonzero commuting tripotents with $T_1\ne\pm T_2$, the seven alternatives recover 16 distinct ordered pairs of nonzero coefficients. Counting each pair on each admissible support gives 324 incidences across 108 feasible supports. The enumeration finds zero missing or excess incidences.

The same classification is organized differently in Theorem 2.1 of R10. For example, (g) here corresponds to 2.1(a) there. On every joint row $(x,y)$ the condition is $x^2=y^2$, and the two signs in $(\pm1/2,\pm1/2)$ are independent.

## Evidence

[Item-by-item comparison (24 records)](items.tsv) · [Julia verification](../../scripts/literature/tripotents/tripotent_sources.jl) · [Seven-case correspondence and proof](../../docs/literature_comparison.tex#L36-L60)

The [verification driver](../../scripts/literature/verify.jl) generates `tripotents/tripotent_counts.tsv`, `tripotents/tripotent_details.tsv` under the chosen output directory.

Related comparisons include [R10 · Özdemir, Sarduvan, Özban & Güler (2009)](../2009-ozdemir-sarduvan-ozban-guler/).

[All 20 publications](../README.md)
