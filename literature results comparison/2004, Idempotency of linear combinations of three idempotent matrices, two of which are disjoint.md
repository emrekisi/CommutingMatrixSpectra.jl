# Idempotency of linear combinations of three idempotent matrices, two of which are disjoint

O. M. Baksalary. *Linear Algebra Appl. 388, 67–78* (2004). [Published paper](https://doi.org/10.1016/S0024-3795(02)00545-1)

## Our solution

Let $P_1,P_2,P_3$ be nonzero commuting idempotents and $abc\ne0$. Each occurring row $(x,y,z)$ requires $ax+by+cz\in\{0,1\}$. The rows in order are $(1,1,1), (1,1,0), (1,0,1), (1,0,0), (0,1,1), (0,1,0), (0,0,1)$. Here $P_2P_3=0$ excludes rows 1 and 5.

| Group | System and row indices | All solutions |
| --- | --- | --- |
| G4 | $14_{(2,3)}$ | $(a+c,b-c)\in\{(0,0),(0,1),(1,-1),(1,0)\}$ |
| G5 | $18_{(2,7)}$ | $(a+b,c)\in\{(0,1),(1,1)\}$ |
| G5 | $21_{(3,6)}$ | $(a+c,b)\in\{(0,1),(1,1)\}$ |
| G7 | $50_{(2,4,7)}$ | $(1,-1,1)$ |
| G7 | $53_{(2,6,7)}, 59_{(3,6,7)}, 89_{(2,3,6,7)}$ | $(-1,1,1)$ |
| G7 | $55_{(3,4,6)}$ | $(1,1,-1)$ |
| G10 | $44_{(2,3,4)}$ | $(1,-1,-1)$ |
| G12 | $46_{(2,3,6)}$ | $(-1,1,2), (-1,1,1)$ |
| G12 | $47_{(2,3,7)}$ | $(-1,2,1), (-1,1,1)$ |
| G13 | $62_{(4,6,7)}$ | $(1,1,1)$ |

## Comparison

| Published result · page | Group / system | Condition or comparison |
| --- | --- | --- |
| Theorem 1 (a1) · 68–69 / 3 (i) · 76 | G13 / 62 | $(1,1,1)$ |
| Theorem 1 (a2) · 68–69 / 3 (ii) · 76 | G5, G7 / 18,50 | $(1,-1,1)$ |
| Theorem 1 (a3) · 68–69 / 3 (iii) · 76 | G5, G7 / 21,55 | $(1,1,-1)$ |
| Theorem 1 (a4) · 68–69 / 3 (iv) · 76 | G4, G10 / 14,44 | $(1,-1,-1)$ |
| Theorem 1 (a5) · 68–69 / 3 (v) · 76 | G4, G5, G7, G12 / 14,18,21,46,47,53,59,89 | $(-1,1,1)$ |
| Theorem 1 (a6) · 68–69 | G4, G5, G12 / 14,21,46 | $(-1,1,1),(-1,1,2)$ |
| Theorem 1 (a7) · 68–69 | G4, G5, G12 / 14,18,47 | $(-1,1,1),(-1,2,1)$ |
| Theorem 1 (a8) · 68–69 | G5 / 18 | $a+b=0,1$ and $c=1$ |
| Theorem 1 (a9) · 68–69 | G5 / 21 | $a+c=0,1$ and $b=1$ |
| Theorem 1 (a10) · 68–69 | G4 / 14 | $a+b,a+c$ independently 0 or 1 |
| 1 · 69 (b1) | Outside scope | A noncommuting pair is required. |
| 1 · 69 (b2) | Outside scope | A noncommuting pair is required. |
| 1 · 69 (b3) | Outside scope | A noncommuting pair is required. |
| 1 · 69 (c1) | Outside scope | A noncommuting pair is required. |
| 1 · 69 (c2) | Outside scope | A noncommuting pair is required. |
| 1 · 69 (c3) | Outside scope | A noncommuting pair is required. |
| 1 · 69 (d1) | Outside scope | A noncommuting pair is required. |
| 1 · 69 (d2) | Outside scope | A noncommuting pair is required. |
| Theorem 2 · 75 | All displayed groups | $P_1(P_2+P_3)$ is idempotent in either order. |
| 3 (vi) · 76 | G4, G12 / 14,46 | $(-1,1,2)$ |
| 3 (vii) · 76 | G4, G12 / 14,47 | $(-1,2,1)$ |
| 3 (viii) · 76 | G4, G5 / 14,18,21 | $C=P_2+P_3$ |
| 3 (ix) · 76 | G4, G5 / 14,21 | $C=P_2$ |
| 3 (x) · 76 | G4, G5 / 14,18 | $C=P_3$ |
| 3 (xi) · 76 | G4 / 14 | $C=0$ |
| 3 (xii) · 76 | G4, G5, G7, G12 / 14,18,21,46,47,50,53,55,59,89 | $a+b+c=1$, (2.5) |

## Verification

Substitute the three zero-one entries of each row in the published identities. Retain an alternative only if every row satisfies it. Reduce its coefficient equations and discard forced zero coefficients. In the forward direction each resulting affine set is contained in one of the displayed branches. In the reverse direction every branch occurs in full in the union of the alternatives. This check includes supports with no admissible solution. Theorem 3 imposes the Hermitian difference conditions as well. For (viii)–(xi), evaluating the required matrix $C$ on rows 2 and 3 of system 14 gives $(1,1),(1,0),(0,1),(0,0)$, respectively. On 18 or 21 one of the two values is fixed at 1. Part (xii) intersects the solution set with the stated plane. Different coefficient descriptions may yield the same matrix.

[Comparison index](README.md)
