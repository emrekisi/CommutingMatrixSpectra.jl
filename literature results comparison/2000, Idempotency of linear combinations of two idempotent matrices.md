# Idempotency of linear combinations of two idempotent matrices

J. K. Baksalary, O. M. Baksalary. *Linear Algebra Appl. 321, 3–7* (2000). [Published paper](https://doi.org/10.1016/S0024-3795(00)00225-1)

## Our solution

Write $P^2=P$, $Q^2=Q$ and take both matrices nonzero. The rows $(1,1),(1,0),(0,1)$ give $a+b,a,b$, respectively. Assume $P\ne Q$ and $ab\ne0$. For idempotency each occurring value must belong to $\{0,1\}$. Algorithm 1 gives the following list in characteristic different from two. The group numbers are those before the restriction $P\ne Q$.

| Group | System and row indices | All solutions |
| --- | --- | --- |
| G2 | $4_{(1,2)}$ | $(1,-1)$ |
| G2 | $5_{(1,3)}$ | $(-1,1)$ |
| G3 | $6_{(2,3)}$ | $(1,1)$ |

In characteristic two the three pairs reduce to $(1,1)$. † There is one more support, system $7_{(1,2,3)}$, with the same pair. In fact $(P+Q)^2=P+Q$ whenever $PQ=QP$.

## Comparison

| Published result · page | Group / system | Condition or comparison |
| --- | --- | --- |
| Theorem (a)(i) · 4 | G3 / 6 | $PQ=0$, $(1,1)$ |
| Theorem (a)(ii) · 4 | G2 / 4 | $PQ=Q$, $(1,-1)$ |
| Theorem (a)(iii) · 4 | G2 / 5 | $PQ=P$, $(-1,1)$, interchange the inputs |
| Theorem (a) · 4, characteristic two | Additional support / 7 | † $PQ\notin\{0,P,Q\}$ with $PQ=QP$, $(1,1)$. |
| Theorem (b) · 4 | Outside scope | $PQ\ne QP$ |
| Corollary 1 · 6 | G2, G3 | Both products are idempotent. This also holds on 7 in characteristic two. |
| Corollary 2 (i) · 6 | G3 / 6 | Impose $(P-Q)^*=P-Q$. |
| Corollary 2 (ii) · 6 | G2 / 4 | Impose $(P-Q)^*=P-Q$. |
| Corollary 2 (iii) · 6 | G2 / 5 | Impose $(P-Q)^*=P-Q$. |

## Verification

The three products $PQ$, $P(I-Q)$ and $(I-P)Q$ select rows 1, 2 and 3. Thus $PQ=0,Q,P$ select systems 6, 4 and 5, respectively, for distinct nonzero inputs. The common kernel contributes only zero. In characteristic different from two, with all three rows, $a=b=1$ would force $2\in\{0,1\}$. The remaining one-row system with both columns nonzero has $P=Q$. Hence only the displayed systems remain. Substitution verifies each pair. Interchange of the two coordinates sends the entire solution of 4 to that of 5. Their closures are interchanged as well, as in Theorem 2.5 of our paper. The paper allows an arbitrary field. Over a field of characteristic two take $P=\operatorname{diag}(1,1,0)$ and $Q=\operatorname{diag}(1,0,1)$. Then $P+Q=\operatorname{diag}(0,1,1)$ is idempotent and $PQ$ is none of $0,Q,P$. This support is absent from (a). This is a field-specific extension of the row test. System 7 is infeasible over the complex numbers. Over the complex numbers the noncommuting alternative cannot occur for a Hermitian difference since a Hermitian square-zero matrix vanishes.

[Comparison index](README.md)
