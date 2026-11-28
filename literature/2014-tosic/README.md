# R13 · On some linear combinations of commuting involutive and idempotent matrices

M. Tošić. *Appl. Math. Comput. 233, 103–108* (2014). [Published paper](https://doi.org/10.1016/j.amc.2014.01.110)

**Omitted families and a counterexample.** Complementary idempotents give four coefficient families in 3.5(ii) and an involution excluded by the final remark.

## Theorems 3.3–3.5 and the final remark, pp. 107–108

For nonzero disjoint idempotents $P,Q$, the involution condition for $X=tI+bP+cQ$ tests $t+b$ and $t+c$ at the occupied joint rows. When $P+Q\ne I$ the common kernel also imposes $t=\pm1$. With nonzero coefficients this gives exactly the two printed triples in Theorem 3.5(ii).

If $P+Q=I$, only the first two tests remain. Thus $(b,c)=(\varepsilon-t,\delta-t)$ for independent signs $\varepsilon,\delta$ and every $t$ allowed by the nonzero-coefficient hypotheses. At $(t,b,c)=(3,-2,-4)$, $X=P-Q$ is involutive. This also contradicts the nonexistence assertion in the final remark. The item table includes the other boundary cases in Theorems 3.3–3.5.

## Evidence

[Item-by-item comparison (39 records)](items.tsv) · [Julia verification](../../scripts/literature/quadratics/audit_quadratics.jl) · [Proof for both joint supports](../../docs/literature_comparison.tex#L89-L96)

The [verification driver](../../scripts/literature/verify.jl) generates `quadratics/quadratic_counts.tsv`, `quadratics/quadratic_families.tsv` under the chosen output directory.

Related comparisons include [R09 · Sarduvan & Özdemir (2008)](../2008-sarduvan-ozdemir/) · [R14 · Petik, Uç & Özdemir (2015)](../2015-petik-uc-ozdemir/).

[All 20 publications](../README.md)
