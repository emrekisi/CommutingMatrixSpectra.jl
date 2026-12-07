# Joint rows in Theorems 6 and 7

Kişi, Sarduvan, Özdemir and Kalaycı, *Special Matrices* 9 (2021), 305–320, DOI [10.1515/spma-2020-0138](https://doi.org/10.1515/spma-2020-0138). The source uses bars for a choice of signs. A single choice applies to the coefficients and to every occupied matrix row.

From the root of CommutingMatrixSpectra.jl, run

~~~sh
julia --project=. scripts/literature/signed_review/verify.jl OUT
~~~

Julia recreates the earlier three-tripotent source transcription in a temporary directory. If the earlier audit has already run, append the path to its d_review.tsv. Its companion th6_uncovered.tsv must be in the same directory. The branch predicates and signed coefficient lists are read from that audit. The present solver evaluates the witnesses and transported predicates independently and counts the denominator by a separate support-first enumeration. The four-involution solver uses the three original coefficient lists in finite2021/e_values.tsv and the catalogue row indices in finite2021/de_catalog.tsv.

## Three commuting tripotents

A support contains projective rows in {−1,0,1}³. Opposite directions impose the same scalar constraint, and support multiplicities do not affect the result. The counts below restrict to supports on which all three input matrices are nonzero. For a support with a row basis of rank r, an assignment of ternary values on that basis determines an affine coefficient space of dimension 3−r. A surviving space excludes its intersections with the coordinate-zero hyperplanes. Each count uses a pair consisting of a labelled support and such a space. Containment means that the entire surviving component is contained in the source union. Over the complex field, such a component cannot be covered by finitely many proper subspaces.

| Reading | Contained in source | Missed lines | Missed points | Affected labelled supports |
|---|---:|---:|---:|---:|
| Printed index and sign conventions | 8,102 of 8,260 | 54 | 104 | 47 |
| Permute every item consistently, retaining its printed sign choices | 8,150 | 6 | 104 | 31 |
| Also allow the unbarred coefficient/input in equal-column clauses to change sign together | 8,156 | 0 | 104 | 28 |

These 8,260 components lie on 1,866 feasible labelled supports. The last 104 points consist of 56 on four supports in the manuscript orbit (d30), and 48 on 24 supports in (d31). The row set {(1,1,1),(1,0,−1),(1,−1,0),(0,1,−1)} with c=(1,1,1)/3 belongs to (d30). Its levels are (1,0,0,0). Its rank excludes the twelve relation-type clauses. Only (d20) lists a vector with three magnitudes 1/3, and the only such pair is ±(1,1,1)/3. The signs must agree, and one difference row becomes ±(0,1,−1) after any permutation. The source cubic at (0,1,−1) equals −6. This witness therefore survives even the fourth, unrestricted coordinated-sign reading of each individual item. Remark 3 of the source explains intersections of smaller systems beyond three blocks.

In (d5), with T₃=T₁+2T₂, put u=c₁+c₃ and v=c₂+2c₃. When both projective directions occur the exact test is u,u−v∈{−1,0,1}. The incorrect pairs ±(1,−1) and ±(−1,2) must be replaced by ±(1,1) and ±(1,2). For T₁=I₂, T₂=diag(0,−1), T₃=T₁+2T₂ and c=(−1,−5,2), printed (d5) accepts the levels (1,2). On the two-row example with levels (−1,0) and c=(5,2,−3), reindexing (T₂,T₃,T₁) and negating its first input/coefficient gives a valid (d4) pair (1/2,−1/2).

## Four commuting involutions

The eight row directions in hexadecimal bit order from least to most significant are ++++, +++−, ++−+, ++−−, +−++, +−+−, +−−+, +−−−. For each canonical source item the maximal set of rows satisfying its matrix identity is realized by diagonal commuting involutions. The full sets meet the source’s column inequalities. Counts of signed options below include both overall signs and count zero once.

| Printed item | Manuscript generator orbit | Directions permitted by matrix condition | Printed signed options | Options valid on the full permitted support |
|---|---|---:|---:|---:|
| e1 | e1 | 1 | 3 | 3 |
| e2 | e2 | 2 | 6 | 6 |
| e3 | e3 | 2 | 9 | 9 |
| e4 | e4 | 4 | 12 | 4 |
| e5 | e5, with the sign correction below | 3 | 27 | 19 |
| e6 | e8 | 4 | 4 | 4 |
| e7 | e6 | 4 | 24 | 24 |
| e8 | e7 | 5 | 16 | 8 |
| e9 | e9 | 7 | 48 | 2 |

In (e5) take P₄=P₁+P₂+P₃ and (u,v,w)=(c₁+c₄,c₂+c₄,c₃+c₄). The full support gives values a=u+v−w, b=u−v+w, d=u−v−w, and (u,v,w)=(a+b,a−d,b−d)/2. Four of the printed signed pairs, represented by (−1,1,1), (−1,1/2,1/2), (−1/2,1,1/2), (−1/2,1/2,1), must have their first coordinates negated while retaining the overall sign. There are eight omitted and eight spurious signed triples.

All 92 labelled supports of sizes five to seven have rank four. Assigning all 81 ternary vectors to a row basis and filtering the remaining rows and the zero-coordinate hyperplanes gives 560 support–point pairs. Testing (e8) and (e9) with every simultaneous signed permutation recovers all 560. Of these, 96 are in (e8) alone, 176 in (e9) alone, and 288 in both. The five catalogue orbits distinguish complete feasible coefficient sets. These pointwise recoveries are compatible with the minimum of five, six or seven defining rows.

## Tables

| File | Contents |
|---|---|
| tripotent_witnesses.tsv | All accepted source items for five diagonal examples under the three readings and the unrestricted signed-permutation stress test |
| d30_minimum.tsv | Four coefficient witnesses showing that the deletion of any defining row weakens its complete classification |
| d5_effective_pairs.tsv | Membership in the printed and corrected two-row effective coefficient sets |
| th6_union_counts.tsv | Coverage denominators, lines, points and supports for the three readings |
| th6_alternative_readings.tsv | Exact affine origin, directions and clause containment under each reading, for the 158 components omitted literally |
| th6_remaining_orbits.tsv | The split of the 104 remaining isolated incidences across manuscript (d30) and (d31) |
| e5_effective_triples.tsv | Printed and exact effective triples of (e5) |
| th7_crosswalk.tsv | All nine source items with their generator orbits, support sizes and coefficient counts |
| th7_false_positives.tsv | Four concrete cases admitted by their source item, with every scalar output |
| th7_large_orbits.tsv | Exhaustive counts for manuscript (e10)–(e14) and consistently transported source (e8)/(e9) |
| th7_large_support_points.tsv | All 560 labelled large-support coefficient vectors and their matching source items |

The original detailed Theorem 7 audit in invol2021/th7_solutions.tsv covers all 2,876 support–component pairs on 254 feasible supports, including positive-dimensional components. Its global counts are 2,204 with printed indices, 2,812 after consistently relabelling (e8) and (e9), and 2,876 after also allowing any of the four indices on the right-hand side of (e5). They count necessity coverage. The displayed false positives continue to disprove sufficiency.
