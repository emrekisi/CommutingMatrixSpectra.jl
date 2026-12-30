# Isolated coordinates and scaling

The scripts reproduce the finite calculations in Section 4. Use Julia 1.12.1 and Python with NumPy. Each run writes data in its working directory. The initial six-input tripotent records and four-input quadripotent bases are read from the versioned archive in the same checkout. The four problem catalogues used in Section 3 are linked from [main results](../../main%20results/README.md).

From a checkout of the main branch, run these commands in a fresh working directory. In the PowerShell example, set the first path to the checkout. The four-column quadripotent computation generates the five-input coordinate list. The second Python computation derives and compares it independently.

~~~powershell
$repo = 'C:\path\to\CommutingMatrixSpectra.jl'
$src = Join-Path $repo 'supplementary material/coordinate-patterns'
$env:LAA_SRC = Join-Path $repo 'backup'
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

## Five quadripotent matrices (Proposition 4.7)

To check the maximum of $|1-s^{\mathsf T}u|$, run the following commands from the working directory used above. Keep the same `$src` and `$env:LAA_SRC` settings. The Python check reads `Q4_bases.tsv` prepared by `prepare_inputs.py` or reconstructs it from the archived four-matrix bases if the file is absent. Run Python with assertions enabled.

~~~powershell
julia --startup-file=no "$src/verify_scale5.jl"
python "$src/verify_scale.py"
~~~

The Julia program regenerates the four-matrix solutions and uses adjugates. The Python program applies Cramer's rule to the archived bases independently of the Julia output. Both methods retain 1,546 normal representatives and yield 40,357 admissible systems. Testing all $4^5$ choices of $s$ for each system gives 41,325,568 tests. The maximum squared modulus is 7,059, attained for $47-50\omega$ and $97+50\omega$.

The original verification outputs are [exhaustive.log](exhaustive.log) (Julia) and [independent.log](independent.log) (Python).
