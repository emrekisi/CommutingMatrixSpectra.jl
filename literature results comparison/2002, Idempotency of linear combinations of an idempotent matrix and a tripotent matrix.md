# Idempotency of linear combinations of an idempotent matrix and a tripotent matrix

J. K. Baksalary, O. M. Baksalary, G. P. H. Styan. *Linear Algebra Appl. 354, 21–34* (2002). [Published paper](https://doi.org/10.1016/S0024-3795(02)00343-9)

## Our solution

Let $A$ be a nonzero idempotent and $B=B_+-B_-$ a commuting tripotent. The nonzero rows in order are $(1,1),(1,0),(1,-1),(0,1),(0,-1)$. We require $a,b\ne0$ and each row value in $\{0,1\}$. In Theorem 1 both signs of $B$ must occur. Zero need not occur. This leaves systems 7, 9, 13, 18 and 22. We include the separate reductions $B=\pm B_0$ of p. 22 in the output.

| Group | System and row indices | All solutions |
| --- | --- | --- |
| G1 | $1_{(1)}$ | $a+b\in\{0,1\}$ † |
| G2 | $3_{(3)}$ | $a-b\in\{0,1\}$ † |
| G3 | $6_{(1,2)}, 12_{(2,5)}, 18_{(1,2,5)}$ | $(1,-1)$ |
| G4 | $7_{(1,3)}$ | $(1/2,1/2), (1/2,-1/2)$ |
| G5 | $8_{(1,4)}$ | $(-1,1)$ |
| G6 | $9_{(1,5)}$ | $(2,-1), (1,-1)$ |
| G7 | $10_{(2,3)}, 11_{(2,4)}, 22_{(2,3,4)}$ | $(1,1)$ |
| G8 | $13_{(3,4)}$ | $(2,1), (1,1)$ |
| G9 | $14_{(3,5)}$ | $(-1,-1)$ |

## Comparison

| Published result · page | Group / system | Condition or comparison |
| --- | --- | --- |
| Theorem 1 (a1) · 23 / Theorem 3 (i) · 30 | G8 / 13, G7 / 22 | $(1,1)$ |
| 1 (a2) / 3 (ii) | G8 / 13 | $(2,1)$ |
| 1 (a3) / 3 (iii) | G6 / 9, G3 / 18 | $(1,-1)$ |
| 1 (a4) / 3 (iv) | G6 / 9 | $(2,-1)$ |
| 1 (a5) / 3 (v) | G4 / 7 | $(1/2,1/2)$ |
| 1 (a6) / 3 (vi) | G4 / 7 | $(1/2,-1/2)$ |
| 1 · 23–24 (b1) | Outside scope | A noncommuting pair is required. |
| 1 · 23–24 (b2) | Outside scope | A noncommuting pair is required. |
| 1 · 23–24 (c1) | Outside scope | A noncommuting pair is required. |
| 1 · 23–24 (c2) | Outside scope | A noncommuting pair is required. |
| 1 · 23–24 (d) | Outside scope | A noncommuting pair is required. |
| Theorem 2 · 28 | G3, G4, G6, G7, G8 | $AB^2=B^2A$ is idempotent. |
| Introduction · 22, positive (i) | G7 / 11 | $AB_0=0$ |
| Introduction · 22, positive (ii) | G3 / 6 | $AB_0=B_0$ |
| Introduction · 22, positive (iii) | G5 / 8 | $AB_0=A$ |
| Introduction · 22, positive (iv) | Outside scope | $AB_0\ne B_0A$ |
| Introduction · 22, negative (i) | G3 / 12 | $AB_0=0$ |
| Introduction · 22, negative (ii) | G7 / 10 | $AB_0=B_0$ |
| Introduction · 22, negative (iii) | G9 / 14 | $AB_0=A$ |
| Introduction · 22, negative (iv) | Outside scope | $AB_0\ne B_0A$ |
| Equal up to sign · 22 | G1 / 1, G2 / 3 | † $B=\pm A$, $a\pm b=0$ or $1$ |

## Verification

The conditions on $B_+$ and $B_-$ amount to checking the rows with second entry $1$ and $-1$, respectively. For example, (a1) requires rows 4 and 3 and allows row 2. The latter eliminates $(2,1)$, leaving $(1,1)$. Applying the same test to the other entries gives all eight system–pair incidences above. Theorem 3 additionally assumes both differences Hermitian.

† The two lines for each sign are absent from the introductory lists for distinct idempotents. For instance $B=A$ and $(2,-2)$ give zero. The cited 2000 theorem expressly assumes distinct inputs, and neither line contradicts Theorem 1. If zero inputs are allowed in the introduction, $B=0$ gives $a=1$ for $A\ne0$, and $A=0$ gives $b=\pm1$ for nonzero $\pm B$ idempotent, with the corresponding sign. If both signs occur and $A=0$ there is no solution. If both matrices vanish every pair works.

[Comparison index](README.md)
