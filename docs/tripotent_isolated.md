# Isolated coefficients of commuting tripotents

## Restoring the six-input catalogue

The published six-input weights are in the numbered gzip parts of [results/tripotent_isolated_m6](../results/tripotent_isolated_m6). Run the following command once from the checkout to assemble the DVAR stream used by the Julia decoder. The command checks the SHA-256 of every part and the reconstructed file. Generating the same DVAR stream directly with the Julia enumeration is also supported.

```sh
python scripts/restore_tripotent_catalogue.py
```

For $m$ nonzero commuting tripotents with tripotent target, an isolated coefficient vector is an isolated point of the coefficient set of at least one tuple. The catalogues list one sorted, positive, primitive vector of length $m+1$ for each signed-permutation orbit of the **augmented** coefficients. Every coordinate of a coefficient vector must be nonzero.

| Inputs | Primitive augmented vectors | Signed, ordered isolated coefficient vectors | Positive coordinate magnitudes | Smallest magnitude | Largest magnitude |
|---:|---:|---:|---:|---:|---:|
| 2 | 2 | 16 | 3 | 1/2 | 2 |
| 3 | 8 | 600 | 11 | 1/4 | 4 |
| 4 | 113 | 134,016 | 63 | 1/10 | 10 |
| 5 | 11,219 | 220,061,120 | 497 | 1/30 | 30 |
| 6 | 10,016,439 | 3,093,654,628,800 | 6,263 | 1/114 | 114 |

## Reading the files

For two through five inputs, `results/tripotent_isolated_mN.tsv` has one primitive augmented vector per line, in lexicographic order. For six inputs, `results/tripotent_isolated_m6.dvar` contains the full seven-column table in lossless delta encoding. Julia 1.12.1 and the standard library suffice. Run from the repository root.

```sh
julia --startup-file=no scripts/tripotent_isolated.jl 5 five.tsv
julia --startup-file=no scripts/tripotent_isolated.jl 6 six.dvar
julia --startup-file=no scripts/tripotent_isolated.jl --unpack results/tripotent_isolated_m6.dvar six.tsv
julia --startup-file=no scripts/tripotent_verify_isolated.jl results --six
```

Choose one distinct value in a row as the denominator, remove one occurrence and divide the remaining entries by it. Apply every distinct permutation and every independent sign choice. For example, the row `1 4 6 11 14 30` yields $(4,6,11,14,30)$ using denominator 1. Using denominator 30 gives a coordinate equal to $1/30$. A row with multiplicities $\nu_1,\ldots,\nu_s$ produces exactly $2^m(m+1)!/\prod_i\nu_i!$ distinct signed vectors. A coefficient vector recovers its primitive row by adjoining 1, clearing denominators, and sorting primitive absolute entries.

These tables concern isolated points across all tuples. For a specified tuple, requiring its joint rows to have values in the target gives its coefficient set, which can also have positive-dimensional components. For instance, two identity matrices admit every $(t,-t)$ with nonzero complex $t$.

## Construction and verification

An isolated vector solves a nonsingular ternary system with ternary right-hand side. Thus its augmented normal is rational. The ternary rows perpendicular to its primitive representative have rank $m$. Conversely, rank $m$ gives a basis of ternary equations. The signed maximal minors of that basis span the null line. Each component is nonzero, so deleting any chosen denominator column leaves a nonsingular system. Placing its rows on the joint diagonal realizes the corresponding isolated point with nonzero inputs.

The enumeration works in the ordered chamber of the augmented coordinates. In the first-difference coordinates the chamber is the nonnegative orthant. The hyperplane corresponding to a ternary row has tail sums as its coefficients. A cut retains the current rays on the plane and adds the rays through the positive combinations of adjacent extreme rays lying on opposite sides. To find adjacent rays, take the union of the supports of their gap vectors. The pair spans a two-dimensional face precisely when no third extreme ray has support contained in that union. Dot products, signs, proportionality tests, intersection rays and gcd reductions all use integers.

At any stage every extreme ray of the current cone is cut out by the active ternary equations and chamber walls. The chamber walls are also ternary equations. Conversely, if a sought ray is still in a face of dimension greater than one, its rank condition supplies a ternary form vanishing on that ray but nonconstant on that face. It cuts both sides of the face. Successive cuts reach the ray. Every reached section meets the interior of the original chamber. Therefore every form annihilating its span but independent of the preceding cuts takes both signs on the preceding section. The lexicographically first basis of those forms gives a search path for that section. The code identifies this basis by checking the first newly vanishing form after each cut.

The implementation uses one byte per weight because each weight is the absolute value of a ternary maximal minor divided by the common gcd of the minors. Hadamard's bound gives at most $6^3=216$ for the supported sizes. Packed words index distinct primitive tuples. Only rays in sections of dimension at least two need cached evaluations, and each caches the evaluations of the original crossing forms. The code writes the sorted final list after enumeration. To shard a run, pass a contiguous inclusive range of first-plane indices after the output filename. The union of the completed ranges, deduplicated, gives the full list. The unsharded commands above are sufficient for the supplied tables.

