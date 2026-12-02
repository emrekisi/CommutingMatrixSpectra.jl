# Time and memory requirements

These results concern linear combinations of commuting diagonalizable matrices with nonzero coefficients. A normalized joint eigenvalue row gives one direction in $L$. For a coefficient vector $c$, let $H(c)$ be the set of directions whose scalar product with $c$ belongs to the target set, and put $k_{\max}=\max_c |H(c)|$. A feasible support is a set of rows admitting a common coefficient vector. Write $\mathcal F(C)$ for the nonzero-coordinate coefficient vectors satisfying every row in a support $C$. Its closure contains precisely the rows satisfied by every such vector. The coefficient catalogues identify systems equivalent under the input symmetries. Counts of labelled supports and closures retain the input labels.

Write $\mathcal{T}=\{-1,0,1\}$ for the tripotent spectrum and $D=\{0,1,\omega,\omega^2\}$ for the quadripotent spectrum, where $\omega=e^{2\pi i/3}$. The inputs and target have the same prescribed spectrum in each benchmark. The index lists the underlying runs and commands. [Benchmark index](README.md)

## A specified joint support

Let $s$ be the number of rows in a given normalized support, let $r\geq1$ be its rank, and put $q=|\Sigma|$. Once the joint support is known, a row basis and the forms of the dependent rows and constrained coordinate axes can be computed in $O((s+m)mr)$ field operations by elimination. The row-basis formula tests at most $q^r$ right-hand sides. For each assignment it takes $O((s+m)r)$ field operations to test these forms. The assignments can be visited successively using $O((s+m)m)$ field elements of working storage, with any accepted affine families written as they are found. These bounds count field operations and stored elements. Bit complexity also depends on the sizes of the numerators and denominators.

For a fixed-support calculation in the two spectral families, take $S=\{e_1,\ldots,e_m,e_1+e_2+e_3\}$, where $e_i$ are the coordinate rows. The basis is the identity and each $c_i$ is a nonzero target root. In the tripotent case six sign triples have $c_1+c_2+c_3\in\{-1,0,1\}$. In the quadripotent case the six admissible triples are the permutations of $(1,\omega,\omega^2)$. Indeed, each unit is congruent to $1$ modulo $1-\omega$, so the only possible target for the sum of three units is $0$. The relation $1+\omega+\omega^2=0$ then requires one of each. Thus $S$ gives $6(q-1)^{m-3}$ coefficient vectors.

Time is the median of five batches of 128 solves after warm-up. Peak resident set size (RSS) is the high-water memory of a fresh Julia process, including the runtime and compilation.

| Inputs | Assignments | Solutions | Time (µs) | Peak RSS (MiB) |
| --- | ---: | ---: | ---: | ---: |
| Five tripotents | 243 | 24 | 168 | 589 |
| Six tripotents | 729 | 48 | 339 | 587 |
| Four quadripotents | 256 | 18 | 165 | 582 |
| Five quadripotents | 1,024 | 54 | 609 | 590 |

The runs used Julia 1.12.1 with one compute thread on an Intel Core i9-11900KF with 16 logical processors and 31.89 GiB of visible physical memory. Available memory during the four runs ranged from 15.31 to 15.35 GiB at the recorded observations. The test in the fixed-support table above streams all $q^m$ right-hand sides and counts the accepted vectors. As controls on a complete closure enumeration, the same machine reproduced the 582 labelled nonempty closures for three tripotents in $0.127$ s and the 3\,367 for three quadripotents in $0.153$ s. The respective process peaks were 578 and 580 MiB after a two-input warm-up.

## Explicit lists of labelled supports

For tripotent and quadripotent inputs with the corresponding target, the number of nonzero directions is $|L|=(q^m-1)/(q-1)$. Let $h_j$ denote the number of directions admitted by $c=(1,\ldots,1)^{\mathsf{T}}$ on $j$ specified coordinates, with the remaining coordinates zero in the rows. For tripotents, sum the coefficients of $x^{-1},1,x$ in $(1+x+x^{-1})^j$. For quadripotents represent $a+b\omega$ by the exponent pair $(a,b)$ and sum the coefficients of $1,x,y,(xy)^{-1}$ in $(1+x+y+(xy)^{-1})^j$. In each case remove the zero row and divide by $q-1$ to obtain $h_j$. Starting with $h_0=0$, these numbers are $0,1,3,9,25,70,196$ for tripotents and $0,1,2,5,24,85$ for quadripotents in the ranges considered here.

### Maximum number of tripotent directions

