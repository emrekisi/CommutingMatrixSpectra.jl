# When is a linear combination of two idempotent matrices the group involutory matrix?

J. K. Baksalary, O. M. Baksalary. *Linear Multilinear Algebra 54, 429–435* (2006). [Published paper](https://doi.org/10.1080/03081080500473028)

## Our solution

Write $P^2=P$, $Q^2=Q$ and take both matrices nonzero. The rows $(1,1),(1,0),(0,1)$ give $a+b,a,b$, respectively. We allow $P=Q$. For $ab\ne0$ the target is $\{0,1,-1\}$ since a group involutory matrix is tripotent.

| Group | System and row indices | All solutions |
| --- | --- | --- |
| G1 | $1_{(1)}$ | $a+b\in\{-1,0,1\}$ |
| G2 | $4_{(1,2)}$ | $\pm (1,-1), \pm (1,-2)$ |
| G2 | $5_{(1,3)}$ | $\pm (2,-1), \pm (1,-1)$ |
| G3 | $6_{(2,3)}$ | $\pm (1,1), \pm (1,-1)$ |
| G4 | $7_{(1,2,3)}$ | $\pm (1,-1)$ |

## Comparison

| Published result · page | Group / system | Condition or comparison |
| --- | --- | --- |
| Theorem (a1) · 430 | G1 / 1, G2 / 5 | $(2,-1)$ |
| Theorem (a2) · 430 | G3 / 6 | $(1,1)$ |
| Theorem (a3) · 430 | G1–G4 / 1, 4–7 | $(1,-1)$ |
| Theorem (a4) · 430 | G1 / 1, G2 / 4 | $(1,-2)$ |
| Theorem (a5) · 430 | G1 / 1, G2 / 4 | $(-1,2)$ |
| Theorem (a6) · 430 | G1–G4 / 1, 4–7 | $(-1,1)$ |
| Theorem (a7) · 430 | G3 / 6 | $(-1,-1)$ |
| Theorem (a8) · 430 | G1 / 1, G2 / 5 | $(-2,1)$ |
| Theorem (a9) · 430 | G1 / 1 | $a+b=0,1,-1$ |
| Theorem · 430–431 (b1) | Outside scope | A noncommuting pair is required. |
| Theorem · 430–431 (b2) | Outside scope | A noncommuting pair is required. |
| Theorem · 430–431 (c1) | Outside scope | A noncommuting pair is required. |
| Theorem · 430–431 (c2) | Outside scope | A noncommuting pair is required. |

## Verification

The three products $PQ$, $P(I-Q)$ and $(I-P)Q$ select rows 1, 2 and 3. Thus $PQ=0,Q,P$ select systems 6, 4 and 5, respectively, for distinct nonzero inputs. The common kernel contributes only zero. System 7 requires $a,b=\pm1$ and $a+b=0$. For system 1 the combination is $(a+b)P$. All three lines in (a9) are needed, with $a,b\ne0$. Some individual points also satisfy (a1), (a3)–(a6) or (a8). Substitution in the three row conditions verifies every entry, and the union in each system gives exactly the displayed set.

[Comparison index](README.md)
