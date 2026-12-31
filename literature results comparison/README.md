# Comparison with published results

We compare our results with those of 20 papers on linear combinations of matrices. In each case, we consider commuting matrices in finite dimensions and retain the hypotheses of the corresponding result.

For seven papers, we recover all admissible coefficients in the cases considered. For the remaining thirteen papers, we obtain further coefficient tuples, families or joint supports. A joint support consists of the joint eigenvalue rows that occur for the given matrices.

Table 1 in Section 3.4 gives examples from nine of the thirteen papers. The first example is over a field of characteristic two. The other eight are over the complex numbers.

## How to read the comparisons

| Mark | Meaning |
| --- | --- |
| \* | Every system in the group has more equations than unknown coefficients. |
| † | The cited list omits a solution, a family of solutions or a joint support under the stated hypotheses. |
| ‡ | The complete solution set requires more equations than unknown coefficients. Individual solutions may already occur in smaller systems. |

For example, in the comparison with Coll and Thome (2003), system 7 has three equations in two unknowns. Both solutions occur in Theorem 1(a). Thus, Group 4 carries only an asterisk.

A dagger beside a group may refer to a single member. In the comparison with Uç, Özdemir and Özban (2015), only system 2 of Group K1 satisfies the hypotheses of Corollary 2.9.

## All valid commuting solutions recovered (7)

| Paper | Published result | Scope of the comparison |
| --- | --- | --- |
| [Coll and Thome (2003)](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/2003,%20Oblique%20projectors%20and%20group%20involutory%20matrices.md) | Theorem 1(a) | We recover all pairs for distinct commuting idempotents. |
| [Baksalary et al. (2004)](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/2004,%20A%20note%20on%20linear%20combinations%20of%20commuting%20tripotent%20matrices.md) | Theorem and Corollaries 1–2 | We recover the tripotent case and both specializations. |
| [O. M. Baksalary (2004)](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/2004,%20Idempotency%20of%20linear%20combinations%20of%20three%20idempotent%20matrices,%20two%20of%20which%20are%20disjoint.md) | Theorems 1–3 | We recover the commuting cases with $P_2P_3=0$. |
| [Baksalary and Baksalary (2006)](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/2006,%20When%20is%20a%20linear%20combination%20of%20two%20idempotent%20matrices%20the%20group%20involutory%20matrix.md) | Theorem (a1)–(a9) | The list also covers equal idempotents. |
| [Baksalary and Benítez (2007)](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/2007,%20Idempotency%20of%20linear%20combinations%20of%20three%20idempotent%20matrices,%20two%20of%20which%20are%20commuting.md) | Theorem 1 | Theorems 2–5 require noncommuting inputs. |
| [Özdemir et al. (2009)](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/2009,%20On%20idempotency%20and%20tripotency%20of%20linear%20combinations%20of%20two%20commuting%20tripotent%20matrices.md) | Theorems 2.1–2.2 and their corollaries | We recover the coefficient pairs for both targets. |
| [Uç, Petik and Özdemir (2016)](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/2016,%20The%20generalized%20quadraticity%20of%20linear%20combinations%20of%20two%20commuting%20quadratic%20matrices.md) | Theorems 2.1–2.2 and Corollary 2.3 | We recover all admissible pairs. Theorem 2.2(iv.c) also requires $c_4=0$. |

## Additional solutions or supports (13)

