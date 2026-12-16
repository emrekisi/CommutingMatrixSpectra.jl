# Properties of the combinations of commutative idempotents

C. Deng, D. S. Cvetković-Ilić, Y. Wei. *Linear Algebra Appl. 436, 202–221* (2012). [Published paper](https://doi.org/10.1016/j.laa.2011.06.043)

## Our solution

In the commuting case put $P_i^2=P_i$. On each occupied binary row evaluate the given polynomial $w$. For idempotency require $w\in\{0,1\}$. For a group inverse use $1/w$ where $w\ne0$ and 0 otherwise. For invertibility require $w\ne0$ everywhere. The same rules apply on the finite algebraic decomposition of the Hilbert space by commuting idempotents. For higher potencies use the roots of $z^m=z$. These arguments use only finite sums of bounded projections.

**Two nonzero inputs**  
The rows in order are $(1,1), (1,0), (0,1)$.

| Group | System and row indices | All solutions |
| --- | --- | --- |
| P1 | $1_{(1)}$ | $a+b\in\{0,1\}$ |
| P2 | $4_{(1,2)}$ | $(1,-1)$ |
| P2 | $5_{(1,3)}$ | $(-1,1)$ |
| P3 | $6_{(2,3)}$ | $(1,1)$ † |

With a zero input delete the column and allow its coefficient to be arbitrary and nonzero. A single remaining idempotent has coefficient 1. With all inputs zero all coefficients work.

Let $P_1,P_2,P_3$ be nonzero commuting idempotents and $abc\ne0$. Each occurring row $(x,y,z)$ requires $ax+by+cz\in\{0,1\}$. The rows in order are $(1,1,1), (1,1,0), (1,0,1), (1,0,0), (0,1,1), (0,1,0), (0,0,1)$. The all-zero row is row 8.

| Group | First system retained | Systems | Solutions of that system |
| --- | --- | --- | --- |
| G1 | $1_{(1)}$ | 1 | $a+b+c\in\{0,1\}$ |
| G2 | $8_{(1,2)}$ | 3 | $(a+b,c)\in\{(0,1),(1,-1)\}$ |
| G3 | $10_{(1,4)}$ | 3 | $(a,b+c)\in\{(1,-1),(1,0)\}$ |
| G4 | $14_{(2,3)}$ | 3 | $(a+c,b-c)\in\{(0,0),(0,1),(1,-1),(1,0)\}$ |
| G5 | $18_{(2,7)}$ | 3 | $(a+b,c)\in\{(0,1),(1,1)\}$ |
| G6 | $29_{(1,2,3)}$ | 3 | $(2,-1,-1), (-1,1,1)$ |
| G7 | $30_{(1,2,4)}$ | 30 | $(1,-1,1)$ |
| G8 | $33_{(1,2,7)}$ | 3 | $(a+b,c)=(0,1)$ |
| G9 | $39_{(1,4,6)}$ | 3 | $(1,1,-1), (1,1,-2)$ |
| G10 | $44_{(2,3,4)}$ | 3 | $(1,-1,-1)$ |
| G11 | $45_{(2,3,5)}$ | 1 | $(1/2,1/2,1/2), (1/2,1/2,-1/2), (1/2,-1/2,1/2), (-1/2,1/2,1/2)$ |
| G12 | $46_{(2,3,6)}$ | 6 | $(-1,1,2), (-1,1,1)$ |
| G13 | $62_{(4,6,7)}$ | 1 | $(1,1,1)$ |

† On G11, system 45 with rows 2,3,5, $(1/2,-1/2,1/2)$ gives $(0,1,0)$. This is an additional ordered solution relative to the literal conditions of 2.4.

## Comparison

| Published result · page | Group / system | Condition or comparison |
| --- | --- | --- |
| 2.1 (i) · 206 | Spectral test | No occupied row with value zero, including row 8. |
| 2.1 (ii) | Spectral test | Group inverse by reciprocation off zero. Group involution means values in $\{0,\pm1\}$. |
| 2.1 (iii) | G1–G13 with distinct columns | Keep only values 0 and 1. |
| 2.1 (iii) 1° | G13 / 62 | $(1,1,1)$ |
| 2.1 (iii) 2° | G4, G6, G7, G9, G12 / 15 systems | $(1,1,-1)$ |
| 2.1 (iii) 3° | G4, G6, G7, G9, G12 / 15 systems | $(-1,1,1)$ |
| 2.1 (iii) 4° | G4, G6, G7, G9, G12 / 15 systems | $(1,-1,1)$ |
| Corollary 2.1 · 207 | Spectral test | Sum ranges and reciprocate on the occupied nonzero blocks. |
| 2.2 (i) · 207 | P1, P2 / 1,5 | $(-1,1)$, $PQ=P$ or zero input. |
| 2.2 (ii) | P3 / 6 | $(1,1)$, disjoint, including zero cases. |
| 2.2 (iii) | Zero column | $P=0,\ b=1,\ a\ne\pm1$. |
| 2.2 (iv) | P1 / 1 | $P=Q,\ a+b=1$, also both zero. |
| 2.2 (v) | P1, P2 / 1,4 | $Q\le P$, including zero cases. |
| 2.3 (i) · 208 | P1, P2 / 1,4 | $(1,-1)$, $PQ=Q$ or zero input. |
| 2.3 (ii) | Zero column | $Q=0,\ a=1,\ b\ne\pm1$. |
| 2.3 (iii) | P1 / 1 | $P=Q$, $a+b=1$, also both zero. |
| 2.3 (iv) | P1, P2 / 1,5 | $P\le Q$, including zero cases. |
| 2.4 (1) · 208 | Reduced pair | $P_1=0$ forced. |
| 2.4 (2) · 208 | Reduced pair | $P_1=0$ forced. |
| 2.4 (3) · 208 | G1, G3, G4, G5, G9, G12 / 1,10,13,14,18,40,47 | $2a+b=0,\ c=1$ |
| 2.4 (4) · 208 | Empty | Impossible for nonzero $a$. |
| 2.4 (5) · 208 | G4, G5, G12 / 14,20,21,46 | $2a+b+c=1$. See counterexample. |
| 2.4 (6) · 209 | G4, G5, G10, G12 / 16,18,20,52,58 | $b=-1,\ c=1$ |
| 2.4 (7) · 209 | G1, G3, G9, G13 / 1,12,13,43,62 | $b=c=1$. See counterexample. |
| 2.4 (8) · 209 | G1, G3, G5 / 1,13,18 | $c=1$ |
| 2.4 (9) · 209 | G1, G2, G4, G5, G6, G11, G12 / 1,9,11,14,16,20,23,35,45,48 | $b+c=1$, denominators nonzero. |
| 2.4 (10) · 209 | G1, G2, G3, G4, G5, G8, G10, G12 / 1,9,10,11,12,14,16,20,21,23,36,38,51,57 | General case, denominators nonzero. |
| 2.4 (11) · 209 | G1, G2, G3, G4, G5, G6, G7, G8, G9, G12 / 24 systems | $(1,-1,1)$ |
| 2.4 (12) · 209 | G1, G2, G3, G4, G5, G6, G7, G8, G9, G12 / 24 systems | $(-1,1,1)$ |
| 2.4 (13) · 209 | G1, G2, G3, G5, G8 / 1,8,13,18,33 | $a+b=0,\ c=1$ |
| 2.4 (14) · 209 | G1, G2, G4, G6 / 1,8,11,16,31 | $(-1,2,-1)$ |
| 2.4 (15) · 209 | G1, G2, G4, G6 / 1,8,9,14,29 | $a+b=1,\ c=-1$ |
| 2.5 · 211–212 (1) | Spectral test | Disjoint nonzero spectra on the two axes. |
| 2.5 · 211–212 (2) | Spectral test | Reciprocals on the axes. |
| 2.5 · 211–212 (3) | Spectral test | No common kernel for invertibility. |
| 2.6 · 213 (1) | Spectral test | Drazin inverse on occupied rows. |
| 2.6 · 213 (2) | Spectral test | The nonzero entries of a common row agree. Check the common kernel. |
| 3.1 · 214 (i) | Spectral test | Polynomial values nonzero on occupied rows. |
| 3.1 · 214 (ii) | Spectral test | Take the reciprocal off zero. |
| 3.2 · 215 (i) | Spectral test | Same test on binary rows of length $n$. |
| 3.2 · 215 (ii) | Spectral test | Same reciprocal rule. |
| 3.3 · 215–216 (1) | Spectral test | Group rows by the first eigenvalue. |
| 3.3 · 215–216 (2) | Spectral test | Test $w^k=w$ on each occupied pair. |
| 3.3 · 215–216 (3) | Spectral test | Take the reciprocal off zero. Invertibility excludes zero. |

## Verification

The products $P_i$ and $I-P_i$ select precisely the binary rows. A zero spectral projection imposes no condition. In 3.2 uniqueness of the scalar on a zero block needs a convention. For 2.2 and 2.3 test $a+b,a,b$ on the respective rows. † The disjoint pair with coefficients $(1,1)$ occurs in 2.2(ii) and is missing from the printed 2.3. For example take $P=\operatorname{diag}(1,0)$ and $Q=I-P$.

For 2.4 substitute $x,y,z$ and $1-x,1-y,1-z$ for the projections and their complements. The group entries record nonempty intersections with the actual solutions. We tested all 127 nonempty supports. For each item we imposed its equations on every row, excluding zero coefficients and every vanishing denominator. We checked the resulting polynomials with and without the row tests $w(w-1)=0$. To test a failure at one row we imposed $w(w-1)\ne0$ there. For each product $N$ of nonvanishing factors the additional equation $tN=1$ gives an ordinary polynomial system. We tested whether its Gröbner basis over the rationals contains 1. On supports with no zero column the only false positives occur for (5) on 1,9,11,12 and (7) on 21,59. To test coverage of each affine branch we first retained the conditions whose equations hold identically there. We checked the excluded parameter hyperplanes recursively. A finite union of proper algebraic subsets cannot contain the entire branch. The foldout gives one missing point per affected system, in the given input order. In (1),(2) the fractional multiples of binary entries force $x=0$. In (4) the two sums force $a=0$. For the marked triple on 45, $2a+b+c=1$, so (10) fails. In (5) on row 2 the equation $2cxyz=(1+a)xy$ fails. None of the other scalar alternatives applies.

Conversely, (5) as printed allows $P_1=P_2=P_3=I$ and $(-1/3,4/3,1/3)$. Here $(1+a)/(2c)=1$ but the sum is $4I/3$. In (7) take $a=(1+i\sqrt7)/2$, $b=c=1$, $P_1=P_3=\operatorname{diag}(1,0)$ and $P_2=I-P_1$. The first chain is zero and $a(1-a)/2=1$ verifies the last equality. The first diagonal entry of the sum is $1+a$, neither 0 nor 1. The general noncommuting block problems, including one-sided zero products, lie outside this calculation. For 2.5 and 2.6 only the commuting spectral consequences are asserted.

<details>
<summary>Additional ordered solutions in Theorem 2.4</summary>

| Witness † | Groups | Systems |
| --- | --- | --- |
| $(-1/2,-1/2,2)$ † | G1 | 1 |
| $(-1/2,1/2,3/2)$ † | G4 | 14 |
| $(1,-1,-1)$ † | G10 | 44 |
| $(1,-1/2,-1/2)$ † | G3 | 10 |
| $(1,1,-1)$ † | G2, G3, G4, G5, G6, G7, G8, G9, G12 | 9,11,12,20,21,23,34,35,36,38,39,41,54,55,57,60,74,75,77,80,94,109 |
| $(1/2,-1/2,1/2)$ † | G4, G11 | 16,45 |

</details>

<details>
<summary>2.4 · supports with a zero column</summary>

Use the same system numbers before deleting inactive columns. The entries give nonempty intersections. If all three inputs vanish, every triple of nonzero coefficients gives zero.

| Item | Systems admitting a valid triple | Systems with a false positive |
| --- | --- | --- |
| 1 | 5,7,27 | No false positive |
| 2 | 6,7,28 | No false positive |
| 3 | 2,3,4,7,22,25 | No false positive |
| 4 | Empty | No false positive |
| 5 | 2,3,4,5,6,17,24,26 | 2 |
| 6 | 2,3,5,7,22,27 | No false positive |
| 7 | 4,6,7,24,25,28 | 3,22 |
| 8 | 2,3,4,7,22,25 | No false positive |
| 9 | 2,3,4,5,15 | No false positive |
| 10 | 2,3,4,5,6,15,17,24,26 | No false positive |
| 11 | 2,4,5,7,15,25,27 | No false positive |
| 12 | 2,3,6,7,17,22,28 | No false positive |
| 13 | 2,7 | No false positive |
| 14 | 2,5 | No false positive |
| 15 | 2,3 | No false positive |

</details>

<details>
<summary>G · systems and coefficient transformations</summary>

The transformation acts on the displayed solution in the group. For example, $(2,-1,3)$ sends $(a,b,c)$ to $(b,-a,c)$. The subscript lists the row indices.

| Group | Map | Systems |
| --- | --- | --- |
| G2 | $(1,2,3)$ | $8_{(1,2)}$ |
| G2 | $(1,3,2)$ | $9_{(1,3)}$ |
| G2 | $(3,1,2)$ | $11_{(1,5)}$ |
| G3 | $(1,2,3)$ | $10_{(1,4)}$ |
| G3 | $(2,1,3)$ | $12_{(1,6)}$ |
| G3 | $(2,3,1)$ | $13_{(1,7)}$ |
| G4 | $(1,2,3)$ | $14_{(2,3)}$ |
| G4 | $(2,1,3)$ | $16_{(2,5)}$ |
| G4 | $(2,3,1)$ | $20_{(3,5)}$ |
| G5 | $(1,2,3)$ | $18_{(2,7)}$ |
| G5 | $(1,3,2)$ | $21_{(3,6)}$ |
| G5 | $(3,1,2)$ | $23_{(4,5)}$ |
| G6 | $(1,2,3)$ | $29_{(1,2,3)}$ |
| G6 | $(2,1,3)$ | $31_{(1,2,5)}$ |
| G6 | $(2,3,1)$ | $35_{(1,3,5)}$ |
| G7 | $(1,2,3)$ | $30_{(1,2,4)}, 42_{(1,5,7)}, 50_{(2,4,7)}, 61_{(4,5,7)}, 68_{(1,2,4,5)}, 70_{(1,2,4,7)}, 72_{(1,2,5,7)}, 81_{(1,4,5,7)}$ |
| G7 | $(1,2,3)$ | $91_{(2,4,5,7)}, 106_{(1,2,4,5,7)}$ |
| G7 | $(2,1,3)$ | $32_{(1,2,6)}, 37_{(1,3,7)}, 53_{(2,6,7)}, 59_{(3,6,7)}, 66_{(1,2,3,6)}, 67_{(1,2,3,7)}, 73_{(1,2,6,7)}, 79_{(1,3,6,7)}$ |
| G7 | $(2,1,3)$ | $89_{(2,3,6,7)}, 104_{(1,2,3,6,7)}$ |
| G7 | $(1,3,2)$ | $34_{(1,3,4)}, 41_{(1,5,6)}, 55_{(3,4,6)}, 60_{(4,5,6)}, 74_{(1,3,4,5)}, 75_{(1,3,4,6)}, 77_{(1,3,5,6)}, 80_{(1,4,5,6)}$ |
| G7 | $(1,3,2)$ | $94_{(3,4,5,6)}, 109_{(1,3,4,5,6)}$ |
| G8 | $(1,2,3)$ | $33_{(1,2,7)}$ |
| G8 | $(1,3,2)$ | $36_{(1,3,6)}$ |
| G8 | $(3,1,2)$ | $38_{(1,4,5)}$ |
| G9 | $(1,2,3)$ | $39_{(1,4,6)}$ |
| G9 | $(1,3,2)$ | $40_{(1,4,7)}$ |
| G9 | $(3,1,2)$ | $43_{(1,6,7)}$ |
| G10 | $(1,2,3)$ | $44_{(2,3,4)}$ |
| G10 | $(2,1,3)$ | $51_{(2,5,6)}$ |
| G10 | $(2,3,1)$ | $58_{(3,5,7)}$ |
| G12 | $(1,2,3)$ | $46_{(2,3,6)}$ |
| G12 | $(1,3,2)$ | $47_{(2,3,7)}$ |
| G12 | $(2,1,3)$ | $48_{(2,4,5)}$ |
| G12 | $(3,1,2)$ | $52_{(2,5,7)}$ |
| G12 | $(2,3,1)$ | $54_{(3,4,5)}$ |
| G12 | $(3,2,1)$ | $57_{(3,5,6)}$ |

</details>

[Comparison index](README.md)