For $m$ tripotent inputs and a tripotent target, let $a_{m,j}$ be the coefficient of $z^j$ in $(z^{-1}+1+z)^m$. Then

$$
k_{\max}=\frac{a_{m,-1}+a_{m,0}+a_{m,1}-1}{2}.
$$

In particular, $k_{\max}=70$ for five inputs and $196$ for six.

**Proof.** Fix $c\in(\mathbb{C}^\times)^m$. Choose a real linear functional $\phi$ on $\mathbb{C}$ for which $\phi(c_i)\ne0$ for every $i$. Changing the signs of individual ternary coordinates preserves the grid and lets us assume $\phi(c_i)>0$. Along each chain of $\{-1,0,1\}^m$ in the coordinate order, $\phi(\rho c)$ increases strictly. Since $\phi(\mathcal{T})$ has at most three elements, at most three rows on any chain can satisfy $\rho c\in\mathcal{T}$.

The ternary grid admits a partition into symmetric saturated chains (de Bruijn, van Ebbenhorst Tengbergen and Kruyswijk, 1951). To see this, multiply a chain from a decomposition of the first $m-1$ factors by the last chain. In each resulting rectangle $[0,a]\times[0,b]$, take the bottom row followed by the right edge. Removing this chain leaves $[0,a-1]\times[1,b]$, with endpoints one rank nearer the middle. Iteration gives the required partition. A symmetric chain of length $s$ meets the three middle levels in exactly $\min(3,s)$ elements, with length counted in elements. Their total size thus bounds the number of admissible rows. For $c=(1,\ldots,1)^{\mathsf{T}}$, the admissible rows are precisely those three levels. Removing the zero row and pairing opposite rows gives the formula. Since every coordinate row occurs, the maximizing set is realizable with all inputs nonzero.

### Maximum number of quadripotent directions for an odd number of inputs

Let $D=\{0,1,\omega,\omega^2\}$, and set $m=2k-1$. If $E_k$ is the number of ordered pairs of $k$-tuples in $D^k$ with equal sums, then $k_{\max}=(E_k-1)/3$ for $m$ quadripotents with quadripotent target. In particular, $k_{\max}=89$ for five inputs.

**Proof.** Put $(a_1,\ldots,a_{2k})=(c_1,\ldots,c_m,-1)$. There are $1+3|H(c)|$ tuples $d\in D^{2k}$ for which $\sum_i a_i d_i=0$, since the final entry is the target value and each nonzero input direction has three rows. The finitely many products $a_i d$, $d\in D$, can be written as integer vectors in a rational basis after clearing denominators. Denote their coordinates by $v(a_i d)$ and set $F_i(z)=\sum_{d\in D}z^{v(a_i d)}$ on the corresponding torus, with normalized Haar measure. Integration extracts the constant term. Hölder's inequality therefore gives

$$
1+3|H(c)|=\int\prod_{i=1}^{2k}F_i(z)\,dz
\ \leq\ \prod_{i=1}^{2k}\left(\int |F_i(z)|^{2k}\,dz\right)^{1/(2k)}
= E_k .
$$

Each integral on the right counts pairs of equal $k$-term sums in $a_iD$. Since $a_i\ne0$, this is the same count as in $D$. Take $k$ of the augmented coefficients equal to $1$ and the other $k$ equal to $-1$, including the last one. Then the zero-sum equation is equality of two $k$-term sums, and equality holds. With five inputs, the multiplicities $1,3,6,7$ occur for $3,12,3,1$ distinct three-term sums, respectively, so $E_3=3+12\cdot9+3\cdot36+49=268$. The maximizing support uses every input column. A positive column can be used alone, and a negative column can be paired with a positive one to give target zero.

### Output size and write time

Each subset of the $h_m$ directions is feasible. Inclusion–exclusion gives exactly

$$
N_m=\sum_{j=0}^{m}(-1)^{m-j}\binom mj\,2^{h_j}
$$

such subsets with a nonzero entry in every column. Each is realizable by nonzero diagonal matrices. Hence an explicit list of every feasible labelled support for nonzero inputs contains at least $N_m$ records. A dense binary format with one bit per direction, padded to a whole number of bytes per record, requires at least $\lceil |L|/8\rceil N_m$ bytes. The following table gives this bound and the time to write that many bytes at an assumed sustained $10^9$ bytes/s. Retaining all the records simultaneously requires the same space in memory, whereas a sequential writer can use a bounded output buffer.

These are lower bounds from the single coefficient vector $(1,\ldots,1)^{\mathsf T}$ for supports using every input column. Byte counts and write times are rounded. The assumed sustained rate is $10^9$ bytes/s and a year is 365.25 days.