| Paper | Published result | What the comparison shows |
| --- | --- | --- |
| [Baksalary and Baksalary (2000)](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/2000,%20Idempotency%20of%20linear%20combinations%20of%20two%20idempotent%20matrices.md) | Theorem (a) | The pair $(1,1)$ admits a further joint support in characteristic two. |
| [Baksalary, Baksalary and Styan (2002)](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/2002,%20Idempotency%20of%20linear%20combinations%20of%20an%20idempotent%20matrix%20and%20a%20tripotent%20matrix.md) | Reduction on p. 22 | The cases $B=A$ and $B=-A$ give additional families. |
| [Baksalary and Benítez (2008)](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/2008,%20On%20linear%20combinations%20of%20two%20commuting%20hypergeneralized%20projectors.md) | Theorem 3(vi) | Both row values can be nonzero when $H_1^2H_2$ is nonnormal. |
| [Sarduvan and Özdemir (2008)](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/2008,%20On%20linear%20combinations%20of%20two%20tripotent,%20idempotent,%20and%20involutive%20matrices.md) | Theorem 2.5(a) | $P_1=P_2=I$ gives the two lines $a+b=\pm1$. |
| [Deng et al. (2012)](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/2012,%20Properties%20of%20the%20combinations%20of%20commutative%20idempotents.md) | Theorems 2.3–2.4 | We obtain the disjoint case and additional triples for the stated order of the inputs. |
| [Xu and Xu (2012)](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/2012,%20Tripotency%20of%20a%20linear%20combination%20of%20two%20involutory%20matrices%20and%20a%20tripotent%20matrix%20that%20mutually%20commute.md) | Theorem 2.3 and the 2015 corrigendum | We obtain cancellation families and 18 further reduced systems. |
| [Tošić (2014)](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/2014,%20On%20some%20linear%20combinations%20of%20commuting%20involutive%20and%20idempotent%20matrices.md) | Theorems 3.3–3.5 | Absent spectral blocks give additional families, including four for complementary idempotents. |
| [Petik, Uç and Özdemir (2015)](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/2015,%20Generalized%20quadraticity%20of%20linear%20combination%20of%20two%20generalized%20quadratic%20matrices.md) | Corollary 2.5 | Equal idempotents and zero inputs give further families. |
| [Xu (2015)](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/2015,%20On%20the%20idempotency,%20involution%20and%20nilpotency%20of%20a%20linear%20combination%20of%20two%20matrices.md) | Theorem 2.4 | Eight systems admit further pairs with entries $\pm1/2$. |
| [Uç, Özdemir and Özban (2015)](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/2015,%20On%20the%20quadraticity%20of%20linear%20combinations%20of%20quadratic%20matrices.md) | Corollaries 2.8–2.9 | Opposite involutions give three lines. |
| [Kişi et al. (2021)](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/2021,%20On%20the%20spectrum%20of%20linear%20combinations%20of%20finitely%20many%20diagonalizable%20matrices%20that%20mutually%20commute.md) | Theorems 4–7 | We distinguish corrections to formulas from additional branches. Remark 3 gives the required intersections. |
| [Petik, Özdemir and Gökmen (2022)](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/2022,%20Notes%20on%20the%20quadraticity%20of%20linear%20combinations%20of%20a%20cubic%20matrix%20and%20a%20quadratic%20matrix%20that%20commute.md) | Theorem 2.7 and Corollary 2.11 | Absent roots give two further pairs in the example. Scalar inputs give additional lines. |
| [Demirkol and Ünlütürk (2025)](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/2025,%20On%20quadraticity%20of%20linear%20combinations%20of%20two%20essentially%20cubic%20matrices%20that%20commute.md) | Theorem 8 | The printed coefficient excludes $(1,2)$ in all 36 root orders. We also give a counterexample to (11). |

## Reading the catalogues

The row and system numbers refer to the catalogue on the page concerned. For instance, $4_{(1,2)}$ denotes system 4, which consists of equations 1 and 2. If a page contains several catalogues, S6 denotes Group 6 of catalogue S.

The coefficients are nonzero complex numbers unless another field is specified. We first determine the solutions for the prescribed spectra and then impose the additional hypotheses of the published result.

<details>
<summary>Equations, groups and counts</summary>

A joint eigenvalue row $x$ imposes the condition $\sum_j x_jc_j\in\Gamma$. We use only rows whose joint eigenspaces are nonzero. If $0\in\Gamma$, the zero row imposes no restriction. Otherwise, its presence precludes a solution. For an essential input, all the prescribed roots must occur.

We number the nonempty sets of row indices first by size and then in lexicographic order. For fixed spectra, Algorithm 1 uses row reduction and intersections. Algorithm 2 uses closures to group the systems.

| Notation | Meaning |
| --- | --- |
| $F(S)$ | All admissible coefficient tuples for the rows indexed by $S$. |
| ZMC | Systems with at least one zero column. Such a column corresponds to a zero input. |
| NS | Systems with no admissible coefficient tuple. A system may belong to both ZMC and NS. |
| $\tau$ | The transformation taking the solutions of the representative to those of a member. |

For example, systems 4 and 5 of the 2000 comparison belong to Group 2. The transformation $\tau=(2,1)$ takes $(1,-1)$ to $(-1,1)$. A negative index changes the sign of the selected coefficient. For quadripotent inputs, a coefficient may also be multiplied by a cube root of unity.

The count of feasible systems includes those with a zero column. We exclude these systems from the displayed groups. Both percentages refer to all groups in the catalogue. The first counts groups in which every system is overdetermined. The second counts groups containing at least one such system.

</details>

## Reading the comparison tables

Each row relates a published alternative to the corresponding systems and groups. An additional solution satisfies the hypotheses but is absent from the indicated list. A counterexample to sufficiency satisfies the printed conditions but fails to give the required matrix property.

<details>
<summary>Conventions used in the tables</summary>

Ranges include both endpoints. A dot separates corresponding lists of groups and systems. A dash indicates that an entry does not apply. The member tables give the individual correspondences.

For variable roots, the local labels identify types of joint support. Counts for a fixed choice of roots apply to that choice only. We indicate the scope of each comparison when a paper also treats noncommuting inputs, approximate commutation or operators on more general spaces.

The 2021 comparison specifies the order of the inputs and the sign conventions. The 2025 comparison distinguishes a common block decomposition from independent similarities. Page numbers refer to the copies examined, including the separately paginated versions of two papers published in 2015.

</details>

[Main Results](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/main%20results/README.md) · [Julia Implementation](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/README.md) · [Repository](https://github.com/emrekisi/CommutingMatrixSpectra.jl)
