# Quadripotent coefficient catalogues

Let $D=\{0,1,\omega,\omega^2\}$, where $\omega^2+\omega+1=0$. Each input and the target use $D$. All coefficients are nonzero complex numbers. Digits 0, 1, 2 and 3 in a row denote $0,1,\omega,\omega^2$, respectively. One row per common rotation is retained by making its first nonzero digit 1. The all-zero input row imposes no condition.

## Four inputs

| Quantity | Count |
|---|---:|
| Input directions | 85 |
| Nonempty feasible labelled supports | 7,257,071,937 |
| Nonempty labelled closures | 20,068,500 |
| Closure orbits under permutations and unit scalings of the inputs | 33,944 |
| Such orbits realizable with four nonzero inputs | 33,841 |
| Such nonzero-input orbits with minimum generator size greater than four | 30,351 |
| Largest feasible support | 24 |

Among the 33,841 nonzero-input orbits, the frequencies of minimum generator sizes 1 through 8 are 1, 15, 214, 3,260, 16,756, 12,455, 1,110 and 30. Each feasible support is realized by diagonal matrices if the order can vary. Requiring every input to be nonzero amounts to requiring every input column to have at least one nonzero entry.

The [closure table](../results/quadripotent_4_closures.tsv) lists every input-symmetry orbit. Bit zero of a hexadecimal mask is the first input direction in lexicographic digit order. The [generator table](../results/quadripotent_4_generators.tsv) gives the exact minimum and all $N_j(C)$ for the same representative mask. Here $N_j(C)$ counts the $j$-element subsets whose closure is $C$.

## Coefficient families

The [four-input affine catalogue](../results/quadripotent_4.tsv) gives independent augmented equations for every orbit. A digit row $(u_1,\ldots,u_m,t)$ denotes $\sum_i u_i c_i=t$. The simultaneous equations determine the listed affine flat, restricted throughout to nonzero coefficient coordinates. The rank-zero record represents the full coefficient space. For these affine records, permutations and independent rotations of **all** $m+1$ homogeneous coordinates, including the target, compress the catalogue. A transformed solution vector $z$ is converted back to the fixed target chart by $c_i=-z_i/z_{m+1}$. The input-symmetry orbits in the preceding table use the original $m$ input coordinates.

| Inputs | Augmented rank | Affine dimension | Augmented orbits | Labelled affine flats |
|---:|---:|---:|---:|---:|
| 4 | 0 | 4 | 1 | 1 |
| 4 | 1 | 3 | 4 | 336 |
| 4 | 2 | 2 | 30 | 50,175 |
| 4 | 3 | 1 | 506 | 3,231,360 |
| 4 | 4 | 0 | 7,701 | 65,478,456 |
| 5 | 0 | 5 | 1 | 1 |
| 5 | 1 | 4 | 5 | 1,359 |
| 5 | 2 | 3 | 63 | 874,170 |
| 5 | 3 | 2 | 3,286 | 306,237,105 |
| 5 | 4 | 1 | 352,764 | 55,160,279,586 |
| 5 | 5 | 0 | 21,555,355 | 3,651,226,371,990 |

The last row of each input count comprises all vectors that occur as an isolated solution of at least one assigned support. A system with dependent rows can impose additional conditions on which target assignments survive. To obtain the coefficient set of a **specified** support, use the query below. It returns the disjoint union of all its admissible affine fibres.

All commands run from the repository root with Julia 1.12.1 and its standard library.

~~~sh
julia --startup-file=no scripts/quadripotent_verify.jl
julia --startup-file=no scripts/quadripotent_catalogue.jl 4 results/quadripotent_4.tsv
julia --startup-file=no scripts/quadripotent_supports.jl 4 results/quadripotent_4.tsv results/quadripotent_4_closures.tsv
julia --startup-file=no scripts/quadripotent_generators.jl 4 results/quadripotent_4_closures.tsv results/quadripotent_4_generators.tsv
julia --startup-file=no scripts/quadripotent_query.jl 4 1000 0100
julia --startup-file=no scripts/quadripotent_query.jl 4 --mask 4
~~~

The example with rows 1000 and 0100 returns nine two-dimensional flats, one for each pair of nonzero target digits. Remaining free coordinates are restricted to nonzero values. The mask example uses the hexadecimal field of a closure record.

## Five-input reproduction and exact lookup

The five-input calculation completes all affine ranks. A separate four-input style census of the five-input closure lattice was not run. The five-input [shard manifest](../results/quadripotent_5_points.tsv) records counts and SHA-256 digests of all 128 sorted key files, totalling 344,885,680 bytes. Every one of the 352,764 codimension-two parent orbits was visited. A second full run reproduced every digest. The [sample records](../results/quadripotent_5_examples.tsv) contain three independent shard lookups and their exact Eisenstein coefficients.

~~~sh
julia --startup-file=no scripts/quadripotent_catalogue.jl 5 build/quadripotent_5_parents.tsv 4
julia --startup-file=no -t 2 scripts/quadripotent_limit.jl 5 build/quadripotent_5_parents.tsv build/quadripotent_5_points.tsv 1 build
~~~

The last numeric argument, 1, visits every parent. A higher stride is a deterministic sample. The two complete output SHA-256 values are:

| File | SHA-256 |
|---|---|
| quadripotent_5_parents.tsv | 246b8075d22a3b2d035c0a7c755c0ea616fc852d16d46b2f45183c7acd9a248f |
| quadripotent_5_points.tsv | e607069185a754a822147269a73c825b68d1d260d68bf3a516a9311dfbcd37fe |

