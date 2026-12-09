# When is a linear combination of two idempotent matrices the group involutory matrix?

J. K. Baksalary, O. M. Baksalary. *Linear Multilinear Algebra 54, 429–435* (2006). [Published paper](https://doi.org/10.1080/03081080500473028)

## Main theorem (a1)–(a9), p. 430

For distinct nonzero commuting idempotents, (a1)–(a8) recover the same 14 support–coefficient incidences as [Coll and Thome (2003)](../2003_coll_thome/comparison.md) Theorem 1(a). Case (a9) allows $P=Q$. Then $(aP+bP)^3=aP+bP$ exactly when $a+b\in\{-1,0,1\}$, subject to $ab\ne0$.

The paper also corrects the earlier noncommuting classification. Its examples for (c1) and (c2) are checked by direct matrix multiplication in the verification program. Those checks use the matrices themselves.

## Published items and calculated results

### Main theorem

<details>
<summary>Show 15 comparisons</summary>

| Published item and page | Hypotheses and calculated result | Comparison and evidence |
|---|---|---|
| Theorem (a1) (p. 430) | Nonzero commuting idempotents; labels ordered<br>(a,b)=(2,-1). All x≤y occupied binary rows. | **matched**<br>T1 a1; 1 full-rank incidences. Equal inputs handled separately in (a9). |
| Theorem (a2) (p. 430) | Nonzero commuting idempotents; labels ordered<br>(a,b)=(1,1). No 11 occupied binary rows. | **matched**<br>T1 a2; 1 full-rank incidences. Equal inputs handled separately in (a9). |
| Theorem (a3) (p. 430) | Nonzero commuting idempotents; labels ordered<br>(a,b)=(1,-1). Any occupied binary rows. | **matched**<br>T1 a3; 4 full-rank incidences. Equal inputs handled separately in (a9). |
| Theorem (a4) (p. 430) | Nonzero commuting idempotents; labels ordered<br>(a,b)=(1,-2). All y≤x occupied binary rows. | **matched**<br>T1 a4; 1 full-rank incidences. Equal inputs handled separately in (a9). |
| Theorem (a5) (p. 430) | Nonzero commuting idempotents; labels ordered<br>(a,b)=(-1,2). All y≤x occupied binary rows. | **matched**<br>T1 a5; 1 full-rank incidences. Equal inputs handled separately in (a9). |
| Theorem (a6) (p. 430) | Nonzero commuting idempotents; labels ordered<br>(a,b)=(-1,1). Any occupied binary rows. | **matched**<br>T1 a6; 4 full-rank incidences. Equal inputs handled separately in (a9). |
| Theorem (a7) (p. 430) | Nonzero commuting idempotents; labels ordered<br>(a,b)=(-1,-1). No 11 occupied binary rows. | **matched**<br>T1 a7; 1 full-rank incidences. Equal inputs handled separately in (a9). |
| Theorem (a8) (p. 430) | Nonzero commuting idempotents; labels ordered<br>(a,b)=(-2,1). All x≤y occupied binary rows. | **matched**<br>T1 a8; 1 full-rank incidences. Equal inputs handled separately in (a9). |
| Theorem (a9), a+b=0 (p. 430) | Coincident nonzero idempotents<br>Only active nonzero row 11. The affine line a+b=0 is restricted by ab≠0. | **matched**<br>(aP+bP)^3=aP+bP iff (a+b)^3=a+b. Equality was excluded in R03. |
| Theorem (a9), a+b=1 (p. 430) | Coincident nonzero idempotents<br>Only active nonzero row 11. The affine line a+b=1 is restricted by ab≠0. | **matched**<br>(aP+bP)^3=aP+bP iff (a+b)^3=a+b. Equality was excluded in R03. |
| Theorem (a9), a+b=-1 (p. 430) | Coincident nonzero idempotents<br>Only active nonzero row 11. The affine line a+b=-1 is restricted by ab≠0. | **matched**<br>(aP+bP)^3=aP+bP iff (a+b)^3=a+b. Equality was excluded in R03. |
| Theorem (b1) (p. 430–431) | Noncommuting idempotents<br>(1,-1); no joint diagonal support. | **outside joint-support algorithm**<br>Equal triple products; already in R03. |
| Theorem (b2) (p. 430–431) | Noncommuting idempotents<br>(-1,1); no joint diagonal support. | **outside joint-support algorithm**<br>Equal triple products; already in R03. |
| Theorem (c1) (p. 431) | Noncommuting idempotents<br>a+b=0, a²≠1, with unequal triple products; no joint diagonal support. | **outside joint-support algorithm**<br>Previously published correction of R03 by R06; exact matrix certificates on pp.434–435 reproduced independently. |
| Theorem (c2) (p. 431) | Noncommuting idempotents<br>a+b=±1, with unequal triple products; no joint diagonal support. | **outside joint-support algorithm**<br>Previously published correction of R03 by R06; exact matrix certificates on pp.434–435 reproduced independently. |

</details>

[All publications](../README.md) · [Archived calculations and verification files](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/b5d17b2f5de0a53d400b6be38e063779aa4aba2a/backup/literature/2006-baksalary-baksalary/README.md#evidence)
