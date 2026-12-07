# R20 · On quadraticity of linear combinations of two essentially cubic matrices that commute

T. Demirkol, İ. G. Ünlütürk. *Axioms 14, 848* (2025). [Published paper](https://doi.org/10.3390/axioms14110848)

**Necessity and sufficiency failures.** All four pairs in Example 1 and the pair in Example 2 are recovered. A printed coefficient misses solutions, and several alternatives accept three eigenvalues.

## Theorem 8, items (9), (11), (20), (25), (30), Table 5 and Examples 1–2

The 34 items in Theorem 8 give 65 index orientations. The auxiliary coefficient from the printed header can miss a quadratic sum under all 36 root orderings. With $c_2$ from equation (7), the printed index $r_i$ in (25) gives 54 sufficient, two inconsistent and nine orientations with counterexamples. Using $r_1$ there gives 55, two and eight, respectively. These counts concern indexed alternatives. The workbook separately identifies all 69 Table 5 rows.

In item (11), set $A=\operatorname{diag}(-3,-2,0)$, $B=\operatorname{diag}(2,-3,0)$ and take both coefficients equal to one. The two displayed identities hold, but $A+B$ has the three eigenvalues $-1,-5,0$. For the two published numerical examples the row equations recover four pairs and one pair, respectively. With varying distinct input root triples the corrected classification has 87 labelled actual supports in four permutation orbits for matrix order at least five.

## Evidence

[Item-by-item comparison (187 records)](items.tsv) · [Julia verification](../../scripts/literature/twocubic_symbolic/R20_symbolic.jl) · [Specialization and block comparisons](comparison.md) · [Coefficient families](solutions.md) · [Table 5 pattern sets](table5_pattern_sets.md) · [Tripotent specialization](tripotent_tripotent.md) · [Comparison of both readings](../../scripts/literature/twocubic/R20_readings.jl) · [Numerical-example checks](../../scripts/literature/twocubic/R20_check.jl)

The [verification driver](../../scripts/literature/verify.jl) generates `twocubic/R20_readings_orientations.tsv`, `twocubic/R20_rejections.tsv` under the chosen output directory.

Related comparisons include [R19 · Petik, Özdemir & Gökmen (2022)](../2022%20-%20Notes%20on%20the%20quadraticity%20of%20linear%20combinations%20of%20a%20cubic%20matrix%20and%20a%20quadratic%20matrix%20that%20commute/).

[All 20 publications](../README.md)
