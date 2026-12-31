# Coefficient values in isolated solutions

The scripts reproduce the finite calculations in Section 4. Use Julia 1.12.1 and Python with NumPy. Each run writes data in its working directory. The initial six-input tripotent records and four-input quadripotent bases are read from the [input data](../data/results) in the same checkout. The problem catalogues used in Section 3 are linked from [main results](../../main%20results/README.md).

From a checkout of the main branch, run these commands in a fresh working directory. In the PowerShell example, set the first path to the checkout. The four-column quadripotent computation generates the five-input coordinate list. The second Python computation derives and compares it independently.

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

The script families.py reads T7_normals.dvar in the working directory (or the path in LAA_T7_NORMALS). Its representatives function enumerates independent perpendicular columns, an outside column and all ternary right-hand sides on demand. A vector may occur repeatedly. T7_witnesses.tsv contains one invertible system per positive first coordinate, with 104,729 rows of data. T7_scaling.tsv and T7_maximizers.tsv give a maximizing system and the two sorted magnitude patterns. Q5_coordinates.tsv contains all 450,642 triples (a,b,d) representing (a+bω)/d. Separate tables record squared magnitudes and the witnesses at the extremal values.

The seed can also be regenerated using the archived six-input Julia enumeration described in the archive. Its SHA-256 is checked by both prepare_inputs.py and trip.jl.

## Seven tripotent matrices (Proposition 4.4)

For each of the 154,617 primitive normal representatives, the programs choose six independent ternary columns perpendicular to $y$ and a seventh column $v$ with $y^{\mathsf T}v=1$. The right-hand sides satisfy $y^{\mathsf T}b\geq260$. Both methods examine 5,551,428 systems. Among solutions with all coefficients nonzero the largest sum of absolute values is 1,819, giving $G_7=1,820$.

| Verification | What the basis count includes | Run log |
|---|---|---|
| [Rational elimination](maxscale.jl) | 168,709 choices of six independent perpendicular columns | [maxscale.log](maxscale.log) |
| [Integer adjugates](check_scale.jl) | 1,349,275 nonsingular matrices after adjoining $v$ | [check_scale.log](check_scale.log) |

## Five quadripotent matrices (Table 5)

Adjoining or deleting a zero entry of a normal vector leaves $D_y$ unchanged. Accordingly, [quad.jl](quad.jl) includes all of $E_4$ and adds the values obtained from the 7,701 normal representatives without zero entries. The resulting $E_5$ has 450,642 elements and 19,055 distinct squared moduli. The [independent calculation](quad_verify.py) uses the archived four-input bases.

## Five quadripotent matrices (Proposition 4.7)

To check the maximum of $|1-s^{\mathsf T}u|$, run the following commands from the working directory used above. Keep the same `$src` and `$env:LAA_SRC` settings. The Python check reads `Q4_bases.tsv` prepared by `prepare_inputs.py` or reconstructs it from the four-matrix bases if the file is absent. Run Python with assertions enabled.

~~~powershell
julia --startup-file=no "$src/verify_scale5.jl"
python "$src/verify_scale.py"
~~~

The search retains $|y^{\mathsf T}b|^2\geq275|y^{\mathsf T}v|^2>0$, which includes all candidates required by the strict inequality in the proof. The column normalizations and permutations replace $u$ by $Pu$. The map $s\mapsto P^{-\mathsf T}s$ permutes $D^5$ and preserves the product $s^{\mathsf T}u$ under these simultaneous changes.

The Julia program regenerates the four-matrix solutions and uses adjugates. The Python program applies Cramer's rule to the archived bases independently of the Julia output. Both methods retain 1,546 normal representatives and yield 40,357 admissible systems. Testing all $4^5$ choices of $s$ for each system gives 41,325,568 tests. The maximum squared modulus is 7,059, attained for $47-50\omega$ and $97+50\omega$.

The original verification outputs are [exhaustive.log](exhaustive.log) (Julia) and [independent.log](independent.log) (Python).

The squared modulus 4,617 printed by [verify_data.py](verify_data.py) concerns a single fixed vector. Use the two exhaustive checks above for the maximum over all admissible systems.