To retain the data files, set the environment variable **QUADRIPOTENT_KEEP_SHARDS** to **1** before the second command. In PowerShell use the following commands.

~~~powershell
$env:QUADRIPOTENT_KEEP_SHARDS='1'
julia --startup-file=no -t 2 scripts/quadripotent_limit.jl 5 build/quadripotent_5_parents.tsv build/quadripotent_5_points.tsv 1 build
julia --startup-file=no scripts/quadripotent_lookup.jl 5 --shard build/quadripotent_5_points.tsv 64 12345
~~~

The lookup checks the file against its SHA-256 digest. A canonical key from the sample file may also be supplied directly in hexadecimal. The program finds independent annihilating rows, recovers an exact vector in $\mathbb Q(\omega)^5$ by Cramer's rule, and checks all 1,365 augmented direction incidences. Each coefficient is printed as a pair $(a,b)$ for $a+b\omega$. The power-of-two shard division, sorted little-endian UInt128 encoding and stable cyclic exponent convention are defined in the last-rank script.

## Completeness and arithmetic

For normalized augmented rows $(\rho,t)$ let $W$ be their bilinear row span in $d=m+1$ coordinates. The affine family consists of the $c$ with $z=(c_1,\ldots,c_m,-1)^{\mathsf T}\in W^\perp$ and all coordinates nonzero. It is nonempty exactly when $W$ contains no coordinate axis. Indeed, each coordinate then has a proper zero hyperplane on $W^\perp$, and a finite union of proper subspaces cannot cover a complex vector space. A point off all hyperplanes can be rescaled to make its last coordinate $-1$. Each span is generated by a basis. All prefixes of an admissible basis are admissible. Starting from zero, extending every orbit representative by every augmented row therefore reaches every admissible span. At rank $r$, the affine dimension is $m-r$.

The implementation reduces $\mathbb Z[\omega]$ to $\mathbb F_{65521}$ by sending $\omega$ to a primitive third root. For any nonzero $r$-row square minor, Hadamard's bound gives $1\leq N(\det A)\leq r^r\leq6^6<65521$. If its reduction vanished, the integer norm would be divisible by 65521. This proves simultaneous rank and incidence preservation for the augmented rows, axis rows and monomial images used here. All reported characteristic-zero bases are recovered from the original digit rows.

Canonicalization uses the columns of a basis of $W$, or of its bilinear annihilator when smaller. Every ordered independent frame can be reduced to the identity. Relative cube-root scalings of the frame, normalization of each column by a cube root, and sorting the resulting columns account for all monomial transformations. The least such presentation is an orbit invariant. If a column-unit class occurs $n_i$ times, exchanging these columns contributes $n_i!$ automorphisms. Zero columns have three independent phase choices. The number of distinct minimizing frames counts the remaining linear stabilizers modulo common phase. Orbit weights follow by dividing $d!3^{d-1}$ by this stabilizer. For the isolated stage, nonzero entries modulo cube roots form a cyclic group of order 21,840. A projective normal corresponds to a multiset of cyclic exponents modulo common translation. Sorting the multiset and choosing its least translate gives the stored key. A key determines the full span by its annihilating augmented rows, so exact reconstruction does not require rational approximation.

For the four-input lattice, project each augmented span onto all possible choices of target coordinate. The resulting generic input masks are the masks of coefficient vectors. A row is in the generic mask of the flat precisely when the corresponding assigned augmented row lies in $W$. Any other membership condition is confined to a proper affine subspace, and finitely many such subspaces can be avoided. Closed systems are the intersections of nonempty families of generic masks. For each four-row anchor $U$, intersect its containing masks to enumerate the closures above it. The union of their powersets counts feasible supersets of $U$. Weighting by the input-symmetry orbit size and dividing the size-$j$ count by $\binom{j}{4}$ counts each labelled system once. Smaller sets are inspected directly. The closure of every anchor of size at most four identifies all closures generated by this many rows. Finally the generator recurrence over all proper closed subsets reproduces the total support count independently. For two and three inputs, the verifier expands every augmented orbit and compares the full labelled rank-by-rank mask sets with a separate exact $\mathbb Q(\omega)$ enumeration.

## Computing resources

The [measurements](../results/quadripotent_benchmarks.tsv) are elapsed times and Windows peak process working sets from separate Julia processes, including startup. The workstation has an Intel Core i9-11900KF and 31.89 GiB physical memory. Other processes shared the workstation. The four-input generator recurrence has the largest peak among the four-input stages. The five-input last-rank run tested 481,522,860 candidate directions, emitted 164,702,090 compact keys before deduplication, and wrote 2,635,233,440 temporary bytes. Its largest raw partition was 20,836,992 bytes. Positive-dimensional parents and final sorted shards have different sizes and computation costs.

For the five-input vector $c=(1,1,1,-1,-1)$, 268 of the $4^6$ augmented rows satisfy equality of the sums of two ordered triples of alphabet entries. Removing zero and dividing by the three rotations gives 89 directions and hence at least $2^{89}-1$ feasible nonempty labelled supports. Storing one 341-bit mask per such support would take at least $43(2^{89}-1)$ bytes. Extending the four-input anchor implementation directly to all five-row anchors would require $\sum_{j=1}^5\binom{341}{j}=37,867,824,599$ labelled anchor occurrences. A 48-byte key plus six bytes for orbit and transport identifiers alone would require 1.86 TiB, before hash overhead. These estimates apply to the indicated output and storage layouts.
