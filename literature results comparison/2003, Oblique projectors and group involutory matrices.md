# Oblique projectors and group involutory matrices

C. Coll, N. Thome. *Appl. Math. Comput. 140, 517–522* (2003). [Published paper](https://doi.org/10.1016/S0096-3003(02)00249-7)

## Our solution

Write $P^2=P$, $Q^2=Q$ and take both matrices nonzero. The rows $(1,1),(1,0),(0,1)$ give $a+b,a,b$, respectively. Assume $P\ne Q$, $ab\ne0$. The group involutory condition is $X^3=X$. Thus every occurring row must give a value in $\{0,1,-1\}$.

| Group | System and row indices | All solutions |
| --- | --- | --- |
| G2 | $4_{(1,2)}$ | $\pm (1,-1), \pm (1,-2)$ |
| G2 | $5_{(1,3)}$ | $\pm (2,-1), \pm (1,-1)$ |
| G3 | $6_{(2,3)}$ | $\pm (1,1), \pm (1,-1)$ |
| G4 | $7_{(1,2,3)}$ | $\pm (1,-1)$ |

## Comparison

| Published result · page | Group / system | Condition or comparison |
| --- | --- | --- |
| Theorem 1 (a)(I)(i) · 518–519 | G3 / 6 | $(1,1)$ |
| Theorem 1 (a)(I)(ii) · 518–519 | G3 / 6 | $(1,-1)$ |
| Theorem 1 (a)(I)(iii) · 518–519 | G3 / 6 | $(-1,1)$ |
| Theorem 1 (a)(I)(iv) · 518–519 | G3 / 6 | $(-1,-1)$ |
| 1 (a)(II)(i) · 519 | G2 / 4, 5 and G4 / 7 | $(1,-1)$ |
| 1 (a)(II)(ii) · 519 | G2 / 4, 5 and G4 / 7 | $(-1,1)$ |
| 1 (a)(II)(iii) · 519 | G2 / 4 | $(-1,2)$ |
| 1 (a)(II)(iv) · 519 | G2 / 5 | $(2,-1)$ |
| 1 (a)(II)(v) · 519 | G2 / 4 | $(1,-2)$ |
| 1 (a)(II)(vi) · 519 | G2 / 5 | $(-2,1)$ |
| 1 (b)(I) · 519 (i) | Outside scope | A noncommuting pair is required. |
| 1 (b)(I) · 519 (ii) | Outside scope | A noncommuting pair is required. |

## Verification

The three products $PQ$, $P(I-Q)$ and $(I-P)Q$ select rows 1, 2 and 3. Thus $PQ=0,Q,P$ select systems 6, 4 and 5, respectively, for distinct nonzero inputs. The common kernel contributes only zero. With row 1 present and both differences nonzero, $a,b=\pm1$ and $a+b\in\{0,\pm1\}$ give precisely the two opposite-sign pairs. With only one difference present solve for $a+b$ and that difference separately. This yields the four pairs for 4 or 5, each accounted for by (II). Part (I) gives all four independent sign choices for 6. No assertion about necessity in (b) is used.

[Comparison index](README.md)