| Inputs | Directions | Directions admitted | Bytes | Write time |
| --- | ---: | ---: | ---: | ---: |
| Five tripotents | 121 | 70 | $1.89\times10^{22}$ | $5.99\times10^5$ yr |
| Six tripotents | 364 | 196 | $4.62\times10^{60}$ | $1.46\times10^{44}$ yr |
| Four quadripotents | 85 | 24 | $1.85\times10^8$ | $0.185$ s |
| Five quadripotents | 341 | 85 | $1.66\times10^{27}$ | $5.27\times10^{10}$ yr |

For five quadripotents the vector $(1,1,1,-1,-1)^{\mathsf{T}}$ gives a stronger bound. Let $f_j(z)$ count the ordered $j$-tuples of quadripotent roots with sum $z$, with $f_0(0)=1$. For $a$ positive and $b$ negative coordinates the number of admitted directions is

$$
h_{ab}=\frac{\sum_{z\in\mathbb{Z}[\omega]} f_a(z)f_{b+1}(z)-1}{3},
$$

since a row is admitted when the sum on its positive coordinates is the sum on its negative coordinates plus one target root. Here $h_{32}=89$. Inclusion–exclusion on the two sets of coordinates gives

$$
\sum_{a=0}^3\sum_{b=0}^2(-1)^{5-a-b}
\binom3a\binom2b\,2^{h_{ab}}
=618\,970\,019\,642\,690\,137\,407\,622\,239
$$

supports covering all five columns. Thus the dense output would occupy at least $2.66\times10^{28}$ bytes and require at least $8.43\times10^{11}$ years at the assumed rate. The count can also be checked by inclusion–exclusion on the occupied coordinates of the 89 rows.

## Isolated coefficient vectors and closed systems

An isolated vector satisfies $m$ independent assigned rows. The direct procedure that row-reduces every labelled $m$-row subset for every target assignment visits $\binom{|L|}{m}q^m$ augmented systems before removing singular bases, duplicate points or symmetries. For six tripotents this gives $2\,259\,517\,776\,047\,532$ trials and for five quadripotents $38\,203\,073\,672\,192$. On samples of 1\,024 independently drawn row sets and assignments per problem, the exact Julia row reduction processed respectively $2.25\times10^5$ and $5.39\times10^4$ trials/s on one thread. At those sample rates the direct scans would take approximately 319 and 22.5 years. This extrapolation is specific to reducing every augmented system independently. Reusing a basis and reducing by symmetries change the workload.

### Measured catalogue stages

Elapsed times include Julia startup. For six tripotents and five quadripotents, the positive-dimensional and isolated stages together give the full coefficient catalogue up to symmetry.

| Inputs | Calculation | Time (s) | Peak RSS (MiB) |
| --- | --- | ---: | ---: |
| Five tripotents | All affine spaces | 5.11 | 397 |
| Five tripotents | Isolated vectors | 2.70 | 385 |
| Six tripotents | Positive-dimensional spaces | 57.75 | 616 |
| Six tripotents | Isolated vectors | 80.87 | 1,492 |
| Four quadripotents | All affine spaces | 4.69 | 382 |
| Five quadripotents | Positive-dimensional spaces | 79.68 | 590 |
| Five quadripotents | Isolated vectors | 56.06 | 486 |

The six-tripotent stages in the catalogue table above took $138.62$ s in sequence on one thread. The five-quadripotent stages took $135.74$ s in sequence. Its isolated-point stage used two threads and $2.45$ GiB of temporary disk space. The other entries use one Julia compute thread. For four quadripotents, starting from the completed affine catalogue, counting all feasible supports and closures took another $32.44$ s and $541$ MiB. Computing every generator count took $24.04$ s and $1\,146$ MiB.

For the five-tripotent closure calculation described in [the five-tripotent census](../docs/closed_supports.md), the five-row pass processed $119\,400$ feasible orbits and $3\,264\,574\,097$ local intersections, counted separately for each five-row representative. Starting from the mask and five-row data, that pass took $608.06$ s from launch to exit on five Julia threads, with a peak working set of $3.76$ GiB. A separate run using the maximal masks verified every feasible-support count by size.

