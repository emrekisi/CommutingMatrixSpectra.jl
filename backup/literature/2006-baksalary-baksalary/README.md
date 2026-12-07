# R06 · When is a linear combination of two idempotent matrices the group involutory matrix?

J. K. Baksalary, O. M. Baksalary. *Linear Multilinear Algebra 54, 429–435* (2006). [Published paper](https://doi.org/10.1080/03081080500473028)

**Complete agreement in scope.** The eight distinct-input cases recover all 14 incidences. The coincident-input case gives three coefficient lines.

## Main theorem (a1)–(a9), p. 430

For distinct nonzero commuting idempotents, (a1)–(a8) recover the same 14 support–coefficient incidences as R03 Theorem 1(a). Case (a9) allows $P=Q$. Then $(aP+bP)^3=aP+bP$ exactly when $a+b\in\{-1,0,1\}$, subject to $ab\ne0$.

The paper also corrects the earlier noncommuting classification. Its examples for (c1) and (c2) are checked by direct matrix multiplication in the verification program. Those checks use the matrices themselves.

## Evidence

[Item-by-item comparison (15 records)](items.tsv) · [Julia verification](../../scripts/literature/projectors/projector_crosswalk.jl)

The [verification driver](../../scripts/literature/verify.jl) generates `projectors/projector_incidences.tsv`, `projectors/projector_crosswalk.log` under the chosen output directory.

Related comparisons include [R03 · Coll & Thome (2003)](../2003-coll-thome/).

[All 20 publications](../README.md)
