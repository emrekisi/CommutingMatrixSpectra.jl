# Three cubic matrices · Example 3.12, first case

[All 6,011 groups](example_3_12_a.tsv) · [Query a system](#query-a-system) · [Second case](example_3_12_b.md) · [Algebraically independent roots](3_cubic.md) · [Main results](../README.md)

## Prescribed roots

Let $A_1,A_2,A_3$ be three commuting matrices which are cubic with respect to $\Lambda_1,\Lambda_2,\Lambda_3$, respectively, where

$$
\Lambda_1=\{1,2,3\},\quad \Lambda_2=\{10,12,14\},\quad
\Lambda_3=\{20,24,28\},\quad \Gamma=\{52,56,60\}.
$$

For each nonempty joint support $\mathcal R\subseteq\Lambda_1\times\Lambda_2\times\Lambda_3$, we determine all triples $c\in(\mathbb C^\times)^3$ for which $xc_1+yc_2+zc_3\in\Gamma$ for every $(x,y,z)\in\mathcal R$. The spectrum of each matrix may be a proper subset of its prescribed set.

Of the $2^{27}-1$ possible systems, **549,392 are feasible and form 6,011 groups**. Of the feasible systems, 546,157 have more than three rows. Exactly **2,783 groups** consist entirely of such systems.

## The system in Example 3.12

The rows for which $4x+2y+z\in\Gamma$ form the only feasible system with 19 rows. The only admissible triple is $(4,2,1)$.

| Quantity | Value |
|---|---|
| System number | 132862266 |
| Row indices | 3, 5, 6, 7, 8, 9, 11, 12, 13, 14, 15, 16, 17, 19, 20, 21, 22, 23, 25 |
| Group | 4015 |
| Smallest system number in the group | 8462 |
| Rows of the representative | 3, 5, 6, 12 |
| Systems in the group | 520,198 |

The four rows of system 8462 already determine the full solution set of system 132862266. Every system in group 4015 has this solution set. The last column below counts these systems by size.

## Counts by number of rows

Algorithm 1 and Algorithm 2 give the same groups and the same number of systems of each size in each group. A group first appears at $k$ if its smallest member has $k$ rows.

| Rows $k$ | Possible | Feasible | First appearances | In group 4015 |
|---:|---:|---:|---:|---:|
| 1 | 27 | 27 | 27 | 0 |
| 2 | 351 | 351 | 351 | 0 |
| 3 | 2,925 | 2,857 | 2,850 | 0 |
| 4 | 17,550 | 8,249 | 2,682 | 2,614 |
| 5 | 80,730 | 16,627 | 101 | 10,702 |
| 6 | 296,010 | 31,847 | 0 | 26,630 |
| 7 | 888,030 | 54,364 | 0 | 50,198 |
| 8 | 2,220,075 | 78,326 | 0 | 75,537 |
| 9 | 4,686,825 | 93,841 | 0 | 92,373 |
| 10 | 8,436,285 | 92,953 | 0 | 92,378 |
| 11 | 13,037,895 | 75,738 | 0 | 75,582 |
| 12 | 17,383,860 | 50,414 | 0 | 50,388 |
| 13 | 20,058,300 | 27,134 | 0 | 27,132 |
| 14 | 20,058,300 | 11,628 | 0 | 11,628 |
| 15 | 17,383,860 | 3,876 | 0 | 3,876 |
| 16 | 13,037,895 | 969 | 0 | 969 |
| 17 | 8,436,285 | 171 | 0 | 171 |
| 18 | 4,686,825 | 19 | 0 | 19 |
| 19 | 2,220,075 | 1 | 0 | 1 |
| 20 | 888,030 | 0 | 0 | 0 |
| 21 | 296,010 | 0 | 0 | 0 |
| 22 | 80,730 | 0 | 0 | 0 |
| 23 | 17,550 | 0 | 0 | 0 |
| 24 | 2,925 | 0 | 0 | 0 |
| 25 | 351 | 0 | 0 | 0 |
| 26 | 27 | 0 | 0 | 0 |
| 27 | 1 | 0 | 0 | 0 |
| **Total** | **134,217,727** | **549,392** | **6,011** | **520,198** |

## Row indices

Each row acts on $c=(c_1,c_2,c_3)^{\mathsf T}$. We number systems by increasing size and then lexicographically by their increasing lists of row indices. The first 27 system numbers are the row indices.

| ID | Row | ID | Row | ID | Row |
|---:|---|---:|---|---:|---|
| 1 | $(1,10,20)$ | 10 | $(2,10,20)$ | 19 | $(3,10,20)$ |
| 2 | $(1,10,24)$ | 11 | $(2,10,24)$ | 20 | $(3,10,24)$ |
| 3 | $(1,10,28)$ | 12 | $(2,10,28)$ | 21 | $(3,10,28)$ |
| 4 | $(1,12,20)$ | 13 | $(2,12,20)$ | 22 | $(3,12,20)$ |
| 5 | $(1,12,24)$ | 14 | $(2,12,24)$ | 23 | $(3,12,24)$ |
| 6 | $(1,12,28)$ | 15 | $(2,12,28)$ | 24 | $(3,12,28)$ |
| 7 | $(1,14,20)$ | 16 | $(2,14,20)$ | 25 | $(3,14,20)$ |
| 8 | $(1,14,24)$ | 17 | $(2,14,24)$ | 26 | $(3,14,24)$ |
| 9 | $(1,14,28)$ | 18 | $(2,14,28)$ | 27 | $(3,14,28)$ |

## Groups and coefficient sets

The [tab-separated table](example_3_12_a.tsv) contains one record per group. Read the fields as text to preserve lists of row indices and words.

| Field | Meaning |
|---|---|
| `group` | Group number in this catalogue |
| `representative`, `rows` | Smallest system number in the group and its ordered row indices |
| `k_min`, `members` | Minimum number of rows and total number of systems in the group |
| `closure` | Indices of all rows satisfied by every admissible triple of the representative |
| `per_k` | Number of group members with $k$ rows, starting at $k=1$ and ending at the size of the closure |
| `B`, `P` | Positions of independent rows in the representative and indices of pivot columns |
| `words` | All admissible right-hand sides for the rows in $B$, separated by spaces |

Each group has one closure and the transformation is the identity. Thus, all members of a group have the same solution set. A group consists entirely of overdetermined systems if and only if `k_min` exceeds 3.

Let $A$ be the matrix whose rows are given by `rows`. Read the digits of $B$ and $P$ separately. For instance, `13` selects positions 1 and 3. Put $(g_1,g_2,g_3)=(52,56,60)$ and let $J$ consist of the columns outside $P$ in increasing order. For each word $w$ of length $r$ in `words`, take

$$
c_J=t,\qquad
c_P=(A_{B,P})^{-1}\left((g_{w_1},\ldots,g_{w_r})^{\mathsf T}-A_{B,J}t\right).
$$

The parameters range over all complex values for which every entry of $c$ is nonzero. If $J$ is empty, each word gives a single triple. The union over the listed words gives the complete solution set.

For instance, in group 1 we have $c_1+10c_2+20c_3\in\Gamma$. In group 4015, $B=P=(1,2,3)$ and the word `112` gives $(4,2,1)$.

## Query a system

Save [example_3_12.jl](example_3_12.jl) and [example_3_12_a.tsv](example_3_12_a.tsv) in the same directory. With Julia 1.12, run either command from that directory. The first selects the system in the example by number. The second selects its representative by row indices.

```sh
julia example_3_12.jl a 132862266
julia example_3_12.jl a 3,5,6,12
```

The script uses exact rational arithmetic. It returns the group, its representative, the closure, the counts by size and the admissible triples. For a parametric solution it gives the reduced equations, all right-hand sides and the free coordinates.

**ZMC.** All input roots are nonzero, so no coefficient matrix has a zero column.

**NS.** A system is infeasible if and only if its row set is contained in none of the listed closures. There are 133,668,335 such systems. For a feasible system, the least closure containing its row set determines its group.