The independent verifier enumerates all ternary input bases and all target assignments directly for $m=2,3,4$, recovering the exact row sets. For every stored representative through six inputs, it also constructs orthogonal ternary rows by matching two short signed sums and checks their rank. Elimination modulo 2 gives a rank certificate for each of the 10,016,439 six-input representatives. The implementation includes a fallback modulo 251. A nonzero minor modulo either prime certifies the corresponding rational rank.

## Run measurements

One Julia thread, Windows x86-64, Julia 1.12.1. The search and output timers start inside the program, after the crossing forms have been constructed. Start-to-exit includes launching Julia, compilation, I/O and the final statistics. Process peak is the process high-water mark including the Julia runtime and output.

| Inputs | Initial crossing forms | Two-dimensional sections visited | Search (s) | Output and statistics (s) | Start-to-exit (s) | Peak working set (bytes) |
|---:|---:|---:|---:|---:|---:|---:|
| 5 | 98 | 28,962 | 0.659 | 0.175 | 2.696 | 403,820,544 |
| 6 | 344 | 24,649,499 | 75.520 | 3.552 | 80.871 | 1,564,008,448 |

## Delta format

The first ASCII line is `tripotent-isolated-v1<TAB>width<TAB>record-count<LF>`. Treat each tuple as an unsigned integer formed from its one-byte weights in big-endian order. Starting from key zero, store the positive differences between consecutive lexicographically sorted keys as unsigned LEB128 values. The decoder checks the header, tuple width, ordering, positivity, primitivity and record count.

| Six-input representation | Bytes | SHA-256 |
|---|---:|---|
| Delta file | 14,851,773 | `97c578360164827b858966f7eef389aa0eac53e4da869bb44f14de4df8e17494` |
| Decoded TSV | 192,115,447 | `d5de36d02d66ecedd74a624268c148a3752788963920a5933fe5e05ce3c6c5f7` |

## Seven-input coordinate projection

Each coordinate of an isolated solution is a ratio of nonzero signed ternary products with one primitive normal to the six other basis columns. Shorter normals enter by zero padding. The full six-input catalogue therefore determines the possible value of any one coordinate at seven inputs. It gives **104,729** distinct positive magnitudes, from **1/454** to **454**. Membership of individual coordinates does not determine whether a full vector is a solution. The rank criterion in the manuscript tests the vector.

```sh
python scripts/restore_tripotent_catalogue.py
julia --startup-file=no scripts/next_coordinate_projection.jl
```

[All magnitudes](../results/tripotent_coordinate_values_m7.tsv) and [an exact seven-by-seven basis attaining 454](../results/tripotent_extreme_m7.tsv) are supplied. The script reads every normal in the compressed six-input stream in each of two passes. A square of numerator/denominator pairs already witnessed on a single normal can be skipped when the remaining sum of entries is small enough. The first-pass sampling selects one such square. Every remaining candidate is checked on the complete catalogue.

## Reduced denominators and cofactor divisibility

Let $B$ be a nonsingular ternary matrix, $\delta=|\det B|$, and $v$ the $i$th row of $\operatorname{adj}B$. For a ternary right-hand side $b$, Cramer's rule gives $|c_i|=|vb|/\delta$. Its reduced denominator divides $\delta/\gcd(\delta,v_1,\ldots,v_m)$. The table gives the largest reduced denominator for a single coordinate of such a system. Allowing zeros in other coordinates gives an upper bound for isolated vectors with every coordinate nonzero.

| Order | Absolute determinant | Largest reduced denominator |
|---:|---:|---:|
| 4 | 12 | 6 |
| 4 | 16 | 4 |
| 5 | 32 | 16 |
| 5 | 36 | 18 |
| 5 | 40 | 10 |
| 5 | 48 | 6 |

At order five, the cofactor gcd can vary even at the same determinant magnitude. The following matrix has determinant $-36$ and its cofactors have gcd $3$.

$$
\begin{pmatrix}
1&-1&-1&1&-1\\
-1&-1&1&0&-1\\
-1&0&-1&1&1\\
1&-1&1&1&1\\
0&1&1&1&-1
\end{pmatrix}
$$

To reproduce the table, enumerate the maximal minors of each independent set of $m-1$ ternary columns. If $y$ is their signed cofactor vector, adjoining a column $u$ gives $|\det B|=|y^{\mathsf T}u|$. For this column and a right-hand side $b$, the attainable denominator is $\delta/\gcd(\delta,y^{\mathsf T}b)$. Signed permutations permit sorting the absolute entries of $y$. Both $u$ and $b$ range through the same grid, so this step preserves all ratios.

~~~sh
julia --startup-file=no scripts/tripotent_cofactor_divisors.jl
~~~

The third column of the data file gives the common divisor obtained over all cofactors of all matrices at each determinant magnitude. The fourth column is computed directly from the attainable ratios. [Exact enumeration (Julia)](../scripts/tripotent_cofactor_divisors.jl) · [All determinant magnitudes (TSV)](../results/tripotent_cofactor_divisors.tsv)
