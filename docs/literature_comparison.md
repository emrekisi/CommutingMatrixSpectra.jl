# Supplementary Appendix B. Published coefficient conditions on the joint support

This appendix accompanies *Prescribed spectra of linear combinations of commuting diagonalizable matrices*. Section 4 of the article summarizes eight publications. The index gives the hypotheses and a calculation for each finding. It also records a ninth comparison, the two coefficient triples listed in Theorem 3(j″) of Kişi and Özdemir (2018). The [complete proofs (PDF)](literature_comparison.pdf), [LaTeX source](literature_comparison.tex) and [concordance of 20 publications (Excel)](Literature_Concordance.xlsx) are available separately.

For commuting diagonalizable inputs, let $R$ be the set of joint eigenvalue rows that actually occur. A coefficient vector $c$ gives a sum with spectrum in $\Sigma$ exactly when $\rho c\in\Sigma$ for every $\rho\in R$. Each published alternative is tested with one choice of signs, indices and coefficients held fixed across all rows. A valid sum outside every alternative disproves necessity. An alternative that accepts a sum with an eigenvalue outside the target disproves sufficiency.

## Published results and witnesses

| Publication and item | Finding on the stated inputs | Calculation |
|---|---|---|
| [Baksalary and Benítez (2008)](https://doi.org/10.1016/j.camwa.2008.05.019), Theorem 3 | A commuting, linearly independent pair of hypergeneralized projectors gives another such projector for coefficients $(1+\omega,-1)$, where $\omega=e^{2\pi i/3}$. Both coefficients have cube $-1$, ruling out (i)–(v). The required matrix in (vi) is nonnormal. | [Explicit two-by-two matrices and normality test](literature_comparison.tex#L122-L130) |
| [Xu and Xu (2012)](https://doi.org/10.1016/j.laa.2012.05.035), original Theorem 2.3 | If $T_1=T_2$ is an involution and $T_3$ is a commuting nonzero singular tripotent, the coefficients $(u,-u,\pm1)$ give $\pm T_3$ for every $u\ne0$. The original items allowing $T_1=T_2$ require $c_1+c_2=\pm1$. A [corrigendum](https://doi.org/10.1016/j.laa.2015.03.009) appeared in 2015. Kişi and Özdemir give this family explicitly in Theorem 2(e′) (2018, p. 70). | [Cancellation calculation](literature_comparison.tex#L104) |
| [Tošić (2014)](https://doi.org/10.1016/j.amc.2014.01.110), Theorem 3.5(ii) and final remark | For nonzero complementary idempotents $P,Q$, the sum $tI+bP+cQ$ is involutive exactly when $t+b,t+c\in\{-1,1\}$. The unlisted choice $(3,-2,-4)$ gives $P-Q$. If a common kernel is present under the theorem’s hypotheses, it imposes $t=\pm1$ and recovers the two printed triples. | [Both support cases](literature_comparison.tex#L89-L96) |
| [Uç, Özdemir and Özban (2015)](https://doi.org/10.1080/03081087.2014.922967), Corollaries 2.8(1) and 2.9(1) | For a nonscalar involution $P$ and $Q=-P$, the sum is $(a-b)P$. It is idempotent precisely for $a=b$, and involutive precisely for $a-b=\pm1$. For example, $2P+Q=P$. Both conditions already follow from Theorem 2.3(2) of the same paper. | [Eigenvalues on both eigenspaces](literature_comparison.tex#L100) |
| [Xu (2015)](https://doi.org/10.1080/03081087.2014.966646), Theorem 2.4 | The diagonal involutions with diagonals $(1,1,-1)$ and $(1,-1,1)$ have mean $\operatorname{diag}(1,0,0)$. None of the eleven alternatives covers the pair. The denominator in the proof of case (11) vanishes at $c_1=c_2=1/2$. | [Check of all eleven alternatives](literature_comparison.tex#L98) |
| [Kişi and Özdemir (2018)](https://www.mathos.unios.hr/mc/index.php/mc/article/download/2310/523), Theorem 3(j″), pp. 70–71 | For the same inputs and the same choice of signs, the identity holds for a listed coefficient triple whose sum has eigenvalue 2. | [Both coefficient triples evaluated below](#two-coefficient-triples) |
| [Kişi, Sarduvan, Özdemir and Kalaycı (2021)](https://doi.org/10.1515/spma-2020-0138), Theorems 4–7 | The findings concern duplicated blocks, interchanged roots of unity, sign choices and coverage of the printed lists. On one four-row support, all 14 admissible triples are omitted by Theorem 6 and recovered by Remark 3. | [Comparison by theorem](#the-2021-classifications) |
| [Petik, Özdemir and Gökmen (2022)](https://doi.org/10.55730/1300-0098.3338), Theorem 2.7 | The polynomial with roots $\{1,2,4\}$ annihilates $A=4I_2$, which attains only the root 4. With $B=\operatorname{diag}(0,1)$ the sum has spectrum $\{4,5\}$. Every printed case requires a second cubic root to reach the target, so all root orderings miss this sum. | [Example and attained-root hypotheses](literature_comparison.tex#L120) |
| [Demirkol and Ünlütürk (2025)](https://doi.org/10.3390/axioms14110848), Theorem 8 | The printed $c_2$ misses a quadratic sum under all 36 root orderings. Using $c_2$ from equation (7) and $w_i-r_1$ in (25), 55 of the 65 indexed choices are sufficient, two are inconsistent and eight admit counterexamples. | [Missed sum](literature_comparison.tex#L193-L198) and [count by indexed choice](literature_comparison.tex#L207-L217) |

## Two coefficient triples

Put $P=\operatorname{diag}(1,0)$ and $(T_1,T_2,T_3)=(I_2,-P,I_2-P)$. These matrices commute, $T_1$ is involutive, and $T_2,T_3$ are nonzero singular tripotents. For $i=2$, $j=3$ and all three signs positive, the matrix identity of (j″) reduces to $I_2-P-(I_2-P)=0$. The two coefficient triples have different consequences.

| Coefficients $(c_1,c_2,c_3)$ | Sum $T$ | $T^3-T$ |
|---|---|---|
| $(-1/2,1/2,1/2)$, used in the proof on p. 75 | $-P$ | $0$ |
| $(1/2,-3/2,1/2)$, listed in the same item on p. 71 | $I_2+P=\operatorname{diag}(2,1)$ | $6P$ |

The second row disproves the sufficiency of the printed identity for that triple. [Proof in this appendix](literature_comparison.tex#L102) · [Original statement, p. 71](https://www.mathos.unios.hr/mc/index.php/mc/article/download/2310/523#page=11)

## The 2021 classifications

The labels (d1)–(d47) and (e1)–(e14) in our catalogue refer to [Supplementary Appendix A (PDF)](coefficient_families.pdf). Published item labels below refer to the 2021 paper.

| Item | Result of the comparison |
|---|---|
| Theorem 4, two cubic inputs | Items (a22) and (a24) print the same support. Of 270 listed coefficient pairs, 248 satisfy the two printed block conditions identically in the roots. Correcting the second block of (a22) restores the missing support and raises the count to 257. [Block correction and the remaining seven items](literature_comparison.tex#L221) |
| Theorem 5, proportional quadripotents | If $Q_1=uQ_2$, where $u^3=1$ and $Q_2\ne0$, the exact condition is $uc_1+c_2\in\{0,1,\omega,\omega^2\}$. The printed cases for $u=\omega$ and $u=\omega^2$ interchange the two roots. [Corrected conditions and scalar counterexample](literature_comparison.tex#L223) |
| Theorem 6, three tripotents | Some fixed-order discrepancies disappear after a signed permutation. The four-row support of our case (d30) is different. Its 14 admissible triples all lie outside the 31 printed cases under every signed permutation. Two square subsystems each give 18 triples and their intersection gives exactly the 14. [Sign error in (d5) and four-row witness](literature_comparison.tex#L106-L118) · [Sign choices in (d31)](literature_comparison.tex#L225) |
| Theorem 7, four involutions | With all three permitted directions present in the published (e5), 19 of the 27 admissible triples appear. Four sign-pair corrections give all 27. On the five- to seven-row supports of our cases (e10)–(e14), all 560 admissible support–coefficient pairs match a published (e8) or (e9) after a signed permutation. [List corrections and full-support comparison](literature_comparison.tex#L227-L235) |

For four quadratic inputs and generic labelled roots, 2,492 of the 2,516 candidate systems with one to four rows admit solutions with all four coefficients nonzero. On the 912 feasible five-row systems and the 168 feasible six-row systems, the intersections prescribed by Remark 3 reproduce the same coefficient sets. [Counts and scope of the comparison](literature_comparison.tex#L239)

## Reproducing the comparisons

From the repository root, run the following command with Julia. The argument names the directory for the generated tables and verification logs.

~~~sh
julia --project=. scripts/literature/verify.jl OUTPUT_DIRECTORY
~~~

[Verification program](../scripts/literature/verify.jl) · [Additional case files for the 2022 and 2025 papers](../literature/README.md) · [Agreements with earlier two- and three-input classifications](literature_comparison.tex#L36-L81)
