# Tripotency of a linear combination of two involutory matrices and a tripotent matrix that mutually commute

C. Xu, R. Xu. *Linear Algebra Appl. 437, 2091–2109* (2012). [Published paper](https://doi.org/10.1016/j.laa.2012.05.035)

## Our solution

We require $abc\ne0$ and pairwise commutativity. Each normalized row $(x,y,z)$ gives $ax+by+cz\in\{0,\pm1\}$. In V all three matrices are involutions. In S the third is a nonzero singular tripotent, so both a zero and a nonzero last entry must occur. The rows in order are $(1,1,1), (1,1,-1), (1,-1,1), (1,-1,-1)$. For S, the rows in order are $(1,1,1), (1,1,0), (1,1,-1), (1,-1,1), (1,-1,0), (1,-1,-1)$.

| Group | First system retained | Systems | Solutions of that system |
| --- | --- | --- | --- |
| V1 | $1_{(1)}$ | 4 | $a+b+c\in\{-1,0,1\}$ |
| V2 | $5_{(1,2)}$ | 6 | $(a+b,c)\in\{(-1/2,-1/2),(-1/2,1/2),(0,-1),(0,1),(1/2,-1/2),(1/2,1/2)\}$ |
| V3 | $11_{(1,2,3)}$ | 4 | $\pm (1,-1/2,-1/2), \pm (1,-1,-1), \pm (1/2,-1/2,-1), \pm (1/2,-1,-1/2)$ |

| Group | First system retained | Systems | Solutions of that system |
| --- | --- | --- | --- |
| S2 | $7_{(1,2)}$ | 4 | $(a+b,c)\in\{(-1,1),(-1,2),(0,-1),(0,1),(1,-2),(1,-1)\}$ † $a\pm b=0,\ c=\pm1$ |
| S5 | $10_{(1,5)}$ | 4 | $(a+1/2c,b+1/2c)\in\{(-1,0),(-1/2,-1/2),(-1/2,1/2),(0,-1),(0,0),(0,1),(1/2,-1/2),(1/2,1/2),(1,0)\}$ |
| S6 | $22_{(1,2,3)}$ | 2 | $(a+b,c)\in\{(0,-1),(0,1)\}$ † |
| S7 | $23_{(1,2,4)}$ | 8 | $\pm (2,-1,-2), \pm (3/2,-1/2,-1), \pm (3/2,-1/2,-2), \pm (1,-1,-1), \pm (1/2,1/2,-1), \pm (1/2,-1/2,-1)$ |
| S8 | $24_{(1,2,5)}$ | 4 | $\pm (1/2,1/2,-1), \pm (1/2,1/2,-2), \pm (1/2,-1/2,1), \pm (1/2,-1/2,-1)$ |
| S10 | $27_{(1,3,5)}$ | 2 | $\pm (3/4,-1/4,1/2), \pm (3/4,-1/4,-1/2), \pm (1/2,-1/2,1), \pm (1/2,-1/2,-1), \pm (1/4,1/4,1/2), \pm (1/4,1/4,-1/2), \pm (1/4,-3/4,1/2), \pm (1/4,-3/4,-1/2)$ |
| S11 | $42_{(1,2,3,4)}$ | 4 | $\pm (1,-1,-1), \pm (1/2,-1/2,-1)$ † |
| S12 | $43_{(1,2,3,5)}$ | 2 | $\pm (1/2,-1/2,1), \pm (1/2,-1/2,-1)$ † |
| S13 | $45_{(1,2,4,5)}$ | 4 | $\pm (1/2,1/2,-1), \pm (1/2,-1/2,-1)$ † |
| S14 | $46_{(1,2,4,6)}$ | 8 | $\pm (1/2,1/2,-1)$ † |

## Comparison

| Published result · page | Group / system | Condition or comparison |
| --- | --- | --- |
| 2.2 (a) · 2093 | V2 / 5,6,7 | Equal pair. Use signed real values. |
| 2.2 (b) · 2094 | V3 / 11,12,13 | Eight triples per system after correction and permutation. |
| 2.2 (c) | V3 / 14 | Eight triples after correction and permutation. |
| 2.2 (d) | V2 / 8,9,10 | Opposite pair. Use signed real values. |
| 2.2 (e) | V1 / 1 | Equal inputs. |
| 2.2 (f) | V1 / 2,3,4 | One sign reversed. |
| 2.3 (a′) · 2098 | S5 / 13,15 | All nine branches for each orientation. |
| 2.3 (b′) · 2098 | S8 / 35,37 | Add the four triples from Table 1. |
| 2.3 (c′) · 2098 | S10 / 36 | Add four triples. Read the half as a real sign. |
| 2.3 (d′) · 2098 | S5 / 10 | All nine branches. |
| 2.3 (e′) · 2098 | S5 / 17 | All nine branches. |
| 2.3 (f′) · 2099 | S5, S7 / 10,29,31 | Add eight triples on 29,31. On 10 this gives a subset. |
| 2.3 (g′) · 2099 | S5, S7 / 17,38,40 | Add four on 38,40. On 17 this gives a subset. |
| 2.3 (h′) · 2099 | S8 / 24 | Add four triples. |
| 2.3 (i′) · 2099 | S8 / 33 | Add four triples. |
| 2.3 (j′) · 2099 | S5, S7 / 13,15,23,25 | Add four on 23,25. On 13,15 this gives a subset. |
| 2.3 (k′) · 2099 | S5, S7 / 13,15,32,34 | Add four on 32,34. On 13,15 this gives a subset. |
| 2.3 (l′) · 2099 | S10 / 27 | Add four triples. Read the half as a real sign. |
| 2.3 (m′) · 2099 | S2, S6 / 19,21,41 | Partial on 19,21. Fails on 41. |
| 2.3 (n′) · 2099 | S2 / 7 | Four of six branches. |
| 2.3 (o′) · 2099 | S2 / 12 | Four of six branches. |
| No applicable matrix alternative | S6 / 22 and S11–S14 | † All branches on these supports. |

## Verification

The comparison includes [Kişi’s 2015 corrigendum](https://doi.org/10.1016/j.laa.2015.03.009), Tables 1 and 2, p. 212. Write $p=(x+y)/2$, $q=(x-y)/2$. For instance (b′) requires $qz=z^2$, $q\ne\pm z$ as columns, and both relative signs of the first two inputs. This gives rows 2,4,5 or 2,5,6 after interchange. Repeating the test with the printed identities gives the supports above. Solving the three row equations on 35 gives $\pm(1/2,-1/2,-1),\pm(1/2,-1/2,-2)$ and $(t,t,\pm1)$ with $t=\pm1/2$. The latter four are in the corrigendum. With complex coefficients, literal moduli alone in (a),(d),(c′),(l′) do not impose real signs. For example on V5 take $a=b=i/4,c=1/2$.

† On 7,12,19,21 the missing branches have $a+b=0$ for equal inputs and $a-b=0$ for opposite inputs, with $c=\pm1$. On 22 and 41 only these branches survive. In (m′) one must also check the orientation of the third input. On 41 take the three diagonal matrices with diagonals given by columns of rows 4,5,6. The coefficients $(2,1,-1)$ satisfy (m′) but give values $0,1,2$.

† On the 18 supports of S11–S14 no printed alternative applies even after the listed additions. For example 42 has rows 1,2,3,4. With $(1,-1,-1)$ the values are $-1,0,1,1$. The first three rows preclude a fixed alignment with the third input, and the last precludes equality of the first two. Every displayed solution follows by imposing the row tests simultaneously. These comparisons concern the printed lists and the specified corrigendum only.

<details>
<summary>V · systems and coefficient transformations</summary>

The transformation acts on the displayed solution in the group. For example, $(2,-1,3)$ sends $(a,b,c)$ to $(b,-a,c)$. The subscript lists the row indices.

| Group | Map | Systems |
| --- | --- | --- |
| V1 | $(1,2,3)$ | $1_{(1)}$ |
| V1 | $(-1,-2,3)$ | $2_{(2)}$ |
| V1 | $(1,-2,3)$ | $3_{(3)}$ |
| V1 | $(-1,2,3)$ | $4_{(4)}$ |
| V2 | $(1,2,3)$ | $5_{(1,2)}$ |
| V2 | $(1,3,2)$ | $6_{(1,3)}$ |
| V2 | $(3,1,2)$ | $7_{(1,4)}$ |
| V2 | $(3,-1,2)$ | $8_{(2,3)}$ |
| V2 | $(-1,3,2)$ | $9_{(2,4)}$ |
| V2 | $(-1,2,3)$ | $10_{(3,4)}$ |
| V3 | $(1,2,3)$ | $11_{(1,2,3)}$ |
| V3 | $(-1,-2,3)$ | $12_{(1,2,4)}$ |
| V3 | $(1,-2,3)$ | $13_{(1,3,4)}$ |
| V3 | $(-1,2,3)$ | $14_{(2,3,4)}$ |

</details>

<details>
<summary>S · systems and coefficient transformations</summary>

The transformation acts on the displayed solution in the group. For example, $(2,-1,3)$ sends $(a,b,c)$ to $(b,-a,c)$. The subscript lists the row indices.

| Group | Map | Systems |
| --- | --- | --- |
| S2 | $(1,2,3)$ | $7_{(1,2)}$ |
| S2 | $(-1,-2,3)$ | $12_{(2,3)}$ |
| S2 | $(1,-2,3)$ | $19_{(4,5)}$ |
| S2 | $(-1,2,3)$ | $21_{(5,6)}$ |
| S5 | $(1,2,3)$ | $10_{(1,5)}$ |
| S5 | $(1,-2,3)$ | $13_{(2,4)}$ |
| S5 | $(-1,2,3)$ | $15_{(2,6)}$ |
| S5 | $(-1,-2,3)$ | $17_{(3,5)}$ |
| S6 | $(1,2,3)$ | $22_{(1,2,3)}$ |
| S6 | $(-1,2,3)$ | $41_{(4,5,6)}$ |
| S7 | $(1,2,3)$ | $23_{(1,2,4)}$ |
| S7 | $(2,1,3)$ | $25_{(1,2,6)}$ |
| S7 | $(1,-2,3)$ | $29_{(1,4,5)}$ |
| S7 | $(-2,1,3)$ | $31_{(1,5,6)}$ |
| S7 | $(-2,-1,3)$ | $32_{(2,3,4)}$ |
| S7 | $(-1,-2,3)$ | $34_{(2,3,6)}$ |
| S7 | $(2,-1,3)$ | $38_{(3,4,5)}$ |
| S7 | $(-1,2,3)$ | $40_{(3,5,6)}$ |
| S8 | $(1,2,3)$ | $24_{(1,2,5)}$ |
| S8 | $(-1,-2,3)$ | $33_{(2,3,5)}$ |
| S8 | $(1,-2,3)$ | $35_{(2,4,5)}$ |
| S8 | $(-1,2,3)$ | $37_{(2,5,6)}$ |
| S10 | $(1,2,3)$ | $27_{(1,3,5)}$ |
| S10 | $(-1,2,3)$ | $36_{(2,4,6)}$ |
| S11 | $(1,2,3)$ | $42_{(1,2,3,4)}$ |
| S11 | $(-1,-2,3)$ | $44_{(1,2,3,6)}$ |
| S11 | $(1,-2,3)$ | $51_{(1,4,5,6)}$ |
| S11 | $(-1,2,3)$ | $56_{(3,4,5,6)}$ |
| S12 | $(1,2,3)$ | $43_{(1,2,3,5)}$ |
| S12 | $(-1,2,3)$ | $55_{(2,4,5,6)}$ |
| S13 | $(1,2,3)$ | $45_{(1,2,4,5)}$ |
| S13 | $(2,1,3)$ | $47_{(1,2,5,6)}$ |
| S13 | $(2,-1,3)$ | $52_{(2,3,4,5)}$ |
| S13 | $(-1,2,3)$ | $54_{(2,3,5,6)}$ |
| S14 | $(1,2,3)$ | $46_{(1,2,4,6)}, 60_{(1,2,4,5,6)}$ |
| S14 | $(1,-2,3)$ | $48_{(1,3,4,5)}, 57_{(1,2,3,4,5)}$ |
| S14 | $(-1,2,3)$ | $50_{(1,3,5,6)}, 59_{(1,2,3,5,6)}$ |
| S14 | $(-1,-2,3)$ | $53_{(2,3,4,6)}, 62_{(2,3,4,5,6)}$ |

</details>

[Comparison index](README.md)
