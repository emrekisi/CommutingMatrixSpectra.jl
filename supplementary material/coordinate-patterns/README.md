# Coefficient values in isolated solutions

In Section 4, we determine the values that an individual coefficient can assume in an isolated solution as the joint support varies. For each number of matrices, the inputs and the linear combination are all tripotent or all quadripotent.

For two tripotent matrices, for example, the possible values of a coefficient are $\pm1/2$, $\pm1$ and $\pm2$. Thus, we have six coefficient values and three distinct absolute values.

## Tripotent matrices

**Table 4.** We count the distinct absolute values of a coefficient. Each positive value and its negative occur.

| Matrices | Distinct absolute values | Largest absolute value | $K_m$ | Examples of missing fractions |
| ---: | ---: | ---: | ---: | --- |
| 2 | 3 | 2 | 2 | $1/3$ |
| 3 | 11 | 4 | 4 | $1/5$ |
| 4 | 63 | 10 | 10 | $1/11$ |
| 5 | 497 | 30 | 28 | $1/29$ |
| 6 | 6,263 | 114 | 90 | $89/91$ |
| 7 | 104,729 | 454 | 360 | $355/361$, $359/361$ |

Here $K_m$ is the largest integer $K$ for which every reduced fraction $p/q$ with $1\le p,q\le K$ occurs. For example, $89/91$ does not occur for six tripotents but occurs for seven.

For seven tripotents, we obtained an invertible system for each of the 104,729 positive values of the first coefficient. The total number of isolated solution vectors for seven tripotents remains undetermined.

[Absolute values for two to six tripotents](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/v1.0.0/backup/results/tripotent_coordinate_values.tsv) · [Absolute values for seven tripotents](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/v1.0.0/backup/results/tripotent_coordinate_values_m7.tsv)

<details>
<summary>Verification of 1 ∈ Dᵧ for the primitive representatives</summary>

Let $T=\{0,1,-1\}$. For a primitive representative $y$, write

$$
D_y=\{y^{\mathsf T}v:v\in T^m\}\setminus\{0\}.
$$

For each representative in dimensions 2 through 7, we verified that some $v\in T^m$ satisfies $y^{\mathsf T}v=1$. Since the largest absolute value in $D_y$ is $\lVert y\rVert_1$, the largest ratio in absolute value obtained from this representative is $\lVert y\rVert_1$. Taking the maximum over the representatives gives the third column of Table 4.

| Matrices | Primitive representatives | Representatives with $1\notin D_y$ | Maximum of $\lVert y\rVert_1$ |
| ---: | ---: | ---: | ---: |
| 2 | 2 | 0 | 2 |
| 3 | 4 | 0 | 4 |
| 4 | 12 | 0 | 10 |
| 5 | 125 | 0 | 30 |
| 6 | 11,344 | 0 | 114 |
| 7 | 10,027,783 | 0 | 454 |

In dimension seven, 10,016,439 representatives have no zero entries. The other 11,344 are obtained by adjoining zeros to representatives of lower dimensions. Adjoining a zero leaves $D_y$ unchanged.

