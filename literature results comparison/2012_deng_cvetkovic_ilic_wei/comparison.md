# Properties of the combinations of commutative idempotents

C. Deng, D. S. Cvetković-Ilić, Y. Wei. *Linear Algebra Appl. 436, 202–221* (2012). [Published paper](https://doi.org/10.1016/j.laa.2011.06.043)

## Theorems 2.2–2.4, especially pp. 208–209

The two-idempotent test recovers all three full-rank incidences of Theorem 2.2. For three distinct nonzero commuting idempotents, each of the 15 alternatives of Theorem 2.4 was tested. Its union misses 19 of 62 full-rank incidences. Nine of 12 admissible rank-two affine families have an uncovered subset.

Take $P=\operatorname{diag}(1,0)$ and $Q=\operatorname{diag}(0,1)$. At $(1,1)$ their sum is $I_2$. This case is absent from Theorem 2.3 but explicit in Theorem 2.2(ii) of the same paper. For Theorem 2.4, the joint rows $010,100,111$ with coefficient vector $(1,1,-2)$ give an idempotent missed by the 15-item list and covered by Theorem 2.1(iii). The matrix comparison uses finite-dimensional commuting sectors of the operator statements.

## Published items and calculated results

### Lemma 1.1

| Published item and page | Hypotheses and calculated result | Comparison and evidence |
|---|---|---|
| Lemma 1.1 (p. 203) | Operator commuting with a two-scalar-block operator<br>The blocks for distinct eigenvalues are invariant; the commutator yields (a−b)B12=(a−b)B21=0. | **structural match**<br>Joint spectral block construction; no classification count. |

### Lemma 1.2

| Published item and page | Hypotheses and calculated result | Comparison and evidence |
|---|---|---|
| Lemma 1.2(i) (p. 204) | n-potent operator<br>Every occupied eigenvalue solves x^n=x. | **structural match**<br>The other direction also needs the diagonal decomposition in (ii). |
| Lemma 1.2(ii) (p. 204) | n-potent operator<br>After similarity each occupied root has its own scalar block; the annihilator splits with simple roots. | **structural match**<br>Same reduction as the manuscript for finite matrices; source includes Hilbert spaces. |

### Lemma 1.3

| Published item and page | Hypotheses and calculated result | Comparison and evidence |
|---|---|---|
| Lemma 1.3 (p. 204) | n-potent operator, n≥3<br>x#=x^(n−2), x^π=1−x^(n−1). Their stated invertibility reduces to x+1−x^(n−1)≠0. | **structural match**<br>Check x=0 and nonzero roots separately. |

### Lemma 1.4

| Published item and page | Hypotheses and calculated result | Comparison and evidence |
|---|---|---|
| Lemma 1.4(i) (p. 204) | Triangular operator matrices<br>The off-diagonal block between the null parts controls whether a group inverse exists. | **outside spectral count**<br>A Jordan block may have the same eigenvalues as a diagonal block with a different index. |
| Lemma 1.4(ii) (p. 204) | Triangular operator matrices<br>The off-diagonal block between the null parts controls whether a group inverse exists. | **outside spectral count**<br>A Jordan block may have the same eigenvalues as a diagonal block with a different index. |

### Lemma 1.5

| Published item and page | Hypotheses and calculated result | Comparison and evidence |
|---|---|---|
| Lemma 1.5 (p. 205) | Upper triangular operators with Drazin-invertible diagonal blocks<br>The Drazin-inverse off-diagonal correction involves the actual connecting block. | **outside spectral count**<br>No common eigenbasis is assumed. |

### Lemma 1.6

| Published item and page | Hypotheses and calculated result | Comparison and evidence |
|---|---|---|
| Lemma 1.6(i) (p. 205) | P invertible, nonzero n-potents with P^(n−1)Q=Q^(n−1)P<br>On a commuting row p≠0 and q is either p or 0. Invertibility requires a+b≠0, since Q≠0. | **commuting restriction**<br>On q=0 use 1/(ap); on q=p use 1/((a+b)p). |
| Lemma 1.6(ii) (p. 205) | Same m-potent pair on joint rows<br>(p−q)#=p^(−2)(p−q) for q=p or q=0. | **commuting restriction**<br>General operator hypotheses need not give joint diagonalization. |

### Theorem 2.1

| Published item and page | Hypotheses and calculated result | Comparison and evidence |
|---|---|---|
| Theorem 2.1(i) (p. 206) | Three distinct nonzero commuting idempotents, all coefficients nonzero<br>No occupied 000 row; check ax+by+cz≠0 on each occupied row. Invert by reciprocal there. | **matched**<br>Rows (111,110,101,100,011,010,001,000) correspond to e1,…,e8. |
| Theorem 2.1(ii), group inverse (p. 206) | Same binary spectrum<br>Take 0#=0 and u#=1/u otherwise at each occupied row. | **matched**<br>Finite diagonal calculus yields the group inverse. |
| Theorem 2.1(ii), group involution (p. 206) | Same binary spectrum<br>ax+by+cz∈{0,−1,1} for every occupied row. | **matched**<br>The row conditions are necessary and sufficient. |
| Theorem 2.1(iii), general (p. 206) | Same binary spectrum<br>ax+by+cz∈{0,1} for every occupied row. | **matched**<br>This already covers the witnesses omitted from this paper's Theorem 2.4. |
| Theorem 2.1(iii) 1° (p. 206) | Three commuting idempotents<br>For (1,1,1) exclude exactly 111,110,101,011. | **matched**<br>Substitution of all eight labelled binary rows. |
| Theorem 2.1(iii) 2° (p. 206) | Three commuting idempotents<br>For (1,1,−1) exclude exactly 110,001. | **matched**<br>Substitution of all eight labelled binary rows. |
| Theorem 2.1(iii) 3° (p. 206) | Three commuting idempotents<br>For (−1,1,1) exclude exactly 100,011. | **matched**<br>Substitution of all eight labelled binary rows. |
| Theorem 2.1(iii) 4° (p. 206) | Three commuting idempotents<br>For (1,−1,1) exclude exactly 101,010. | **matched**<br>Substitution of all eight labelled binary rows. |

### Corollary 2.1

| Published item and page | Hypotheses and calculated result | Comparison and evidence |
|---|---|---|
| Corollary 2.1, range identity 1 (p. 207) | Commuting idempotents with oblique eigenspaces permitted<br>For uncomplemented, the range is the algebraic sum of blocks outside 000. It equals the orthogonal complement of this omitted block when the two subspaces are orthogonal. | **matched on orthogonal representatives**<br>The notation H⊖R(e) needs an algebraic complement or a metric qualification for oblique inputs. |
| Corollary 2.1, range identity 2 (p. 207) | Commuting idempotents with oblique eigenspaces permitted<br>For first complemented, the range is the algebraic sum of blocks outside 100. It equals the orthogonal complement of this omitted block when the two subspaces are orthogonal. | **matched on orthogonal representatives**<br>The notation H⊖R(e) needs an algebraic complement or a metric qualification for oblique inputs. |
| Corollary 2.1, range identity 3 (p. 207) | Commuting idempotents with oblique eigenspaces permitted<br>For first two complemented, the range is the algebraic sum of blocks outside 110. It equals the orthogonal complement of this omitted block when the two subspaces are orthogonal. | **matched on orthogonal representatives**<br>The notation H⊖R(e) needs an algebraic complement or a metric qualification for oblique inputs. |
| Corollary 2.1, range identity 4 (p. 207) | Commuting idempotents with oblique eigenspaces permitted<br>For all complemented, the range is the algebraic sum of blocks outside 111. It equals the orthogonal complement of this omitted block when the two subspaces are orthogonal. | **matched on orthogonal representatives**<br>The notation H⊖R(e) needs an algebraic complement or a metric qualification for oblique inputs. |
| Corollary 2.1, group inverse formula (p. 207) | Three commuting idempotents<br>On a row of Hamming weight k&gt;0 use 1/k, on row 000 use 0. | **matched**<br>Weights 1/3, 1/2, 1 reproduce the stated combination. |

### Theorem 2.2

| Published item and page | Hypotheses and calculated result | Comparison and evidence |
|---|---|---|
| Theorem 2.2(i) (p. 207) | Arbitrary idempotent pair; comparison on the commuting sector<br>(a,b)=(−1,1); exclude 10 | **matched on joint rows**<br>T2.2 i; if P or Q vanishes there may be free coefficients. |
| Theorem 2.2(ii) (p. 207) | Arbitrary idempotent pair; comparison on the commuting sector<br>(a,b)=(1,1); exclude 11 | **matched on joint rows**<br>T2.2 ii; if P or Q vanishes there may be free coefficients. |
| Theorem 2.2(iii) (p. 207) | Arbitrary idempotent pair; comparison on the commuting sector<br>b=1,a≠±1; exclude x=1 | **matched on joint rows**<br>T2.2 iii; if P or Q vanishes there may be free coefficients. |
| Theorem 2.2(iv) (p. 207) | Arbitrary idempotent pair; comparison on the commuting sector<br>a+b=1; x=xy and (1−x)y=0 on all rows, hence x=y | **commuting restriction**<br>T2.2 iv; if P or Q vanishes there may be free coefficients. |
| Theorem 2.2(v) (p. 207) | Arbitrary idempotent pair; comparison on the commuting sector<br>a+b≠1,b≠1; y=xy and b(2a+b−1)y=a(1−a)x on every occupied row | **matched on joint rows**<br>T2.2 v; if P or Q vanishes there may be free coefficients. |

### Theorem 2.3

| Published item and page | Hypotheses and calculated result | Comparison and evidence |
|---|---|---|
| Theorem 2.3(i) (p. 208) | Arbitrary idempotent pair; comparison on the commuting sector<br>(a,b)=(1,−1); exclude 01 | **matched on joint rows**<br>T2.3 i; one of the three full-rank admissible incidences is absent from the printed union. |
| Theorem 2.3(ii) (p. 208) | Arbitrary idempotent pair; comparison on the commuting sector<br>a=1,b≠±1; exclude y=1 | **matched on joint rows**<br>T2.3 ii; one of the three full-rank admissible incidences is absent from the printed union. |
| Theorem 2.3(iii) (p. 208) | Arbitrary idempotent pair; comparison on the commuting sector<br>a+b=1; y=xy and (1−y)x=0 on all rows, hence x=y | **commuting restriction**<br>T2.3 iii; one of the three full-rank admissible incidences is absent from the printed union. |
| Theorem 2.3(iv) (p. 208) | Arbitrary idempotent pair; comparison on the commuting sector<br>a+b≠1,a≠1; x=xy and a(2b+a−1)x=b(1−b)y on each occupied row | **matched on joint rows**<br>T2.3 iv; one of the three full-rank admissible incidences is absent from the printed union. |
| Theorem 2.3, disjoint sum (p. 208) | Two nonzero disjoint idempotents<br>(a,b)=(1,1), S={(1,0),(0,1)}, optionally 00. Then P+Q is idempotent. | **omitted here; covered elsewhere in same paper**<br>P=diag(1,0), Q=diag(0,1). All four printed guards fail; Theorem 2.2(ii) gives exactly this family. |

### Theorem 2.4

<details>
<summary>Show 17 comparisons</summary>

| Published item and page | Hypotheses and calculated result | Comparison and evidence |
|---|---|---|
| Theorem 2.4(1) (p. 208) | P1 commutes with P2,P3; finite comparison assumes all three commute; u=1−x,v=1−y<br>Guards 2a=1,b=−1,c=1. For every occupied binary row: uy(z−1)=xy(4z−3)=xv(4z−1)=0. | **commuting restriction**<br>0 admissible full-rank incidences, 0 rank-two affine fibres with a nonempty intersection (nonzero pairwise distinct idempotents). The predicates in the Julia code include guards at original denominator poles. |
| Theorem 2.4(2) (p. 208) | P1 commutes with P2,P3; finite comparison assumes all three commute; u=1−x,v=1−y<br>Guards 2a=−1,b=c=1. For every occupied binary row: uyz=xy(4z−1)=xv(4z−3)=0. | **commuting restriction**<br>0 admissible full-rank incidences, 0 rank-two affine fibres with a nonempty intersection (nonzero pairwise distinct idempotents). The predicates in the Julia code include guards at original denominator poles. |
| Theorem 2.4(3) (p. 208) | P1 commutes with P2,P3; finite comparison assumes all three commute; u=1−x,v=1−y<br>Guards 2a+b=0,b≠±1,c=1. For every occupied binary row: uy=0; 2yz=(1+a)y; 2xvz=(1−a)xv. | **commuting restriction**<br>2 admissible full-rank incidences, 1 rank-two affine fibres with a nonempty intersection (nonzero pairwise distinct idempotents). The predicates in the Julia code include guards at original denominator poles. |
| Theorem 2.4(4) (p. 208) | P1 commutes with P2,P3; finite comparison assumes all three commute; u=1−x,v=1−y<br>Guards b+c=1,2a+b+c=1. For every occupied binary row: the scalar guards force a=0 and so violate abc≠0. | **empty under source coefficient assumptions**<br>0 admissible full-rank incidences, 0 rank-two affine fibres with a nonempty intersection (nonzero pairwise distinct idempotents). The predicates in the Julia code include guards at original denominator poles. |
| Theorem 2.4(5) (p. 208) | P1 commutes with P2,P3; finite comparison assumes all three commute; u=1−x,v=1−y<br>Guards 2a+b+c=1,b+c≠1,c≠1. For every occupied binary row: uz(1−y)=0; c(b−2a)uz=b(1−b)uy; 2cxyz=(1+a)xy; bcxvz=a(a−1)xv. | **commuting restriction**<br>1 admissible full-rank incidences, 3 rank-two affine fibres with a nonempty intersection (nonzero pairwise distinct idempotents). The predicates in the Julia code include guards at original denominator poles. |
| Theorem 2.4(6) (p. 209) | P1 commutes with P2,P3; finite comparison assumes all three commute; u=1−x,v=1−y<br>Guards a≠1/2,1,b=−1,c=1. For every occupied binary row: 2xyz=(2−a)xy; uy(1−z)=0; 2xvz=(1−a)xv. | **commuting restriction**<br>2 admissible full-rank incidences, 2 rank-two affine fibres with a nonempty intersection (nonzero pairwise distinct idempotents). The predicates in the Julia code include guards at original denominator poles. |
| Theorem 2.4(7) (p. 209) | P1 commutes with P2,P3; finite comparison assumes all three commute; u=1−x,v=1−y<br>Guards a≠−1/2,−1,b=c=1. For every occupied binary row: yz=xyz; 2xyz=−axy; 2xvz=a(1−a)xv. | **commuting restriction**<br>2 admissible full-rank incidences, 0 rank-two affine fibres with a nonempty intersection (nonzero pairwise distinct idempotents). The predicates in the Julia code include guards at original denominator poles. |
| Theorem 2.4(8) (p. 209) | P1 commutes with P2,P3; finite comparison assumes all three commute; u=1−x,v=1−y<br>Guards 2a+b≠0,a+b≠0,b≠±1,c=1. For every occupied binary row: uy=0; 2xyz=(1−a−b)y; 2xvz=(1−a)xv. | **commuting restriction**<br>0 admissible full-rank incidences, 0 rank-two affine fibres with a nonempty intersection (nonzero pairwise distinct idempotents). The predicates in the Julia code include guards at original denominator poles. |
| Theorem 2.4(9) (p. 209) | P1 commutes with P2,P3; finite comparison assumes all three commute; u=1−x,v=1−y<br>Guards 2a+b≠0,b+c=1. For every occupied binary row: c(2a+c−1)vz=a(1−a)xv; uy(1−z)=0; c(2a+b)xyz=(a+b)(1−a−b)xy (2a+c≠1). | **commuting restriction**<br>4 admissible full-rank incidences, 6 rank-two affine fibres with a nonempty intersection (nonzero pairwise distinct idempotents). The predicates in the Julia code include guards at original denominator poles. |
| Theorem 2.4(10) (p. 209) | P1 commutes with P2,P3; finite comparison assumes all three commute; u=1−x,v=1−y<br>Guards 2a+b+c≠1,2a+2b+c≠1,b+c≠1,c≠1. For every occupied binary row: c(2a+c−1)xvz=a(1−a)xv; c(2b+c−1)uz=b(1−b)uy; uz(1−y)=0; c(2a+2b+c−1)xyz=(a+b)(1−a−b)xy (2a+c≠1). | **commuting restriction**<br>2 admissible full-rank incidences, 6 rank-two affine fibres with a nonempty intersection (nonzero pairwise distinct idempotents). The predicates in the Julia code include guards at original denominator poles. |
| Theorem 2.4(11) (p. 209) | P1 commutes with P2,P3; finite comparison assumes all three commute; u=1−x,v=1−y<br>Guards a=1,b=−1,c=1. For every occupied binary row: uy(z−1)=0; xvz=0. | **commuting restriction**<br>14 admissible full-rank incidences, 1 rank-two affine fibres with a nonempty intersection (nonzero pairwise distinct idempotents). The predicates in the Julia code include guards at original denominator poles. |
| Theorem 2.4(12) (p. 209) | P1 commutes with P2,P3; finite comparison assumes all three commute; u=1−x,v=1−y<br>Guards a=−1,b=c=1. For every occupied binary row: yz=xyz=xz−xv. | **commuting restriction**<br>14 admissible full-rank incidences, 1 rank-two affine fibres with a nonempty intersection (nonzero pairwise distinct idempotents). The predicates in the Julia code include guards at original denominator poles. |
| Theorem 2.4(13) (p. 209) | P1 commutes with P2,P3; finite comparison assumes all three commute; u=1−x,v=1−y<br>Guards a+b=0,b≠±1,c=1. For every occupied binary row: uy=0; 2b(xyz−xz)+a(a−1)xv=0. | **commuting restriction**<br>0 admissible full-rank incidences, 0 rank-two affine fibres with a nonempty intersection (nonzero pairwise distinct idempotents). The predicates in the Julia code include guards at original denominator poles. |
| Theorem 2.4(14) (p. 209) | P1 commutes with P2,P3; finite comparison assumes all three commute; u=1−x,v=1−y<br>Guards a=−1,b=2,c=−1. For every occupied binary row: 2vz=−xv; uy(1−z)=0. | **commuting restriction**<br>1 admissible full-rank incidences, 1 rank-two affine fibres with a nonempty intersection (nonzero pairwise distinct idempotents). The predicates in the Julia code include guards at original denominator poles. |
| Theorem 2.4(15) (p. 209) | P1 commutes with P2,P3; finite comparison assumes all three commute; u=1−x,v=1−y<br>Guards a+b=1,b≠2,c=−1. For every occupied binary row: 2bxvz=a(1−a)xv; uz(1−y)=0; 2uyz=buy. | **commuting restriction**<br>1 admissible full-rank incidences, 1 rank-two affine fibres with a nonempty intersection (nonzero pairwise distinct idempotents). The predicates in the Julia code include guards at original denominator poles. |
| Theorem 2.4, uncovered full-rank witness (p. 208–209) | Three nonzero distinct commuting idempotents; abc≠0<br>S={010,100,111}, (a,b,c)=(1,1,−2). Output is diag(1,1,0). | **omitted here; covered elsewhere in same paper**<br>Only (5) meets the coefficient guards; its equation 2cxyz=(1+a)xy fails at 111. Theorem 2.1(iii) applies. |
| Theorem 2.4, affine comparison (p. 208–209) | Same restricted finite-dimensional sector<br>For every admissible rank-two assigned basis the coefficients form the affine line c=c0+t(c1−c0) off the coordinate hyperplanes. The incidence table gives the exact root/nonroot sets for each printed clause and its complement. | **partial coverage by printed union**<br>12 admissible fibres; 9 have a nonempty uncovered parameter subset. No numerical parameter sampling. |

</details>

### Theorem 2.5

| Published item and page | Hypotheses and calculated result | Comparison and evidence |
|---|---|---|
| Theorem 2.5(1) (p. 211–212) | Nonzero P^m=P, Q^n=Q, PQ=0, m,n≥3; finite commuting restriction<br>All joint rows obey xy=0. Blocks with x≠0 carry y=0, and the x=0 blocks carry arbitrary allowed y. | **commuting restriction**<br>Source assumes only PQ=0 and permits nontrivial off-diagonal mixing. |
| Theorem 2.5(2) (p. 212) | Same hypotheses; a,b≠0<br>On xy=0 the group-inverse row is a⁻¹x# if x≠0, b⁻¹y# if y≠0, and 0 otherwise. | **commuting restriction**<br>Both terms equal the row evaluation of equation (2). |
| Theorem 2.5(3), kernel and range (p. 212) | Same hypotheses<br>The kernel is the 00 space. The range is the algebraic sum of the active x and y spaces. | **commuting restriction**<br>The finite row comparison recovers (13). |
| Theorem 2.5(3), invertibility (p. 212–213) | Same hypotheses<br>Invertible iff row 00 is absent, equivalently Q restricted to ker P is invertible. Both P+Q and P−Q then qualify. | **qualification to printed formula**<br>The printed QP^π on all H is singular for nonzero P; P=diag(1,0),Q=diag(0,1) separates these readings. The proof identifies Q0. |

### Theorem 2.6

| Published item and page | Hypotheses and calculated result | Comparison and evidence |
|---|---|---|
| Theorem 2.6(1) (p. 213) | Commuting m-potents with x^(m−1)y=y^(m−1)x<br>At any shared nonzero row x=y. The Drazin inverse is the reciprocal on ax+by≠0 and zero elsewhere. | **commuting restriction**<br>The paper permits a triangular operator pair. |
| Theorem 2.6(2) (p. 213–214) | Same commuting restriction, a,b≠0,a+b≠0<br>The positive P block aP2+bQ2 is always invertible (row images ax or (a+b)x). To invert the whole sum one must also exclude row 00. | **printed block differs from proof**<br>For P=diag(1,1,0), Q=diag(1,0,0), m=3, a=b=1 the restricted sum is invertible but Q is zero on ker P. The proof compares the whole sum with Q1. |

### Theorem 3.1

| Published item and page | Hypotheses and calculated result | Comparison and evidence |
|---|---|---|
| Theorem 3.1(i) (p. 214) | Three commuting idempotents; polynomial with constant, linear, pair and triple terms<br>Evaluate the eight monomials on each occupied binary row. Invertible iff the evaluated scalar never vanishes; then take its reciprocal. | **matched**<br>This is linear in the eight lifted coefficients at fixed support. |
| Theorem 3.1(ii) (p. 214) | Same polynomial<br>Use reciprocal on nonzero values and zero on all other occupied blocks. | **matched**<br>The diagonal calculus recovers the group inverse. |

### Theorem 3.2

| Published item and page | Hypotheses and calculated result | Comparison and evidence |
|---|---|---|
| Theorem 3.2, spectral coefficients (p. 215) | n commuting idempotents<br>For f(x)=Σ_J a_J Π_{j∈J} x_j, the canonical row value is f(x)=Σ_{J⊆supp x} a_J. Values on missing blocks are immaterial to the operator. | **matched on occupied support**<br>If a projection E_i is zero, its scalar is not determined by the identity Φ=Σλ_iE_i alone; choose a sentinel there as in Theorem 3.1. |
| Theorem 3.2(i) (p. 215) | Same Boolean polynomial<br>Invertible iff f(x)≠0 on every occupied x (or use a nonzero sentinel on absent atoms). | **matched with missing-block convention**<br>Rowwise nonzero test and reciprocals. |
| Theorem 3.2(ii) (p. 215) | Same Boolean polynomial<br>f(x)# on occupied rows gives the group inverse, with 0#=0. | **matched**<br>The choice of scalar on absent blocks has no effect. |

### Theorem 3.3

| Published item and page | Hypotheses and calculated result | Comparison and evidence |
|---|---|---|
| Theorem 3.3(1) (p. 215) | Commuting m- and n-potents, general Hilbert space<br>Group occupied rows by x=λ. Second-coordinate eigenvalues in that block are precisely the fiber {y:(λ,y)∈S}. | **matched on finite matrix sector**<br>No requirement that all possible y appear together with every λ. |
| Theorem 3.3(2) (p. 215) | Same hypotheses; bivariate polynomial ψ<br>For every (x,y)∈S, check ψ(x,y)^k=ψ(x,y). | **matched on finite matrix sector**<br>Lifted rows use monomials x^i y^j. |
| Theorem 3.3(3) (p. 215) | Same polynomial<br>Always group-invertible; full inverse iff no occupied scalar evaluation vanishes. | **matched on finite matrix sector**<br>Reciprocal and zero-on-zero convention. |

### Related statements

| Published item and page | Hypotheses and calculated result | Comparison and evidence |
|---|---|---|
| Remarks following Theorem 3.3 (1) (p. 216–218) | Commuting potent operators<br>Two tripotents: nine possible signed/zero rows; use ψ(x,y). | **matched on finite matrix sector**<br>These are dimensions of the ambient row grid, not counts of characterizations. |
| Remarks following Theorem 3.3 (2) (p. 218–219) | Commuting potent operators<br>Three tripotents: 27 possible signed/zero rows; use ψ(x,y,z). | **matched on finite matrix sector**<br>These are dimensions of the ambient row grid, not counts of characterizations. |
| Remarks following Theorem 3.3 (3) (p. 219–220) | Commuting potent operators<br>Two quadripotents: 16 possible joint rows in ({0}∪U3)²; use ψ(x,y). | **matched on finite matrix sector**<br>These are dimensions of the ambient row grid, not counts of characterizations. |
| Remarks following Theorem 3.3 (4) (p. 220) | Commuting potent operators<br>General exponents: at most Π m_i joint rows; use polynomial evaluation on those actually present. | **matched on finite matrix sector**<br>These are dimensions of the ambient row grid, not counts of characterizations. |

[All publications](../README.md) · [Archived calculations and verification files](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/b5d17b2f5de0a53d400b6be38e063779aa4aba2a/backup/literature/2012-deng-cvetkovic-ilic-wei/README.md#evidence)
