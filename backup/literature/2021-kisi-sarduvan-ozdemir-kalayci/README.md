# R18 · On the spectrum of linear combinations of finitely many diagonalizable matrices that mutually commute

E. Kişi, M. Sarduvan, H. Özdemir, N. Kalaycı. *Spec. Matrices 9, 305–320* (2021). [Published paper](https://doi.org/10.1515/spma-2020-0138)

**Omissions and coefficient corrections.** Four-row class (d30) has 14 admissible triples omitted by Theorem 6. Remark 3 recovers all 14.

## Theorems 4–7, Remark 3 and Table 3

Theorems 4–7 concern two cubic inputs, two quadripotent inputs, three tripotents, and four involutions. In Theorem 4, 248 of 270 displayed pairs satisfy the two printed block equations identically. Correcting the duplicate support in (a22) raises that number to 257. For $Q_1=uQ_2\ne0$, $u^3=1$, the exact quadripotent condition in Theorem 5 is $uc_1+c_2\in\{0,1,\omega,\omega^2\}$ with $\omega=e^{2\pi i/3}$.

For our four-row class (d30), none of the 14 admissible triples occurs in the 31 printed cases of Theorem 6 under any signed permutation. Two square subsystems each give 18 triples and their intersection gives exactly the 14, as prescribed by Remark 3. For Theorem 7, correcting four signed pairs restores the 27 coefficients on (e5). On the larger classes (e10)–(e14), all 560 admissible support–coefficient pairs are covered after signed relabelling. Here (d30) and (e10)–(e14) are labels of our catalogue. The workbook also records the scope of all seven problems in Table 3.

## Evidence

[Item-by-item comparison (105 records)](items.tsv) · [Julia verification](../../scripts/literature/signed_review/verify.jl) · [Proofs by theorem](../../docs/literature_comparison.md#the-2021-classifications) · [Two-cubic formula checks](../../scripts/literature/cubic2021/r18_cubic_formulas.jl) · [Two-quadripotent checks](../../scripts/literature/finite2021/ks2021.jl) · [Signed three-tripotent conditions](../../scripts/literature/signed2021/th6_2021.jl) · [Four-involution checks](../../scripts/literature/invol2021/ks2021_involutions.jl)

The [verification driver](../../scripts/literature/verify.jl) generates `signed_verification/verify.log`, `cubic2021/r18_cubic_formulas.log` under the chosen output directory.

Related comparisons include [R17 · Kişi & Özdemir (2018)](../2018-kisi-ozdemir/).

[All 20 publications](../README.md)