The following check uses the files prepared by [prepare_inputs.py](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/v1.0.0/supplementary%20material/coordinate-patterns/prepare_inputs.py) and the functions in [trip.jl](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/v1.0.0/supplementary%20material/coordinate-patterns/trip.jl). Use the same PowerShell session and working directory as in [Reproducing the calculations](#reproducing-the-calculations). After `sums!` fills the array, bit 1 of the first word records whether 1 occurs.

~~~powershell
$env:LAA_COORDINATES = $src
@'
include(joinpath(ENV["LAA_COORDINATES"],"trip.jl"))
function verify_unit()
    yy, nshort = readnorms(file)
    @assert nshort == 11344 && length(yy) == 10027783
    total = zeros(Int,7)
    missing_unit = zeros(Int,7)
    largest = zeros(Int,7)
    A = zeros(UInt64,32)
    for key in yy
        w = decode(key)
        @assert issorted(w) && reduce(gcd,w)==1
        d = count(!iszero,w)
        s = sums!(A,w)
        total[d] += 1
        missing_unit[d] += iszero(A[1] & UInt64(2))
        largest[d] = max(largest[d],s)
    end
    println("m\trepresentatives\tmissing_unit\tmax_l1")
    for m in 2:7
        println(join((m,sum(total[1:m]),sum(missing_unit[1:m]),maximum(largest[1:m])),'\t'))
    end
    @assert all(iszero,missing_unit)
end
verify_unit()
'@ | julia --startup-file=no --history-file=no -
~~~

</details>

## Quadripotent matrices

**Table 5.** For quadripotents, several distinct complex coefficients may have the same absolute value.

| Matrices | Distinct coefficient values | Distinct absolute values | Largest absolute value |
| ---: | ---: | ---: | ---: |
| 2 | 18 | 3 | $\sqrt{3}$ |
| 3 | 198 | 23 | $\sqrt{12}$ |
| 4 | 5,028 | 345 | $\sqrt{84}$ |
| 5 | 450,642 | 19,055 | $\sqrt{819}$ |

For two quadripotent matrices, the 18 coefficient values have only three distinct absolute values, namely $1/\sqrt{3}$, $1$ and $\sqrt{3}$.

### Five quadripotent matrices (Table 5)

For five quadripotents, we obtain 450,642 distinct values for an individual coefficient. Their absolute values range from $1/\sqrt{819}$ to $\sqrt{819}$.

<details>
<summary>Enumeration and the quotients in Proposition 4.6</summary>

For $\omega=\exp(2\pi i/3)$ we represent the coefficient $(a+b\omega)/d$ by the triple $(a,b,d)$. The program [quad.jl](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/v1.0.0/supplementary%20material/coordinate-patterns/quad.jl) obtains the set $E_5$ by adjoining to $E_4$ the values obtained from 7,701 normal representatives having no zero entries. The independent computation in [quad_verify.py](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/v1.0.0/supplementary%20material/coordinate-patterns/quad_verify.py) uses the archived four-input bases and gives the same 450,642 values.

All 279 distinct fractions $p/q$ with $1\le p,q\le21$ belong to $E_5$, whereas $13/22$ does not. The quotient of any two nonzero Eisenstein integers of norm at most 306 also belongs to $E_5$. This bound is sharp, since

$$
\frac{17-\omega}{18+4\omega}=\frac{117-43\omega}{134}\notin E_5
$$

and the norms of $17-\omega$ and $18+4\omega$ are 307 and 268, respectively.

</details>

## Scaling factors

In Lemma 4.3, we combine an isolated solution $u$ with a second isolated solution $v$ by multiplying $v$ by a nonzero factor $\lambda=1-s^{\mathsf T}u$. Each entry of $s$ is an allowed eigenvalue. The table gives the maximum of $|\lambda|$ as $u$ and $s$ vary.

| Inputs | Largest absolute value of a coefficient | Largest absolute value of the scaling factor |
| --- | ---: | ---: |
| Seven tripotents | 454 | 1,820 |
| Five quadripotents | $\sqrt{819}$ | $\sqrt{7059}$ |

### Seven tripotent matrices (Proposition 4.4)

The largest value of $\sum_{j=1}^7|u_j|$ is 1,819. Taking $s_j=-\operatorname{sgn}(u_j)$ gives $G_7=1,820$.

<details>
<summary>Two computations of the maximum for seven tripotents</summary>

For each of the 154,617 primitive normal representatives retained in the search, the programs choose six independent ternary columns perpendicular to $y$ and a seventh column $v$ satisfying $y^{\mathsf T}v=1$. We take $y^{\mathsf T}b\geq260$. Both methods examine 5,551,428 systems.

| Method | Count | Run log |
| --- | --- | --- |
| [Rational elimination](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/v1.0.0/supplementary%20material/coordinate-patterns/maxscale.jl) | 168,709 choices of six independent perpendicular columns | [maxscale.log](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/v1.0.0/supplementary%20material/coordinate-patterns/maxscale.log) |
| [Integer adjugates](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/v1.0.0/supplementary%20material/coordinate-patterns/check_scale.jl) | 1,349,275 nonsingular matrices after adjoining $v$ | [check_scale.log](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/v1.0.0/supplementary%20material/coordinate-patterns/check_scale.log) |

</details>

### Five quadripotent matrices (Proposition 4.7)

The maximum of $|1-s^{\mathsf T}u|^2$ is 7,059. The value 4,617 in [verify_data.py](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/v1.0.0/supplementary%20material/coordinate-patterns/verify_data.py) concerns one fixed vector $u$. The two programs below determine the maximum over all admissible systems.

<details>
<summary>Two computations of the maximum for five quadripotents</summary>

The search retains $|y^{\mathsf T}b|^2\geq275|y^{\mathsf T}v|^2>0$. This includes all candidates required by the strict inequality in the proof. Under column normalizations and permutations, $u$ is replaced by $Pu$. The map $s\mapsto P^{-\mathsf T}s$ permutes $D^5$ and preserves $s^{\mathsf T}u$ under these simultaneous changes.

The [Julia program](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/v1.0.0/supplementary%20material/coordinate-patterns/verify_scale5.jl) regenerates the four-matrix solutions and uses adjugates. The [Python program](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/v1.0.0/supplementary%20material/coordinate-patterns/verify_scale.py) applies Cramer's rule to the archived bases independently of the Julia output. Both methods retain 1,546 normal representatives and give 40,357 admissible systems. Testing all $4^5$ choices of $s$ for each system gives 41,325,568 tests. The factors $47-50\omega$ and $97+50\omega$ both have squared modulus 7,059.

[Julia log](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/v1.0.0/supplementary%20material/coordinate-patterns/exhaustive.log) · [Python log](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/v1.0.0/supplementary%20material/coordinate-patterns/independent.log)

</details>

## Reproducing the calculations

We used Julia 1.12.1 and Python with NumPy. The programs read the six-input tripotent records and the four-input quadripotent bases from the [input data](../data/results) in this repository. Run Python with assertions enabled.

<details>
<summary>PowerShell commands for Tables 4 and 5 and the scaling factors</summary>

Use an empty working directory. Set `$repo` to the path of the local copy of the repository. All generated files are written in the working directory.

~~~powershell
$repo = 'C:\path\to\CommutingMatrixSpectra.jl'
$src = Join-Path $repo 'supplementary material/coordinate-patterns'
$env:LAA_SRC = Join-Path $repo 'supplementary material/data'
python "$src/prepare_inputs.py"
julia --startup-file=no -t 8,0 "$src/trip.jl"
julia --startup-file=no -t 8,0 "$src/witness7.jl"
julia --startup-file=no -t 8,0 "$src/planes.jl"
julia --startup-file=no -t 8,0 "$src/check_planes.jl"
julia --startup-file=no -t 8,0 "$src/maxscale.jl"
julia --startup-file=no -t 8,0 "$src/check_scale.jl"
julia --startup-file=no -t 8,0 "$src/quad.jl"
python "$src/quad_verify.py"
python "$src/verify_data.py"
~~~

The following commands verify Proposition 4.7. Keep the same working directory and environment variables.

~~~powershell
julia --startup-file=no "$src/verify_scale5.jl"
python "$src/verify_scale.py"
~~~

If `Q4_bases.tsv` is absent, [verify_scale.py](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/v1.0.0/supplementary%20material/coordinate-patterns/verify_scale.py) reconstructs the bases from the archived four-input data.

</details>

<details>
<summary>Files generated by the programs</summary>

| File | Contents |
| --- | --- |
| `T7_magnitudes.tsv` | The 104,729 distinct positive values for seven tripotents. |
| `T7_witnesses.tsv` | One nonsingular system and its solution for each positive first coefficient. |
| `T7_scaling.tsv` | A system attaining the largest scaling factor. |
| `T7_maximizers.tsv` | The two sorted patterns of absolute values attaining the maximum. |
| `Q5_coordinates.tsv` | The 450,642 coefficient values represented by triples $(a,b,d)$. |
| `Q5_norms.tsv` | The 19,055 distinct squared absolute values. |

The function `representatives` in [families.py](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/v1.0.0/supplementary%20material/coordinate-patterns/families.py) reads `T7_normals.dvar` or the file specified by `LAA_T7_NORMALS`. It enumerates independent perpendicular columns, a further column and ternary right-hand sides on demand. The same vector may occur more than once.

The six-input seed can be regenerated using the [archived enumeration](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/v1.0.0/backup/docs/tripotent_isolated.md). Both [prepare_inputs.py](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/v1.0.0/supplementary%20material/coordinate-patterns/prepare_inputs.py) and [trip.jl](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/v1.0.0/supplementary%20material/coordinate-patterns/trip.jl) check its SHA-256 digest.

</details>

[Main Results](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/main%20results/README.md) · [Supplementary Material](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/README.md) · [Repository](https://github.com/emrekisi/CommutingMatrixSpectra.jl)