The isolated counts also give a lower bound on the number of distinct closed systems. Let $I_m$ be the number of labelled isolated coefficient vectors. For each such $c$, the closed system $H(c)$ contains $m$ independent rows and therefore uses every column. For a fixed $H(c)$, choose a row basis $B$ once. The map $c\mapsto Bc$ is injective and takes values in $\Sigma^m\setminus\{0\}$. Hence at least $\lceil I_m/(q^m-1)\rceil$ different closed systems occur. This gives at least $4\,249\,525\,590$ for six tripotents and $3\,569\,136\,239$ for five quadripotents. Even the corresponding densely packed mask records alone would occupy 182.05 and 142.93 GiB, respectively. A common unit fixes every direction, so an input-symmetry orbit has at most $(q-1)^{m-1}m!$ members. The same argument gives at least $184\,442$ and $367\,196$ closure orbits, respectively.

### A lower bound for six-input tripotent closures

Write $b_m$ for the number of nonempty labelled closed supports and $b_m^{\mathrm{full}}$ for the number using every input. For the common prescribed set $\Sigma=\mathcal{T}$ or $\Sigma=D$, put $q=|\Sigma|$. Then

$$
b_{m+1}^{\mathrm{full}}\ge ((q-1)m+1)b_m^{\mathrm{full}}.
$$

To see this, fix a full-column closed support $C$. Adjoin $(a,1)$, for $a\in \Sigma^m$, to the rows $(\rho,0)$ with $\rho\in C$, and take the closure. For each $x\in\mathcal{F}(C)$ the possible last coefficients form $(\Sigma-a\cdot x)\setminus\{0\}$, which is nonempty. Projection of the new coefficient set therefore recovers $\mathcal{F}(C)$ and hence $C$. Different values of $a\cdot x$ for a fixed $x$ give different fibres. Indeed, equality of two translates of $\Sigma$ after deleting zero implies equality before deletion, since their original sizes agree. A finite nonempty subset of $\mathbb C$ has no nonzero translation period. The translation-invariant lexicographic order on real and imaginary parts gives $|A+B|\ge|A|+|B|-1$ for finite nonempty $A,B\subset\mathbb C$. Since every $x_i$ is nonzero, the sumset $x_1 \Sigma+\cdots+x_m \Sigma$ has at least $(q-1)m+1$ elements. This proves the inequality.

For tripotents, $b_5^{\mathrm{full}}=9\,085\,831\,131$, so at least $99\,944\,142\,441$ six-input closures use every column. Inclusion–exclusion on the zero columns gives another $6b_5-15b_4+20b_3-15b_2+6b_1=54\,521\,202\,762$ closures. In total $b_6\ge154\,465\,345\,203$. At $46$ bytes per record, a dense list of these closures occupies at least $7\,105\,405\,879\,338$ bytes ($6.46$ TiB). Even the full-column part alone requires $4.18$ TiB in this format. At the assumed sustained rate of $10^9$ bytes/s, writing this many records takes at least $1.97$ hours. A sequential writer can reuse its output buffer.

### Storage for a table of small row sets

A closure enumeration may represent many feasible supports by one closed system. Its storage depends on the numbers of distinct masks and closures retained. The nine-problem verifier stores a mask in one 64-bit word. The complete four-quadripotent census uses 128-bit masks. To illustrate the cost of extending its tabulation of small row sets, take one entry for each of the $\sum_{j=1}^m\binom{|L|}{j}$ nonempty row sets of size at most $m$. For either six tripotents or five quadripotents a mask occupies six 64-bit words. Allowing a further six bytes for an orbit identifier and a symmetry index gives a payload of 54 bytes per entry before hash tables and alignment. This layout alone would require $154.80$ TiB for six tripotents and $1.86$ TiB for five quadripotents. These requirements pertain to this particular complete table. The prescribed-support measurements, single-vector bounds and basis-sampling data are recorded in [`results/resource_limits.tsv`](../results/resource_limits.tsv) and reproduced by [`scripts/resource_limits.jl`](../scripts/resource_limits.jl). The five-tripotent census used in the bound for $b_6$ is given in [`results/five_tripotent_census.tsv`](../results/five_tripotent_census.tsv).

## Records and reference

- [Fixed-support measurements, scan rates and explicit-list bounds](../results/resource_limits.tsv)
- [Affine catalogue benchmarks](../results/affine_catalogue_benchmarks.tsv) and [isolated tripotent measurements](../docs/tripotent_isolated.md#run-measurements)
- [Five-tripotent closure measurements](../results/five_tripotent_benchmarks.tsv) and [census](../results/five_tripotent_census.tsv)
- [Quadripotent catalogue and closure measurements](../results/quadripotent_benchmarks.tsv)
- N. G. de Bruijn, C. van Ebbenhorst Tengbergen and D. Kruyswijk, “On the set of divisors of a number,” *Nieuw Arch. Wiskd.* (2) **23** (1951), 191–193.
